# PhantomSolve.gd
extends Character
class_name NeonBlaze

func _init():
	name = "Neon Blaze"
	is_main_player = true
	images={
		"portrait" : load("res://assets/images/characters/neon_blaze.png"),
		"profile" : load("res://assets/images/characters/neon_blaze_profile.png"),
	}

func get_solve_time(cube_name: String) -> float:
	var base_time = get_random_time(cube_name)
	var solve_index = solve_history.size() # 0 para el primer solve

	if solve_index < 2:
		base_time *= 0.75
	
	solve_history.append(base_time)
	return base_time

func get_all_solve_times() -> Array:
	return solve_history
