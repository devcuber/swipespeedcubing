extends Node

var cube:Cube
@export var card: Card
@export var cube_icon: Texture2D

@onready var border_panel = $BorderPanel
@onready var coins_label = $VBoxContainer/HBoxContainer3/CoinsLabel
@onready var stat_icon_texturerect = $VBoxContainer/ImagePanel/VBoxContainer/HBoxContainer/StatTextureRect
@onready var cube_icon_texturerect = $VBoxContainer/ImagePanel/VBoxContainer/HBoxContainer/CubeTextureRect
@onready var image_panel = $VBoxContainer/ImagePanel
@onready var card_name_label = $VBoxContainer/ImagePanel/VBoxContainer/CardNameLabel
@onready var card_image_texturerect = $VBoxContainer/ImagePanel/VBoxContainer/CardimageTextureRect
@onready var card_level_label = $VBoxContainer/ImagePanel/VBoxContainer/CardLevelLabel
@onready var description_ritchtextlabel = $VBoxContainer/HBoxContainer/DescriptionRitchTextLabel
@onready var current_stat_label = $VBoxContainer/HBoxContainer4/CurrentStatLabel
@onready var next_stat_label = $VBoxContainer/HBoxContainer4/NextStatLabel
@onready var progressbar = $VBoxContainer/HBoxContainer2/VBoxContainer/ProgressBar
@onready var progressbar_label = $VBoxContainer/HBoxContainer2/VBoxContainer/ProgressBar/Label
@onready var exit_button = $VBoxContainer/HBoxContainer3/ExitButton
@onready var action_button = $VBoxContainer/HBoxContainer2/VBoxContainer/ActionButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	exit_button.pressed.connect(_on_exit_button_pressed)
	action_button.pressed.connect(_on_action_button_pressed)


func refresh():
	if card:
		cube = CubeManagerSingleton.get_cube(card.definition.cube_name)
		set_values()
		show_button_or_progressbar()
		apply_color()

func set_values():
	coins_label.text = "YOU HAVE: %s 🟡" %CardManagerSingleton.coins
	stat_icon_texturerect.texture = card.definition.stat.icon
	cube_icon_texturerect.texture = cube_icon
	card_name_label.text = card.definition.card_name
	card_image_texturerect.texture = card.definition.image
	card_level_label.text = "LEVEL %s" %card.level
	description_ritchtextlabel.text = card.definition.description
	current_stat_label.text = get_stat_text(card.level)  + " -> "
	next_stat_label.text = get_stat_text( card.level + 1)
	
	var required_values = card.next_level_cost()
	var progress_text = "🃏 %s/%s COPIES TO PROMOTION" %[card.copies, required_values.copies]
	progressbar.value = card.copies
	progressbar.max_value = required_values.copies
	progressbar_label.text = progress_text
	
	if CardManagerSingleton.coins >= required_values.coins:
		action_button.text = "UPGRADE FOR %s 🟡" %required_values.coins
		action_button.disabled = false
	else:
		action_button.text = "REQUIRES %s 🟡 TO UPGRADE" %required_values.coins
		action_button.disabled = true
	
func show_button_or_progressbar():
	var copies = card.copies
	var coins = CardManagerSingleton.coins
	var can_upgrade:bool=card.can_upgrade(coins)
	if can_upgrade:
		action_button.visible = true
		progressbar.visible = false
	else:
		action_button.visible = false
		progressbar.visible = true

func apply_color():
	var color_dict = {
		1 : Color("1f51ff"),
		2: Color("ffff00"),
		3 : Color("D400FF")
	}
	var selected_color:Color = color_dict[card.definition.rarity]
	
	var stylebox = border_panel.get("theme_override_styles/panel")
	if stylebox is StyleBoxFlat:
		stylebox = stylebox.duplicate()
		stylebox.border_color = selected_color
		border_panel.set("theme_override_styles/panel", stylebox)

	stylebox = image_panel.get("theme_override_styles/panel")
	if stylebox is StyleBoxFlat:
		stylebox = stylebox.duplicate()
		stylebox.border_color = selected_color
		image_panel.set("theme_override_styles/panel", stylebox)

	# Cambiar color de texto para card_name y level
	card_name_label.add_theme_color_override("font_color", selected_color)
	card_name_label.add_theme_color_override("font_shadow_color", selected_color)
	card_level_label.add_theme_color_override("font_color", selected_color)
	card_level_label.add_theme_color_override("font_shadow_color", selected_color)
	

signal exit()
func _on_exit_button_pressed():
	emit_signal("exit")

signal upgraded()
func _on_action_button_pressed():
	var required_values = card.next_level_cost()
	if CardManagerSingleton.coins >=  required_values.coins:
		CardManagerSingleton.add_coins(-required_values.coins)
		card.upgrade()
		CardManagerSingleton._save_progress()
		emit_signal("upgraded")
	refresh()

func get_stat_text(level:int) ->String: 
	level = min (level , 5)
	var current_stat:Stat = cube.stats.get(card.definition.stat.id)
	var value = current_stat.get_value_by_level(level)
	var response = "%.2f%s" % [float(value), current_stat.definition.unit]
	return response
