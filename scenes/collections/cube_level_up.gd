extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var cube_name = CollectionManager.cubes_level_up_notification.pop_front()
	var cube = null
	for cube_db in Database.cubes:
		if cube_db.name == cube_name:
			cube = cube_db
			
	var moves = CollectionManager.get_arrows_qty(cube_name)
	var description = "Now you can solve it in just %s moves during tournaments!" %moves
			
	$TextureRect.texture = load(cube.solved_image)
	$TournamentMovesLabel.text = str(moves)
	$DescriptionLabel.text = description
	$Button.connect("pressed", _on_button_pressed)

func _on_button_pressed():
	if CollectionManager.cubes_level_up_notification:
		get_tree().change_scene_to_file("res://scenes/collections/CubeLevelUp.tscn")	
	else:
		get_tree().change_scene_to_file("res://scenes/main_menu/calendar_menu.tscn")	
