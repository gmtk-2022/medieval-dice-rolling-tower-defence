extends Node2D

var health = 4

func _on_Area2D_area_entered(area):
	if area.is_in_group("enemy"):
		health -= 1
		print("take damage")
		if(health == 0):
			queue_free()
