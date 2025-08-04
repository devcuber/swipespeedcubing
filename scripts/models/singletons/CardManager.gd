extends Node
class_name CardManager

const CARD_DEFINITIONS_PATH := "res://resources/card_configs/"
const CARD_PROGRESS_PATH := "user://card_progress.save"

signal coins_changed(coins:int)
var cards: Dictionary = {}
var coins:int = 0

func _init():
	print("CardManager: Inicializando...")
	_load_card_definitions()
	_load_progress()
	print("CardManager: Inicialización completada.")
	
func add_coins(value:int):
	coins += value
	emit_signal("coins_changed", value)

func _load_card_definitions() -> void:
	# Lista de archivos .tres (debes llenarla con tus nombres reales)
	const CARD_FILES = [
		'cube2x2_algorithms',
		'cube2x2_concentration',
		'cube2x2_daily_practice',
		'cube2x2_magnets',
		'cube2x2_maintenance',
		'cube2x2_slow_turning',
		
		'cube3x3_algorithms',
		'cube3x3_concentration',
		'cube3x3_daily_practice',
		'cube3x3_magnets',
		'cube3x3_maintenance',
		'cube3x3_slow_turning',

		'cube4x4_algorithms',
		'cube4x4_concentration',
		'cube4x4_daily_practice',
		'cube4x4_magnets',
		'cube4x4_maintenance',
		'cube4x4_slow_turning',

		'pyraminx_algorithms',
		'pyraminx_concentration',
		'pyraminx_daily_practice',
		'pyraminx_magnets',
		'pyraminx_maintenance',
		'pyraminx_slow_turning',
	]
	
	print("🃏 Cargando definiciones de cartas...")
	var loaded_count = 0
	var duplicate_count = 0

	# Normaliza la ruta (asegura / al final)
	var base_path = CARD_DEFINITIONS_PATH if CARD_DEFINITIONS_PATH.ends_with("/") else CARD_DEFINITIONS_PATH + "/"

	for card_file in CARD_FILES:
		var full_path = base_path.path_join(card_file+ ".tres")
		
		if not ResourceLoader.exists(full_path):
			push_error("⚠️ Archivo de carta no encontrado: ", full_path)
			continue

		# Carga segura con validación de tipo
		var card_def = ResourceLoader.load(full_path, "", ResourceLoader.CACHE_MODE_REUSE)
		
		if card_def == null:
			push_error("❌ Error al cargar carta: ", full_path)
			continue
			
		if not (card_def is CardDefinition):
			push_error("🚨 Tipo incorrecto en ", card_file, ". Esperado CardDefinition, obtenido: ", card_def.get_class())
			continue

		# Verificación de duplicados
		if cards.has(card_def.id):
			push_warning("⚠️ Carta duplicada ID: ", card_def.id, " | Nombre: ", card_def.card_name)
			duplicate_count += 1
			continue

		# Creación de la instancia
		cards[card_def.id] = Card.new(card_def)
		loaded_count += 1
		print("✅ Carta cargada: ", card_def.card_name, " (ID: ", card_def.id, ")")

	print("\n📊 Resumen:")
	print("• Cartas cargadas: ", loaded_count)
	print("• Duplicados omitidos: ", duplicate_count)
	if loaded_count == 0:
		push_error("❌ No se cargaron cartas. Verifica los archivos en: ", base_path)

func get_card(name: String) -> Card: # Ahora devuelve una instancia de Card
	return cards.get(name)

func get_all_cards() -> Dictionary:
	return cards

#region "Funcionalidad Adicional"

func get_max_rarity_level()->int:
	return 3

func get_cards( cubes_names:Array[String] ) -> Array[Card]:
	var available_cards : Array[Card]= []
	for key in cards:
		var card:Card = cards[key] 
		if card.definition.cube_name in cubes_names:
			available_cards.append(card)
	return available_cards
	
func add_card_copy(card_name: String, amount: int = 1) -> void:
	if cards.has(card_name):
		cards[card_name].add_copy(amount)
		_save_progress()
	else:
		push_warning("Carta '%s' no encontrada al agregar copias." % card_name)

func upgrade_card_level(card_name: String) -> void:
	if cards.has(card_name):
		cards[card_name].level += 1
		_save_progress()
	else:
		push_warning("Carta '%s' no encontrada al subir de nivel." % card_name)

func get_card_copies(card_name: String) -> int:
	if cards.has(card_name):
		return cards[card_name].copies
	else:
		push_warning("Carta '%s' no encontrada al obtener el número de copias." % card_name)
		return 0

func get_card_level(card_name: String) -> int:
	if cards.has(card_name):
		return cards[card_name].level
	else:
		push_warning("Carta '%s' no encontrada al obtener el nivel." % card_name)
		return 0

func has_card(card_name: String) -> bool:
	return cards.has(card_name)
	
func get_notifications()->int:
	var count_notifications:int = 0
	for key in cards:
		var card:Card = cards[key]
		if card.can_upgrade(coins):
			count_notifications+=1
	return count_notifications

#endregion

# --- PERSISTENCIA ---
#region "Persistencia"

func _load_progress() -> void:
	if not FileAccess.file_exists(CARD_PROGRESS_PATH):
		return

	var file = FileAccess.open(CARD_PROGRESS_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	file.close()

	if data is Dictionary:
		if data.has("coins"):
			coins = int(data["coins"])
		else:
			push_warning("No se encontraron datos de 'coins' en el archivo de progreso. Estableciendo a 100.")
			coins = 100 # Establecer un valor por defecto si no se encuentra

		if data.has("cards"):
			var card_data = data["cards"]
			for card_name in card_data:
				if cards.has(card_name):
					if card_data[card_name] is Dictionary:
						cards[card_name].from_dict(card_data[card_name]) # Usamos el método from_dict de Card
					else:
						push_warning("Datos de carta '%s' no son un diccionario." % card_name)
				else:
					push_warning("Carta '%s' encontrada en el progreso pero no en las definiciones." % card_name)

func _save_progress() -> bool:
	var progress_data := {
		"coins": coins,
		"cards": {}
	}
	for card_name in cards:
		progress_data["cards"][card_name] = cards[card_name].to_dict() # Usamos el método to_dict de Card

	var file = FileAccess.open(CARD_PROGRESS_PATH, FileAccess.WRITE)
	if not file:
		push_error("Error al guardar el progreso de las cartas.")
		return false

	file.store_string(JSON.stringify(progress_data, "\t"))
	file.close()
	return true

func reset_player_progress() -> bool:
	if FileAccess.file_exists(CARD_PROGRESS_PATH):
		DirAccess.remove_absolute(CARD_PROGRESS_PATH)
		for card_name in cards:
			cards[card_name].level = 0 # Reseteamos el nivel a 0
			cards[card_name].copies = 0
		return true
	return false

#endregion
