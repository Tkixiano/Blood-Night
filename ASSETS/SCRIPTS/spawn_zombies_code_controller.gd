extends Node2D

var zombie_no_inst = load("res://ASSETS/SCENES/zombie.tscn")
@onready var timer = $Timer
@onready var player = $"../player"


var contador_de_zombies : int
# Called when the node enters the scene tree for the first time.
func _ready():
	timer.start()
	aparecer_zombie()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if player.esta_muerto == true:
		set_process(false)


func aparecer_zombie():
	contador_de_zombies += 1
	var zombie = zombie_no_inst.instantiate()
	zombie.global_position = global_position
	add_sibling.call_deferred(zombie)
	print("zombie spawn")

func _on_timer_timeout():
	aparecer_zombie()
	if timer.wait_time > 2:
		timer.wait_time = timer.wait_time - 2
	timer.start()
