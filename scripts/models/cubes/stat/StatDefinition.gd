extends Resource
class_name StatDefinition
enum CalculationType {
	LINEAR,
	EXPONENTIAL,
	SQUARED_EXPONENTIAL
}

@export var id: String
@export var display_name: String
@export var unit: String
@export var icon: Texture2D
@export var color: Color
@export var calculation_type: CalculationType
@export var base_value: float = 1.0 # Multiplicador base para el valor inicial
@export var growth_factor: float = 1.0       # Factor de crecimiento/cambio
