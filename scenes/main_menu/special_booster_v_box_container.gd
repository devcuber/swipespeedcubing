extends VBoxContainer

@onready var title_label = $TitleLabel
@onready var victory_progress = $HBoxContainer/ProgressBar
@onready var victory_progress_label = $HBoxContainer/ProgressBar/Label
@onready var action_button = $HBoxContainer/Button

var cooldown_time : float
var skip_cooldown_check:= false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	action_button.pressed.connect(_on_special_button_pressed)
	cooldown_time = LeagueManagerSingleton.get_cooldown_datetime()
	victory_progress_label.text = "%s/5" % LeagueManagerSingleton.wins_count
	victory_progress.value = LeagueManagerSingleton.wins_count * 100 / 5

func _process(delta: float) -> void:
	if skip_cooldown_check:
		return
	var remaining_time:float = _get_remainig_time()
	if remaining_time > 0:
		var hours = floor(remaining_time / 3600)
		var minutes = floor((remaining_time - (hours * 3600.0)) / 60.0)
		var seconds = floor(remaining_time - (hours * 3600.0) - (minutes * 60.0))
		var remaining_time_string = "%02d:%02d:%02d" % [hours, minutes, seconds]
		action_button.text = remaining_time_string
		action_button.disabled = true
	else:
		if LeagueManagerSingleton.wins_count==5:
			var action_button_tween = create_tween().set_loops()
			action_button_tween.tween_property(action_button, "modulate:a", 0.2, 1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
			action_button_tween.tween_property(action_button, "modulate:a", 1.0, 1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

		action_button.disabled = LeagueManagerSingleton.wins_count<5
		action_button.text = "CLAIM"
		skip_cooldown_check = true
		
func _get_remainig_time() -> float:
	var current_timestamp = Time.get_unix_time_from_system()
	var remaining_time = cooldown_time - current_timestamp
	return remaining_time 


func add_victory():
	LeagueManagerSingleton.add_win()
	var wins_count = LeagueManagerSingleton.wins_count
	var progress_value = wins_count * 100 / 5
	var progressbar_tween = create_tween()
	progressbar_tween.tween_property(
		victory_progress,
		"value",
		progress_value,
		3
	).set_ease(Tween.EASE_OUT)
	
	var progressbar_label_tween = create_tween()
	progressbar_label_tween.tween_property(
		victory_progress_label,
		"text",
		"%s/5" % wins_count,
		3
	)
	
func _on_special_button_pressed():
	var current_league = LeagueManagerSingleton.current_league
	LeagueManagerSingleton.ready_booster = current_league.special_booster_definition
	LeagueManagerSingleton.start_cooldown(current_league.special_booster_cool_down)
	LeagueManagerSingleton.wins_count = 0
	get_tree().change_scene_to_file("res://scenes/collections/OpenPack.tscn")
