extends Node2D

var initialHealth = 4
var health = initialHealth

func _on_Area2D_area_entered(area):
	if area.is_in_group("enemy"):
		health -= 1
<<<<<<< HEAD
=======
		get_node("HealthBar").value = (health*100/initialHealth)
>>>>>>> 7eeee7d35b9137dacc3263f1053b3dde39dd9242
		if(health == 0):
			queue_free()
