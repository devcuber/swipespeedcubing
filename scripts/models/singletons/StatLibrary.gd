extends Node
class_name StatLibrary

const STAT_DEFINITIONS_PATH := "res://resources/stat_configs/"

var definitions: Dictionary = {}

func _init():
	_load_stat_definitions()

func _load_stat_definitions() -> void:
	# List of stat definition files (add your .tres filenames here)
	const STAT_FILES = [
		'corner_cutting',
		'efficiency',
		'inspection',
		'lookahead',
		'magnet_align',
		'reaction',
	]
	
	print("📊 Loading stat definitions...")
	var loaded_count = 0
	var duplicate_count = 0

	# Normalize path (ensure it ends with /)
	var base_path = STAT_DEFINITIONS_PATH if STAT_DEFINITIONS_PATH.ends_with("/") else STAT_DEFINITIONS_PATH + "/"

	for stat_file in STAT_FILES:
		var full_path = base_path.path_join(stat_file+ ".tres")
		
		if not ResourceLoader.exists(full_path):
			push_error("⚠️ Stat definition not found: ", full_path)
			continue

		# Safe loading with type validation
		var stat_def = ResourceLoader.load(full_path, "", ResourceLoader.CACHE_MODE_REUSE)
		
		if stat_def == null:
			push_error("❌ Failed to load stat: ", full_path)
			continue
			
		if not (stat_def is StatDefinition):
			push_error("🚨 Invalid type in ", stat_file, 
					 ". Expected StatDefinition, got: ", stat_def.get_class())
			continue

		# Check for duplicates
		if definitions.has(stat_def.id):
			push_warning("⚠️ Duplicate stat ID: ", stat_def.id)
			duplicate_count += 1
			continue

		definitions[stat_def.id] = stat_def
		loaded_count += 1
		print("✅ Loaded stat: ", stat_def.id)

	print("\n📈 Stats loading summary:")
	print("• Successfully loaded: ", loaded_count)
	print("• Duplicates skipped: ", duplicate_count)
	if loaded_count == 0:
		push_error("❌ No stat definitions were loaded. Check paths and files in: ", base_path)

#func get_by_id(id: String) -> StatDefinition:
#	return definitions.get(id)

func get_definitions() -> Dictionary:
	return definitions
