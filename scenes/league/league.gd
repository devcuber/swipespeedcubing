extends Control

@onready var name_label = $VBoxContainer/NameLabel
@onready var emblem_texturerect= $VBoxContainer/EmblemTextureRect
@onready var new_cube_container= $VBoxContainer/NewCubeVBoxContainer 
@onready var new_cube_label= $VBoxContainer/NewCubeVBoxContainer/NewCubeNameLabel
@onready var new_cube_texturerect= $VBoxContainer/NewCubeVBoxContainer/NewCubeTextureRect
@onready var victory_booster_rich_label= $VBoxContainer/HBoxContainer/VBoxContainer/VictoryBoosterRichLabel
@onready var special_booster_rich_label= $VBoxContainer/HBoxContainer/VBoxContainer3/SpecialBoosterRichLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var current_league :LeagueDefinition = LeagueManagerSingleton.current_league
	name_label.text = current_league.display_name
	emblem_texturerect.texture = current_league.icon	
	var new_cube:Cube = get_new_cube(current_league)
	show_booster_info(victory_booster_rich_label, current_league.booster_definition, "Receive one with [b]each victory[/b]!\n")
	show_booster_info(special_booster_rich_label, current_league.special_booster_definition, "Claim after league [b]wait time[/b] and [b]5[/b] victories\n")
	
	if new_cube:
		new_cube_container.visible = true
		new_cube_label.text = new_cube.definition.name
		new_cube_texturerect.texture = new_cube.definition.solved_image
	else:
		new_cube_container.visible = false

func get_new_cube(current_league:LeagueDefinition) -> Cube:
	for cube_name in current_league.required_cubes:
		var cube:Cube = CubeManagerSingleton.get_cube(cube_name)
		if not cube.unlocked:
			cube.unlocked = true
			CubeManagerSingleton.save_progress()
			return cube
	return null

func _on_action_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu/MainMenu.tscn")

func _get_booster_text(qty: int, coins:int, common: float, rare: float, epic: float, description:String) -> String:
	var text = ""
	text = "[u]Description[/u]:\n"
	text += description
	text = "[u]Contents[/u]:\n"
	text += "Quantity: [color=#00FFFF][b]" + str(qty) + "[/b][/color] cards\n"
	text += "Coins: [color=#00FFFF][b]" + str(coins) + "[/b][/color]\n\n" # Added line for coins
	text += "[u]Probabilities[/u]:\n"
	text += "[color=#00FFFF]Common[/color]:\t\t[b]" + str(common*100) + "%[/b]\n"
	text += "[color=#FFFF00]Rare[/color]:\t\t[b]" + str(rare*100) + "%[/b]\n"
	text += "[color=#FF00FF]Epic[/color]:\t\t[b]" + str(epic*100) + "%[/b]\n"
	return text

func show_booster_info( label: RichTextLabel,  booster: BoosterDefinition , description:String):
	var qty = booster.max_cards
	var coins = booster.coins
	var common = booster.rarity_probabilities.get(1)
	var rare = booster.rarity_probabilities.get(2)
	var epic = booster.rarity_probabilities.get(3)
	var booster_str = _get_booster_text(qty, coins, common, rare,epic, description)
	label.text = booster_str
	
	
