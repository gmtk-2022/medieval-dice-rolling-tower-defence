extends PathFollow2D


export var run_speed = 100


func _process(delta):
	set_offset(get_offset() + run_speed * delta)
	
	if (unit_offset == 1):
		queue_free()


func _on_Enemy_area_entered(area):
	if (area.is_in_group('arrow')):
		area.queue_free()
		queue_free()
