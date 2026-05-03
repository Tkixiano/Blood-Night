extends Control

var puntuacion : int = General.puntuacion
@onready var label_puntuacion : Label = $Node2D2/Label2
@onready var area_mouse : Area2D = $Area_mouse
@onready var button : Button = $Node2D2/Button
@onready var button2 : Button = $Node2D2/Button2
@onready var button3 : Button = $Node2D2/Button3
@onready var texto = $LineEdit
@onready var area_boton3 = $Area_boton3
@onready var area_boton2 = $Area_boton2
@onready var area_boton1 = $Area_boton
@onready var label = $Node2D2/Label3
# Called when the node enters the scene tree for the first time.
func _ready():
	General.last_score = General.puntuacion


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	label_puntuacion.text = str(puntuacion)
	area_mouse.global_position = get_global_mouse_position()


func _on_area_boton_area_entered(_area):
	button.modulate = "#7f7f7f"



func _on_area_boton_area_exited(_area):
	button.modulate = "#ffffffff"


func _on_button_button_up():
	General.guardar_database = true
	get_tree().change_scene_to_file("res://ASSETS/SCENES/menu1.tscn")


func _on_area_boton_2_area_entered(_area):
	button2.modulate = "#7f7f7f"


func _on_area_boton_2_area_exited(_area):
	button2.modulate = "#ffffffff"


func _on_button_2_button_up():
	General.guardar_database = true
	get_tree().change_scene_to_file("res://ASSETS/SCENES/lvl1.tscn")


func _on_area_boton_3_area_entered(_area):
	button3.modulate = "#7f7f7f"


func _on_area_boton_3_area_exited(_area):
	button3.modulate = "#ffffffff"


func _on_button_3_button_up():
	General.name_last_score = texto.text
	texto.text = ""
	label.position.x = label.position.x + 1000
	texto.position.x = texto.position.x + 1000
	button3.position.x = button3.position.x + 1000
	area_boton3.position.x = area_boton3.position.x + 1000
	button.position.x = button.position.x + 1000
	area_boton1.position.x = area_boton1.position.x + 1000
	area_boton2.position.x = area_boton2.position.x + 1000
	button2.position.x = button2.position.x + 1000
	General.guardar_puntajes = true
