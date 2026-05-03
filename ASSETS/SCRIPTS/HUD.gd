extends CanvasLayer

@onready var cargador_pistola : AnimatedSprite2D = $cargador_pistola
@onready var player = $"../player"
@onready var corazon_1 = $Corazon_1
@onready var corazon_2 = $Corazon_2
@onready var corazon_3 = $Corazon_3
@onready var HUD_animaciones = $AnimationPlayer
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("disparo") and player.puede_disparar:
		cargador_pistola.frame += 1
	if player.contador_de_balas == player.BALAS_PISTOLA_MAX:
		cargador_pistola.frame = 0
	
	if player.vida == 3:
		corazon_1.play("alive")
		corazon_2.play("alive")
		corazon_3.play("alive")
	if player.vida == 2:
		corazon_1.play("alive")
		corazon_2.play("alive")
		corazon_3.play("died")
	if player.vida == 1:
		corazon_1.play("alive")
		corazon_2.play("died")
		corazon_3.play("died")
	if player.vida == 0:
		corazon_1.play("died")
		corazon_2.play("died")
		corazon_3.play("died")
