extends Node2D

# Variables
var directions = ["up", "down", "left", "right"]
var current_arrow
var arrow_speed = 200
var arrow_count = 2 # Cuenta regresiva de flechas
var game_ended = false # Variable para controlar si el juego ha terminado
var elapsed_time = 0.0 # Variable para el tiempo transcurrido

var arrow_up
var arrow_down
var arrow_left
var arrow_right
var countdown_label
var animation_player
var timer_label
var game_timer
var total_arrows = 2
var algorithms_label
var algorithms_count = 0
var total_algorithms = 119

# Parámetro para la reducción de flechas por algoritmo
var reduction_per_algorithm = 0.67

# Variables de múltiples intentos
var attempt_times = [] # Almacenar los tiempos de los intentos
var current_attempt = 0 # Contador de intentos

# Label para mostrar los promedios obtenidos
var averages_label
var averages_log = []
var game_started = false # Variable para controlar si el juego ha comenzado

func _ready():
	$AnimationPlayer/Sprite2D.z_index = -1
	# Asignar las referencias de los nodos aquí
	arrow_up = $UpArrow
	arrow_down = $DownArrow
	arrow_left = $LeftArrow
	arrow_right = $LeftArrow
	countdown_label = $CountdownLabel # Asegúrate de tener un nodo de texto en la escena llamado CountdownLabel
	animation_player = $AnimationPlayer # Referencia al nodo AnimationPlayer
	timer_label = $TimerLabel # Referencia al nodo TimerLabel
	game_timer = $GameTimer # Referencia al nodo Timer
	algorithms_label = $AlgorithmsLabel # Referencia al label para los algoritmos
	averages_label = $AveragesLabel # Referencia al label para los promedios
	
	# Inicializar variables
	arrow_count = total_arrows
	algorithms_count = 0
	update_algorithms_label()
	update_arrow_count()
	update_averages_label()
	show_start_message()
	set_process_input(true)
	hide_all_arrows()
	
func _process(delta):
	if current_arrow and not game_ended :
		current_arrow.position.y += arrow_speed * delta
		if current_arrow.position.y > get_viewport().size.y:
			show_random_arrow()

	# Sincronizar la animación con el contador
	if arrow_count > 0:
		var anim_length = animation_player.current_animation_length
		var anim_position = anim_length * (1.0 - (arrow_count / float(total_arrows)))
		animation_player.seek(anim_position, true)
	else:
		animation_player.seek(animation_player.current_animation_length, true) # Asegurarse de que la animación esté completa al final

	# Actualizar el cronómetro
	if not game_ended:
		elapsed_time += delta
		timer_label.text = "Tiempo: " + str("%.4f" % elapsed_time)

func _input(event):
	if not game_started and event is InputEventKey and not game_ended:
		start_game()
	elif not game_started and game_ended and event is InputEventKey:
		# Si el juego ha terminado y se está esperando para el siguiente intento
		game_started = true
		game_ended = false
		if current_attempt < 5:
			_reset_game() # Continuar con el siguiente intento
		else:
			_reset_game_full() # Reiniciar el juego completo
	elif game_started:
		if Input.is_action_pressed("up_arrow"):
			check_direction("uparrow")
		elif Input.is_action_pressed("down_arrow"):
			check_direction("downarrow")
		elif Input.is_action_pressed("left_arrow"):
			check_direction("leftarrow")
		elif Input.is_action_pressed("right_arrow"):
			check_direction("rightarrow")

# Funciones de ayuda
func hide_all_arrows():
	arrow_up.visible = false
	arrow_down.visible = false
	arrow_left.visible = false
	arrow_right.visible = false

func show_random_arrow():
	if not game_ended:
		hide_all_arrows()
		var random_direction = directions[randi() % directions.size()]
		match random_direction:
			"up":
				current_arrow = arrow_up
			"down":
				current_arrow = arrow_down
			"left":
				current_arrow = arrow_left
			"right":
				current_arrow = arrow_right
		current_arrow.position = Vector2(get_viewport().size.x / 2, 0)
		current_arrow.visible = true

func check_direction(direction):
	# Si la dirección es correcta, reducir el contador y mostrar una nueva flecha
	var current_str = current_arrow.get_name().to_lower()
	if direction == current_str:
		arrow_count -= 1 # Reducir el contador
		update_countdown_label() # Actualizar la etiqueta de la cuenta regresiva
		if arrow_count <= 0:
			end_game() # Terminar el juego cuando el contador llega a cero
		else:
			current_arrow.visible = false # Ocultar la flecha actual
			show_random_arrow()
	else:
		# Repetir la flecha si la dirección es incorrecta
		current_arrow.position = Vector2(get_viewport().size.x / 2, 0) # Reiniciar la posición de la flecha
		arrow_count += 1 # Reducir el contador
		update_countdown_label()

func update_countdown_label():
	if countdown_label:
		var log_text = ""
		for i in range(attempt_times.size()):
			log_text += "Intento %d: %.4f segundos\n" % [i + 1, attempt_times[i]]
		log_text += "Intento Actual: %d\n" % (current_attempt + 1)
		log_text += "Flechas: %d\n" % arrow_count
		countdown_label.text = log_text # Actualizar el texto de la etiqueta

func update_algorithms_label():
	if algorithms_label:
		algorithms_label.text = "%d/%d Algoritmos" % [algorithms_count, total_algorithms]

func update_averages_label():
	if averages_label:
		var averages_text = ""
		for log_entry in averages_log:
			averages_text += "%s\n" % log_entry
		averages_label.text = averages_text

func update_arrow_count():
	total_arrows = max(total_arrows * (1.0 - (algorithms_count * (reduction_per_algorithm / 100.0))), 1)

func end_game():
	# Lógica para terminar el juego y resolver el cubo completamente
	animation_player.seek(animation_player.current_animation_length, true)
	hide_all_arrows()
	game_ended = true

	# Guardar el tiempo del intento
	attempt_times.append(elapsed_time)
	current_attempt += 1
	
	# Verificar si se han completado los 5 intentos
	if current_attempt < 5:
		show_continue_message() # Mostrar mensaje para continuar al próximo intento
	else:
		# Calcular el resultado final después de 5 intentos
		_calculate_results()
		# Actualizar el contador de algoritmos
		algorithms_count += 5
		if algorithms_count > total_algorithms:
			algorithms_count = total_algorithms
		update_algorithms_label()
		update_arrow_count()
		# Guardar el promedio en el log
		_save_average_log()
		# Reiniciar el juego completo
		_reset_game_full()

	game_timer.stop() # Detener el cronómetro

func _reset_game():
	# Reiniciar las variables y el cronómetro para el próximo intento
	arrow_count = total_arrows
	game_ended = false
	elapsed_time = 0.0
	set_process_input(true)
	hide_all_arrows()
	show_random_arrow()
	update_countdown_label()
	animation_player.play("CubeSolver") # Reiniciar la animación
	game_timer.start()

func _reset_game_full():
	# Reiniciar el juego completo después de 5 intentos
	attempt_times.clear()
	current_attempt = 0
	game_started = false
	show_start_message()

func _calculate_results():
	# Calcular el mejor tiempo, peor tiempo y promedio de los tiempos restantes
	attempt_times.sort()
	var best_time = attempt_times[0]
	var worst_time = attempt_times[-1]
	var remaining_times = attempt_times.slice(1, -1) # Excluye el mejor y peor tiempo

	# Calcular el promedio de los tiempos restantes
	var average_time = 0.0
	for time in remaining_times:
		average_time += time
	average_time /= remaining_times.size()
	
	# Mostrar los resultados
	if countdown_label:
		var log_text = ""
		for i in range(attempt_times.size()):
			log_text += "Intento %d: %.4f segundos\n" % [i + 1, attempt_times[i]]
		log_text += "Mejor tiempo: %.4f segundos\n" % best_time
		log_text += "Peor tiempo: %.4f segundos\n" % worst_time
		log_text += "Promedio: %.4f segundos\n" % average_time
		countdown_label.text = log_text

	game_timer.stop()

func _save_average_log():
	# Calcular el promedio
	var remaining_times = attempt_times.slice(1, -1)
	var average_time = 0.0
	for time in remaining_times:
		average_time += time
	average_time /= remaining_times.size()

	# Crear la entrada del log
	var log_entry = "%d. Ao5: %.4f seg" % [averages_log.size() + 1, average_time]
	averages_log.append(log_entry)
	update_averages_label()

func show_start_message():
	if countdown_label:
		countdown_label.text = "Pulsa cualquier tecla para comenzar"
		
func start_game():
	game_started = true
	game_timer.start()
	animation_player.play("CubeSolver") # Iniciar la animación al comenzar
	_reset_game() # Inicializar el juego

func show_continue_message():
	if countdown_label:
		countdown_label.text = "Pulsa cualquier tecla para continuar"
	game_started = false
