extends Control

const warning_color  = Color("#ff4d4d")
const intermediate_color = Color("#a64dff")
const safe_color  = Color("#1a75ff")
# Variables internas
var cube_alignment :CubeAlignment
@onready var corner_cutting_color_rect: Panel = $HBoxContainer/TermometherProgressbar/CornerCuttingPanel
@onready var termometer_progress_bar :ProgressBar = $HBoxContainer/TermometherProgressbar

# Método de configuración
func setup(p_cube_alignment) -> void:
	cube_alignment = p_cube_alignment
	cube_alignment.alignment_status_changed.connect(_on_alignment_status_changed)
	set_corner_cutting(cube_alignment.corner_cutting)
	update_value_position()
	
func _ready() -> void:
	pass

func _on_alignment_status_changed(status:CubeAlignment.AlignmentStatus):
	if status == CubeAlignment.AlignmentStatus.ALIGNED:
		pass
	else:
		pass

func _process(delta: float) -> void:
	cube_alignment.process()
	update_value_position()
	update_color()

func set_corner_cutting(p_corner_cutting:float):
	var bar_height = self.get_global_rect().size.y
	var cc_height = bar_height*p_corner_cutting
	corner_cutting_color_rect.size.y = cc_height
	corner_cutting_color_rect.position.y = - cc_height

func update_value_position() -> void:
	termometer_progress_bar.value = cube_alignment.current_value * 100

func update_color():
	var corner_cutting = cube_alignment.corner_cutting # Obtener el valor de la zona segura
	var value = cube_alignment.current_value
	var selected_color: Color
	var midpoint = (0.8 + corner_cutting) / 2.0 # Calcular el punto medio

	if value <= corner_cutting:
		selected_color = safe_color
	elif value <= midpoint:
		# Degradado de safe_color a intermediate_color en la primera mitad
		var normalized_value = (value - corner_cutting) / (midpoint - corner_cutting)
		selected_color = safe_color.lerp(intermediate_color, normalized_value)
	elif value <= 0.8:
		# Degradado de intermediate_color a warning_color en la segunda mitad
		var normalized_value = (value - midpoint) / (0.8 - midpoint)
		selected_color = intermediate_color.lerp(warning_color, normalized_value)
	else: # value > 0.8
		selected_color = warning_color
	
	var stylebox = termometer_progress_bar.get("theme_override_styles/fill")
	if stylebox is StyleBoxFlat:
		stylebox = stylebox.duplicate()
		stylebox.border_color = selected_color
		stylebox.shadow_color = selected_color
		termometer_progress_bar.set("theme_override_styles/fill", stylebox)
