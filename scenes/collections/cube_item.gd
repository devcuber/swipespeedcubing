extends Control
@export var cube: Cube

@onready var name_label = $Button/NameLabel
@onready var button = $Button
@onready var notification_label = $Button/NotificationLabel
 
var cards:Array[Card]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not cube:
		return
		
	cards= CardManagerSingleton.get_cards([cube.definition.name])	
	name_label.text = cube.definition.name		
	var notification_count = _get_notificationc(cube.definition.name)
	notification_label.visible = bool(notification_count)
	notification_label.text = str(notification_count)
	button.icon = cube.definition.solved_image
	if not cube.unlocked:
		button.self_modulate = Color.BLACK
		notification_label.visible = false
		name_label.text = "???"
	
func _get_notificationc(cube_name) -> int:
	var coins:int = CardManagerSingleton.coins
	var notification_count = 0
	for card:Card in cards:
		if card.can_upgrade(coins):
			notification_count += 1
	return notification_count


func _on_button_pressed() -> void:
	if not cube.unlocked:
		return
		
	CubeManagerSingleton.select_cube(cube.definition.name, cards)
	get_tree().change_scene_to_file("res://scenes/collections/collections.tscn")
