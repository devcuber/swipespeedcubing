extends Resource
class_name Competition

@export var definition: CompetitionDefinition  # Ahora Card tiene una referencia a su definición
@export var best_rank: int = 0
@export var best_avg: float = 0

func _init(p_definition: CompetitionDefinition):
	definition = p_definition

func get_badge() -> Texture2D:
	if best_rank == null or best_rank > 3 or best_rank <= 0:
		return null
	var badge_path: String
	match best_rank:
		1: badge_path = "res://assets/images/icons/1st-place.png"
		2: badge_path = "res://assets/images/icons/2nd-place.png"
		3: badge_path = "res://assets/images/icons/3rd-place.png"
		_: return null
	return load(badge_path)
	
func get_best_rank_text() -> String:
	if not best_rank:  # Esto cubre null, 0 y cualquier valor "falsy"
		return "Best Rank: -"
	
	var suffix: String
	match best_rank % 10:
		1: suffix = "st" if best_rank % 100 != 11 else "th"  # Excepción para 11th
		2: suffix = "nd" if best_rank % 100 != 12 else "th"  # Excepción para 12th
		3: suffix = "rd" if best_rank % 100 != 13 else "th"  # Excepción para 13th
		_: suffix = "th"
	
	return "Best Rank: %d%s" % [best_rank, suffix]
	
func get_best_avg_text() -> String:
	if best_avg == null or best_avg <= 0.0:
		return "⏱️ Ao5: -"
	return "⏱️ Ao5: %.2fs" % best_avg

func try_set_rank(new_rank:int):
	if not best_rank:
		best_rank = new_rank
		return
	best_rank =  min(best_rank, new_rank)

func try_set_avg(new_avg:float):
	if not best_avg:
		best_avg = new_avg
		return
	best_avg =  min(best_avg, new_avg)

func get_prizes(rank: int) -> Array:
	var prize_map = {
		3: [definition.prize_3rd_place],
		2: [definition.prize_3rd_place, definition.prize_2nd_place],
		1: [definition.prize_3rd_place, definition.prize_2nd_place, definition.prize_1st_place]
	}
	return prize_map.get(rank, [])  # Retorna array vacío si el rango no existe

func to_dict() -> Dictionary:
	return {
		"best_rank": best_rank,
		"best_avg": best_avg,
		# Añade más propiedades si es necesario
	}

func from_dict(data: Dictionary) -> void:
	best_rank = data.get("best_rank", 0)
	best_avg = data.get("best_avg", 0.0)
