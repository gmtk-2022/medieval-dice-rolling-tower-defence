extends Node2D


export var directions = []


func _ready():
	randomize()


func spin():
	$Tween.interpolate_property(
		self,
		"rotation_degrees",
		rotation_degrees,
		directions[randi() % directions.size()],
		2.5,
		Tween.TRANS_ELASTIC,
		Tween.EASE_IN
	)
	
	$Tween.start()
