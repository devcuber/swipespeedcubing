extends Button

@onready var progressbar = $TextureProgressBar
@onready var label = $TextureProgressBar/ComboLabel
@onready var timer = $Timer
var powerup :PowerUp
var when_available_tween : Tween

func setup (_powerup: PowerUp):
	powerup = _powerup
	progressbar.value = powerup.progress_value
	label.text = "COMBO/nX1"
	powerup.status_changed.connect( _on_status_changed )
	if _powerup.current_status == powerup.PowerStatus.AVAILABLE:
		progressbar.value = 100
		label.text = "POWER"
		when_available_tween.play()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.modulate = Color(1, 1, 1, 0)
	when_available_tween = create_tween().set_loops()
	when_available_tween.tween_property(self,"modulate:a",1,0.2)
	when_available_tween.tween_property(self,"modulate:a",0.7,0.2)
	when_available_tween.stop()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_status_changed(status : PowerUp.PowerStatus):
	when_available_tween.stop()
	self.scale = Vector2(1,1)
	if status  == powerup.PowerStatus.RECHARGING:	
		var progressbar_tween:Tween = create_tween()
		progressbar_tween.tween_property( progressbar,"value", powerup.progress_value, 0.5 )

		var tween = create_tween()
		tween.tween_property(self,"modulate:a", 1.0 , 1)
		tween.tween_property(self,"modulate:a", 0 , 0.2)

	if status  == powerup.PowerStatus.AVAILABLE:
		#self.scale = Vector2(1.5,1.5)
		progressbar.value = 100
		label.text = "POWER"
		when_available_tween.play()


func combo( commbo_count : int ):
	powerup.charge(commbo_count)
	if powerup.current_status == powerup.PowerStatus.AVAILABLE:
		label.text = "POWER"
	else:
		label.text = "COMBO\nX%s" %str(commbo_count)

func activate(cube:Cube) -> float:
	var duration = powerup.activate(cube,timer)
	if powerup.current_status == powerup.PowerStatus.ACTIVE:
		self.modulate = Color(1,1,1,1)
		var active_tween = create_tween()
		active_tween.tween_property(progressbar,"value",0,duration)
		active_tween.tween_property(self,"modulate:a",Color(1,1,1,0),0.5)
	return duration
