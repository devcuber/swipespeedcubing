class_name PowerUp

enum PowerStatus {AVAILABLE, ACTIVE, RECHARGING, }

var progress_value = 0
var progress_step = 2
var current_status : PowerStatus
var cube :Cube
var original_stats : Dictionary = {}
var duration_timer: Timer
var duration := 5

signal status_changed(status:PowerStatus)

func _init():
	reset()
	
func reset():
	progress_value = 0
	current_status = PowerStatus.RECHARGING

func set_status(new_status:PowerStatus):
	if current_status != new_status: 
		current_status = new_status
		emit_signal("status_changed", current_status)

func charge(combo_count:int):
	if current_status != PowerStatus.RECHARGING:
		return	
	if combo_count < 2:
		return
	combo_count = min(5, combo_count)	
	var value = progress_step * combo_count
	progress_value += value
	if progress_value >= 100:
		set_status(PowerStatus.AVAILABLE)
	else:
		emit_signal("status_changed", current_status)
	
func activate( _cube:Cube , _duration_timer:Timer ) -> float:
	if current_status != PowerStatus.AVAILABLE:
		return 0
	cube = _cube
	set_status(PowerStatus.ACTIVE)
	
	save_original_stats_values(cube)
	cube.stats["reaction"]["value"] = 0.1
	cube.cube_alignmet.return_speed = cube.cube_alignmet.instant_speed
	
	if duration_timer != null:
		duration_timer.timeout.disconnect(deactivate)	
	duration_timer = _duration_timer
	duration_timer.timeout.connect(deactivate)
	duration_timer.start(duration)
	return duration

func deactivate():
	cube.combo_count = 0
	progress_value = 0
	restore_original_stats_values(cube)
	set_status(PowerStatus.RECHARGING)
	
func save_original_stats_values(cube:Cube):
	for key in cube.stats:
		original_stats[key] = cube.stats[key].value

func restore_original_stats_values(cube:Cube):
	for key in original_stats:
		cube.stats[key]["value"] = original_stats[key] 
	cube.cube_alignmet.set_return_speed(cube.get_stat_value("magnet_align"))
