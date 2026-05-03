extends Control

@onready var area_mouse = $Area_mouse
@onready var boton_continuar = $CanvasLayer/VBoxContainer/Button
@onready var boton_salir = $CanvasLayer/VBoxContainer/Button2
@onready var sonido1_boton = $sonidos/boton1
@onready var sonido2_boton = $sonidos/boton2
# Called when the node enters the scene tree for the first time.
func _ready():
	General.pausa = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	area_mouse.global_position = get_global_mouse_position()
	
	


func _on_area_continuar_area_entered(area):
	if area == area_mouse:
		boton_continuar.modulate = "#7f7f7f"


func _on_area_continuar_area_exited(area):
	if area == area_mouse:
		boton_continuar.modulate = "ffffffff"




func _on_area_salir_area_entered(area):
	if area == area_mouse:
		boton_salir.modulate = "#7f7f7f"


func _on_area_salir_area_exited(area):
	if area == area_mouse:
		boton_salir.modulate = "#ffffffff"


func _on_button_button_up():
	General.pausa = false
	General.boton_presionado = true
	queue_free()


func _on_button_2_button_up():
	get_tree().change_scene_to_file("res://ASSETS/SCENES/menu1.tscn")


