extends Camera2D

var moverse_al_jugador : bool = false
@onready var player = $"../player"
@onready var timer : Timer = $Timer
# Called when the node enters the scene tree for the first time.
var ss_frecuencia : float = 1.5
var can_screen_shake : bool = false

func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var direccion = player.position - position
	if moverse_al_jugador == true and player.esta_corriendo == true:
		position += direccion * delta * 2.6 * 1.1
	elif moverse_al_jugador == true and not player.esta_corriendo:
		position += direccion * delta * 2.6
	
	
	if can_screen_shake:
		screen_shake(ss_frecuencia)
	else:
		offset = Vector2.ZERO


func screen_shake(frecuencia):
	offset = Vector2(randf_range(-1.0,1.0) * frecuencia, randf_range(-1.0,1.0) * frecuencia)


func _on_area_2d_body_exited(body):
	if body.name == "player":
		moverse_al_jugador = true


func _on_area_2d_body_entered(body):
	if body.name == "player":
		moverse_al_jugador = false




func _on_timer_timeout():
	can_screen_shake = false
