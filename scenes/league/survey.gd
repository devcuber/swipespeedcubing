extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_take_survey_button_pressed() -> void:
	LeagueManagerSingleton.survey_already_claimed = true
	LeagueManagerSingleton.ready_booster = LeagueManagerSingleton.current_league.special_booster_definition
	LeagueManagerSingleton.match_count = 0
	LeagueManagerSingleton.save_progress()
	var survey_url = "https://docs.google.com/forms/d/e/1FAIpQLSebEAbzaT-6TTb6EX8BuD6nXHu5J3CJyWmvnLx9Ntn4gfmFUw/viewform?usp=header"

	OS.shell_open(survey_url)
	get_tree().change_scene_to_file("res://scenes/collections/OpenPack.tscn")


func _on_skip_button_pressed() -> void:
	LeagueManagerSingleton.match_count = 0
	get_tree().change_scene_to_file("res://scenes/main_menu/MainMenu.tscn")
