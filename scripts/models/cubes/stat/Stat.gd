extends Resource
class_name Stat

@export var definition: StatDefinition
@export var base_value : float = 0.0
@export var value: float = 0.0
@export var progress: int = 0

var calculation_functions = {
	StatDefinition.CalculationType.LINEAR: calculate_linear_value,
	StatDefinition.CalculationType.EXPONENTIAL: calculate_exponential_value,
	StatDefinition.CalculationType.SQUARED_EXPONENTIAL: calculate_squared_exponent_value
}

#corner_cutting = 0.02 	- 0.1
#efficiency		= 25  	- 5
#reaction		= 1   	- 0
#inspection		= 0   	- 15
#lookahead		= 1		- 5
#magnet_align	= 0		- 0.2

func _init(p_definition: StatDefinition):
	definition = p_definition
	base_value = p_definition.base_value
	value = p_definition.base_value
	progress = 0

func update_base_value(new_base_value:float):
	base_value = new_base_value
	value = new_base_value

func apply_card(card:Card):
	if card.definition.stat.id != definition.id:
		return
	progress = card.level *100 / 5
	value = get_value_by_level(card.level)

func get_value_by_level(level:int):
	var calculation_function = calculation_functions.get(definition.calculation_type)
	if calculation_function:
		var _value = calculation_function.call(level, base_value, definition.growth_factor)
		return _value
	else:
		printerr("Error: Unknown CalculationType for stat: ", definition.id)
		return base_value
	
#corner_cutting = base_value: 0.02,  	growth_factor 1.5849		calculate_exponential_value
#efficiency = base_value: 25,  			growth_factor : 0.93296 =	calculate_squared_exponent_value
#inspection = base_value = 0, 			growth_factor :3		= 	calculate_linear_value
#lookahead	= base_value = 1			growth_factor :1		=	calculate_linear_value
#magnet_align=base_value = 0			growth_factor :0.04		= 	calculate_linear_value
#reaction 	= base_value = 1			growth_factor = 0.9120	= 	calculate_squared_exponent_value

func calculate_exponential_value(level: int, base_value: float, growth_factor: float) -> float:
	var value: float = base_value * pow(growth_factor, level)
	return value

func calculate_squared_exponent_value(level: int, base_value: float, growth_factor: float) -> float:
	var exponent: float = pow(level, 2)
	var value: float = base_value * pow(growth_factor, exponent)
	return value

func calculate_linear_value(level: int, base_value: float, growth_factor: float) -> float:
	var value: float = base_value + (growth_factor * level)
	return value	
