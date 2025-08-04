extends CanvasLayer

signal start_game_signal
signal direction_input(direction)

# Referencias a Nodos
var arrow_count

func _ready():
	$StartMessageLabel.text = "Presiona cualquier tecla para comenzar"
	set_process_input(true)
	arrow_count = 0

func _input(event):
	if event is InputEventKey and event.pressed:
		if not $StartMessageLabel.visible:
			if Input.is_action_pressed("up_arrow"):
				emit_signal("direction_input", "uparrow")
			elif Input.is_action_pressed("down_arrow"):
				emit_signal("direction_input", "downarrow")
			elif Input.is_action_pressed("left_arrow"):
				emit_signal("direction_input", "leftarrow")
			elif Input.is_action_pressed("right_arrow"):
				emit_signal("direction_input", "rightarrow")
		else:
			emit_signal("start_game_signal")

func update_arrow_count(count):
	$CountdownLabel.text = "Flechas: %d" % count

func show_start_message():
	$StartMessageLabel.visible = true

func start_game():
	$StartMessageLabel.visible = false
	update_arrow_count(arrow_count)

func update_time_label(elapsed_time):
	$TimerLabel.text = "%.2f" % elapsed_time

func update_results(times, final_results):
	var results_text = ""
	for i in range(times.size()):
		results_text += "%d: %.2f segundos\n" % [i + 1, times[i]]
	if final_results:
		times.duplicate().sort()
		var ao5 = (times[1] + times[2] + times[3]) / 3
		results_text += "Ao5: %.2f segundos" % ao5
	$ResultsLabel.text = results_text
