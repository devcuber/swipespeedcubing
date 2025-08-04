extends Control
@export var competition_data: Competition

@onready var competition_badge = $Panel/BadgeTextureRect
@onready var competition_name = $Panel/VBoxContainer/CompetitionNameLabel
@onready var competition_image = $Panel/VBoxContainer/HBoxContainer/CompetitionTextureRect
@onready var competition_rank = $Panel/VBoxContainer/HBoxContainer/VBoxContainer/RankLabel
@onready var competition_avg = $Panel/VBoxContainer/HBoxContainer/VBoxContainer/AvgLabel
@onready var button = $Panel/VBoxContainer/HBoxContainer/VBoxContainer/Button
@onready var panel = $Panel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CubeManagerSingleton.initialize()
	button.connect("pressed",_on_button_pressed)
	if competition_data:
		var cube_name =competition_data.definition.cube
		var cube = CubeManagerSingleton.get_cube(cube_name)

		competition_badge.texture = competition_data.get_badge()
		competition_name.text = competition_data.definition.name
		competition_image.texture = cube.definition.solved_image
		competition_rank.text =  competition_data.get_best_rank_text()
		competition_avg.text = competition_data.get_best_avg_text()
		
		if not cube.unlocked:
			button.disabled = true
			var gray = Color("#6A6A6AFF")
			panel.modulate = gray
			competition_image.modulate = gray
			competition_name.modulate = gray
			competition_rank.modulate = gray 
			competition_avg.modulate = gray
			button.text = "🔒 PLAY"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed():
	CompetitionManagerSingleton.selected_competition = competition_data
	var cube_name = competition_data.definition.cube
	var cards :Array[Card]=CardManagerSingleton.get_cards([cube_name])
	CubeManagerSingleton.select_cube(cube_name, cards)

	CollectionManager.return_screen_from_game = "res://scenes/results/Results.tscn"
	for c:Character in CompetitionManagerSingleton.competition_characters:
		c.reset()
		
	get_tree().change_scene_to_file("res://scenes/game/GameManager.tscn")
