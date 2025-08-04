class_name CubeAlignment

enum AlignmentStatus {
	ALIGNED,
	MISALIGNED,
	POP
}


const instant_speed: float = 0.3  # Velocidad rápida de desalineación (muy rápida, casi instantánea)
const SWIPE_TIME_THRESHOLD: float = 1 # Time in seconds to reach minimum penalty
const MIN_FAULT: float = 0
const MAX_FAULT: float = 0.5

# runtime vars
var return_speed: float = 0.005  # Velocidad con la que el puntero regresa al centro (por defecto)
var corner_cutting :float = 0
var magnet_align :float = 0
var current_value: float = 0.0  # valor actual de la magnitud de desalineado
var target_value: float = 0.0   # valor a donde se esta moviendo el valor (ara hacerlo gradual) 
var current_speed: float = 0.0  # Velocidad actual de interpolación, dinámica

var current_alignment_status: AlignmentStatus 

func _init(p_corner_cutting, p_magnet_force ):
	set_return_speed(p_magnet_force)
	corner_cutting = p_corner_cutting 
	current_value = 0
	current_speed = instant_speed
	current_alignment_status = AlignmentStatus.ALIGNED

func set_return_speed(p_magnet_force:int):
	var min_return_speed: float = 0.005  # Velocidad con la que el puntero regresa al centro (por defecto)
	var max_return_speed: float = 0.030  # Velocidad con la que el puntero regresa al centro (por defecto)	
	var min_magnet_force: int = 30
	var max_magnet_force: int = 55
	var magnet_force = clamp(p_magnet_force,min_magnet_force,max_magnet_force)
	var normalized_magnet_force: float = float(magnet_force - min_magnet_force) / float(max_magnet_force - min_magnet_force)
	return_speed = lerp(min_return_speed, max_return_speed, normalized_magnet_force)

func process():
	update_misaligned_value()
	update_alignment_status()

func update_misaligned_value() -> void:
	current_value = lerp(current_value, target_value, current_speed)
	if abs(current_value - target_value) < 0.05:
		current_speed = return_speed
		target_value = 0

signal misaligned_swipe()
func swipe(elapsed_swipe_time:float) -> void:
	var deviation = calculate_speed_deviation_fault(elapsed_swipe_time)
	if current_alignment_status != AlignmentStatus.ALIGNED:
		deviation *= 1.2
		emit_signal("misaligned_swipe")
			
	target_value = max(current_value, target_value) + deviation
	current_speed = instant_speed

signal alignment_status_changed(status:AlignmentStatus)
func update_alignment_status():
	var status
	if current_value <= corner_cutting:
		status = AlignmentStatus.ALIGNED
	elif current_value < 0.8:
		status = AlignmentStatus.MISALIGNED
	else:
		status = AlignmentStatus.POP
	
	if current_alignment_status != status:
		current_alignment_status = status
		emit_signal("alignment_status_changed", status)
	
func calculate_speed_deviation_fault(time_diff:float) -> float:
	"""
	Calculates the deviation fault with a penalty based on swipe speed.
	Faster swipes (shorter time between swipes) result in a higher fault multiplier.
	"""
	 # Get current time in seconds
	time_diff -=0.3	
	time_diff = clamp(time_diff, 0, SWIPE_TIME_THRESHOLD) 
	var t = time_diff / SWIPE_TIME_THRESHOLD
	var deviation_fault = lerp(MAX_FAULT, MIN_FAULT, t)	
	return deviation_fault
