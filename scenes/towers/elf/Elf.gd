extends Node2D


signal fire(elf_position, target_position)


var target_arr = []
var can_fire = true


func _physics_process(_delta):
	if target_arr.size() != 0:
		look_at(target_arr[0].global_position)
		if (can_fire):
			fire()


func _on_ScanArea_area_entered(area):
	if area.is_in_group("enemy"):
		target_arr.append(area)


func _on_ScanArea_area_exited(area):
	if area.is_in_group("enemy"):
		target_arr.remove(target_arr.find(area))


func fire():
	$ArrowShot.play()
	emit_signal("fire", position, target_arr[0].global_position)
	fire_cooldown()


func fire_cooldown():
	can_fire = false
	$FireCooldown.start()


func _on_FireCooldown_timeout():
	can_fire = true
