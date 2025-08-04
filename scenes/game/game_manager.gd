# GameManager.gd
extends Node2D

@onready var states: Node = $States
@onready var action_button = $ActionButton
@onready var cube_cover = $CubeCoverTextureRect
@onready var timer = $TimerPanel
@onready var timer_label = $TimerPanel/TimerLabel
@onready var new_pb_label = $TimerPanel/newPBLabel
@onready var new_pb_particles = $TimerPanel/newPBLabel/PBGPUParticles2D
@onready var look_ahead = $LookAhead
@onready var progress_bar = $ProgressBar
@onready var power_button = $PowerButton
@onready var alignment = $AlignmentTemomether
@onready var cube_image = $Sprite2D
@onready var animation_player = $CubeAnimationPlayer
@onready var sfx_player = $SFXSoundsPlayer
@onready var power_sfx_player = $PowerSFXSoundsPlayer
@onready var arrow_scene = preload("res://scenes/game/Arrow.tscn")

@onready var powerparticles = $PowerGPUParticles2D

var current_arrow: Node = null
var current_state: State = null
var action_button_tween : Tween = null
var success_sound : AudioStream
var fail_sound : AudioStream
var on_align_sound : AudioStream
var on_power_ready_sound : AudioStream
var on_power_active_sound : AudioStream
# Diccionario de contexto global compartido entre estados

var cube : Cube = null
		
func _ready():
	progress_bar.value = 0

	cube = CubeManagerSingleton.current_cube
	cube_image.texture = cube.definition.scrambled_image
	
	cube.generate_scramble()	
	var power = LeagueManagerSingleton.player_character.powerup
	look_ahead.update_with(cube.lookahead(0))
	alignment.setup(cube.cube_alignmet)
	power_button.setup(power)
	power.status_changed.connect(_on_power_status_changed)
	cube.cube_alignmet.alignment_status_changed.connect(_on_alignment_status_changed)
	cube.cube_alignmet.misaligned_swipe.connect(shake_image)	
	cube.lookahead_updated.connect(look_ahead.update_with)
	cube.solve_progess_updated.connect( _update_progress_bar)	
	cube.solve_progess_updated.connect( _update_progress_animation)	
	cube.finished.connect( attract_attention_to_stop_timer)	
	cube.fail_swipe.connect(fail_animation)
	cube.success_swipe.connect(success_animation)	
	cube.new_personal_best.connect(_on_new_personal_best)
	success_sound = preload("res://assets/sounds/effects/on_arrow_success.ogg")
	fail_sound = preload("res://assets/sounds/effects/on_arrow_fail.ogg")	
	on_align_sound = preload("res://assets/sounds/effects/on_align.mp3")
	on_power_ready_sound = preload("res://assets/sounds/effects/on_power_ready.mp3")	
	on_power_active_sound = preload("res://assets/sounds/effects/on_power_active.mp3")		
	powerparticles.emitting = false
	change_state("WaitingState")

func _on_alignment_status_changed(status: CubeAlignment.AlignmentStatus):
	if not current_arrow:
		return
	if status == CubeAlignment.AlignmentStatus.ALIGNED:
		current_arrow.modulate = Color.WHITE
		sfx_player.stream = on_align_sound
		sfx_player.play()
	else:
		current_arrow.modulate = Color.RED

func _update_progress_bar(progress: float):
	var tween = get_tree().create_tween()
	tween.tween_property(progress_bar, "value", progress, 0.5)
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.set_ease(Tween.EASE_OUT)
	
func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func change_state(state_name: String) -> void:
	if current_state:
		current_state.exit()
	
	var next_state_node: Node = states.get_node_or_null(state_name)
	if next_state_node and next_state_node is State:
		current_state = next_state_node
		current_state.game_manager = self
		current_state.enter()
	else:
		push_error("State '%s' not found or doesn't inherit from State." % state_name)

func show_action_button(text):
	action_button.text = text
	action_button.visible = true
func set_cube_visible(value:bool):
	cube_image.visible = value
func set_cube_cover_visible(value:bool):
	cube_cover.visible = value
func set_timer_visible(value:bool):
	timer.visible = value
func set_look_ahead_visible(value:bool):
	look_ahead.visible = value
func set_progress_visible(value:bool):
	progress_bar.visible = value
func set_alignment_visible(value:bool):
	alignment.visible = value
func set_power_button_visible(value:bool):
	power_button.visible = value
	powerparticles.visible = value
	if value:
		var power = LeagueManagerSingleton.player_character.powerup
		if power.current_status == PowerUp.PowerStatus.AVAILABLE:
			activate_available_power_effects()
	else:
		power_sfx_player.stop()
	
func update_inspection_timer(time: float) -> void:
	timer_label.text = str(int(max(time, 0)))
func update_solving_timer(time: float) -> void:
	timer_label.text = "%.2f" % time
	if time == 999.99:
		timer_label.text = "DNF"
	
func spawn_arrow(move:Move) -> Node:
	if current_arrow:
		current_arrow.queue_free()

	current_arrow = arrow_scene.instantiate()
	current_arrow.move = move
	add_child(current_arrow)
	return current_arrow

func animation_player_play() -> void:
	animation_player.play(cube.definition.name)
	animation_player.speed_scale = 0
	
func _update_progress_animation(progress_animation:float) -> void:
	var anim_length = animation_player.current_animation_length
	animation_player.seek(progress_animation/100 * anim_length, true)
	
func attract_attention_to_stop_timer():
	action_button_tween = create_tween().set_loops()
	action_button_tween.tween_property(action_button, "modulate:a", 0.2, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	action_button_tween.tween_property(action_button, "modulate:a", 1.0, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	
func restore_attract_attention_to_stop_timer():
	# Detener y eliminar el Tween almacenado
	if is_instance_valid(action_button_tween) and action_button_tween.is_valid():
		action_button_tween.kill()
		action_button_tween = null  # Es importante limpiar la variable después de matar el Tween
	action_button.modulate = Color.WHITE
		
func set_solved_state(is_solved):
	is_solved = is_solved
	if not is_solved:
		timer_label.text = "DNF"

func shake_image(
	total_duration_seconds: float = 1, 
	shake_amount:int = 5, # Cantidad de píxeles que se moverá en cada dirección 
	num_shakes:int = 10): # Número de temblores rápidos (puedes ajustar este valor también)
	var tween = create_tween()
	var original_position = cube_image.position

	# Calcular la duración de cada movimiento individual
	# total_duration_seconds se divide entre el número total de "pasos"
	# Cada shake son dos pasos: ir y volver. Así que 2 * num_shakes pasos.
	var duration_per_move = total_duration_seconds / (num_shakes * 2.0)

	for i in num_shakes:
		var random_offset = Vector2(randf_range(-shake_amount, shake_amount), randf_range(-shake_amount, shake_amount))
		tween.tween_property(cube_image, "position", original_position + random_offset, duration_per_move) # Movimiento rápido
		tween.tween_property(cube_image, "position", original_position, duration_per_move) # Volver a la posición original

	# Asegurar que la imagen vuelva a su posición original al final
	# Este último tween puede tener una duración fija o también ser proporcional
	tween.tween_property(cube_image, "position", original_position, 0.05) # Un snap final rápido

func fail_animation():
	sfx_player.stream = fail_sound
	sfx_player.play()
	
	shake_image()
	
	#alignment.fail_animation()
	var tween = create_tween()	
	# Cambiar el modulate a rojo en 0.3 segundos
	tween.tween_property(progress_bar, "modulate", Color(1, 0, 0, 1), 0.3)
	tween.set_trans(Tween.TRANS_LINEAR)  # Establece la transición lineal
	# Después de 0.3 segundos, volver a blanco
	tween.tween_property(progress_bar, "modulate", Color(1, 1, 1, 1), 0.3)
	tween.set_trans(Tween.TRANS_LINEAR)  # Establece la transición lineal

	var cube_tween = create_tween()	
	# Cambiar el modulate a rojo en 0.3 segundos
	cube_tween.tween_property( cube_image , "modulate", Color(1, 0, 0, 1), 0.3)
	cube_tween.set_trans(Tween.TRANS_LINEAR)  # Establece la transición lineal
	# Después de 0.3 segundos, volver a blanco
	cube_tween.tween_property(cube_image, "modulate", Color(1, 1, 1, 1), 0.3)
	cube_tween.set_trans(Tween.TRANS_LINEAR)  # Establece la transición lineal

func success_animation( combo_count:int ):
	show_combo(combo_count)
	sfx_player.stream = success_sound
	sfx_player.play()
	
func show_combo(combo:int):
	power_button.combo(combo)
		

func _on_power_button_pressed() -> void:
	var duration = power_button.activate(cube)
	if duration:
		cube_image.modulate = Color.ORANGE
		shake_image(duration,10,10)
		powerparticles.emitting = true
		powerparticles.lifetime = 1
		power_sfx_player.stream = on_power_active_sound
		power_sfx_player.volume_db = -8
		power_sfx_player.play()
		
func _on_power_status_changed( status : PowerUp.PowerStatus ) -> void:

	if status == PowerUp.PowerStatus.RECHARGING:
		powerparticles.emitting = false
		cube_image.modulate = Color.WHITE
		power_sfx_player.stop()
	elif status == PowerUp.PowerStatus.AVAILABLE:
		activate_available_power_effects()

func activate_available_power_effects():
	powerparticles.emitting = true
	powerparticles.lifetime = 0.02
	power_sfx_player.stream = on_power_ready_sound
	power_sfx_player.volume_db = 0
	power_sfx_player.play()
	
func _on_new_personal_best(solve_time:float, diff:float):
	diff = diff if diff < 500 else 0
	new_pb_label.visible = true
	new_pb_particles.emitting = true
	var formatted_diff: String = "%.2f" % diff
	timer_label.text += " -" + formatted_diff+"s"
	
