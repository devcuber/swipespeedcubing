extends Control

@onready var summary_text = $ColorRect/VBoxContainer/SummaryRichTextLabel
@onready var label_credits = $ColorRect/VBoxContainer/CreditsRichTextLabel

@onready var reset_confirmation_popup = $ResetConfirmationPopup
@onready var reset_button = $ColorRect/VBoxContainer/HBoxContainer/ResetButton  # Asegúrate de que esta sea la ruta correcta de tu botón

@onready var confetti_node = $ColorRect/VBoxContainer/HBoxContainer2/logo/Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show_summary()
	show_credits()
	$ColorRect/VBoxContainer/HBoxContainer/ContinueButton.connect("pressed",_on_continue_button_pressed)

	reset_button.connect("pressed", _on_reset_button_pressed)
	reset_confirmation_popup.connect("confirmed", _on_reset_confirmed)
	start_confetti_effect()

func start_confetti_effect():
	var particles = confetti_node.get_node("CPUParticles2D")  # Obtén el nodo de partículas
	particles.emitting = true  # Asegúrate de que las partículas estén emitiendo
	
func _on_continue_button_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu/calendar_menu.tscn")

func _on_reset_button_pressed():
	reset_confirmation_popup.popup_centered()

func _on_reset_confirmed():
	CollectionManager.reset_game()

func show_summary():
	var collected_stars = get_collected_stars()
	var total_stars = get_total_stars()
	var total_cubes = get_total_cubes()
	var cubes_unlocked = get_cubes_unlocked()
	var cubes_completed = get_cubes_completed()
	var cards_collected = get_cards_collected()
	var cards_total = get_total_cards()
	var tournament_results = get_tournaments_summary()
	
	# Crear el texto dinámicamente con BBCode
	var summary_text_content = """[center]
[b]🧩 THE END 🧩[/b]

⭐ Star collected: %d / %d
🔓 Cubes unlocked: %d / %d  
✅ Cubes completed: %d / %d  
🃏 Cards collected: %d / %d

Tournaments:
""" % [
	collected_stars,
	total_stars,
	cubes_unlocked, 
	total_cubes, 
	cubes_completed, 
	total_cubes, 
	cards_collected, 
	cards_total
	]
	
	for result in tournament_results:
		summary_text_content += "%s - %s – %s\n" % [str(result["chapter"]), result["place"], result["time"]]    
	summary_text_content += "[/center]"

	summary_text.bbcode_text = summary_text_content

func show_credits():
	label_credits.bbcode_text = """[center]
🧠 Created by: DEVCUBER  
🎮 Made with Godot 4  
🎵 Music and assets by https://kenney.nl/
🙏 Thank you for playing!
[/center]"""

func get_collected_stars():
	var collected_stars = 0
	for chapter in CollectionManager.level_progress:
		for level in chapter.levels:
			collected_stars+= level.stars
	return collected_stars
	
func get_total_stars():
	var total_stars = 0
	for chapter in Database.levels:
		total_stars += chapter.levels.size()*3
	return total_stars

func get_total_cubes():
	return  Database.cubes.size()

func get_cubes_unlocked():
	return CollectionManager.player.player_cubes.size()
	
func get_cubes_completed() -> int:
	var completed_cubes = {}
	# Crear un set con los nombres de cubos de la base de datos para comparación rápida
	var db_cube_names = {}
	for db_cube in Database.cubes:
		db_cube_names[db_cube.name] = db_cube

	# Comprobar si los cubos del jugador están completos
	for own_cube in CollectionManager.player.player_cubes:
		var db_cube = db_cube_names.get(own_cube.name)
		if db_cube and own_cube.alg.size() == db_cube.alg.size():
			completed_cubes[own_cube.name] = true

	return completed_cubes.size()

func get_cards_collected():
	var card_count = 0
	for cube in CollectionManager.player.player_cubes:
		card_count += cube.alg.size()
	return card_count

func get_total_cards():
	var card_count = 0
	for cube in Database.cubes:
		card_count += cube.alg.size()
	return card_count
	
func rank_to_str(rank: int) -> String:
	match rank:
		1:
			return "🥇 1st place"
		2:
			return "🥈 2nd place"
		3:
			return "🥉 3rd place"
		_:
			var suffix := get_ordinal_suffix(rank)
			return "⭐ %d%s place" % [rank, suffix]

func get_ordinal_suffix(n: int) -> String:
	if (n % 100) in [11, 12, 13]:
		return "th"
	match n % 10:
		1:
			return "st"
		2:
			return "nd"
		3:
			return "rd"
		_:
			return "th"

func get_tournaments_summary():
	var summary = []
	for chapter in CollectionManager.level_progress:
		var chapter_resume = {
			"chapter": chapter.chapterName, 
			"place": rank_to_str(chapter.tournament.rank) , 
			"time":  "Ao5: %.2f" %chapter.tournament.avg
		}	
		summary.append(chapter_resume)
	
	return summary
