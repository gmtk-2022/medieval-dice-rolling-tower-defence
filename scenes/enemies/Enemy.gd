extends Area2D

export var speed = 300

var town_position
var map_node
var x = 0

var path
var pathCur

func _ready():
	map_node = get_parent().get_parent()
	town_position = (map_node.get_node("Ground").map_to_world(map_node.get_node("Towns").get_used_cells()[0]))
	
	# spawn at starting location
	var starting_tile = (map_node.get_node("StartingTile").get_used_cells()[0])
	print(starting_tile)
	position = map_node.get_node("Ground").map_to_world(starting_tile) #+ map_node.get_node("Ground").cell_size/2
	
	print(position)
	# go to town TODO pathfinding?
	path = map_node.get_node("TowerExclusion").getAStarPath(position, town_position)
	pathCur = 0
	look_at(path[pathCur])

func _on_Enemy_area_entered(area):
	if (area.is_in_group('arrow')):
		area.queue_free()
		queue_free()

func _physics_process(delta):
	position += transform.x * speed * delta
	# Town collision
	var current_tile = map_node.get_node("Towns").world_to_map(position)
	
	if position.distance_to(path[pathCur]) < 10:
		pathCur+=1
		look_at(path[pathCur])
	
	if map_node.get_node("Towns").get_cellv(current_tile) != -1:
		# TODO: lower lives of town or something
		queue_free()
