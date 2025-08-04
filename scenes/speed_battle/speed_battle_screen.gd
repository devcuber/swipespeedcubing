
extends Control

@onready var league_image= $CanvasLayer/LeagueTextureRect
@onready var league_name= $CanvasLayer/LeagueTextureRect/LeagueNameLabel
@onready var cube_image= $CanvasLayer/CubeTextureRect
@onready var cube_personal_best_title_label= $CanvasLayer/CubeTextureRect/Label
@onready var cube_personal_best_label= $CanvasLayer/CubeTextureRect/PersonalBestLabel

@onready var rival_image= $CanvasLayer/RivalTextureRect
@onready var rival_info_panel= $CanvasLayer/RivalInfoPanel
@onready var rival_solves_container= $CanvasLayer/RivalSolvesContainer
@onready var rival_result_label= $CanvasLayer/RivalTextureRect/ResultLabel
@onready var rival_rank_result_label= $CanvasLayer/RivalTextureRect/ResultLabel/RankResultLabel

@onready var player_image= $CanvasLayer/PlayerTextureRect
@onready var player_info_panel= $CanvasLayer/PlayerInfoPanel
@onready var player_solves_container= $CanvasLayer/PlayerSolvesContainer
@onready var player_result_label= $CanvasLayer/PlayerTextureRect/ResultLabel
@onready var player_rank_result_label= $CanvasLayer/PlayerTextureRect/ResultLabel/RankResultLabel
@onready var button = $CanvasLayer/Button
var next_scene:String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CubeManagerSingleton.initialize()
	if LeagueManagerSingleton.battle_status == LeagueManager.BattleStatus.READY:
		button.text = "START BATTLE"
	LeagueManagerSingleton.handle_battle_state ()
	display_league()
	display_rival()
	display_player()
	if LeagueManagerSingleton.battle_status == LeagueManager.BattleStatus.FINISHED:
		display_results()
	_choose_next_scene()	
	button.pressed.connect(_on_button_pressed)

func _choose_next_scene():
	var status = LeagueManagerSingleton.battle_status
	
	if  status != LeagueManager.BattleStatus.FINISHED:
		next_scene = "res://scenes/game/GameManager.tscn"
		return
	
	if LeagueManagerSingleton.rank_earned > 0:
		next_scene = "res://scenes/collections/OpenPack.tscn"	
	else:
		next_scene = "res://scenes/main_menu/MainMenu.tscn"

func display_league():
	league_image.texture = LeagueManagerSingleton.current_league.icon
	league_name.text = LeagueManagerSingleton.current_league.display_name
	var cube = CubeManagerSingleton.get_cube(LeagueManagerSingleton.current_cube_name)
	cube_image.texture = cube.definition.icon
	if cube.personal_best == 999.99:
		cube_personal_best_title_label.visible = false
		cube_personal_best_label.visible = false
	else:
		cube_personal_best_title_label.visible = true
		cube_personal_best_label.visible = true
		var personal_best_text = "%.2f s" % cube.personal_best 
		cube_personal_best_label.text = personal_best_text
		
func display_rival():
	rival_image.texture = LeagueManagerSingleton.rival_character.get_image("portrait")
	rival_info_panel.refresh(LeagueManagerSingleton.rival_character, LeagueManagerSingleton.rival_cuberank)
	rival_solves_container.refresh(LeagueManagerSingleton.rival_solves)

func display_player():
	player_image.texture = LeagueManagerSingleton.player_character.get_image("portrait")
	player_info_panel.refresh(LeagueManagerSingleton.player_character, LeagueManagerSingleton.current_cuberank)
	player_solves_container.refresh(LeagueManagerSingleton.player_solves)

func display_results():
	var cuberank_delta = LeagueManagerSingleton.rank_earned 
	button.text = "EXIT"
	var winner_info_panel 		:Control= player_info_panel if cuberank_delta>0 else rival_info_panel
	var winner_result_label		:Label= player_result_label if cuberank_delta>0 else rival_result_label
	var winner_rank_result_label:Label= player_rank_result_label if cuberank_delta>0 else rival_rank_result_label
	var loser_info_panel 		:Control= player_info_panel if cuberank_delta<0 else rival_info_panel
	var loser_result_label		:Label= player_result_label if cuberank_delta<0 else rival_result_label
	var loser_rank_result_label :Label= player_rank_result_label if cuberank_delta<0 else rival_rank_result_label		
	
	winner_result_label.visible = true
	winner_result_label.text = "VICTORY"
	winner_result_label.add_theme_color_override("font_color", Color("00FFFF"))
	winner_result_label.add_theme_color_override("font_outline_color", Color("00FFFF"))
	winner_result_label.add_theme_constant_override("outline_size", 10)

	winner_rank_result_label.text = "+%s CUBERANK" % abs(cuberank_delta)
	winner_rank_result_label.add_theme_color_override("font_color", Color("00FFFF"))
	winner_rank_result_label.add_theme_color_override("font_outline_color", Color("00FFFF"))
	winner_rank_result_label.add_theme_constant_override("outline_size", 3)

	winner_info_panel.update_rank( "+%s" % abs(cuberank_delta))
	
	loser_result_label.visible = true
	loser_result_label.text = "DEFEAT"
	loser_result_label.add_theme_color_override("font_color", Color("ffffff"))
	loser_result_label.add_theme_color_override("font_outline_color", Color("ff0000"))
	loser_result_label.add_theme_constant_override("outline_size", 15)

	loser_rank_result_label.text = "-%s CUBERANK" % abs(cuberank_delta)
	loser_rank_result_label.add_theme_color_override("font_color", Color("ffffff"))
	loser_rank_result_label.add_theme_color_override("font_outline_color", Color("ff0000"))
	loser_rank_result_label.add_theme_constant_override("outline_size", 5)

	loser_info_panel.update_rank("-%s" %abs(cuberank_delta))
	
func _on_button_pressed():
	#if LeagueManagerSingleton.battle_status == LeagueManager.BattleStatus.FINISHED:
	#	LeagueManagerSingleton.handle_battle_state()

	CollectionManager.return_screen_from_game = "res://scenes/speed_battle/speed_battle_screen.tscn"
	get_tree().change_scene_to_file(next_scene)
	
