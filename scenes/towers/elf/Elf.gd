extends Node2D


signal fire(elf_position, target_position)


var target
var can_fire = true


func _physics_process(_delta):
	if target != null:
		look_at(target.global_position)
		if (can_fire):
			fire()


func _on_ScanArea_area_entered(area):
	if area.is_in_group("enemy"):
		target = area


func _on_ScanArea_area_exited(area):
	if area.is_in_group("enemy"):
		target = null


func fire():
	emit_signal("fire", position, target.global_position)
	fire_cooldown()


func fire_cooldown():
	can_fire = false
	$FireCooldown.start()


func _on_FireCooldown_timeout():
	can_fire = true
