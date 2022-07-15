extends PathFollow2D


export var run_speed = 20


func _process(delta):
	set_offset(get_offset() + run_speed * delta)
