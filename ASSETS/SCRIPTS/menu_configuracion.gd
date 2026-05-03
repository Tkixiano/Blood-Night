extends Control

@onready var area_sonido : Area2D = $Area2D
@onready var area_atras : Area2D = $Area2D2
@onready var area_mouse : Area2D = $Area2D3
@onready var boton_sonido : Button = $CanvasLayer/VBoxContainer/Button
@onready var boton_atras : Button = $CanvasLayer/VBoxContainer/Button2
@onready var musica_de_fondo = $Sonidos/Fondo
@onready var sonido1_boton = $Sonidos/boton1
@onready var sonido2_boton = $Sonidos/boton2
var mouse_gpos
var s_on : String = "SONIDO: ON"
var s_off : String = "SONIDO: OFF"
# Called when the node enters the scene tree for the first time.
func _ready():
	if General.sonido == true:
		musica_de_fondo.play()
		boton_sonido.text = s_on
	else:
		boton_sonido.text = s_off


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	mouse_gpos = get_global_mouse_position()
	area_mouse.global_position = mouse_gpos
	
	if General.sonido == true and musica_de_fondo.playing == false:
		musica_de_fondo.play()




func _on_area_2d_area_entered(_area):
	if General.sonido == true:
		sonido1_boton.play()
	boton_sonido.modulate = "#7f7f7f"

func _on_area_2d_area_exited(_area):
	boton_sonido.modulate = "#ffffffff"



func _on_area_2d_2_area_entered(_area):
	if General.sonido == true:
		sonido1_boton.play()
	boton_atras.modulate = "#7f7f7f"

func _on_area_2d_2_area_exited(_area):
	boton_atras.modulate = "#ffffffff"



func _on_button_button_up():
	if General.sonido == true:
		General.sonido = false
		boton_sonido.text = s_off
	elif  General.sonido == false:
		General.sonido = true
		boton_sonido.text = s_on


func _on_button_2_button_up():
	get_tree().change_scene_to_file("res://ASSETS/SCENES/menu1.tscn")


func _on_button_button_down():
	sonido2_boton.play()

func _on_button_2_button_down():
	if General.sonido == true:
		sonido2_boton.play()
