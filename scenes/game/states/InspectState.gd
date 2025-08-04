extends State
class_name InspectState

var inspection_time := 15.0  # Este valor se inicializa en `enter()`, acá lo dejamos por claridad
var current_time := 0.0

func enter() -> void:
	super.enter()
	print("Entrando al estado: Inspección")
	# Leer el tiempo de inspección desde los datos
	inspection_time = cube.get_stat_value("inspection") 
	current_time = inspection_time


	# Mostrar el cubo sin cobertura
	game_manager.set_cube_cover_visible(false)
	game_manager.set_cube_visible(true)
	game_manager.set_timer_visible(true)
	game_manager.set_look_ahead_visible(true)
	game_manager.set_progress_visible(false)
	game_manager.set_alignment_visible(false)
	game_manager.set_power_button_visible(true)
	game_manager.update_inspection_timer(current_time)
	game_manager.show_action_button("START")

	# Conectar el botón
	game_manager.action_button.pressed.connect(_on_action_button_pressed)
	cube.lookahead(0)

func exit() -> void:
	# Desconectar para evitar errores
	if game_manager.action_button.pressed.is_connected(_on_action_button_pressed):
		game_manager.action_button.pressed.disconnect(_on_action_button_pressed)

func update(delta: float) -> void:
	update_inspection_timer(delta)

func update_inspection_timer(delta: float) -> void:
	# Reducimos el tiempo
	current_time -= delta

	# Aseguramos que no pase de cero
	current_time = max(current_time, 0.0)

	# Mostramos el tiempo en formato entero (sin decimales)
	game_manager.update_inspection_timer(int(current_time)+1)

	# Si se agota el tiempo, cambiar de estado
	if current_time <= 0.0:
		print("Tiempo de inspección agotado, comenzando resolución")
		game_manager.change_state("SolvingState")

func _on_action_button_pressed() -> void:
	print("Botón de acción presionado: ¡Comienza la resolución!")
	game_manager.change_state("SolvingState")
