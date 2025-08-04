# res://resources/LeagueDefinition.gd
extends Resource
class_name LeagueDefinition
# Representa la configuración INMUTABLE de una liga. Sin estado del jugador.

@export var id: String
@export var display_name: String
@export var min_cuberank: int
@export var required_cubes: Array[String]
@export var icon: Texture2D = null
@export var max_rank_delta: int
@export var booster_definition :BoosterDefinition
@export var special_booster_definition :BoosterDefinition
@export var special_booster_cool_down :int
