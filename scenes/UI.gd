extends CanvasLayer


export (PackedScene) var Elf
export (PackedScene) var Dwarf


func set_tower_preview(tower_type, mouse_position):
	var drag_tower
	
	if tower_type == "Elf":
		drag_tower = Elf.instance()
	elif tower_type == "Dwarf":
		drag_tower = Dwarf.instance()
	
	drag_tower.set_name("DragTower")
	drag_tower.modulate = Color("ad54ff3c")
	
	var control = Control.new()
	control.add_child(drag_tower, true)
	control.rect_position = mouse_position
	control.set_name("TowerPreview")
	add_child(control)
	move_child(get_node("TowerPreview"), 0)


func update_tower_preview(new_position, color):
	get_node("TowerPreview").rect_position = new_position
	if get_node("TowerPreview/DragTower").modulate != Color(color):
		get_node("TowerPreview/DragTower").modulate = Color(color)


func update_health_bar(health):
	$HUD/InfoBar/H/HealthBar/Tween.interpolate_property(
		$HUD/InfoBar/H/HealthBar,
		'value',
		$HUD/InfoBar/H/HealthBar.value,
		health, 0.1, Tween.TRANS_LINEAR,
		Tween.EASE_IN_OUT
	)
	$HUD/InfoBar/H/HealthBar/Tween.start()
