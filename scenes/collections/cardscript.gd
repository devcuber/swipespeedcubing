extends Control

@export var card_data: Card
@export var cube_icon: Texture2D

@onready var panel =		$Panel
@onready var image =		$DetailsButton/VBoxContainer/image
@onready var card_name =	$DetailsButton/VBoxContainer/name
@onready var cube =	 		$DetailsButton/VBoxContainer/image/HBoxContainer/CubeTextureRect
@onready var stat 		=	$DetailsButton/VBoxContainer/image/HBoxContainer/StatTextureRect
@onready var level 		=	$DetailsButton/VBoxContainer/level
@onready var progress_bar=	$DetailsButton/VBoxContainer/ProgressBar
@onready var progress_label=$DetailsButton/VBoxContainer/ProgressBar/Label
@onready var can_upgrade_label = $CanUpgradeLabel

func _ready():	
	if card_data:
		set_values()
		apply_color()
		if not card_data.is_unlocked():
			show_unlocked()

func set_values():
	card_name.text 	= card_data.definition.card_name
	image.texture	= card_data.definition.image
	cube.texture	= cube_icon
	stat.texture	= card_data.definition.stat.icon
	level.text		= "LEVEL %s" %str(card_data.level)
	var required_value = card_data.next_level_cost()
	var copies = card_data.copies
	can_upgrade_label.visible= card_data.can_upgrade( CardManagerSingleton.coins )

	progress_bar.max_value = required_value.copies
	progress_bar.value = copies
	progress_label.text= "%s/%s" %[copies ,required_value.copies ]
	progress_bar.visible = card_data.is_unlocked()
	
	var cyan=Color("#00ffff")
	var green=Color("#00ff00")	
	var progress_color = green if copies>=required_value.copies else cyan
	var bar_style = StyleBoxFlat.new()
	bar_style.bg_color = progress_color
	progress_bar.add_theme_stylebox_override("fill", bar_style)

func apply_color():
	var color_dict = {
		1 : Color("1f51ff"),
		2: Color("ffff00"),
		3 : Color("D400FF")
	}
	var selected_color:Color = color_dict[card_data.definition.rarity]

	# Cambiar color del borde del panel
	var stylebox = panel.get("theme_override_styles/panel")
	if stylebox is StyleBoxFlat:
		stylebox = stylebox.duplicate()
		stylebox.border_color = selected_color
		stylebox.shadow_color = selected_color
		panel.set("theme_override_styles/panel", stylebox)

	# Cambiar color de texto para card_name y level
	card_name.add_theme_color_override("font_color", selected_color)
	card_name.add_theme_color_override("font_shadow_color", selected_color)
	level.add_theme_color_override("font_color", selected_color)
	level.add_theme_color_override("font_shadow_color", selected_color)
	stat.modulate = selected_color
	cube.modulate = selected_color

func show_unlocked():
	var gray = 64
	var gray_color = Color(gray / 255.0, gray / 255.0, gray / 255.0, 1.0)
	self.modulate = gray_color
# Obtener el material original
	var original_material = image.material

	# Solo duplicar si todavía está compartido
	var material_instance
	if original_material != null and original_material.resource_local_to_scene == false:
		material_instance = original_material.duplicate()
		material_instance.resource_local_to_scene = true  # Evita compartir en el futuro
		image.material = material_instance
	else:
		material_instance = original_material

	# Modificar el parámetro del shader solo en este nodo
	if material_instance is ShaderMaterial:
		material_instance.set("shader_parameter/modulate_color", gray_color)

signal pressed(carta:Card)
func _on_details_button_pressed() -> void:
	emit_signal("pressed", card_data)
