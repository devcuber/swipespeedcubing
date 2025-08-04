extends State
class_name SolvingState

var solving_timer := 0.0
var solving_active := false
var delay_timer: Timer

func enter() -> void:
	super.enter()
	print("Entrando al estado: Resolviendo")
	_display_ui()

	solving_timer = 0.0
	solving_active = true
	
	# Crear y configurar el Timer
	delay_timer = Timer.new()
	delay_timer.one_shot = true
	add_child(delay_timer)
	
	#delay_timer.timeout.connect(_on_delay_timeout)
	game_manager.animation_player_play()
	game_manager.action_button.pressed.connect(_on_action_button_pressed)
	cube.spawn_next_move.connect(_spawn_next_move)
	
	_spawn_next_move( cube.scramble[0])
	
func _display_ui():
	game_manager.set_cube_cover_visible(false)
	game_manager.set_cube_visible(true)
	game_manager.set_timer_visible(true)
	game_manager.set_look_ahead_visible(true)
	game_manager.set_progress_visible(true)
	game_manager.set_alignment_visible(true)
	game_manager.set_power_button_visible(true)
	game_manager.update_inspection_timer(0)
	game_manager.show_action_button("STOP")
	
func _spawn_next_move(move:Move):
	if move:
		var arrow = game_manager.spawn_arrow(move)
		if not arrow.arrow_completed.is_connected(_on_arrow_completed):
			arrow.arrow_completed.connect(_on_arrow_completed)
		var align_status = 	cube.cube_alignmet.current_alignment_status
		if align_status == CubeAlignment.AlignmentStatus.ALIGNED:
			arrow.modulate = Color.WHITE
		else:
			arrow.modulate = Color.RED

func _clean_current_arrow():
	if game_manager.current_arrow:
		game_manager.current_arrow.queue_free()
		game_manager.current_arrow = null

func _on_arrow_completed(is_correct_swipe:bool, message:String, deviation_direction:int):
	_clean_current_arrow()	
	cube.swipe(is_correct_swipe, delay_timer)

func exit() -> void:
	solving_active = false
	_clean_current_arrow()
	if game_manager.action_button.pressed.is_connected(_on_action_button_pressed):
		game_manager.action_button.pressed.disconnect(_on_action_button_pressed)

func update(delta: float) -> void:
	if solving_active:
		solving_timer += delta
		game_manager.update_solving_timer(solving_timer)

# En SolvingState cuando el cronómetro se detiene
func stop_timer():  # Obtén el tiempo transcurrido
	var is_solved:= cube.is_solved()
	game_manager.update_solving_timer(solving_timer)
	game_manager.set_solved_state(is_solved)
	var solve_time = solving_timer if is_solved else 999.99
	cube.set_solve_time(solve_time)  
	game_manager.change_state("StoppedState")  # Cambia al estado de detención

func _on_action_button_pressed():
	print("Botón STOP presionado")
	stop_timer()
	solving_active = false
