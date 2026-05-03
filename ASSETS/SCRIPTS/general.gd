extends Node

var puntuacion : int
var sonido : bool = true
var pausa : bool = false
var boton_presionado : bool = false
var guardar_puntajes : bool = false
var guardar_database : bool = false
var top : Array = [0,0,0,0,0]
var name_top : Array = ["x","x","x","x","x"]
var last_score : int #ESTE
var name_last_score : String
var auxiliar_str : String
var auxiliar_int : int
var i : int = 0
var database = FileAccess.open("user://base_de_datos2.csv", FileAccess.READ)

# Called when the node enters the scene tree for the first time.
func _ready():
	if database:
		while not database.eof_reached():
			var linea = database.get_line()
			var vector_auxiliar = linea.split(",")
			name_top[i] = str(vector_auxiliar[0])
			top[i] = int(vector_auxiliar[1])
			i = i + 1
		database.close()
		ordenar_arrays()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if guardar_puntajes == true:
		save_score()
		guardar_puntajes = false
	
	if guardar_database == true:
		save_database()
		guardar_database = false


func ordenar_arrays():
	for k in range(0,4):
		for j in range(0,4):
			if top[j] < top[j+1]:
				auxiliar_int = top[j + 1]
				top[j + 1] = top[j]
				top[j] = auxiliar_int
				auxiliar_str = name_top[j + 1]
				name_top[j + 1] = name_top[j]
				name_top[j] = auxiliar_str

func save_score():
	if last_score > top[4]:
		top[4] = last_score
		name_top[4] = str(name_last_score)
		print(name_top[4])
		ordenar_arrays()

func save_database():
	database = FileAccess.open("user://base_de_datos2.csv", FileAccess.WRITE)
	for k in range(0,4):
		database.store_string(str(name_top[k]) + "," + str(top[k]) + "\n")
	database.store_string(str(name_top[4]) + "," + str(top[4]))
	database.close()
