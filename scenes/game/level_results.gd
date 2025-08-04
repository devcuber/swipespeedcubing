extends Control

var level_dict = {} 
var stars = 0
var elapsed_time = 0.0
var points = 0
var button_text =""
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Button.connect("pressed", on_button_press)
	
func on_button_press():
	var current_level = CollectionManager.player.level
	var max_points = CollectionManager.get_required_points_for_level(current_level+1)
	var value = CollectionManager.player.points
	if value >= max_points:
		CollectionManager.level_up()
	else:
		get_tree().change_scene_to_file("res://scenes/main_menu/calendar_menu.tscn")
	
#$LevelResults.set_results(level_id, limit_time, countdown_time)	
func set_results(level:int , limit_time:int, countdown_time: float):
	var m = CollectionManager.chapter_index
	var d = CollectionManager.level_index -1 
	level_dict = Database.levels[m].get("levels")[d]
	stars = 0
	elapsed_time = limit_time - countdown_time
	self.button_text = "Try Again"
	
	if countdown_time > 0.0 and CollectionManager.player.lives>0:
		stars +=1
		self.button_text = "NEXT"
		if elapsed_time <= limit_time/2  :
			stars +=1
		if elapsed_time <= limit_time/3  :
			stars +=1
		points = countdown_time * stars * (CollectionManager.chapter_index+1)
		save_result()
	display()
	
func save_result():	
	if stars > 0:
		CollectionManager.save_level_results(
			CollectionManager.chapter_index, 
			level_dict.level,
			points,
			stars
			)

func display():		
	$NumLevelLabel.text = "Level %s" %level_dict.level
	$NameLevelLabel.text = level_dict.levelName
	$PointsLabel.text = "%.2f PTS" % points as String
	
	$Button.text = self.button_text
	$Sprite2DStar1.texture = load("res://assets/images/icons/star_outline.png")
	$Sprite2DStar2.texture = load("res://assets/images/icons/star_outline.png")
	$Sprite2DStar3.texture = load("res://assets/images/icons/star_outline.png")
	if stars == 0:
		$TimeLabel.text = "DNF"
		return
	if stars > 0 :
		$TimeLabel.text = "%.2f sec." % elapsed_time
		$Sprite2DStar1.texture = load("res://assets/images/icons/star.png")
	if stars > 1 :
		$Sprite2DStar2.texture = load("res://assets/images/icons/star.png")
	if stars > 2 :
		$Sprite2DStar3.texture = load("res://assets/images/icons/star.png")
	
