extends Control
	
func _ready() -> void:
	display_grid()
	CollectionManager.cubes_notification = true
	$TitleLabel.text = "New Cubes"
	$Button.connect("pressed",_on_button_pressed)

func display_grid():
	for child in $GridContainer.get_children():
		child.queue_free()
	
	var cubes_names = CubeManagerSingleton.new_cube_names
	for cube_name in cubes_names:
		var cube= CubeManagerSingleton.get_cube(cube_name)
		cube.unlocked = true

		var vb = VBoxContainer.new() # Crea una nueva instancia de VBoxContainer
		var label = Label.new() # Crea una nueva instancia de Label
		label.text = cube.definition.name
		label.add_theme_font_size_override("font_size", 18)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER # Centra el texto
		
		var cube_image = TextureRect.new()
		cube_image.texture = cube.definition.solved_image
		cube_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE # Mantiene el tamaño original de la textura.
		cube_image.size = Vector2(170, 150) # Establece el tamaño del TextureRect.  Usa un Vector2.
		cube_image.custom_minimum_size = Vector2(170, 150) # Establece el tamaño del TextureRect.  Usa un Vector2.
	
		vb.add_child(label)
		vb.add_child(cube_image)

		$GridContainer.add_child(vb)
		
func _on_button_pressed():
	CubeManagerSingleton.save_progress()
	get_tree().change_scene_to_file("res://scenes/collections/OpenPack.tscn")
