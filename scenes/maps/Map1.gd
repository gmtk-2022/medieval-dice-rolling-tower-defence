extends Node2D

export (PackedScene) var Arrow

var ENEMY_TYPE = 1
var BIG_ENEMY_TYPE = 2

var waves

func _ready():
	waves = get_waves()


func get_waves():
	# Wave 1
	var wave1 = []
	for i in range(4):
		wave1.append(WaveEnemy.new(0.5, ENEMY_TYPE, 1))
	
	# Wave 2
	var wave2 = []
	for i in range(6):
		var type = ENEMY_TYPE
		var health = 1
		if (i == 5):
			type = BIG_ENEMY_TYPE
			health = 2
		wave2.append(WaveEnemy.new(0.3, type, health))
	
	# Wave 3
	var wave3 = []
	for i in range(12):
		var type = ENEMY_TYPE
		var health = 1
		if ((i + 2) % 3 == 0):
			type = BIG_ENEMY_TYPE
			health = 2
		wave3.append(WaveEnemy.new(0.3, type, health))
	
	# Wave 4
	var wave4 = []
	for i in range(20):
		var type = ENEMY_TYPE
		var health = 1
		if ((i + 2) % 3 == 0):
			type = BIG_ENEMY_TYPE
			health = 2
		wave4.append(WaveEnemy.new(0.3, type, health))
	
	# Wave 5
	var wave5 = []
	for i in range(30):
		var type = ENEMY_TYPE
		var health = 1
		if ((i + 1) % 2 == 0):
			type = BIG_ENEMY_TYPE
			health = 2
		if (i > 24):
			type = BIG_ENEMY_TYPE
			health = 3
		wave5.append(WaveEnemy.new(0.3, type, health))
	
	# Wave 5
	var wave6 = []
	for i in range(40):
		var type = BIG_ENEMY_TYPE
		var health = 2
		if ((i + 3) % 4 == 0):
			health = 3
		wave6.append(WaveEnemy.new(0.3, type, health))
	
	return [wave1, wave2, wave3, wave4, wave5, wave6]

func _on_Elf_fire(elf_position, target_position):
	var arrow = Arrow.instance()
	add_child(arrow)
	arrow.position = elf_position
	arrow.look_at(target_position)
