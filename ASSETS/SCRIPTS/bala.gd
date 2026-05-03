extends CharacterBody2D


@onready var colision = $CollisionShape2D
@onready var timer2 = $Timer2

func _ready():
	var timer = $Timer
	timer.start()

func _physics_process(_delta):
	move_and_slide()


func _on_timer_timeout():
	queue_free()



func _on_area_2d_area_entered(_area):
	timer2.start()


func _on_timer_2_timeout():
	queue_free()
