extends Control

@onready var current_league_colorrect = $Panel/CurrentLeagueColorRect
@onready var current_league_texturerect = $Panel/CurrentLeagueColorRect/TextureRect
@onready var current_league_rank = $Panel/CurrentLeagueColorRect/RankLabel
@onready var current_league_title = $Panel/CurrentLeagueColorRect/TitleLabel

@onready var next_league_colorrect = $Panel/NextLeagueColorRect
@onready var next_league_texturerect = $Panel/NextLeagueColorRect/TextureRect
@onready var next_league_rank = $Panel/NextLeagueColorRect/RankLabel
@onready var next_league_title = $Panel/NextLeagueColorRect/TitleLabel

@onready var player_colorrect = $Panel/PlayerColorRect
@onready var player_cuberank_label = $Panel/PlayerColorRect/Label

@onready var points_node_2d = $PointNode2D

var current_league:LeagueDefinition 
var next_league:LeagueDefinition  
var current_cuberank:int
var animation_duration = 1
var show_league_screen := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LeagueManagerSingleton.league_changed.connect(_on_league_changed)

func  _on_league_changed(league:LeagueDefinition):
	show_league_screen=true

func _process(delta: float) -> void:
	pass

func get_player_y_position(current_league:LeagueDefinition, next_league:LeagueDefinition , current_cuberank):
	var current_league_y = current_league_colorrect.position.y # Guarda la posición Y de la liga actual
	if next_league: # Verifica si hay una liga siguiente
		var next_league_y = next_league_colorrect.position.y # Guarda la posición Y de la liga siguiente
		var player_y = lerp(
			current_league_y, 
			next_league_y, 
			(
				current_cuberank 
				- current_league.min_cuberank) 
				/ float(next_league.min_cuberank 
				- current_league.min_cuberank
			)
		)
		return player_y
	else:
		return current_league_y	

func instantiate( p_current_league:LeagueDefinition, p_next_league:LeagueDefinition , p_current_cuberank):	
	current_league = p_current_league
	next_league = p_next_league  
	current_cuberank = p_current_cuberank
	current_league_texturerect.texture = current_league.icon
	current_league_rank.text = "%s CubeRank"  %current_league.min_cuberank
	current_league_title.text = current_league.display_name
	
	if next_league: # Verifica si hay una liga siguiente
		next_league_texturerect.texture = next_league.icon # Corregido: asignación de textura
		next_league_rank.text = "%s CubeRank" % next_league.min_cuberank
		next_league_title.text = next_league.display_name
	else:
		next_league_texturerect.visible=false
		next_league_rank.visible=false
		next_league_title.visible = false
	
	player_colorrect.position.y = get_player_y_position(current_league, next_league, current_cuberank)
	player_cuberank_label.text = "Neon Blaze\n %s CubeRank" % current_cuberank
	
signal animation_finished
func add_rank(rank_points : int):
	var new_rank = current_cuberank + rank_points
	var target_position_y = get_player_y_position(current_league,next_league,new_rank)	
	var new_player_position = Vector2(player_colorrect.position.x, target_position_y) 
	animate_player_progress(new_player_position)
	if rank_points > 0:
		animate_points_earn(new_player_position, rank_points)
	else :
		animate_points_loss(new_player_position, abs(rank_points))
	animate_label(current_cuberank, new_rank)
	await get_tree().create_timer(animation_duration).timeout
	if show_league_screen:
		get_tree().change_scene_to_file("res://scenes/league/league.tscn")


func animate_points_earn(player_position_target:Vector2, num_points: int):
	if num_points == 0:
		return

	for i in range(num_points):
		var point = Sprite2D.new()
		point.texture = preload("res://assets/images/icons/star.png")  # Make sure the path is correct
		var center_position = get_viewport_rect().get_center()
		var rand_position = Vector2(center_position.x + randf_range(-300, 300), center_position.y + randf_range(-300, 300))
		point.position = rand_position 
		points_node_2d.add_child(point)  # Use the designated container node

		var position_tween = (
			create_tween().set_parallel().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		)
		
		var player_image_center_x = player_colorrect.global_position.x + (player_colorrect.size.x / 2)
		var player_image_center_y = player_position_target.y + (player_colorrect.size.y / 2)
		var player_image_center = Vector2(player_image_center_x, player_image_center_y)
		
		position_tween.tween_property(
			point,
			"position",
			player_image_center 
				+ Vector2(randf_range(-10, 10), randf_range(-10, 10)),
			animation_duration
		).set_delay(i * animation_duration / num_points * 0.3)
		position_tween.tween_property(point, "modulate:a", 0.0, animation_duration)
		#position_tween.tween_callback(point.queue_free)  # Remove the point after the animation

func animate_points_loss(player_position: Vector2, num_points: int):
	if num_points == 0:
		return

	for i in range(num_points):
		var point = Sprite2D.new()
		point.texture = preload("res://assets/images/icons/star.png")  # Asegúrate de que la ruta sea correcta
		point.modulate = Color.RED
		var player_image_center_x = player_colorrect.global_position.x + (player_colorrect.size.x / 2)
		var player_image_center_y = player_position.y + (player_colorrect.size.y / 2)
		var player_image_center = Vector2(player_image_center_x, player_image_center_y)
		
		point.position = player_image_center + Vector2(randf_range(-10, 10), randf_range(-10, 10)) # Start near player
		points_node_2d.add_child(point)  # Añadir al contenedor

		var position_tween = (
			create_tween().set_parallel().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		)

		# Calculate a random destination *away* from the player
		var random_offset = Vector2(randf_range(-300, 1000), randf_range(-300, 1000))
		var end_position = player_position + random_offset

		position_tween.tween_property(
			point,
			"position",
			end_position, # Go to the random point
			animation_duration
		).set_delay(i * animation_duration / num_points * 0.3)
		position_tween.tween_property(point, "modulate:a", 0.0, animation_duration)
		#position_tween.tween_callback(point.queue_free)  # Eliminar el punto después de la animación


func animate_player_progress(player_psotion_target:Vector2):
	var duration = 1.0  # Ajusta la duración de la animación según sea necesario
	var tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(player_colorrect, "position:y", player_psotion_target.y, duration)

func animate_label(current_cuberank, new_rank):
	var tween = create_tween()
	tween.tween_property(
		player_cuberank_label, 
		"text", 
		"Neon Blaze\n%s CubeRank" %str(new_rank), 
		animation_duration
	)	
