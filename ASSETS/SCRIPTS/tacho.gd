extends StaticBody2D

var destroy : int = 0
@onready var sonido_golpe = $sonidos/AudioStreamPlayer2D
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if destroy > 4:
		queue_free()


func _on_area_2d_body_entered(body):
	if General.sonido == true:
		sonido_golpe.play()
	body.queue_free()
	destroy += 1
