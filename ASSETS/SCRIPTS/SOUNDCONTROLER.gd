extends Node2D
@onready var ambiental = $AMBIENTAL

# Called when the node enters the scene tree for the first time.
func _ready():
	if General.sonido == true:
		ambiental.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if General.sonido == true:
		if not ambiental.playing:
			ambiental.play()
