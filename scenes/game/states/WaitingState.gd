extends State
class_name WaitingState

var available_inspect: bool = false

func enter() -> void:
	super.enter()
	print("Entrando al estado: Esperando")
	# Si _data contiene información sobre si la inspección está habilitada, lo usamos
	available_inspect = cube.get_stat_value("inspection") 

	if available_inspect:
		game_manager.show_action_button("INSPECT")
	else:
		game_manager.show_action_button("START")    

	# Asegurar que el cubo esté cubierto
	game_manager.set_cube_cover_visible(true)
	game_manager.set_cube_visible(false)
	game_manager.set_timer_visible(false)
	game_manager.set_look_ahead_visible(false)
	game_manager.set_progress_visible(false)
	game_manager.set_alignment_visible(false)
	game_manager.set_power_button_visible(false)

	# Conectamos la señal del botón de acción
	game_manager.action_button.pressed.connect(_on_action_button_pressed)

func exit() -> void:
	# Desconectamos para evitar múltiples conexiones
	if game_manager.action_button.pressed.is_connected(_on_action_button_pressed):
		game_manager.action_button.pressed.disconnect(_on_action_button_pressed)

func _on_action_button_pressed() -> void:
	if available_inspect:
		print("Botón de acción presionado: ¡Comenzar inspección!")
		game_manager.change_state("InspectState")
	else:
		print("Botón de acción presionado: ¡Comenzar sin inspección!")
		game_manager.change_state("SolvingState")  # Cambia al estado de resolución
