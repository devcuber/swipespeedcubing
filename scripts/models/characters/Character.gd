# Character.gd
extends Resource
class_name Character

var name: String
var color: String
var gender: String
var age: int
var personality: String
var favorite_cube: String
var phrase: String
var average: float
var cube_time_ranges = {
	"CUBE2X2": Vector2(3, 12),
	"CUBE3X3": Vector2(4, 15),
	"CUBE4X4": Vector2(10, 20.0),
	"PYRAMINX": Vector2(3, 12),
}
var images = {}
var powerup = PowerUp.new()

@export var is_main_player: bool = false
@export var rank:int = 1
# Guardar tiempos si necesitas usarlos después
var solve_history: Array = []

# --- MÉTODO PRINCIPAL: calcula el tiempo del personaje ---
func get_solve_time(cube_name: String) -> float:
	push_error("Este método debe ser sobreescrito por una subclase")
	return 0.0
	
func find_min(array: Array) -> float:
	if array.is_empty():
		return -1.0
	var min_value = array[0]
	for value in array:
		if value < min_value:
			min_value = value
	return min_value

func find_max(array: Array) -> float:
	if array.is_empty():
		return -1.0
	var max_value = array[0]
	for value in array:
		if value > max_value:
			max_value = value
	return max_value

func get_solves() -> String:
	var best = find_min(solve_history)
	var worst = find_max(solve_history)
	var solves = []

	for solve in solve_history:
		var time_str = str("%.2f" % solve)
		if solve == best:
			time_str = "(" + time_str + ")"
		elif solve == worst:
			time_str = "(" + time_str + ")"
		solves.append(time_str)

	return " · ".join(solves)

# --- Devuelve un tiempo random dentro del rango del cubo seleccionado ---
func get_random_time(cube_name: String) -> float:
	var range: Vector2 = cube_time_ranges[cube_name]
	return randf_range(range.x, range.y)

func add_time(time:float):
	solve_history.append(time)

func calculate_ao5(results):
	var sorted_results = results.duplicate()
	sorted_results.sort()
	var valid_results = sorted_results.slice(1, sorted_results.size() - 1)
	var sum = 0
	for result in valid_results:
		sum += result
	return sum / valid_results.size()

func calculate_ao4(results):
	var sorted_results = results.duplicate()
	sorted_results.sort()
	var valid_results = sorted_results.slice(1, sorted_results.size())
	var sum = 0
	for result in valid_results:
		sum += result
	return sum / valid_results.size()

func calculate_average(results):
	var sum = 0
	for result in results:
		sum += result
	return sum / results.size()
	
func get_average():
	if solve_history.size() == 4:
		return calculate_ao4(solve_history)
	if solve_history.size() == 5:
		return calculate_ao5(solve_history)
	return calculate_average(solve_history)

# --- Resetear tiempos al iniciar un nuevo torneo ---
func reset():
	solve_history.clear()
	powerup.reset()
	
func get_image(image_type:String)->Texture2D:
	return images[image_type]
	
