# Phoenix Twist.gd
extends Character
class_name PhoenixTwist

func _init():
	name = "Phoenix Twist"
	images={
		"portrait" : load("res://assets/images/characters/phoenix_twist.jpg"),
		"profile" : load("res://assets/images/characters/phoenix_twist_profile.png"),
	}
	
func get_solve_time(cube_name: String) -> float:
	var base_time = get_random_time(cube_name)
	var solve_index = solve_history.size() # 0 para el primer solve

	if solve_index < 2:
		# Primer y segundo solve: empeora (+15%)
		base_time *= 1.2
	elif solve_index == 2:
		# Tercer solve: sin cambios
		pass
	elif solve_index < 5:
		# Cuarto y quinto solve: mejora (-20%)
		base_time *= 0.75
	
	solve_history.append(base_time)
	return base_time


func get_all_solve_times() -> Array:
	return solve_history
