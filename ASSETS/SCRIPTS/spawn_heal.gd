extends Node2D

@onready var timer : Timer = $Timer
@onready var random_pos_timer : Timer = $posicion_random

var cura = load("res://ASSETS/SCENES/botiquin.tscn")

var can_spawn : bool = true
var cant : int = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	random_pos_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if can_spawn:
		aparecer_cura()
		timer.start()
		can_spawn = false


func aparecer_cura():
	var heal
	heal = cura.instantiate()
	heal.position = position
	add_sibling.call_deferred(heal)


func _on_timer_timeout():
	if cant == 0:
		aparecer_cura()


func _on_area_2d_area_entered(_area):
	cant += 1


func _on_area_2d_area_exited(_area):
	cant -= 1


func _on_posicion_random_timeout():
	global_position = Vector2(randi_range(0,4000), randi_range(0, 1400))
	random_pos_timer.start()
