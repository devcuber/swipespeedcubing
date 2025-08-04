extends Resource
class_name Cube

# Información general del cubo
var definition: CubeDefinition

# player progreso
var stats: Dictionary = {}
var unlocked: bool = false

#temporary vars
var scramble :Array[Move]= []
var cube_alignmet : CubeAlignment
var personal_best : float = 999.99

var delay_timer: Timer
var current_index_move : int= 0
var last_solve_time : float = 0

var combo_count :int = 0
var combo_time := 1
var last_swipe_time: float = 0.0

func _init(_p_definition):
	definition = _p_definition as CubeDefinition	
	_init_stats()

func to_dict() -> Dictionary:
	return {
		"unlocked": unlocked,
		"personal_best" : personal_best
	}

func from_dict(data: Dictionary) -> void:
	unlocked = data.get("unlocked", false)
	personal_best = data.get("personal_best", 999.99)

func _init_stats():
	var definitions = StatLibrarySingleton.get_definitions() 
	for key in definitions:
		var stat_def:StatDefinition = definitions[key]
		var stat:Stat = Stat.new(stat_def)
		stats[key] = stat
	
	for key in definition.stat_base_value_adjustments:
		var new_base_value:float = definition.stat_base_value_adjustments[key]
		var stat:Stat =stats[key]
		stat.update_base_value(new_base_value)

# GAME FUNCTIONS

func apply_cards(cards :Array[Card]):
	for stat_key in stats:
		for card:Card in cards:
			if stat_key == card.definition.stat.id:
				var stat:Stat = stats.get(stat_key)
				stat.apply_card(card)

func get_stat_value(stat_key:String):
	var stat :Stat = stats.get(stat_key, null)
	if not stat:
		return 0
	return stat.value
	
func reset_cube():
	current_index_move = 0
	scramble = []
	var ccuting = get_stat_value("corner_cutting")
	var magnet = get_stat_value("magnet_align")
	cube_alignmet = CubeAlignment.new(ccuting,magnet)
	cube_alignmet.misaligned_swipe.connect(_on_misaligned_swipe)
	combo_count = 0
	
func _on_misaligned_swipe():
	combo_count = -1
	
func generate_scramble():
	reset_cube()
	# 1. Generar movimientos opuestos
	var opposite_moves = []
	for original_move in definition.moves:
		var opposite_move = Move.new()
		opposite_move.move =	original_move.move + "'"  # Agregar apostrofe
		opposite_move.inverse_arrow =	original_move.arrow# Invertir flecha			
		opposite_move.arrow =	original_move.inverse_arrow
		opposite_move.tail_position =	original_move.head_position  # Invertir posiciones
		opposite_move.head_position =	original_move.tail_position
		opposite_moves.append(opposite_move)
	
	# 2. Combinar movimientos disponibles
	var available_moves = definition.moves + opposite_moves
	# 3. Determinar tamaño del scramble basado en eficiencia
	var scramble_size = stats.efficiency.value
	while scramble.size() < scramble_size:
		var random_move = available_moves[randi() % available_moves.size()]
		scramble.append(random_move)
	return

signal solve_progess_updated(progress:float)
func solve_progress_step():
	if not scramble:
		emit_signal("solve_progess_updated", 0)
		return
	var progress:float = (current_index_move * 100) / scramble.size()
	emit_signal("solve_progess_updated", progress)

signal lookahead_updated(moves: Array[Move])  # Definición de la señal (usa "updated" para mayor claridad)
func lookahead(index:int) -> Array[Move]:
	# Validación de datos básica
	if scramble.is_empty() or index < 0 or index >= scramble.size():
		emit_signal("lookahead_updated", [])
		return []
	
	# Calcula el índice final (sin pasarse del array)
	var lookahead_capacity = stats.lookahead.value
	var end_index = min(index + lookahead_capacity, scramble.size())
	var lookahead_moves := scramble.slice(index, end_index)
	
	emit_signal("lookahead_updated", lookahead_moves)	
	return lookahead_moves
	
func is_solved() -> bool: 
	var is_solved = current_index_move >= scramble.size()
	return is_solved

signal finished()
signal fail_swipe()
signal success_swipe(combo_count:int)
func swipe(is_correct_swipe: bool, _delay_timer: Timer):
	var elapsed_swipe_time = get_elapsed_swipe_time()
	#var combo_time = stats.reaction.value+0.5
	var is_valid_combo_time = elapsed_swipe_time <= combo_time
	if is_valid_combo_time:
		pass
	combo_count = combo_count + 1 if is_correct_swipe and is_valid_combo_time else 0

	#alignment
	var is_aligned = cube_alignmet.current_alignment_status == cube_alignmet.AlignmentStatus.ALIGNED
	cube_alignmet.swipe(elapsed_swipe_time)	
	var fault_delay = 0 if is_aligned else 0.8

	if is_correct_swipe:
		current_index_move +=1
		solve_progress_step()
		lookahead(current_index_move)	
		emit_signal("success_swipe", combo_count)
		if is_solved():
			emit_signal("finished")
			return
	else:
		emit_signal("fail_swipe")

	#NEXT ARROW
	if delay_timer != null:
		delay_timer.timeout.disconnect(_next_move)	
	delay_timer = _delay_timer
	delay_timer.timeout.connect(_next_move)
	var delay_time = stats.reaction.value + fault_delay
	delay_timer.start(delay_time)

signal spawn_next_move(move:Move)
func _next_move() -> Move:
	if  current_index_move >= scramble.size():
		return null
	var move:Move = scramble[current_index_move]
	emit_signal("spawn_next_move", move)
	return move

func get_elapsed_swipe_time() -> float:
	var current_time = Time.get_ticks_msec() / 1000.0
	var elapsed_swipe_time = current_time - last_swipe_time
	last_swipe_time = current_time
	return elapsed_swipe_time

signal new_personal_best(pb:float, diff:float)
func set_solve_time( solve_time:float ):
	last_solve_time = solve_time
	if solve_time < personal_best:
		var diff = personal_best-solve_time
		personal_best = solve_time
		emit_signal("new_personal_best", solve_time, diff)
	
	
