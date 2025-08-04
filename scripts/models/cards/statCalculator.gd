# stat_calculator.gd (Autoload)
class_name StatCalculator

var cube : Cube
var cards: Array[Card]

func _init(p_cube: Cube , p_cards: Array[Card]):
	cube = p_cube
	cards = p_cards
