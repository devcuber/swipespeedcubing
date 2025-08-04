# State.gd
extends Node

class_name State

var game_manager: Node = null
var cube:Cube = null

func enter() -> void:
	cube = game_manager.cube

func exit() -> void:
	pass

func update(_delta: float) -> void:
	pass
