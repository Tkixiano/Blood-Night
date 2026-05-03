extends Node2D

@onready var top1 = $TOP1
@onready var top2 = $TOP2
@onready var top3 = $TOP3
@onready var top4 = $TOP4
@onready var top5 = $TOP5
# Called when the node enters the scene tree for the first time.
func _ready():
	if General.top != null and General.name_top != null:
		top1.text = str(General.name_top[0]) + "     " + str(General.top[0])
		top2.text = str(General.name_top[1]) + "     " + str(General.top[1])
		top3.text = str(General.name_top[2]) + "     " + str(General.top[2])
		top4.text = str(General.name_top[3]) + "     " + str(General.top[3])
		top5.text = str(General.name_top[4]) + "     " + str(General.top[4])
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
