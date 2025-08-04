# PhantomSolve.gd
extends Character
class_name AquariShift

var original_cube_time_ranges = {}
func _init():
	name = "Aquari Shift"
	original_cube_time_ranges = cube_time_ranges.duplicate(true) # Copia profunda
	
	images={
		"portrait" : load("res://assets/images/characters/aquari_shift.jpg"),
		"profile" : load("res://assets/images/characters/aquari_shift_profile.png"),
	}

func get_solve_time(cube_name: String) -> float:
	var range: Vector2 = cube_time_ranges[cube_name]

	# Primer solve: entre el peor tiempo (range.y) y la media de los tiempos (media entre range.x y range.y)
	if solve_history.is_empty():
		var mean = (range.x + range.y) / 2
		# Primer solve entre range.y (peor) y mean (media)
		#var first_time = randf_range(range.y, (mean*0.7))
		var first_time = get_random_time(cube_name)
		solve_history.append(first_time)
		return first_time

	# A partir del segundo solve: usar el primero como referencia
	var previous_time = solve_history[-1]
	# El nuevo máximo es el tiempo anterior (no puede empeorar)
	range.y = previous_time
	# Fórmula que calcula la mejora en porcentaje
	var rank_based_improvement_percentage = (rank - 1) * (30 - 5) / 5 + 5  # Mejora entre 5% y 30% dependiendo del rank
	# Calculamos la mejora basada en porcentaje
	var rank_based_improvement = (rank_based_improvement_percentage / 100) * range.y

	range.x = max(previous_time - rank_based_improvement, range.x)
	range.x = min(range.x, range.y - 0.01)

	# Guardamos el nuevo rango actualizado
	cube_time_ranges[cube_name] = range

	# Ahora generamos el tiempo solo dentro de un rango que garantiza mejora
	var new_solve = randf_range(range.x, range.y)
	solve_history.append(new_solve)
	return new_solve


func get_all_solve_times() -> Array:
	return solve_history

func reset():
	# Primero restaura los rangos originales
	cube_time_ranges = original_cube_time_ranges.duplicate(true)
	
	# Luego llama al reset original de la clase base (borra solve_history y cualquier otro futuro comportamiento)
	super.reset()
