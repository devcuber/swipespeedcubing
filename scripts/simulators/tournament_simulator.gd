extends Node

const NUM_TORNEOS := 1000
const NUM_RONDAS := 5
const CUBO := Character.CubeType.CUBE3X3

# Reemplaza estos por tus personajes reales
var characters := [
	NixyLumen.new(),
	AquaShift.new(),
	PhoenixTwist.new(),
	MechaScramble.new(),
	PhantomSolve.new(),
	#NeonBlaze.new(),
]

var csv_output := "TorneoID,Nombre,RankingFinal,Promedio\n"

func _ready() -> void:
	for torneo_id in NUM_TORNEOS:
		simular_torneo(torneo_id)

	guardar_csv("user://simulaciones.csv")
	print("Simulación terminada")

func simular_torneo(torneo_id: int):
	for personaje in characters:
		personaje.reset()

	# Simular rondas
	for ronda in NUM_RONDAS:
		for personaje in characters:
			personaje.get_solve_time(CUBO)

		# Calcular promedio y ranking
		characters.sort_custom(func(a, b):
			return a.get_average() < b.get_average()
		)
		
		for i in range(characters.size()):
			characters[i].rank = i + 1

	# Guardar los resultados del torneo en CSV
	for i in characters.size():
		var personaje = characters[i]
		var promedio = personaje.get_average()
		csv_output += "%d,%s,%d,%.2f\n" % [torneo_id, personaje.name, i + 1, promedio]

func guardar_csv(path: String):
	var file = FileAccess.open(path, FileAccess.WRITE)
	file.store_string(csv_output)
	file.close()
