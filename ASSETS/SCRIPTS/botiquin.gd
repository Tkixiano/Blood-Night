extends Area2D

var jugador
var can_heal : bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	jugador = get_tree().get_nodes_in_group("player")[0]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if Input.is_action_just_pressed("usar"):
		if can_heal:
			jugador.vida += 1
			queue_free()


func _on_body_entered(body):
	if body == jugador:
		can_heal = true


func _on_body_exited(body):
	if body == jugador:
		can_heal = false
