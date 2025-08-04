# PhantomSolve.gd
extends Character
class_name NixyLumen

func _init():
	name = "Nixy Lumen"
	images={
		"portrait" : load("res://assets/images/characters/nixy_lumen.jpg"),
		"profile" : load("res://assets/images/characters/nixy_lumen_profile.png"),
	}
	
const MEJORA_MAXIMA := 0.25
const TOTAL_JUGADORES := 6

func get_solve_time(cube_name: String) -> float:
	var base_time = get_random_time(cube_name)

	# Calcular mejora proporcional según su posición actual
	var mejora = float(rank - 1) / float(TOTAL_JUGADORES - 1) * MEJORA_MAXIMA

	# Aplicar mejora (reduce el tiempo)
	base_time *= (1.0 - mejora)

	solve_history.append(base_time)
	return base_time


func get_all_solve_times() -> Array:
	return solve_history
