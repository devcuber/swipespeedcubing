extends Control

func instantiate(rank:int, name:String, str_solves:String, avg:float, is_main_player:bool=false):
	var name_profile = name.to_lower().replace(" ", "_")
	var image_path = "res://assets/images/characters/%s_profile.png" %name_profile
	$HBoxContainer/ProfileTextureRect.texture = load(image_path)
	$HBoxContainer/RankTextureRect/RankLabel.text = str(rank)
	$HBoxContainer/NameLabel.text = name
	$HBoxContainer/VBoxContainer/SolvesLabel.text = str_solves
	$HBoxContainer/VBoxContainer2/AverageLabel.text = "%0.2f " %avg
	
	if is_main_player:
		$ColorRect.color = Color("87ceeb")
