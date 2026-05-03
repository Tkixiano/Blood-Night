extends Node2D


@onready var player = $Controller/player
@onready var hud = $Controller/HUD
@onready var animation_player : AnimationPlayer = $Controller/AnimationPlayer
@onready var timer : Timer = $Controller/Timer
@onready var all_controller = $Controller

var menu_pausa_ni = load("res://ASSETS/SCENES/Menu_de_pausa.tscn")
var pausa_i
var timer_played : bool = false
var anim : bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	General.puntuacion = player.puntuacion
	if player.esta_muerto == true and not timer_played:
		hud.hide()
		timer.start()
		timer_played = true
	
	if anim:
		animation_player.play("desaparecer")
		anim = false
	
	if Input.is_action_just_pressed("pausa"):
		pausa_i = menu_pausa_ni.instantiate()
		pausa_i.global_position = player.global_position
		add_child(pausa_i)
		frenar_nodos(all_controller)
		for spn_z in get_tree().get_nodes_in_group("spawn_zombies"):
			spn_z.set_process(false)
	if General.pausa == false and General.boton_presionado == true:
		General.boton_presionado = false
		reiniciar_nodos(all_controller)
		for spn_z in get_tree().get_nodes_in_group("spawn_zombies"):
			spn_z.set_process(true)

func _on_animation_player_animation_finished(_anim_name):
	get_tree().change_scene_to_file("res://ASSETS/SCENES/moriste.tscn")


func _on_timer_timeout():
	print("lalala")
	anim = true

func frenar_nodos(node):
	node.set_physics_process(false)
	node.set_process(false)
	
	for hijo in node.get_children():
		frenar_nodos(hijo)

func reiniciar_nodos(node):
	node.set_physics_process(true)
	node.set_process(true)
	
	for hijo in node.get_children():
		reiniciar_nodos(hijo)
