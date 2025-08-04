extends Node2D

signal arrow_completed(success: bool, message:String, deviation_direction:int)

@export var move :Move = null

var swipe_threshold = 50  # Distancia mínima para contar como swipe
var direction : Vector2

var touch_start = Vector2.ZERO
var touch_end = Vector2.ZERO
var is_touching = false

var original_scale : Vector2
var expanded_scale : Vector2
var hint_tween :Tween
#constant
#var max_swipe_fault = 0.5
#var min_swipe_fault = 0.1

@onready var arrow_sprite = $Sprite2D
@onready var label = $Label
@onready var aread2 = $Area2D
@onready var collision_shape = $Area2D/CollisionShape2D
@onready var expand_timer = $ExpandTimer
@onready var hint_sprite2d = $HintSprite2D
@onready var hint_timer = $HintTimer

func _ready():
	aread2.connect("input_event", _on_Area2D_input_event)
	label.text = move.move
	setup_arrow()

func setup_arrow():
	# Calcular dirección normalizada
	direction = (move.head_position - move.tail_position).normalized()	

	# Posicionar el Sprite2D en el centro de la flecha
	var arrow_position = (move.tail_position + move.head_position) / 2
	arrow_sprite.global_position = arrow_position
	arrow_sprite.rotation = direction.angle()
	
	# Ajustar la escala del sprite
	var distance = move.tail_position.distance_to(move.head_position)
	if arrow_sprite.texture:
		var sprite_size = arrow_sprite.texture.get_size()
		var thickness = 0.3
		original_scale =Vector2(distance / sprite_size.x, thickness)
		expanded_scale = original_scale * 1.2
		arrow_sprite.scale = original_scale
	
	# Centrar el Label sobre la flecha
	label.global_position = arrow_sprite.global_position

	# Ajustar colisión
	var shape = RectangleShape2D.new()
	shape.size = Vector2(distance * 2, 150)  # Ajustar ancho
	collision_shape.shape = shape
	collision_shape.global_position = arrow_sprite.global_position
	collision_shape.rotation = arrow_sprite.rotation

# Función común para manejar el toque y clic
func handle_input_event(position: Vector2, pressed: bool):
	if pressed:
		# Al comenzar el clic o toque, registramos el inicio del swipe
		arrow_sprite.scale = expanded_scale
		expand_timer.start()
		touch_start = position
		is_touching = true
		_stop_animate_hint()
	elif not pressed and is_touching:
		# Al finalizar el clic o toque, registramos el fin del swipe
		arrow_sprite.scale = original_scale
		touch_end = position
		is_touching = false

		# Calcular el vector del swipe
		var swipe_vector = touch_end - touch_start
		
		# Verificar si el swipe está en la dirección correcta
		var deviation_direction = -1 if move.move.contains("'") else 1
		var dot_product = swipe_vector.normalized().dot(direction)  # Producto punto
		if dot_product > 0:  # Si es mayor que 0, el swipe es en la dirección correcta
			#var deviation_fault = lerp(min_swipe_fault, max_swipe_fault, 1 - dot_product)
			#deviation_fault = deviation_fault * deviation_direction
			emit_signal("arrow_completed", true, "Correct Swipe! ✅", deviation_direction)
			print("Correct Swipe! ✅")
			#print("deviation_fault: ", deviation_fault)
		else:
			print("Fail! ❌")
			emit_signal("arrow_completed", false, "Fail! ❌", deviation_direction)

func _on_Area2D_input_event(viewport, event, shape_idx):
	# Comprobar si el evento es un clic izquierdo o un toque
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			handle_input_event(event.position, event.pressed)

	# Para manejar toques en dispositivos táctiles
	if event is InputEventScreenTouch:
		handle_input_event(event.position, event.pressed)


func _on_expand_timer_timeout() -> void:
	arrow_sprite.scale = original_scale

func _animate_hint():
	hint_sprite2d.global_position = move.tail_position
	hint_sprite2d.visible = true
	hint_tween = hint_sprite2d.create_tween()
	hint_tween.set_loops()
	hint_tween.tween_property(
			hint_sprite2d,         # El objeto cuya propiedad vamos a animar
			"global_position",     # El nombre de la propiedad a animar (¡como String!)
			move.head_position,    # El valor FINAL al que queremos llegar
			1               		# La duración de la animación en segundos
		)
	hint_tween.tween_property(
			hint_sprite2d,         # El objeto cuya propiedad vamos a animar
			"global_position",     # El nombre de la propiedad a animar (¡como String!)
			move.tail_position,    # El valor FINAL al que queremos llegar
			0               		# La duración de la animación en segundos
		)
	
func _stop_animate_hint():
	hint_sprite2d.visible = false
	if hint_tween:
		hint_tween.kill()
		hint_tween = null
	hint_timer.start()

func _on_hint_timer_timeout() -> void:
	_animate_hint()
