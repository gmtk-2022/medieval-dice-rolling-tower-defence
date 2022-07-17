extends Node2D


export (PackedScene) var Elf
export (PackedScene) var Dwarf

export (PackedScene) var Spinner

export (PackedScene) var Enemy
export (PackedScene) var BigEnemy


signal game_finished(result)

var map_node

var is_spinning = false
var played_wave_complete_sound = true

var build_mode = false
var build_valid = false
var build_tile
var build_location
var build_type

var current_wave = 0
var enemies_in_wave = 0

var base_health = 100
var town_position


func _ready():
	map_node = $Map1
	for i in get_tree().get_nodes_in_group("build_buttons"):
		i.connect("pressed", self, "initiate_build_mode", [i.get_name()])


func _process(delta):
	if build_mode:
		update_tower_preview()
	
	if is_spinning:
		$UI/HUD/InfoBar/H/NextWaveButton.disabled = true
	elif enemies_in_wave == 0:
		$UI/HUD/InfoBar/H/NextWaveButton.visible = true
		if not played_wave_complete_sound:
			$WaveCompleteSound.play()
			played_wave_complete_sound = true
	else:
		$UI/HUD/InfoBar/H/NextWaveButton.disabled = false
		$UI/HUD/InfoBar/H/NextWaveButton.visible = false


func _unhandled_input(event):
	if event.is_action_released("ui_cancel") and build_mode:
		cancel_build_mode()
	if event.is_action_released("ui_accept") and build_mode:
		verify_and_build()
		cancel_build_mode()

##
## Wave Functions
##
func start_next_wave():
	is_spinning = true
	if len(map_node.waves) == current_wave:
		emit_signal("game_finished", true)
	spin_spinners()
	yield(get_tree().create_timer(3), "timeout")
	set_spinner_paths()
	is_spinning = false
	played_wave_complete_sound = false
	var wave_data = get_wave_data()
	spawn_enemies(wave_data)


func get_wave_data():
	var wave_data = map_node.waves[current_wave]
	current_wave += 1
	enemies_in_wave = wave_data.size()
	return wave_data


func spin_spinners():
	for i in map_node.get_node("Spinners").get_children():
		i.spin()


func get_position_from_rotation(dir, spinner_position):
	match dir:
		0:
			return spinner_position + Vector2(0,-128)
		90:
			return spinner_position + Vector2(128,0)
		180:
			return spinner_position + Vector2(0,128)
		270:
			return spinner_position + Vector2(-128,0)


func set_spinner_paths():
	var path = map_node.get_node("TowerExclusion")
	for i in map_node.get_node("Spinners").get_children():
		path.freeAStarCell(get_position_from_rotation(int(i.rotation_degrees), i.position))
		for dir in i.directions:
			if i.rotation_degrees != dir:
				path.occupyAStarCell(get_position_from_rotation(dir, i.position))


func spawn_enemies(wave_data):
	var ind = 1
	for i in wave_data:
		var new_enemy = null
		
		if i.scene == map_node.BIG_ENEMY_TYPE: 	# for now every 5th ememy is big
			new_enemy = BigEnemy.instance()
		else:
			new_enemy = Enemy.instance()
		
		new_enemy.health = i.health
		new_enemy.connect("damage_town", self, "on_damage_town")
		new_enemy.connect("died", self, "on_enemy_died")
		map_node.get_node("Enemies").add_child(new_enemy, true)
		ind += 1
		yield(get_tree().create_timer(i.offset), "timeout")


func on_enemy_died():
	enemies_in_wave -= 1


func on_damage_town(damage):
	$DamageTownSound.play()
	base_health -= damage
	if base_health <= 0:
		emit_signal("game_finished", false)
	else:
		$UI.update_health_bar(base_health)


##
## Building Functions
##

func initiate_build_mode(tower_type):
	if build_mode:
		cancel_build_mode()
	build_type = tower_type
	build_mode = true
	$UI.set_tower_preview(build_type, get_global_mouse_position())


func update_tower_preview():
	var mouse_position = get_global_mouse_position()
	var current_tile = map_node.get_node("TowerExclusion").world_to_map(mouse_position)
	var tile_position =  map_node.get_node("TowerExclusion").map_to_world(current_tile)
	build_location = tile_position + map_node.get_node("Ground").cell_size/2
	
	if map_node.get_node("TowerExclusion").get_cellv(current_tile) == -1:
		build_valid = build_type != "Dwarf" && Bank.can_buy(build_type)
	elif map_node.get_node("TowerExclusion").get_cellv(current_tile) == 0:
		build_valid = false
	else:
		build_valid = build_type == "Dwarf" && Bank.can_buy(build_type)
	
	if(build_valid):
		$UI.update_tower_preview(build_location, "ad54ff3c")
		build_tile = current_tile
	else:
		$UI.update_tower_preview(build_location, "adff4545")


func cancel_build_mode():
	build_mode = false
	build_valid = false
	get_node("UI/TowerPreview").free()


func verify_and_build():
	if build_valid:
		var new_tower
		if build_type == "Elf":
			
			new_tower = Elf.instance()
			new_tower.connect("fire", map_node, "_on_Elf_fire")
			new_tower.get_node("ScanArea").set_visible(false)
			Bank.coins -= Bank.elf_cost
			map_node.get_node("TowerExclusion").set_cellv(build_tile, 12) # Tile 12 is platform
		elif build_type == "Dwarf":
			new_tower = Dwarf.instance()
			Bank.coins -= Bank.dwarf_cost
			new_tower.get_node("Area2D").set_monitoring(true)
			new_tower.get_node("Area2D").set_monitorable(true)
		
		$CoinSound.play()
		
		new_tower.position = build_location
		map_node.get_node("Towers").add_child(new_tower, true)
