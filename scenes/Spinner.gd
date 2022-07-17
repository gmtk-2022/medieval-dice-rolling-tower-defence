extends Node2D


export var directions = []

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func spin():
	self.rotation_degrees = directions[randi() % directions.size()]

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
