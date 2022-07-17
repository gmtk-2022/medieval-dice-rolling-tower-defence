extends PathFollow2D


signal damage_town(damage)


var run_speed = 100
var attack_damage = 20


func _physics_process(delta):
	set_offset(get_offset() + run_speed * delta)
	
	if (unit_offset == 1):
		emit_signal("damage_town", attack_damage)
		queue_free()


func _on_Enemy_area_entered(area):
	if (area.is_in_group('arrow')):
		area.queue_free()
		queue_free()
	if(area.is_in_group("dwarf")):
		queue_free()
