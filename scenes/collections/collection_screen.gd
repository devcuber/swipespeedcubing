extends Control

@onready var grid_container = $VBoxContainer/GridContainer
@export var cube_item_scene :PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CubeManagerSingleton.initialize()
	for child in grid_container.get_children():
		child.queue_free()
	
	for cube_name: String in CubeManagerSingleton.get_cubes_keys()	:
		var  cube = CubeManagerSingleton.get_cube(cube_name)
		var cube_item_instance = cube_item_scene.instantiate()
		cube_item_instance.cube = cube
		grid_container.add_child(cube_item_instance)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
