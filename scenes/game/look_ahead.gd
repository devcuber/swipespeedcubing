extends Control

@onready var container := $LookaheadContainer
@onready var title := $Title

# Llamado cada vez que cambia el índice actual
func update_with(moves: Array) -> void:
	# Limpiar los VBoxContainer hijos (uno por movimiento mostrado)
	for child in container.get_children():
		container.remove_child(child)
		child.queue_free()

	# Mostrar los siguientes movimientos desde current_index
	title.visible = moves.size()>0
	for move:Move in moves:
		var vbox := VBoxContainer.new()

		var arrow_label :Label= new_neon_style_label() 
		arrow_label.text = move.arrow

		var notation_label :Label= new_neon_style_label() 
		notation_label.text = move.move

		vbox.add_child(arrow_label)
		vbox.add_child(notation_label)
		
		container.add_child(vbox)

func new_neon_style_label() -> Label:
	var label := Label.new()
	label.add_theme_color_override("font_color", Color("#00ffff"))
	label.add_theme_color_override("font_shadow_color", Color("#0000ff"))
	label.add_theme_color_override("font_outline_color", Color("#004fff"))
	label.add_theme_constant_override("outline_size", 10)
	label.add_theme_constant_override("shadow_outline_size", 10)
	label.add_theme_font_size_override("font_size", 40)
	return label
