extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/ResetButton.connect("pressed", reset_game)
	
func reset_game():
	CardManagerSingleton.reset_player_progress()
	CollectionManager.reset_game()
	CompetitionManagerSingleton.reset_player_progress()
	CubeManagerSingleton.reset_player_progress()
	LeagueManagerSingleton.reset_player_progress()
	get_tree().quit()
	


func _on_add_rank_button_pressed() -> void:
	LeagueManagerSingleton.rank_earned += 30

func _on_substract_rank_button_pressed() -> void:
	LeagueManagerSingleton.rank_earned -= 30

func _on_victory_booster_button_pressed() -> void:
	var current_league:LeagueDefinition = LeagueManagerSingleton.current_league
	LeagueManagerSingleton.ready_booster = current_league.booster_definition
	get_tree().change_scene_to_file("res://scenes/collections/OpenPack.tscn")	

func _on_special_booster_button_pressed() -> void:
	var current_league:LeagueDefinition = LeagueManagerSingleton.current_league
	LeagueManagerSingleton.ready_booster = current_league.special_booster_definition
	get_tree().change_scene_to_file("res://scenes/collections/OpenPack.tscn")	
