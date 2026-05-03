extends Control

@onready var timer : Timer = $Timer
@onready var label : Label = $Label
@onready var animation_player : AnimationPlayer = $AnimationPlayer
var readi : bool = false
var redi : bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	label.text = str(round(timer.time_left))
	
	if Input.is_action_just_pressed("continuar_htp"):
		if redi != true:
			animation_player.play("desv")
			readi = true


func _on_animation_player_animation_finished(_anim_name):
	get_tree().change_scene_to_file("res://ASSETS/SCENES/lvl1.tscn")


func _on_timer_timeout():
	if readi != true:
		redi = true
		animation_player.play("desv")
