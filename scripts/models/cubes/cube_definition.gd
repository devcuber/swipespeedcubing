extends Resource
class_name CubeDefinition

#Cube Categories
enum CubeCategory {
	COMPETITION,
	COLLECTION
}

@export var name: String
@export var scrambled_image: Texture2D
@export var solved_image: Texture2D
@export var cube_category: CubeCategory = CubeCategory.COMPETITION
@export var icon: Texture2D
@export var moves: Array[Move] =[] 
@export var stat_base_value_adjustments: Dictionary = {}
