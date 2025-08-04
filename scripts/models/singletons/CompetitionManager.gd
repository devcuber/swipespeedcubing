extends Node
class_name CompetitionManager

var competitions: Dictionary = {}
const SAVE_PATH := "user://competitions_save.json"
var selected_competition: Competition = null
var competition_characters :Array[Character] = [
	PhantomSolve.new(),
	NixyLumen.new(),
	NeonBlaze.new(),
	PhoenixTwist.new(),
	MechaScramble.new(),
	AquariShift.new(),
]

func _init():
	print("CompetitionManager: Inicializando...")
	load_from_configs("res://resources/competition_configs/")
	load_progress()
	print("CompetitionManager: Inicialización completada.")

# --- MÉTODOS PÚBLICOS ---
func load_from_configs(config_folder_path: String) -> void:
	# List of competition config files (add your filenames here)
	const COMPETITION_FILES = [
		'cube3x3_competiton',
		'pyraminx_competiton',
		'cube2x2_competiton',
		'cube4x4_competiton',
	]
	
	print("🏆 Loading competition configurations...")
	var loaded_count = 0

	# Normalize path (ensure it ends with /)
	var base_path = config_folder_path if config_folder_path.ends_with("/") else config_folder_path + "/"

	for config_file in COMPETITION_FILES:
		var full_path = base_path.path_join(config_file+ ".tres")
		
		if not ResourceLoader.exists(full_path):
			push_error("⚠️ Competition config not found: ", full_path)
			continue

		# Safe loading with type validation
		var config_res = ResourceLoader.load(full_path, "", ResourceLoader.CACHE_MODE_REUSE)
		
		if config_res == null:
			push_error("❌ Failed to load competition: ", full_path)
			continue
			
		if not (config_res is CompetitionDefinition):
			push_error("🚨 Invalid type in ", config_file, 
					". Expected CompetitionDefinition, got: ", config_res.get_class())
			continue

		# Create competition instance
		var competition = Competition.new(config_res)
		competitions[competition.definition.id] = competition
		loaded_count += 1
		print("✅ Loaded competition: ", competition.definition.name, 
			" (ID: ", competition.definition.id, ")")

	print("\n📊 Summary:")
	print("• Successfully loaded competitions: ", loaded_count)
	print("• Failed attempts: ", COMPETITION_FILES.size() - loaded_count)
	if loaded_count == 0:
		push_error("❌ No competitions were loaded. Check paths and files in: ", base_path)

func get_competitions_keys() -> Array:
	return competitions.keys()

func get_competition(id: String) -> Competition:
	return competitions.get(id, null)

func start_competiton( competition):
	selected_competition = competition
	for character:Character in competition_characters:
		character.reset()
	
const CONFIG_PATH := "res://resources/competition_configs/"
const PROGRESS_PATH := "user://competition_progress.save"  # Cambiado a .save o .json

# ... (tus métodos existentes)

func load_progress() -> void:
	if not FileAccess.file_exists(PROGRESS_PATH):
		return
	
	var file = FileAccess.open(PROGRESS_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	file.close()
	
	if data is Dictionary:
		for competition_id in data:
			var competition = get_competition(competition_id)
			if competition:
				competition.from_dict(data[competition_id])

func save_progress() -> bool:
	var progress_data := {}
	for competition_id in competitions:
		progress_data[competition_id] = competitions[competition_id].to_dict()
	
	var file = FileAccess.open(PROGRESS_PATH, FileAccess.WRITE)
	if not file:
		push_error("Error al guardar progreso")
		return false
	
	file.store_string(JSON.stringify(progress_data, "\t"))
	file.close()
	return true

func reset_player_progress() -> bool:
	if FileAccess.file_exists(PROGRESS_PATH):
		DirAccess.remove_absolute(PROGRESS_PATH)  # Elimina el archivo
		# Opcional: Resetear valores en memoria
		for competition in competitions.values():
			competition.best_rank = 0
			competition.best_avg = 0.0
		return true
	return false  # No existía el archivo
