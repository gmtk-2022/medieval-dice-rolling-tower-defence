extends Area2D


func _on_Enemy_area_entered(area):
	if (area.is_in_group('arrow')):
		area.queue_free()
		queue_free()
