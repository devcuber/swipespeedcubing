# PhantomSolve.gd
extends Character
class_name MechaScramble

func _init():
	name = "Mecha Scramble"
	images={
		"portrait" : load("res://assets/images/characters/mecha_scramble.jpg"),
		"profile" : load("res://assets/images/characters/mecha_scramble_profile.png"),
	}

func get_solve_time(cube_name: String) -> float:
	var range: Vector2 = cube_time_ranges[cube_name]

	var new_solve: float

	if solve_history.is_empty():
		# Primer solve: completamente libre dentro del rango del cubo
		new_solve = randf_range(range.x, range.y)
	elif solve_history.size() == 1:
		# Segundo solve: sesgado hacia la media del rango, pero aleatorio
		var biased_factor = randf_range(0.2, 0.5)
		new_solve = lerp(range.x, range.y, biased_factor)
	else:
		# Para solve 3, 4, 5...: Calibramos con el promedio de los dos primeros
		var average_first_two = (solve_history[0] + solve_history[1]) / 2
		# Rango estrecho alrededor del promedio de los primeros dos tiempos
		var min_time = average_first_two - 0.3
		var max_time = average_first_two + 0.3
		new_solve = randf_range(min_time, max_time)

	solve_history.append(new_solve)
	return new_solve

#func get_all_solve_times() -> Array:
#	return solve_history
