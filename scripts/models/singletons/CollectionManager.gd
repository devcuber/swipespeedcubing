# scripts/CollectionManager.gd
extends Node

#Config 
const RECOVER_LIVE_TIME : int = 15 * 60 # 30 minutos en segundos
const FREE_GIFT_TIME : int = 6 * 60 * 60   #15 * 60 # 24 horas en segundos
const FREE_GIFT_QTY: int = 3
#Player Variables
var player = {
	"level" : 1,
	"points" : 0,
	"lives" : 5,
	"repeated_cards" : 0,
	"player_cubes" : [
		{
		"name":"CUBE3X3",
		"alg" : []
		},
	]
}
var last_life_update_time :int = 0
var free_gift_update_time : int = 0

var cubes_notification = false
var cubes_level_up_notification = []
var new_cubes_notification = []
var fails = 0

var return_screen_from_game = ""
var is_debug_menu_enabled = false

func _ready():
	load_game()

signal lives_updated(lives)
func add_live(amount_to_add : int):
	self.player.lives  = clamp(self.player.lives + amount_to_add, 0, 5)
	if self.last_life_update_time == 0 and self.player.lives < 5: 
		self.last_life_update_time = Time.get_unix_time_from_system()
	if self.player.lives == 5:
		self.last_life_update_time  = 0
	self.save_game()
	emit_signal("lives_updated", player.lives)  # Emite la señal

signal level_updated(level)
func level_up():
	CollectionManager.player.level +=1
	save_game()
	emit_signal("level_updated", player.level)  # Emite la señal
	CollectionManager.booster_screen.title = "Level Up %s" %CollectionManager.player.level
	CollectionManager.booster_screen.booster_prize_qty = 5
	CollectionManager.booster_screen.suffle_attemps = 2
	get_tree().change_scene_to_file("res://scenes/collections/OpenPack.tscn")	
	
func add_fail(amount_to_add : int):
	self.fails += amount_to_add
	
var level_progress = [
	{
		"chapterName":"Chapter 1: 3X3",
		"points":0,
		"levels":[
			{
				"level":1,
				"stars":0,
			},
		],
		"tournament":{
			"rank" : 99,
			"avg":-1
		}
	},
]
var claimed_tasks = []

signal player_collection_updated(new_array)
func add_card(card_data):
	for cube in player.player_cubes:
		if cube.name == card_data.cube:
			if card_data.cardName not in cube.alg:
				var previous_qty = get_arrows_qty(cube.name)
				cube.alg.append(card_data.cardName)
				var after_qty = get_arrows_qty(cube.name)
				if after_qty < previous_qty:
					if cube.name not in self.cubes_level_up_notification:
						self.cubes_level_up_notification.append(cube.name)
				emit_signal("player_collection_updated", player.player_cubes)
				return true
	return false

func add_repeated_card(count):
	self.player.repeated_cards+=count
		
func get_arrows_qty(cube_name):
	var total_algs = 1
	var owned_algs_count = 0
	var max_moves = 1
	
	for cube in Database.cubes:
		if cube.name == cube_name:
			if cube.get("initial_tournament_moves_qty",0) == 0:
				return 0
			total_algs = cube.alg.size()
			max_moves = cube.initial_tournament_moves_qty

	for cube in player.player_cubes:
		if cube.name == cube_name:
			owned_algs_count = cube.alg.size()	
			
	var efficence = owned_algs_count / (total_algs * 1.3)
	var total_moves =  	max_moves - (max_moves*efficence)
	return int(total_moves)

func new_level(level_number:int):
	return {
		"level":level_number,
		"stars":0
	}

func set_next_chapter():
	var m = CollectionManager.chapter_index
	if m == Database.levels.size()-1 :
		#this is the latest chapter
		return
	var size =  level_progress.size()	
	if m+1 ==  size:
		var next_chapter = Database.levels[m+1]
		var new_chapter = {
			"chapterName":next_chapter.chapterName ,
			"levels":[new_level(1)],
			"tournament":{
				"points": 0,
				"rank" : 99,
				"avg":-1
			}			
		}
		CollectionManager.level_progress.append(new_chapter)	
	CollectionManager.chapter_index+=1

func set_next_level ():
	var m = CollectionManager.chapter_index
	var d = CollectionManager.level_index
	var size = Database.levels[m].levels.size()
	if d == size:
		#no more leves
		return

	var level_exists = false
	for i in CollectionManager.level_progress[m].levels:
		if i.level == d+1:
			#day already exists
			return 
		  
	CollectionManager.level_progress[m].levels.append(new_level(d+1))
	
func save_level_results(chapter_index: int, level: int,points: float ,stars: int):
	var chapter = level_progress[chapter_index]
	player.points += points
	var level_results = null
	for level_i in chapter.levels:
		if level_i.level == level:
			level_results = level_i
	level_results["stars"] = stars
	set_next_level()
	save_game()

func get_required_points_for_level(level:int):
	var points  = 100 * ((level-1) * (level-1)) 
	return  points
					
func save_game() -> void:
	var save_data = {
		"player" : player,
		"level_progress" : level_progress,
		"last_life_update_time":last_life_update_time,
		"free_gift_update_time":free_gift_update_time
	}
	var json_data = JSON.stringify(save_data)

	# Guardar el JSON en un archivo
	var file = FileAccess.open("user://save_game.json", FileAccess.WRITE)
	if file:
		file.store_string(json_data)
		file.close()
		print("Game saved!")
	else:
		print("Failed to save game.")

# Función para cargar los datos del jugador desde un archivo
func load_game() -> void:
	#reset_game()
	var file = FileAccess.open("user://save_game.json", FileAccess.READ)
	if file:
		var json_data = file.get_as_text()
		file.close()	
		var save_data = JSON.parse_string(json_data)
		player = save_data.get("player", {})

		level_progress = save_data.get("level_progress",[])
		#chapter_index = level_progress.size()-1 
		last_life_update_time = save_data.get("last_life_update_time",0)
		free_gift_update_time = save_data.get("free_gift_update_time",0)
		# Emitir señales para actualizar la UI u otros elementos
		emit_signal("lives_updated", player.lives)
		emit_signal("level_updated", player.level)

		print("Game loaded!")
	else:
		print("No save file found.")

func reset_game():
	var json_path = "user://save_game.json"

	if FileAccess.file_exists(json_path):
		DirAccess.remove_absolute(json_path)
		print("Archivo eliminado correctamente")
		get_tree().quit() # Cierra el juego
	else:
		print("El archivo no existe")
