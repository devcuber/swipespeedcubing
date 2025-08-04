extends CanvasLayer
@export var tournament_button_scene: PackedScene  # Reference to TournamentButton.tscn

var tournaments = [
	{"id": 0, "title": "Practice", "cost": 0},
	{"id": 1, "title": "School Tournament", "cost": 50},
	{"id": 2, "title": "Regional Open", "cost": 100},
	{"id": 3, "title": "National Championship", "cost": 250},
	{"id": 4, "title": "World Championship", "cost": 500}
]

func _ready():
	$LevelButton.text = "Level %s" %(CollectionManager.level_progress.size()+1)
	var container = $ScrollContainer/VBoxContainer
	$LevelButton.connect("pressed",_on_level_button)

	var previous_tournament_rank = 3  # El primer torneo siempre está desbloqueado
	for t in tournaments:
		var tournament_button = tournament_button_scene.instantiate()
		var rank = CollectionManager.tournament_progress[t["id"]]
		var unlocked = previous_tournament_rank <= 3
		tournament_button.initialize(t["id"], t["title"], t["cost"], rank, unlocked)
		container.add_child(tournament_button)
		previous_tournament_rank = rank  # Ahora sí, lo actualizamos después

func _on_level_button():
	get_tree().change_scene_to_file("res://scenes/game/Level.tscn")
