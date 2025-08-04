extends Node2D

# Variables
var directions = ["up", "down", "left", "right"]
var current_arrow
var game_started = false
var arrow_count = 0
var start_time = 0.0
var elapsed_time = 0.0
var times = []  # Lista para guardar los tiempos
var attempts = 0  # Contador de intentos
var game_finished = false

# Variables de Configuración
var arrow_speed
var total_arrows_base
var total_arrows
var reduction_per_algorithm
var total_algorithms
var coins_per_day

# Referencias a Nodos
var hud
var config
var animation_player
var game_timer

func _ready():
	hud = $HUD
	hud.connect("start_game_signal", _on_start_game_signal)
	hud.connect("direction_input", _on_direction_input)
	animation_player = $AnimationPlayer
	game_timer = $GameTimer

	hide_all_arrows()
	hud.show_start_message()
	arrow_speed = CollectionManager.arrow_speed
	total_arrows_base = CollectionManager.total_arrows_base
	reduction_per_algorithm = CollectionManager.reduction_per_algorithm
	total_algorithms = CollectionManager.total_algorithms	
	var alg_count = CollectionManager.player_collection.size()
	var eficience = 1 - pow((1 - reduction_per_algorithm), alg_count)
	total_arrows = total_arrows_base * (1 -eficience)
	arrow_count = total_arrows
	hud.update_arrow_count(arrow_count)

func _on_start_game_signal():
	start_game()

func _on_direction_input(direction):
	if game_finished:
		#CollectionManager.add_coins(coins_per_day)  # Add coins
		#CollectionManager.next_day()      # Advance to the next day
		CollectionManager.times = times
		get_tree().change_scene_to_file("res://scenes/Results/Results.tscn")
		#if CollectionManager.tournament == "Practice":
		#	CollectionManager.training_count +=1
		#	get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn")
		#else:
		#	CollectionManager.tournament_count +=1
		#	get_tree().change_scene_to_file("res://scenes/Results/Results.tscn")
	else:
		check_direction(direction)

func start_game():
	game_started = true
	hud.start_game()
	animation_player.play("CubeAnimation")
	show_random_arrow()
	elapsed_time = 0.0
	game_timer.start()

func _process(delta):
	if game_started:
		#update_arrows_position(delta)
		update_animation_progress()  # Aseguramos que la animación se actualice continuamente
		update_timer(delta)  # Actualizar el cronómetro en tiempo real

func update_timer(delta):
	elapsed_time += delta
	hud.update_time_label(elapsed_time)

func check_direction(direction):
	if current_arrow and direction == current_arrow.name.to_lower():
		arrow_count -= 1
		show_random_arrow()
	else:
		arrow_count += 1
	hud.update_arrow_count(arrow_count)
	update_animation_progress()

func update_arrows_position(delta):
	if current_arrow:
		current_arrow.position.x -= arrow_speed * delta
		if current_arrow.position.x < 0:
			show_random_arrow()

func update_arrow_count():
	hud.update_arrow_count(arrow_count)

func update_animation_progress():
	var total_steps = total_arrows_base  # Total de pasos de la animación
	var progress = (total_arrows_base - arrow_count) / float(total_steps)
	animation_player.seek(progress * animation_player.current_animation_length, true)
	if arrow_count <= 0:
		game_started = false
		animation_player.seek(animation_player.current_animation_length, true)
		hide_all_arrows()  # Ocultar todas las flechas
		game_timer.stop()
		save_time_and_restart()

func save_time_and_restart():
	var rounded_time = round(elapsed_time * 100.0) / 100.0
	times.append(rounded_time)  # Guardar el tiempo transcurrido
	attempts += 1
	hud.update_results(times, false)  # Actualizar resultados después de cada intento
	if attempts < 5:
		restart_game()
	else:
		var ao5 = calculate_ao5(times)
		hud.update_results(times, true)  # Actualizar resultados finales con Ao5
		save_game_history(times, ao5)  # Guardar los resultados en un archivo
		game_finished = true
func restart_game():
	arrow_count = total_arrows
	hud.update_arrow_count(arrow_count)
	hud.show_start_message()

# Funciones de ayuda
func hide_all_arrows():
	$UpArrow.visible = false
	$DownArrow.visible = false
	$LeftArrow.visible = false
	$RightArrow.visible = false

func show_random_arrow():
	hide_all_arrows()
	var random_direction = directions[randi() % directions.size()]
	match random_direction:
		"up":
			current_arrow = $UpArrow
		"down":
			current_arrow = $DownArrow
		"left":
			current_arrow = $LeftArrow
		"right":
			current_arrow = $RightArrow
	#current_arrow.position = Vector2(get_viewport().size.x, get_viewport().size.y * 0.3)
	current_arrow.visible = true
	hud.update_arrow_count(arrow_count)  # Actualizar la cantidad de flechas mostradas

func calculate_ao5(times):
	if len(times) < 5:
		return 0.0
	times.duplicate().  sort()
	var total = 0.0
	for i in range(1, 4):  # Ignorar el mejor y peor tiempo
		total += times[i]
	return total / 3.0
	
func ensure_data_directory():
	var dir_path = "user://data"
	if !DirAccess.dir_exists_absolute(dir_path):  # Verifica si el directorio ya existe
		var dir = DirAccess.open("user://")  # Intenta abrir el sistema de archivos
		if dir:
			var err = dir.make_dir_recursive(dir_path)  # Crea el directorio si no existe
			if err != OK:
				print("Error al crear el directorio: ", err)
		else:
			print("No se pudo acceder al sistema de archivos")

func save_game_history(times, ao5):
	ensure_data_directory()
	var file_path = "user://data/game_history.txt"
	var file = FileAccess.open(file_path, FileAccess.READ_WRITE)  # Abre el archivo en modo lectura/escritura
	if file:
		file.seek_end()  # Mueve el puntero al final del archivo para añadir contenido
		file.store_string("Ao5: %.2f\t\t solves: " % ao5)  # Escribe el Ao5 seguido de una tabulación
		for time in times:
			file.store_string("%.2f\t\t" % time)  # Escribe cada tiempo seguido de una tabulación
		file.store_string("\n")  # Añade una nueva línea al final de la entrada
		file.close()
	else:
		print("Error al abrir el archivo para escritura: ", file_path)
