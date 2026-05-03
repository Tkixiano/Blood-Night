extends Control

@onready var animation_player : AnimationPlayer = $AnimationPlayer
@onready var area_boton_play : Area2D = $Area2D
@onready var area_boton_options : Area2D = $Area2D2
@onready var area_boton_exit : Area2D = $Area2D3
@onready var area_mouse : Area2D = $area_mouse
@onready var boton_play : Button = $CanvasLayer/VBoxContainer/Play
@onready var boton_options : Button = $CanvasLayer/VBoxContainer/Options
@onready var boton_exit : Button = $CanvasLayer/VBoxContainer/Exit
@onready var Vbox_container : VBoxContainer = $CanvasLayer/VBoxContainer
@onready var fondo : Sprite2D = $Sprite2D
@onready var musica_de_fondo = $sonidos/fondo
@onready var sonido1_boton = $sonidos/Boton
@onready var sonido2_boton = $sonidos/boton_presionado
var cursor = load("res://ASSETS/OTROS/Cursor.png")
var mouse_pos


func _ready():
	mouse_pos = get_global_mouse_position()
	Input.set_custom_mouse_cursor(cursor)
	if General.sonido == true:
		musica_de_fondo.play()
	print(General.name_last_score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	mouse_pos = get_global_mouse_position()
	area_mouse.global_position = mouse_pos
	
	if General.sonido == true:
		if musica_de_fondo.playing == false:
			musica_de_fondo.play()

func _on_area_2d_area_entered(_area):
	if General.sonido == true:
		sonido1_boton.play()
	boton_play.modulate = "#7f7f7f"

func _on_area_2d_area_exited(_area):
	boton_play.modulate = "#ffffffff"

func _on_area_2d_2_area_entered(_area):
	if General.sonido == true:
		sonido1_boton.play()
	boton_options.modulate = "#7f7f7f"

func _on_area_2d_2_area_exited(_area):
	boton_options.modulate = "#ffffffff"

func _on_area_2d_3_area_entered(_area):
	if General.sonido == true:
		sonido1_boton.play()
	boton_exit.modulate = "#7f7f7f"

func _on_area_2d_3_area_exited(_area):
	boton_exit.modulate = "#ffffffff"

func _on_exit_button_up():
	get_tree().quit()

func _on_options_button_up():
	get_tree().change_scene_to_file("res://ASSETS/SCENES/menu_configuracion.tscn")

func _on_play_button_up():
	animation_player.play("change_scene")
	Vbox_container.hide()

func _on_animation_player_animation_finished(_anim_name):
	get_tree().change_scene_to_file("res://ASSETS/SCENES/H_T_P.tscn")

func _on_play_button_down():
	if General.sonido == true:
		sonido2_boton.play()

func _on_options_button_down():
	if General.sonido == true:
		sonido2_boton.play()

func _on_exit_button_down():
	if General.sonido == true:
		sonido2_boton.play()
