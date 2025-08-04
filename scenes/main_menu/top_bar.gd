extends CanvasLayer

@onready var coins_label = $HBoxContainer/VBoxContainer/Panel/HBoxContainer/CoinsLabel

func _ready() -> void:
	CardManagerSingleton.coins_changed.connect(animate_top_bar_label_coins)
	coins_label.text = "🟡 %s" %CardManagerSingleton.coins
	
func animate_top_bar_label_coins(coins:int):
	var animation_duration = 1
	var initial_value = CardManagerSingleton.coins-coins
	var final_value = CardManagerSingleton.coins
	var tween = create_tween()
	tween.tween_method(_top_bar_label_coins_refresh, initial_value, final_value, animation_duration)

func _top_bar_label_coins_refresh(value:int):
	coins_label.text = "🟡 " + str(int(value))
