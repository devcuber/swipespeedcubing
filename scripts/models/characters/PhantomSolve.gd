# PhantomSolve.gd
extends Character
class_name PhantomSolve

func _init():
	name = "Phantom Solve"
	images={
		"portrait" : load("res://assets/images/characters/phantom_solve.jpg"),
		"profile" : load("res://assets/images/characters/phantom_solve_profile.png"),
	}
	
func get_solve_time(cube_name: String) -> float:
	var round = solve_history.size()+1
	var new_solve = 0
	if round == 1:
		new_solve = 999.99
	else:
		new_solve = get_random_time(cube_name)
	solve_history.append(new_solve)
	
	if round == 5:
		solve_history.pop_front()
		new_solve = get_random_time(cube_name) * 0.8
		solve_history.push_front(new_solve)
	return  new_solve
