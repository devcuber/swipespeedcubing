#stat_slot
extends Control
@export var stat_data: Stat

@onready var label_name: Label = $VBoxContainer/HBoxContainer/VBoxContainer/titleLabel
@onready var label_value: Label = $VBoxContainer/HBoxContainer/VBoxContainer/HBoxContainer/valueLabel
@onready var label_unit: Label = $VBoxContainer/HBoxContainer/VBoxContainer/HBoxContainer/unitLabel
@onready var progress_bar: ProgressBar = $VBoxContainer/ProgressBar
@onready var icon :TextureRect = $VBoxContainer/HBoxContainer/TextureRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if stat_data:
		label_name.text = stat_data.definition.display_name
		label_value.text = str(stat_data.value)
		label_unit.text = stat_data.definition.unit
		icon.texture = stat_data.definition.icon
		icon.modulate = stat_data.definition.color 
		#progress_bar.max_value = 1
		progress_bar.value = stat_data.progress
