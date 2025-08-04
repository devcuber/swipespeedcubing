extends Node
class_name LeagueManager

# Configuración
const LEAGUE_CONFIGS_PATH := "res://resources/league_configs/"
const SAVE_PATH := "user://league_progress.save"
const RIVAL_RANK_RANGE := 30

enum BattleStatus {
	READY,
	SOLVING,
	FINISHED
}
signal league_changed(league:LeagueDefinition)
var _current_cuberank: int = 50  # Variable privada de respaldo
var current_cuberank: int:
	get:
		return _current_cuberank
	set(value):
		value = max(value, 0)
		if _current_cuberank != value:
			_current_cuberank = value
			var league:LeagueDefinition = get_league(_current_cuberank)
			if league.id != current_league.id:
				current_league = league
				emit_signal("league_changed", current_league)
			save_progress()  # Esto se ejecutará cada vez que se modifique el valor
			print("CubeRank actualizado a: ", value)  # Opcional para debug

var _wins_count: int = 0
var wins_count:
	get:
		return _wins_count
	set(value):
		if _wins_count != value:
			_wins_count = value
			save_progress()  # Esto se ejecutará cada vez que se modifique el valor

var special_booster_cooldown_date: Dictionary  # Fecha del último guardado (ej: "2023-12-25")

var match_count := 0
var survey_already_claimed := false

# Ligas (solo lectura)
var leagues: Dictionary = {}

# Runtime vars
var characters = []
var player_character:Character
var player_solves =[]
var rival_character:Character
var rival_solves =[]
var rival_cuberank:int=100
var current_league: LeagueDefinition
var current_cube_name : String
var ready_booster: BoosterDefinition
var battle_status: BattleStatus = BattleStatus.FINISHED
var rank_earned = 0

func _init():
	print("LeagueManager: Inicializando...")
	load_characters()
	load_leagues()
	_sort_leagues_by_min_cr()
	load_progress()
	current_league = get_league( _current_cuberank )
	print("LeagueManager: Inicialización completada.")

# --- Carga de ligas (solo lectura) ---

# Añade este método a tu LeagueManager
func _sort_leagues_by_min_cr() -> void:
	# Convertimos el Dictionary a Array para ordenar
	var leagues_array: Array[LeagueDefinition] = []
	for league in leagues.values():
		leagues_array.append(league)
	
	# Ordenamos por min_cr ascendente
	leagues_array.sort_custom(func(a, b): return a.min_cuberank < b.min_cuberank)
	
	# Reconstruimos el Dictionary ordenado
	leagues.clear()
	for league in leagues_array:
		leagues[league.id] = league


func add_win() -> void:
	wins_count = clamp(0, wins_count+1 ,5)

# --- Métodos de ayuda ---
func get_league( rank:int ) -> LeagueDefinition:
	var best_league: LeagueDefinition = null
	for league in leagues.values():
		if rank >= league.min_cuberank:
			best_league = league
		else:
			break
	return best_league
	
func get_next_league() -> LeagueDefinition:
	var current_league_index = -1
	var leagues_array: Array[LeagueDefinition] = []
	var current_league = get_league(current_cuberank)

	# Convertir el diccionario a un array ordenado
	for league in leagues.values():
		leagues_array.append(league)

	# Encontrar el índice de la liga actual
	for i in leagues_array.size():
		if leagues_array[i].id == current_league.id:
			current_league_index = i
			break

	# Si se encuentra la liga actual y no es la última, retornar la siguiente
	if current_league_index != -1 and current_league_index < leagues_array.size() - 1:
		return leagues_array[current_league_index + 1]
	else:
		# Si no se encuentra o es la última, retornar null
		return null
		
func load_characters():
	characters = [
		#NeonBlaze.new(),
		PhoenixTwist.new(),
		NixyLumen.new(),
		PhantomSolve.new(),
		MechaScramble.new(),
		AquariShift.new(),
	]
	player_character = NeonBlaze.new()

func start_battle() ->void:
	current_league = get_league(current_cuberank)
	player_solves = []
	player_character.reset()
	matchmake()
	battle_status = BattleStatus.READY

func finish_battle() -> void:
	match_count += 1
	var is_player_victory = is_player_winner()
	var result = 1 if is_player_victory else 0
	var factor = current_league.max_rank_delta
	rank_earned = calculate_cuberank_delta(current_cuberank, rival_cuberank, result , factor)
	if is_player_victory:
		ready_booster = current_league.booster_definition
	
func handle_battle_state ():
	if battle_status == BattleStatus.FINISHED:
		return
	if battle_status == BattleStatus.SOLVING:
		LeagueManagerSingleton.set_solves()
		if is_match_over():
			finish_battle()
			battle_status = BattleStatus.FINISHED
		return
	if battle_status == BattleStatus.READY:
		battle_status = BattleStatus.SOLVING
		return

func matchmake() -> void:
	rival_character = characters.pick_random()
	rival_character.reset()
	rival_solves = []
	
	var min_rank = max(0, current_cuberank - RIVAL_RANK_RANGE)
	var max_rank = current_cuberank + RIVAL_RANK_RANGE
	rival_cuberank = randi_range(min_rank, max_rank)
	
	if current_league and current_league.required_cubes.size() > 0:
		current_cube_name = current_league.required_cubes.pick_random()
		
	print("Rival seleccionado: ", rival_character.name, 
		  " (CubeRank: ", rival_cuberank, 
		  ", Cubo: ", current_cube_name, ")")
	
func set_solves ():
	if rival_character.solve_history.size() == 0:
		#descartar primeros 2 solves, para conservar las mecanicas de los personajes
		rival_character.get_solve_time(current_cube_name)
		rival_character.get_solve_time(current_cube_name)
		rival_character.rank = 3

	var player_solve_time = CubeManagerSingleton.current_cube.last_solve_time
	var rival_solve_time = rival_character.get_solve_time(current_cube_name)
	rival_solve_time = get_ranked_solve_time(rival_cuberank, rival_solve_time)
	var is_player_winner = player_solve_time < rival_solve_time

	player_solves.append({
		"time":player_solve_time,
		"is_winner": is_player_winner
	})

	rival_solves.append({
		"time":rival_solve_time,
		"is_winner": not is_player_winner
	})

func get_ranked_solve_time(cuberank:int, base_time:float) -> float:
	var normalization_factor = 0.8 #Valores de 0 a 1 : suaviza el rango base que tienen los personajes
	var new_solve = pow(base_time,  normalization_factor) * ( 1500 / (cuberank+1) ) 
	return new_solve
	
func is_match_over() -> bool: 
	var win_count = 0
	var lose_count = 0
	for solve in player_solves:
		if solve.is_winner:
			win_count+=1
		else:
			lose_count+=1
	return win_count >= 2 or lose_count >= 2
	
func is_player_winner():
	var win_count = 0
	for solve in player_solves:
		if solve.is_winner:
			win_count+=1
	return win_count>=2
	
func calculate_cuberank_delta(player_rank: int, rival_rank: int, result: float, k_factor:int) -> int:
	"""
	player_rank: CubeRank actual del jugador
	rival_rank: CubeRank del oponente
	result: 1.0 (victoria), 0.5 (empate), 0.0 (derrota)
	k_factor: Máximo de puntos posibles a ganar/perder (ajustable)
	"""
	var expected_score = 1.0 / (1.0 + pow(10, (rival_rank - player_rank) / 400.0))
	var delta = round(k_factor * (result - expected_score))
	return int(delta)
	
func start_cooldown(cooldown_seconds :float):
	var current_timestamp = Time.get_unix_time_from_system()
	var cooldown_end_timestamp = current_timestamp + cooldown_seconds
	special_booster_cooldown_date = Time.get_datetime_dict_from_unix_time(cooldown_end_timestamp)
	return cooldown_end_timestamp

func get_cooldown_datetime() -> float:
	return Time.get_unix_time_from_datetime_dict(special_booster_cooldown_date)

#region --- Persistence Functions ---

func load_leagues() -> void:
	# Lista EXPLÍCITA de identificadores (no rutas completas)
	const LEAGUE_IDS = [
		"01_neon_white",
		"02_neon_green", 
		"03_neon_orange",
		"04_neon_red",
		"05_neon_blue",
		"06_neon_yellow",
	]
	
	print("----- CARGA OPTIMIZADA PARA ANDROID -----")
	var total_loaded = 0
	
	for league_id in LEAGUE_IDS:
		# Construye la ruta DINÁMICAMENTE (Godot manejará .remap internamente)
		var path = LEAGUE_CONFIGS_PATH.path_join(league_id + ".tres")
		
		# Usa ResourceLoader para compatibilidad multiplataforma
		if ResourceLoader.exists(path):
			var league = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_REUSE)
			
			if league is LeagueDefinition:
				leagues[league.id] = league
				total_loaded += 1
				print("✅ League cargada - ID: ", league.id)
			else:
				print("❌ Tipo incorrecto en: ", league_id, " | Tipo real: ", league.get_class())
		else:
			print("⚠️ Archivo no encontrado: ", league_id)
	
	print("\nRESUMEN: ", total_loaded, "/", LEAGUE_IDS.size(), " leagues cargadas")
	
func load_leagues_backup() -> void:
	var dir = DirAccess.open(LEAGUE_CONFIGS_PATH)
	if not dir:
		push_error("Error al abrir directorio: " + LEAGUE_CONFIGS_PATH)
		return
	print("----- INICIO CARGA DE LEAGUES -----")
	print("Buscando archivos en: ", LEAGUE_CONFIGS_PATH)
	var total_leagues = 0
	var files = dir.get_files()
	print("Archivos encontrados: ", files.size())
	for file in files:
		print("\nAnalizando archivo: '", file, "'")  # Comillas para ver formato exacto
		print("Extensión del archivo: '", file.get_extension(), "'")
		print("¿Termina en .tres?: ", file.ends_with(".tres"))
		if file.ends_with(".tres"):
			var league= load(LEAGUE_CONFIGS_PATH + file) 
			if league is LeagueDefinition:
				leagues[league.id] = league
				total_leagues += 1
				print("✅ League CARGADA - ID: ", league.id, " | Nombre: ", league.name)
			else:
				print("❌ Archivo NO es LeagueDefinition: ", file)
	print("\n----- RESUMEN -----")
	print("Total de leagues cargadas: ", total_leagues)
	print("IDs registrados: ", leagues.keys())
	print("------------------------------")
	
func load_progress() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	file.close()
	
	if data is Dictionary:
		_current_cuberank = data.get("current_cuberank", 100)
		_wins_count = data.get("wins_count", 0)
		special_booster_cooldown_date = data.get("special_booster_cooldown_date", Time.get_datetime_dict_from_system())
		survey_already_claimed = data.get("survey_already_claimed", false)
		match_count = data.get("match_count", 0)

func save_progress() -> bool:
	var data = {
		"current_cuberank": _current_cuberank,
		"wins_count": _wins_count,
		"special_booster_cooldown_date": special_booster_cooldown_date,
		"survey_already_claimed" : survey_already_claimed,
		"match_count" : match_count,
	}
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if not file:
		push_error("Error al guardar progreso")
		return false
	
	file.store_string(JSON.stringify(data))
	file.close()
	return true

func reset_player_progress() -> bool:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(SAVE_PATH)
		# TODO Reset en memoria (opcional) 
		return true
	return false
#endregion
