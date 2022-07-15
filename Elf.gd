extends Node2D


export (PackedScene) var Arrow


var target
var can_fire = true


func _process(_delta):
	if (target != null):
		look_at(target.global_position)
		if (can_fire):
			fire()


func _on_ScanArea_area_entered(area):
	target = area


func _on_ScanArea_area_exited(_area):
	target = null


func fire():
	print("fire")
	var arrow = Arrow.instance()
	add_child(arrow)
	arrow.look_at(target.global_position)


func fire_cooldown():
	can_fire = false
	$FireCooldown.start()


func _on_FireCooldown_timeout():
	can_fire = true
