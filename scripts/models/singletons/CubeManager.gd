extends Node
class_name CubeManager

var cubes: Dictionary = {}
var is_initialized := false

#temporary vars
var current_cube : Cube
var new_cube_names:Array[String]

func initialize():
	if is_initialized:
		return
	print("CubeManager: Inicializando...")
	load_from_configs("res://resources/cube_configs/")
	load_progress()
	#TODO
	cubes.CUBE3X3.unlocked = true
	is_initialized = true
	print("CubeManager: Inicialización completada.")

# --- MÉTODOS PÚBLICOS ---

func load_from_configs(config_folder_path: String) -> void:
	# Normaliza la ruta (asegura / al final)
	var normalized_path = config_folder_path if config_folder_path.ends_with("/") else config_folder_path + "/"
	
	print("🔧 Cargando configuraciones de cubos desde: ", normalized_path)
	var loaded_count = 0

	# Lista explícita de archivos esperados (mejor que explorar directorio)
	const CUBE_CONFIGS = [
		"cube3x3",
		"pyraminx",
		"cube2x2",
		"cube4x4",
	]

	for config_file in CUBE_CONFIGS:
		var full_path = normalized_path.path_join(config_file+ ".tres")
		
		if not ResourceLoader.exists(full_path):
			push_error("⚠️ Archivo de configuración no encontrado: ", full_path)
			continue

		# Carga segura con validación de tipo
		var config_res = ResourceLoader.load(full_path, "", ResourceLoader.CACHE_MODE_REUSE)
		
		if config_res == null:
			push_error("❌ Error al cargar recurso: ", full_path)
			continue
			
		if not (config_res is CubeDefinition):
			push_error("🚨 Tipo incorrecto en ", config_file, ". Esperado CubeDefinition, obtenido: ", config_res.get_class())
			continue

		# Creación del cubo
		var cube = Cube.new(config_res)
		cubes[cube.definition.name] = cube
		loaded_count += 1
		print("✅ Configuración cargada: ", config_file, " | Nombre: ", cube.definition.name)

	print("\n📦 Resumen: ", loaded_count, "/", CUBE_CONFIGS.size(), " configuraciones cargadas")

func get_cubes_keys(cube_category: CubeDefinition.CubeCategory = -1, only_unlocked_cubes := false) -> Array[String]:
	var keys : Array[String] = []
	for name in cubes:
		var cube:Cube = cubes[name]
		if only_unlocked_cubes:
			if not cube.unlocked:
				continue
		# Si no se filtró por categoría, o coincide con la categoría dada
		if cube_category == -1 or cube.definition.cube_category == cube_category:
			keys.append(name)
	return keys

func select_cube(cube_name:String, cards: Array[Card]):
	current_cube = get_cube(cube_name)
	current_cube.apply_cards(cards)

func get_cube(name: String ) -> Cube:
	return cubes.get(name, null)
	
func has_cube(cube_name:String) -> bool:
	var cube:Cube = get_cube(cube_name)
	if not cube:
		return false
	return cube.unlocked

func unlock_cube(name: String) -> void:
	if cubes.has(name):
		cubes[name].unlocked = true

# --- PERSISTENCIA ---
const PROGRESS_PATH := "user://cube_progress.save"  # Separado de competitions

# --- PERSISTENCIA MEJORADA ---
func load_progress() -> void:
	if not FileAccess.file_exists(PROGRESS_PATH):
		return
	
	var file = FileAccess.open(PROGRESS_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	file.close()
	
	if data is Dictionary:
		for cube_name in data:
			var cube = get_cube(cube_name)
			if cube:
				cube.from_dict(data[cube_name])

func save_progress() -> bool:
	var progress_data := {}
	for cube_name in cubes:
		progress_data[cube_name] = cubes[cube_name].to_dict()
	
	var file = FileAccess.open(PROGRESS_PATH, FileAccess.WRITE)
	if not file:
		push_error("Error al guardar progreso de cubos")
		return false
	
	file.store_string(JSON.stringify(progress_data, "\t"))
	file.close()
	return true

func reset_player_progress() -> bool:
	if FileAccess.file_exists(PROGRESS_PATH):
		DirAccess.remove_absolute(PROGRESS_PATH)
		# TODO Reset en memoria (opcional) 
		return true
	return false
