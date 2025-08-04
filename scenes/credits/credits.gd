extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_continue_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu/MainMenu.tscn")


func _on_reset_game_pressed() -> void:
	CardManagerSingleton.reset_player_progress()
	CollectionManager.reset_game()
	CompetitionManagerSingleton.reset_player_progress()
	CubeManagerSingleton.reset_player_progress()
	LeagueManagerSingleton.reset_player_progress()
	get_tree().quit()
