extends CharacterBody2D

@export var speed : float = 75
@onready var animacion_muerte : AnimationPlayer = $AnimationPlayer2
@onready var colision : CollisionShape2D = $CollisionShape2D
@onready var colision_area_2d : CollisionShape2D = $Area2D/CollisionShape2D
@onready var colision_area_ataque : CollisionShape2D = $area_ataque/CollisionShape2D
@onready var sprite : Sprite2D = $Sprite2D
@onready var animation_player : AnimationPlayer = $AnimationPlayer
@onready var area_ataque = $area_ataque
@onready var timer_de_velocidad : Timer = $Timer
@onready var timer2 : Timer = $Timer2
@onready var timer_de_ataque : Timer = $timer_de_ataque
@onready var sonido_mordida : AudioStreamPlayer = $Sonidos_zombie/Mordida

var jugador = null
var vida : int = randi_range(2,5)
var player_in : bool


func _ready():
	jugador = get_tree().get_nodes_in_group("player")[0]
	
func _physics_process(_delta):
	
	
	if vida > 0:
		rotar()
		seguir()
		move_and_slide()
	else:
		colision.disabled = true
		colision_area_2d.disabled = true
		colision_area_ataque.disabled = true
		animacion_muerte.play("morir")


func seguir():
	if jugador != null:
		if jugador.esta_muerto == false:
			velocity = position.direction_to(jugador.position) * speed
		else:
			velocity = (position.direction_to(jugador.position) * speed / 2) * -1
			timer2.start()

func rotar():
	#UNAS GANAS DE COMPLICARME TENIA JASJDASDADJSDJA
	#var direccion = jugador.position - position
	#var angulo = direccion.angle()
	#if angulo <= -1.5 or angulo >= 1.5:
	#	sprite.flip_h = true
	#else:
	#	sprite.flip_h = false
	
	if velocity.x > 0:
		sprite.flip_h = false
	else:
		sprite.flip_h = true



func recibir_disparo():
	if animation_player.is_playing():
		animation_player.stop()
		animation_player.play("recibir_disparo")
	if not animation_player.is_playing():
		animation_player.play("recibir_disparo")


func atacar_jugador():
	if jugador.puede_ser_golpeado_de_verdad == true:
			if General.sonido == true:
				sonido_mordida.play()
			jugador.vida -= 1
			jugador.puede_ser_golpeado_de_verdad = false
			jugador.puede_ser_golpeado = false
			speed /= 3
			timer_de_velocidad.start()


func _on_area_2d_body_entered(body):
	if body.get_tree().get_nodes_in_group("bala"):
		vida -= 1
		recibir_disparo()
	if body == jugador:
		player_in = true
		timer_de_ataque.start()
		atacar_jugador()



func _on_area_ataque_body_entered(body):
	if body.name == "player":
		print("si")
		speed = speed * 2.1



func _on_area_ataque_body_exited(body):
	if body == jugador:
		speed = speed / 1.7


func _on_timer_timeout():
	speed *= 3


func _on_animation_player_2_animation_finished(_morir):
	jugador.puntuacion += 1
	queue_free()


func _on_timer_2_timeout():
	queue_free()


func _on_area_2d_body_exited(body):
	if body == jugador:
		print("jugador fuera")
		player_in = false


func _on_timer_de_ataque_timeout():
	if player_in:
		jugador.vida -= 1
		jugador.puede_ser_golpeado_de_verdad = false
		jugador.puede_ser_golpeado = false
		speed /= 3
		timer_de_velocidad.start()
		timer_de_ataque.start()


