extends CanvasLayer

# Sample player data (replace with your actual data)
var main_player_rank = -1 # Initialize to -1 (no rank yet)
var main_player_avg = -1
var competition :Competition= null

var next_scene = "res://scenes/game/GameManager.tscn"

var round = 1
@onready var result_label = $VBoxContainer/ResultLabel
@onready var tournament_name_label = $VBoxContainer/tournamentNameLabel
@onready var winners_control = $VBoxContainer/WinnersControl
@onready var round_results_control = $VBoxContainer/RoundResultsControl
@onready var texture_rect_1 = $"VBoxContainer/WinnersControl/1TextureRect/Label"
@onready var texture_rect_2 = $"VBoxContainer/WinnersControl/2TextureRect/Label"
@onready var texture_rect_3 = $"VBoxContainer/WinnersControl/3TextureRect/Label"
@onready var round_results_label = $VBoxContainer/RoundResultsControl/RoundResultsLabel
@onready var positions_container = $VBoxContainer/VBoxContainer
@onready var okbutton = $VBoxContainer/HBoxContainer/OkButton
@onready var abortbutton = $VBoxContainer/HBoxContainer/AbortButton

@export var row: PackedScene

var competition_characters : Array[Character]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_data()
	process_results()
	display_results()
	
	if round == 5:
		next_scene = "res://scenes/competitions/CompetitionScreen.tscn"
		display_final_results()
		get_prizes()
		save_results()

	okbutton.connect("pressed",_on_ok_button_pressed)
	abortbutton.connect("pressed",_on_abort_button_pressed)
	
func load_data():	
	competition = CompetitionManagerSingleton.selected_competition
	competition_characters = CompetitionManagerSingleton.competition_characters
	var cube_name = competition.definition.cube
	for character:Character in competition_characters:
		if character.is_main_player:
			var solve_time = CubeManagerSingleton.current_cube.last_solve_time
			character.solve_history.append(solve_time)
		else:
			character.get_solve_time(cube_name)

	round = competition_characters[0].solve_history.size()

func process_results():
	competition_characters.sort_custom(
		func(a, b): return a.get_average() < b.get_average()
	)

	# Assign positions and identify main player's rank
	for i in range(competition_characters.size()):
		competition_characters[i].rank = i + 1
		if competition_characters[i].is_main_player:
			main_player_rank = i + 1
			main_player_avg = competition_characters[i].get_average()

func get_prizes():	
	var prizes_cubes_names = competition.get_prizes(main_player_rank)
	var new_cubes = []
	for cube_name in prizes_cubes_names:
		if not CubeManagerSingleton.has_cube(cube_name):
			new_cubes.append(cube_name)
	if new_cubes:
		CollectionManager.new_cubes_notification = new_cubes
		next_scene = "res://scenes/collections/NewCubes.tscn"
		
func display_results():
	# Populate the ranking table
	result_label.visible = false
	tournament_name_label.text =competition.definition.name
	for child in positions_container.get_children():
		child.queue_free()

	for character in competition_characters:
		var new_row = self.row.instantiate()
		new_row.instantiate(character.rank, character.name, character.get_solves(), character.get_average(), character.is_main_player)
		positions_container.add_child(new_row)		
		var round_result_text = "ROUND %s OF 5 RESULTS" %int(round)
		round_results_label.text = round_result_text
		
func display_final_results():
	result_label.visible = false	
	abortbutton.visible = false
	okbutton.text = "OK"
	result_label.visible = main_player_rank > 3
	winners_control.visible = true
	round_results_control.visible = false
	texture_rect_1.text = competition_characters[0].name
	texture_rect_2.text = competition_characters[1].name
	texture_rect_3.text = competition_characters[2].name

func save_results():
	competition.try_set_avg(main_player_avg)
	competition.try_set_rank(main_player_rank)
	CompetitionManagerSingleton.save_progress()

func _on_ok_button_pressed():
	get_tree().change_scene_to_file(next_scene)	
func _on_abort_button_pressed():
	get_tree().change_scene_to_file("res://scenes/competitions/CompetitionScreen.tscn")	
