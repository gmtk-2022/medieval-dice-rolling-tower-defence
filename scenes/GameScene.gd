extends Node2D


export (PackedScene) var Elf
export (PackedScene) var Dwarf

export (PackedScene) var Spinner

export (PackedScene) var Enemy


signal game_finished(result)

var map_node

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
	#spawn_spinners()
	start_next_wave()


func _process(delta):
	if build_mode:
		update_tower_preview()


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
	spin_spinners()
	yield(get_tree().create_timer(3), "timeout")
	block_spinner_paths()
	var wave_data = get_wave_data()
	spawn_enemies(wave_data)


func get_wave_data():
	var wave_data = [0.8, 0.3, 0.8, 0.3, 0.8, 0.3, 0.8, 0.3, 0.8, 0.3] # two enemies, and their spawn delay
	current_wave += 1
	enemies_in_wave = wave_data.size()
	return wave_data

func spin_spinners():
	for i in map_node.get_node("Spinners").get_children():
		i.spin()
		#Todo animation???

func block_spinner_paths():
	for i in map_node.get_node("Spinners").get_children():
		print("Blocking paths for spinner")
		print(i.rotation_degrees)
		print(i.position)
		for dir in i.directions:
			if i.rotation_degrees != dir:
				match dir:
					0:
						map_node.get_node("TowerExclusion").occupyAStarCell(i.position+Vector2(0,-128))
					90:
						map_node.get_node("TowerExclusion").occupyAStarCell(i.position+Vector2(128,0))
					180:
						map_node.get_node("TowerExclusion").occupyAStarCell(i.position+Vector2(0,128))
					270:
						map_node.get_node("TowerExclusion").occupyAStarCell(i.position+Vector2(-128,0))
				

func spawn_enemies(wave_data):
	for i in wave_data:
		var new_enemy = Enemy.instance()
		new_enemy.connect("damage_town", self, "on_damage_town")
		map_node.get_node("Enemies").add_child(new_enemy, true)
		yield(get_tree().create_timer(0.7), "timeout")


func on_damage_town(damage):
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
		
		
		
		new_tower.position = build_location
		map_node.get_node("Towers").add_child(new_tower, true)

