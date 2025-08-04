extends Control

@export var color :Color

@onready var title_label = $SolvesContainer/titleLabel

@onready var solve1_label = $SolvesContainer/HBoxContainer/Solve1Label
@onready var solve2_label = $SolvesContainer/HBoxContainer2/Solve2Label
@onready var solve3_label = $SolvesContainer/HBoxContainer3/Solve3Label

@onready var solve1_icon_label = $SolvesContainer/HBoxContainer/Solve1IconLabel
@onready var solve2_icon_label = $SolvesContainer/HBoxContainer2/Solve2IconLabel
@onready var solve3_icon_label = $SolvesContainer/HBoxContainer3/Solve3IconLabel

var solves_array = []

func _ready() -> void:
	solves_array=[
		{"label" :solve1_label, "icon":solve1_icon_label},
		{"label" :solve2_label, "icon":solve2_icon_label},
		{"label" :solve3_label, "icon":solve3_icon_label}, 
	]
	_apply_color()

func _apply_color():
	title_label.add_theme_color_override("font_color", color)
	title_label.add_theme_color_override("font_shadow_color", color)
	for label in solves_array:
		label.label.add_theme_color_override("font_color", color)
		label.label.add_theme_color_override("font_shadow_color", color)
		label.icon.add_theme_color_override("font_color", color)
		label.icon.add_theme_color_override("font_shadow_color", color)
		
func refresh(solves: Array):
	# Limpiar los primeros 3 displays (índices 0, 1, 2)
	for i in range(3):
		solves_array[i].label.text = "S%s: ---" % str(i+1)
		solves_array[i].icon.text = ""
	
	# Mostrar los solves existentes
	for i in range(solves.size()):
		if i >= 3:  # Prevención por si hay más de 3 solves
			break
			
		var solve_time = "%.2f" % solves[i].time  # Formato de 2 decimales
		var result_icon = "✔️" if solves[i].is_winner else "❌"
		
		solves_array[i].label.text = "S%s: %s" % [str(i+1), solve_time]
		solves_array[i].icon.text = result_icon
