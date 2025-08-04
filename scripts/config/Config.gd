extends Node

# Señal para indicar que la configuración está lista
signal config_ready

# Variables de Configuración


func _ready():
	emit_signal("config_ready")
