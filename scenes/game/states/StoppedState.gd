extends State
class_name StoppedState

func enter() -> void:
	super.enter()
	print("Entrando al estado: Detenido")
	_display_ui()
	game_manager.action_button.pressed.connect(_on_action_button_pressed)
	
func _display_ui():
	game_manager.set_cube_cover_visible(false)
	game_manager.set_cube_visible(true)
	game_manager.set_timer_visible(true)
	game_manager.set_look_ahead_visible(false)
	game_manager.set_progress_visible(true)
	game_manager.set_alignment_visible(false)
	game_manager.set_power_button_visible(false)
	game_manager.restore_attract_attention_to_stop_timer()

	game_manager.show_action_button("OK")
			
func exit() -> void:
	pass
	#game_manager.show_stop_button(false)

func _on_action_button_pressed():
	print("Botón Ok presionado")
	get_tree().change_scene_to_file(CollectionManager.return_screen_from_game)
