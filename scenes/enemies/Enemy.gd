extends PathFollow2D


signal damage_town(damage)
signal died()

export var attack_damage = 20
var coin_value = 10

export var speed = 300
export var health = 1
onready var start_health = health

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
	position = map_node.get_node("Ground").map_to_world(starting_tile) #+ map_node.get_node("Ground").cell_size/2
	
	# go to town TODO pathfinding?
	path = map_node.get_node("TowerExclusion").getAStarPath(position, town_position)
	pathCur = 0
	look_at(path[pathCur])
	get_node("SpriteNode").rotation_degrees = -self.rotation_degrees


func _on_Enemy_area_entered(area):
	if (area.is_in_group('arrow')):
		area.queue_free()
	
	if (area.is_in_group("arrow") || area.is_in_group("dwarf")):
		health -= 1
		if start_health > 1:
			get_node("SpriteNode/HealthBar").value = (health*100)/start_health

func _physics_process(delta):
	if health <= 0:
		Bank.coins += int(float(coin_value) * (1.0+(float(start_health)-1.0)/2.0))
		die()
	position += transform.x * speed * delta
	# Town collision
	var current_tile = map_node.get_node("Towns").world_to_map(position)
	
	if position.distance_to(path[pathCur]) < 10:
		pathCur+=1
		look_at(path[pathCur])
		get_node("SpriteNode").rotation_degrees = -self.rotation_degrees
	
	if map_node.get_node("Towns").get_cellv(current_tile) != -1:
		emit_signal("damage_town", attack_damage)
		die()


func die():
	queue_free()
	emit_signal("died")


func _on_WalkingSound_finished():
	yield(get_tree().create_timer(0.3), "timeout")
	$WalkingSound.play()
