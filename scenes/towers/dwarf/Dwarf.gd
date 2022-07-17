extends Node2D

var initialHealth = 4
var health = initialHealth


func _on_Area2D_area_entered(area):
	if area.is_in_group("enemy"):
		$FightSound.play()
		health -= 1
		get_node("HealthBar").value = (health*100/initialHealth)
		if(health == 0):
			queue_free()
