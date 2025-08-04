extends CanvasLayer
@onready var logo_texture_rect = $VBoxContainer/LogoTextureRect
var tap_count: int = 0
var last_tap_time: float = 0.0
const TAP_THRESHOLD_TIME: float = 0.5 # Tiempo máximo entre taps en segundos
const REQUIRED_TAPS: int = 10


@onready var CompetitonButton = $VBoxContainer/HBoxContainer2/CompetitionButton
@onready var BattleButton = $VBoxContainer/HBoxContainer2/BattleButton
@onready var league_control = $VBoxContainer/LeagueControl
@onready var special_booster_containter = $VBoxContainer/SpecialBoosterVBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CubeManagerSingleton.initialize()
	CompetitonButton.pressed.connect(_on_competition_button_pressed)
	BattleButton.pressed.connect(_on_battle_button_pressed)

	logo_texture_rect.gui_input.connect(_on_logo_texture_rect_gui_input)
	#LeagueManagerSingleton.league_changed.connect(_on_league_changed)
	show_league_progress()

func show_league_progress():
	var current_league:LeagueDefinition = LeagueManagerSingleton.current_league
	var next_league :LeagueDefinition = LeagueManagerSingleton.get_next_league()
	var current_rank:int  = LeagueManagerSingleton.current_cuberank
	var rank_earned:int  = LeagueManagerSingleton.rank_earned
	league_control.instantiate( current_league, next_league,current_rank )
	if rank_earned:
		LeagueManagerSingleton.current_cuberank += rank_earned	
		LeagueManagerSingleton.rank_earned = 0
		league_control.add_rank(rank_earned)
	if rank_earned > 0:	
		special_booster_containter.add_victory()
		
func _on_logo_texture_rect_gui_input(event: InputEvent):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var current_time: float = Time.get_ticks_msec() / 1000.0
		if current_time - last_tap_time < TAP_THRESHOLD_TIME:
			tap_count += 1
			if tap_count >= REQUIRED_TAPS:
				CollectionManager.is_debug_menu_enabled = true
				# Opcional: Resetear el contador y el tiempo para evitar activaciones accidentales inmediatas
				tap_count = 0
				last_tap_time = 0.0
				print("¡Menú de depuración habilitado!") # Puedes quitar este mensaje
		else:
			tap_count = 1 # Reiniciar el contador si el tiempo entre taps es demasiado largo

		last_tap_time = current_time


func _on_competition_button_pressed():
	get_tree().change_scene_to_file("res://scenes/competitions/CompetitionScreen.tscn")

func _on_battle_button_pressed():
	var claimed = LeagueManagerSingleton.survey_already_claimed
	var match_count = LeagueManagerSingleton.match_count
	if match_count >= 20:
		get_tree().change_scene_to_file("res://scenes/league/survey.tscn")	
		return

	LeagueManagerSingleton.start_battle()
	var cube_name = LeagueManagerSingleton.current_cube_name
	var cards :Array[Card]=CardManagerSingleton.get_cards([cube_name])
	CubeManagerSingleton.select_cube(cube_name, cards)
	get_tree().change_scene_to_file("res://scenes/speed_battle/speed_battle_screen.tscn")
	
#func _on_league_changed(league: LeagueDefinition):
#	get_tree().change_scene_to_file("res://scenes/league/league.tscn")
