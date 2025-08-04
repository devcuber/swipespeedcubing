extends Control

@export var competition_scene: PackedScene
@onready var competitions_container = $VBoxContainer/ScrollContainer/CompetitionsVBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_load_competitions()

func _load_competitions():
	for child in competitions_container.get_children():
		child.queue_free()

	for key in CompetitionManagerSingleton.get_competitions_keys():
		var competition_instance = competition_scene.instantiate()
		competition_instance.competition_data = CompetitionManagerSingleton.get_competition(key) 
		competitions_container.add_child(competition_instance)
