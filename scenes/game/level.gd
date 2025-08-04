extends Node2D

@onready var arrow_scene = preload("res://scenes/game/Arrow.tscn")

var current_arrow: Node2D
var arrows = []
var current_index_arrow = 0
var game_started: bool = false
var combo_count: int = 0
var limit_time : int = 0
var countdown_time = 0.0 
var level_id = 0
var cube = {}

func _ready():
	var m = CollectionManager.chapter_index
	var d = CollectionManager.level_index - 1
	var level_dict = Database.levels[m].get("levels")[d]
	level_id = level_dict.get("level")
	
	for cube in Database.cubes:
		if cube.name == Database.levels[m].cube:
			self.cube = cube
			
	$AnimationPlayer/Sprite2D.texture = load(self.cube.scrambled_image)

	self.arrows = get_arrows (level_dict.get("alg"))  
	
	self.limit_time = self.arrows.size()*2
	self.countdown_time = self.limit_time

	$HeaderControl/algLabel.text = level_dict.get("alg")
	$AcceptDialog.connect("confirmed", Callable(self, "start_game"))
	$ProgressBar.max_value = self.arrows.size()
	$HeaderControl/ExitButton.connect("pressed",main_screen)
	CollectionManager.connect("lives_updated", _on_lives_updated)
	$Timer.wait_time = self.limit_time
	
	$HeaderControl/DayLabel.text = "Level %s" %CollectionManager.level_index
	$HeaderControl/LevelNameLabel.text = level_dict.get("levelName","NO NAME")

	show_message("Ready?")

func get_arrows(alg: String):
	var arrows = []
	var items = alg.replace("(", "").replace(")", "").split(" ")

	for item in items:
		if item in ["x", "y", "z"]:
			continue  # Omitir movimientos de rotación global
		if item.ends_with("2'"):
			arrows.append(item.left(item.length() - 2) + "'")
			arrows.append(item.left(item.length() - 2) + "'")
		elif item.ends_with("2"):
			arrows.append(item.left(item.length() - 1))
			arrows.append(item.left(item.length() - 1))
		else:
			arrows.append(item)
	return arrows


func fail():
	CollectionManager.add_fail(1) 
	CollectionManager.add_live(-1)

func _on_lives_updated(lives:int):
	if lives == 0:
		finish_game()

func main_screen():
	get_tree().change_scene_to_file("res://scenes/main_menu/calendar_menu.tscn")

func _process(delta):
	update_animation_progress()  # Aseguramos que la animación se actualice continuamente
	if game_started:
		update_timer(delta)  # Actualizar el cronómetro en tiempo real

func start_game():
	$HeaderControl/MessagesLabel.text = "3"
	await get_tree().create_timer(1.0).timeout
	$HeaderControl/MessagesLabel.text = "2"
	await get_tree().create_timer(1.0).timeout
	$HeaderControl/MessagesLabel.text = "1"
	await get_tree().create_timer(1.0).timeout
	$HeaderControl/MessagesLabel.text = "Go!"
	await get_tree().create_timer(0.5).timeout
	$HeaderControl/MessagesLabel.text = "Swipe the arrow from tail to tip."
	current_index_arrow = 0
	combo_count = 0	
	$Timer.start()
	spawn_arrow(current_index_arrow) 
	game_started = true
	$AnimationPlayer.play(self.cube.name)

func finish_game():
	$Timer.stop()	
	game_started = false
	if current_arrow:
		current_arrow.queue_free()
		current_arrow = null
	$HeaderControl/MessagesLabel.text = ""	
	await get_tree().create_timer(0.1).timeout
	$LevelResults.set_results(level_id, limit_time, countdown_time)
	$LevelResults.visible =true

func update_timer(delta):
	countdown_time -= delta

	if countdown_time < 0:
		countdown_time = 0.0
		finish_game()

	$HeaderControl/TimerLabel.text = "%.2f" % countdown_time

func update_animation_progress():
	var animation_player = $AnimationPlayer
	var total_steps = self.arrows.size()  # Total de pasos de la animación
	var progress = current_index_arrow / float(total_steps)
	animation_player.seek(progress * animation_player.current_animation_length, true)
	
func spawn_arrow(current_index: int):
	if current_arrow:
		current_arrow.queue_free()  # Eliminar la flecha anterior

	current_arrow = arrow_scene.instantiate()
	add_child(current_arrow)
	# Conectar la señal correctamente
	if not current_arrow.arrow_completed.is_connected(_on_arrow_completed):
		current_arrow.arrow_completed.connect(_on_arrow_completed)
		
	var type = arrows[current_index]
	current_arrow.arrow_type = type
	current_arrow.setup_arrow( cube.moves, type)  # Configurar correctamente
	
func _on_arrow_completed(value:bool, message:String):
	var player = $SFXSoundsPlayer
	if value:
		player.stream = load("res://assets/sounds/effects/on_arrow_success.ogg")
		player.play()
		current_index_arrow += 1
		combo_count += 1
		$ProgressBar.value = current_index_arrow
		$HeaderControl/MessagesLabel.text = message

		if current_index_arrow == arrows.size():
			finish_game()
		else:
			spawn_arrow(current_index_arrow)
	else:
		player.stream = load("res://assets/sounds/effects/on_arrow_fail.ogg")
		player.play()
		combo_count = 0
		fail()
		$HeaderControl/MessagesLabel.text = message
		spawn_arrow(current_index_arrow)

func show_message(message: String):
	var dialog = $AcceptDialog
	var label = dialog.get_label()
	label.text = message
	label.add_theme_font_size_override("font_size", 30)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	
	var button = dialog.get_ok_button()	
	button.add_theme_font_size_override("font_size", 24)  # Ajusta el tamaño a 24

	dialog.popup_centered()
	
func add_log(new_log: String):
	var log_label = $LogLabel
	log_label.text += "\n" + new_log
	print(new_log)
