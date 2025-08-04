extends Node2D

# Se ejecuta cuando el nodo entra en la escena por primera vez.
func _ready() -> void:
	# Ruta del archivo en el sistema de archivos del usuario.
	var file_path = "user://data/game_history.txt"
	
	# Intentar leer el archivo y manejar posibles errores.
	var file = FileAccess.open(file_path, FileAccess.ModeFlags.READ)
	if file:
		# Leer todo el contenido del archivo.
		var content = file.get_as_text()
		file.close()
		
		# Obtener la referencia al Label y establecer su texto.
		var history_label = $historyLabel
		history_label.text = content
	else:
		# Manejar el caso en que el archivo no se pudo abrir.
		print("No se pudo abrir el archivo: " + file_path)


func _on_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn")
