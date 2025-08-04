class_name Booster

var _max_rarity_level :int = 3
var _available_cards  :Array[Card]
var _definition : BoosterDefinition
var _total_cards=0
var _slots_data: Array[Dictionary] = []

func _init(max_rarity_level:int , available_cards:Array[Card], definition:BoosterDefinition):
	_max_rarity_level = max_rarity_level
	_available_cards = available_cards
	_definition = definition
	
	_initialize_slots()
	_generate_rarity_slots()
	for rarity_level in range(max_rarity_level, 0, -1):
		_process_rarity(rarity_level)
	var qty_to_fill = definition.max_cards - _total_cards
	if qty_to_fill:
		_fill_last_slot(qty_to_fill)
	
func _initialize_slots():
	for _i in range(_definition.max_slots):
		_slots_data.append({
			"rarity_level": 0,
			"card": null,
			"copies": 0
		})

func _generate_rarity_slots():
	var accumulated_probabilities: Dictionary = {}
	var accumulator = 0.0

	for level in range(1, _max_rarity_level + 1):
		if _definition.rarity_probabilities.has(level):
			accumulated_probabilities[level] = accumulator + _definition.rarity_probabilities[level]
			accumulator = accumulated_probabilities[level]

	for i in range(_definition.max_slots):
		var rand = randf()
		for level in range(1, _max_rarity_level + 1):
			if accumulated_probabilities.has(level) and rand < accumulated_probabilities[level]:
				_slots_data[i]["rarity_level"] = level
				break

func _process_rarity(rarity_level):
	var available_cards = _get_available_cards_by_rarity(rarity_level)
	var max_qty: int = _definition.max_rarity_counts.get(rarity_level, 0)
	var cards_added_this_rarity = 0

	for slot in _slots_data:
		if slot["rarity_level"] == rarity_level and cards_added_this_rarity < max_qty  and _total_cards < _definition.max_cards:
			var random_qty = randi_range(1, max(1, max_qty))
			var qty_to_add = min(random_qty, max_qty - cards_added_this_rarity, _definition.max_cards - _total_cards)

			if qty_to_add > 0 and not available_cards.is_empty():
				var random_card = available_cards.pick_random()
				available_cards.erase(random_card)
				slot["card"] = random_card
				slot["copies"] = qty_to_add
				cards_added_this_rarity += qty_to_add
				_total_cards += qty_to_add
			else:
				slot["rarity_level"] -= 1 # Degrada la rareza si no se pudieron asignar cartas
		elif slot["rarity_level"] == rarity_level:
			slot["rarity_level"] -= 1 # Degrada la rareza si ya se alcanzó el máximo para este nivel o el máximo global

func _fill_last_slot(qty_to_fill):
	var last_slot = _slots_data[_slots_data.size() - 1]
	last_slot["copies"] += qty_to_fill
	_total_cards = _definition.max_cards # Update the total cards count

func _get_available_cards_by_rarity(rarity_level):
	var cards :Array[Card] = []
	for card in _available_cards:
		if card.definition.rarity == rarity_level:
			cards.append(card)
	return cards
	
func open_pack() -> Array[Dictionary]:
	return _slots_data
