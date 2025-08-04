extends Resource
class_name Move
#alg move

@export var move: String  # Nombre del movimiento, por ejemplo "R", "U", "L"
@export var arrow:String
@export var inverse_arrow:String
@export var tail_position: Vector2  # Posición inicial del movimiento (cola)
@export var head_position: Vector2  # Posición final del movimiento (cabeza)

#func _init(
#_move:String = "", 
#_arrow:String = "", 
#_inverse_arrow:String = "", 
#_tail_position:Vector2 = Vector2.ZERO, 
#_head_position:Vector2 = Vector2.ZERO):
#	move= _move  # Nombre del movimiento, por ejemplo "R", "U", "L"
#	arrow= _arrow
#	inverse_arrow = _inverse_arrow
#	tail_position= _tail_position  # Posición inicial del movimiento (cola)
#	head_position= _head_position  # Posición final del movimiento (cabeza)
	
