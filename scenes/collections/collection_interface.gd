#collection_interface

extends CanvasLayer

@export var card_scene: PackedScene
@export var stat_slot_scene: PackedScene

@onready var card_detail:CanvasLayer = $CardDetails

@onready var cards_grid = $UI/VBoxContainer/CardsContainer/CardsGrid
@onready var stats_grid = $UI/VBoxContainer/HBoxContainer/StatsGridContainer

@onready var cube_name_label =	$UI/VBoxContainer/HBoxContainer/VBoxContainer/CubeNameLabel
@onready var cube_texture_rect =	$UI/VBoxContainer/HBoxContainer/VBoxContainer/CubeTextureRect
@onready var unlock_label =	$UI/VBoxContainer/HBoxContainer/VBoxContainer/CubeTextureRect/UnlockLabel

@onready var nav_bar =	$NavigationBar

#las necesito?
var available_cards: Array = []
var cube :Cube
var owned_cards : Array = []

func _ready():
	CubeManagerSingleton.initialize()
	cube = CubeManagerSingleton.current_cube
	card_detail.exit.connect(_on_card_detail_exit)
	card_detail.upgraded.connect(_on_card_upgraded)
	refresh()
		
func _on_card_detail_exit():
	card_detail.visible = false
	refresh()

func _on_card_upgraded():
	refresh()
	
func refresh():
	display_cube(cube)
	if cube.unlocked:
		var cards = CardManagerSingleton.get_cards([cube.definition.name])
		cube.apply_cards(cards)
		display_stats(cube)
		display_cards(cards, cube.definition.icon)
	stats_grid.visible = cube.unlocked
	cards_grid.visible = cube.unlocked
	nav_bar.show_notification()
		
func display_cube(cube : Cube):
	var name = cube.definition.name if cube.unlocked else "???"
	var gray = 1
	var c_value = 1.0 if cube.unlocked else gray/255.0
	var color = Color(c_value, c_value, c_value, 1.0)

	cube_name_label.text = name
	cube_texture_rect.texture = cube.definition.scrambled_image
	cube_texture_rect.modulate = color
	unlock_label.visible = not cube.unlocked
	
func display_stats(cube:Cube):
	var cards :Array[Card] = CardManagerSingleton.get_cards([cube.definition.name])
	cube.apply_cards(cards)
	for child in stats_grid.get_children():
		child.queue_free()
	for key in cube.stats:
		var stat_scene_instance = stat_slot_scene.instantiate()
		stat_scene_instance.stat_data = cube.stats[key]
		stats_grid.add_child(stat_scene_instance)
	
func display_cards(cards:Array[Card], icon :Texture2D):
	for child in cards_grid.get_children():
		child.queue_free()
		
	for card in cards:
		var card_instance = card_scene.instantiate()
		card_instance.card_data = card
		card_instance.cube_icon = icon
		cards_grid.add_child(card_instance)
		card_instance.pressed.connect(_on_card_pressed)

func _on_card_pressed(card:Card):
	if card_detail.visible == true:
		return
	card_detail.card = card
	card_detail.cube_icon = cube.definition.icon
	card_detail.refresh()	
	card_detail.visible = true
	
