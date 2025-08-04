extends Control

@export var card_scene: PackedScene
@onready var title_label = $VBoxContainer/TitleLabel
@onready var claim_button = $VBoxContainer/HBoxContainer/ClaimButton
@onready var shuffle_button = $VBoxContainer/ShuffleButton
@onready var slots_container = $VBoxContainer/GridContainer
@onready var coins_label = $VBoxContainer/CoinsLabel
@onready var points_node_2d = $Node2D
@onready var top_bar_coins_label = $TopBar/HBoxContainer/VBoxContainer/Panel/HBoxContainer/CoinsLabel
@onready var card_detail = $CardDetails

var animation_duration = 3
var booster : Booster
var slots

func _ready() -> void:
	#admob.initialize()
	var booster = get_booster()
	slots = booster.open_pack()
	card_detail.exit.connect(_on_card_detail_exit)
	card_detail.upgraded.connect(_on_card_upgraded)
	
	coins_label.text = "+ 🟡%s" %booster._definition.coins
	add_cards(slots)
	display_cards(slots)

	title_label.text = booster._definition.booster_name
	claim_button.connect("pressed",_on_claim_button_pressed)
	#shuffle_button.connect("pressed",_on_shuffle_button_pressed)	
	call_deferred("animate_coins",booster._definition.coins)

func _on_card_detail_exit():
	card_detail.visible = false
	display_cards(slots)	

func _on_card_upgraded():
	display_cards(slots)

func _on_card_pressed(card:Card):
	if card_detail.visible == true:
		return
	card_detail.card = card
	var cube = CubeManagerSingleton.get_cube(card.definition.cube_name) 
	card_detail.cube_icon = cube.definition.icon
	card_detail.refresh()	
	card_detail.visible = true

func get_booster ()-> Booster:
	var booster_definition = LeagueManagerSingleton.ready_booster
	var max_rarity_level = CardManagerSingleton.get_max_rarity_level()
	var owned_cubes_names = CubeManagerSingleton.get_cubes_keys(-1, true)
	var available_cards = CardManagerSingleton.get_cards( owned_cubes_names )
	return Booster.new(max_rarity_level, available_cards, booster_definition)

func add_cards(slots:Array[Dictionary]):
	for slot in slots:
		var card:Card = slot.card
		if not card:
			continue
		var copies = slot.copies
		card.add_copy(copies)
	
func display_cards(slots:Array[Dictionary]):
	for child in slots_container.get_children():
		child.queue_free()
		
	for slot in slots:
		if slot.copies == 0:
			continue
		var card:Card = slot.card
		var card_instance = card_scene.instantiate()
		card_instance.card_data = card
		card_instance.pressed.connect(_on_card_pressed)
		var copies = "X%s" %str(slot.copies)
		
		var vb = VBoxContainer.new() 
		var label = Label.new() 
		label.text = copies
		label.horizontal_alignment =HORIZONTAL_ALIGNMENT_CENTER
		label.add_theme_font_size_override("font_size", 30)

		vb.add_child(card_instance)
		vb.add_child(label)
		slots_container.add_child(vb) # Agrega el VBoxContainer al GridContainer
		
func _on_claim_button_pressed():
	CardManagerSingleton._save_progress()
	get_tree().change_scene_to_file("res://scenes/main_menu/MainMenu.tscn")	
	
func animate_coins(coins:int):
	CardManagerSingleton.add_coins(coins)
	for i in range(coins):
		var point = Sprite2D.new()
		point.texture = preload("res://assets/images/icons/coin.png")  # Make sure the path is correct
		point.scale = Vector2(0.1,0.1)
		var initial_position = coins_label.global_position
		
		var initial_position_x = initial_position.x + (coins_label.size.x /2)
		
		var rand_position = Vector2(initial_position_x + randf_range(-100, +100), initial_position.y+10)
		point.position = rand_position 
		points_node_2d.add_child(point)  # Use the designated container node

		var position_tween = (
			create_tween().set_parallel().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		)
		var xposition = top_bar_coins_label.global_position.x + (top_bar_coins_label.size.x / 2)
		var target_position =   Vector2(xposition, top_bar_coins_label.position.y)
		var delay = i * animation_duration / coins 
		position_tween.tween_property(
			point,
			"position",
			target_position 
				+ Vector2(randf_range(-10, 10), randf_range(-10, 10)),
			1
		).set_delay(delay)
		position_tween.tween_property(point, "modulate:a", 0.0, 1)


#func _on_shuffle_button_pressed():
#	if is_initialized:
#		admob.load_rewarded_ad()
#		await  admob.rewarded_ad_loaded
#		admob.show_rewarded_ad()

#func _on_admob_initialization_completed(status_data: InitializationStatus) -> void:
#	is_initialized = true

#func _on_admob_rewarded_ad_user_earned_reward(ad_id: String, reward_data: RewardItem) -> void:
#	CollectionManager.booster_screen.suffle_attemps -= 1
#	get_tree().change_scene_to_file("res://scenes/collections/OpenPack.tscn")
