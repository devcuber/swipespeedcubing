extends Resource
class_name Card
# Referencia al CardDefinition
@export var definition: CardDefinition  # Ahora Card tiene una referencia a su definición

# Variables dinámicas
@export var level: int = 0
@export var copies: int = 0

# Constante para el nivel máximo. Usar 'const' es una buena práctica en Godot 4.
const MAX_LEVEL = 5

func _init(p_definition: CardDefinition):
	definition = p_definition

func to_dict() -> Dictionary:
	return {
		"level": level,
		"copies": copies
	}

func from_dict(data: Dictionary) -> void:
	level = data.get("level", 0)       # Si no existe 'level', usa 0 por defecto
	copies = data.get("copies", 0)     # Si no existe 'copies', usa 0 por defecto
	
func is_unlocked() -> bool:
	# El jugador tiene que tener nivel > 0 para que la carta esté desbloqueada
	return level > 0

func next_level_cost() -> Dictionary:
	# Si la carta ya está en el nivel máximo, devolvemos un diccionario especial.
	if level >= MAX_LEVEL:
		return {"copies": 0, "coins": 0, "maxed": true}
	if  level == 0:
		return {"copies" : 999 , "coins" : 999 } # O el costo que definas para el nivel 1.
	var requirements = {}
	requirements["copies"] = int(round( (level+1) * level * 1.5))
	# 3, 9, 18, 30
	requirements["coins"]  = int(round(3 ** level * 10)) - 20
	# 10, 70,  250, 790
	requirements["maxed"] = false
	return requirements

func add_copy(qty:int):
	# Incrementamos el número de copias de la carta
	copies += qty
	
	# Si la carta está en nivel 0 (no desbloqueada), la subimos a nivel 1 automáticamente
	if level == 0:
		level = 1

func upgrade():
	var requirements = next_level_cost()
	if requirements.get("maxed", false):
		print("¡Error! La carta ya está en el nivel máximo.")
		return
	if copies >= requirements.copies:
		copies-=requirements.copies
		level +=1
	
func can_upgrade(coins:int) -> bool:
	var requirements = next_level_cost()
	if requirements.get("maxed", false):
		return false
	var can_upgrade:bool = copies >= requirements.copies and coins >= requirements.coins
	return can_upgrade
