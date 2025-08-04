extends Control

@onready var panel = $InfoPanel
@onready var name_label = $InfoPanel/VBoxContainer/NameLabel
@onready var cube_rank_label = $InfoPanel/VBoxContainer/VBoxContainer/CubeRankLabel
@onready var cube_rank_title = $InfoPanel/VBoxContainer/VBoxContainer/CubeRankTitleLabel
@export var color :Color
func _ready() -> void:
	_apply_color()

func _apply_color():
	# Cambia el color del borde del panel.
	var style_box: StyleBoxFlat = panel.get_theme_stylebox("panel").duplicate() as StyleBoxFlat
	style_box.border_color = color
	panel.add_theme_stylebox_override("panel", style_box)

	# Cambia el color de la letra de los labels.
	name_label.add_theme_color_override("font_color", color)
	cube_rank_label.add_theme_color_override("font_color", color)
	cube_rank_title.add_theme_color_override("font_color", color)

	# Cambia el color del borde del name_label.
	var name_label_style = name_label.get_theme_stylebox("normal").duplicate() as StyleBoxFlat
	name_label_style.border_color = color
	name_label.add_theme_stylebox_override("normal", name_label_style)
	
	# Cambia el color de la sombra de la letra de los labels
	name_label.add_theme_color_override("font_shadow_color", color)
	cube_rank_label.add_theme_color_override("font_shadow_color", color)
	cube_rank_title.add_theme_color_override("font_shadow_color", color)

	
func refresh(character : Character, cube_rank:int):
	name_label.text = character.name
	cube_rank_label.text = str(cube_rank)

func update_rank( cuberank_delta:String):
	cube_rank_label.text += cuberank_delta
	
