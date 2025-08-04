extends CanvasLayer

@onready var HomeButton = $HBoxContainer/HomeButton
@onready var CardsButton = $HBoxContainer/CardsButton
@onready var Debug_button = $HBoxContainer/DebugButton
@onready var Credits_button = $HBoxContainer/CreditsButton

@onready var ShopButton = $HBoxContainer/ShopButton
@onready var TasksButton = $HBoxContainer/TasksButton

@onready var cards_notification_label = $HBoxContainer/CardsButton/CardsNotificationLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	HomeButton.connect("pressed", self._on_HomeButton_pressed)
	CardsButton.connect("pressed", self._on_CardsButton_pressed)
	ShopButton.connect("pressed", self._on_ShopButton_pressed)
	TasksButton.connect("pressed", self._on_TasksButton_pressed)
	Debug_button.connect("pressed", self._on_DebugButton_pressed)
	
	show_notification()
	Debug_button.visible = CollectionManager.is_debug_menu_enabled
	Credits_button.visible = LeagueManagerSingleton.current_cuberank >= 1000
		
func _on_HomeButton_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu/MainMenu.tscn")

func _on_CardsButton_pressed():
	get_tree().change_scene_to_file("res://scenes/collections/collection_screen.tscn")

func _on_ShopButton_pressed():
	get_tree().change_scene_to_file("res://scenes/shop/shop.tscn")
	
func _on_TasksButton_pressed():
	get_tree().change_scene_to_file("res://scenes/tasks/tasks.tscn")

func _on_DebugButton_pressed():
	get_tree().change_scene_to_file("res://scenes/config/config.tscn")

func show_notification():
	var notifications = CardManagerSingleton.get_notifications()
	if notifications:
		cards_notification_label.text = str(notifications)
		cards_notification_label.visible = true
	else :
		cards_notification_label.visible = false

	

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits/credits.tscn")
