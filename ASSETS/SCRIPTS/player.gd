extends CharacterBody2D

@export var speed : int = 100
@onready var timer_para_recargar : Timer = $Timer_para_recargar
@onready var timer_de_golpe : Timer = $timer_de_golpe
@onready var animation_player : AnimationPlayer = $AnimationPlayer
@onready var animation_pistola : AnimationPlayer = $pistola
@onready var muerto = $MUERTO
@onready var cabeza = $Sprite2D
@onready var pistola = $Node2D/pistola
@onready var bala_spawn_pos = $Marker2D
@onready var camara = $"../Camera2D"
@onready var HUD = $"../HUD"
@onready var sonido_disparo = $sonidos/DIsparo
@onready var sonido_caminar = $sonidos/caminar
@onready var sonido_correr = $sonidos/correr
@onready var sonido_disparo_sin_balas = $sonidos/disparosinbalas
@onready var sonido_muerte = $sonidos/muerte
@onready var sonido_recargar = $sonidos/recargar
var bala_no_inst = load("res://ASSETS/SCENES/bala.tscn")
var esta_corriendo : bool = false
var direccion_x : float
var direccion_y : float
var angulo : float

var puntuacion : int
var vida = 3
var puede_ser_golpeado_de_verdad : bool = true
var puede_ser_golpeado : bool = true
var esta_muerto : bool = false
var puede_disparar : bool = true
var contador_de_balas : int
const BALAS_PISTOLA_MAX : int = 13
var esta_recargando : bool = false

func _ready():
	contador_de_balas = BALAS_PISTOLA_MAX

func _physics_process(_delta):
	if not esta_muerto:
		moverse()
		rotar()
		move_and_slide()
		recargar()
		if Input.is_action_just_pressed("disparo") and puede_disparar:
			contador_de_balas -= 1
			disparar()
			screen_shake(1.5, 0.1)
		if contador_de_balas <= 0:
			puede_disparar = false
		
		if puede_ser_golpeado == false:
			recibir_golpe()
			screen_shake(4.0, 0.2)
			puede_ser_golpeado = true
		
		if vida > 3:
			vida = 3
		if vida < 0:
			vida = 0
		
		
		if General.sonido == true:
			sonidos_caminar()
			sonidos_disparo()
		
	if esta_muerto:
		cabeza.visible = false
		pistola.visible = false
		muerto.visible = true


func moverse():
	direccion_x = Input.get_axis("izquierda", "derecha")
	direccion_y = Input.get_axis("arriba", "abajo")
	velocity = Vector2(direccion_x, direccion_y).normalized() * speed
	if Input.is_action_pressed("correr"):
		velocity = velocity * 1.5
		esta_corriendo = true
	else:
		esta_corriendo = false


func rotar():
	var mouse_position = get_global_mouse_position()
	var direccion = mouse_position - global_position
	angulo = direccion.angle()
	global_rotation = angulo
	if angulo <= -1.5 or angulo >= 1.5:
		pistola.flip_v = true
	else:
		pistola.flip_v = false


func disparar():
	var bala_speed = 1500
	var bala = bala_no_inst.instantiate()
	bala.rotation = angulo
	bala.global_position = bala_spawn_pos.global_position
	bala.velocity = position.direction_to(get_global_mouse_position()) * bala_speed
	add_sibling(bala)

func recargar():
	if Input.is_action_just_pressed("recargar"):
		esta_recargando = true
		puede_disparar = false
		if General.sonido == true:
			sonido_recargar.play()
		timer_para_recargar.start()
		

func recibir_golpe():
	animation_player.play("recibir_golpe")
	timer_de_golpe.start()
	if vida == 2:
		HUD.HUD_animaciones.play("corazon3_menos")
	if vida == 1:
		HUD.HUD_animaciones.play("corazon2_menos")
	if vida == 0:
		HUD.HUD_animaciones.play("corazon1_menos")
		esta_muerto = true
		if General.sonido == true:
			sonido_muerte.play()




func _on_timer_de_golpe_timeout():
	puede_ser_golpeado_de_verdad = true
	animation_player.stop()


func _on_animation_player_animation_finished(_recibir_golpe):
	animation_player.play("inmortal")



func screen_shake(frecuencia : float, duracion : float):
	camara.ss_frecuencia = frecuencia
	camara.timer.wait_time = duracion
	camara.timer.start()
	camara.can_screen_shake = true


func _on_timer_para_recargar_timeout():
	contador_de_balas = BALAS_PISTOLA_MAX
	esta_recargando = false
	puede_disparar = true


func animacion_disparar():
	if animation_pistola.is_playing():
		animation_pistola.stop()
		animation_pistola.play("disparar")
	if not animation_pistola.is_playing():
		animation_pistola.play("disparar")


func sonidos_caminar():
	if velocity != Vector2(0,0) and not esta_corriendo and not sonido_caminar.playing:
		sonido_caminar.play()
	if sonido_caminar.playing == true and velocity == Vector2(0,0):
		sonido_caminar.stop()
	if esta_corriendo and not sonido_correr.playing:
		sonido_correr.play()
	if sonido_correr.playing == true and not esta_corriendo:
		sonido_correr.stop()

func sonidos_disparo():
	if Input.is_action_just_pressed("disparo") and puede_disparar:
		sonido_disparo.play()
	if Input.is_action_just_pressed("disparo") and not puede_disparar and not esta_recargando:
		sonido_disparo_sin_balas.play()
