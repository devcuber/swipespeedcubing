extends Resource
class_name BoosterDefinition

@export var booster_name: String
@export var max_slots: int = 6
@export var max_cards: int = 20
@export var coins: int = 3
@export var max_rarity_counts: Dictionary = {
	1: 20, # Nivel 1 (Común)
	2: 8,  # Nivel 2 (Rara)
	3: 2   # Nivel 3 (Épica)
}
@export var rarity_probabilities: Dictionary = {
	1: 0.70, # Nivel 1 (Común)
	2: 0.28, # Nivel 2 (Rara)
	3: 0.02  # Nivel 3 (Épica)
}
