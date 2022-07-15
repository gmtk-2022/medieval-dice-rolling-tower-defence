extends Node2D


export (PackedScene) var Arrow


func _on_EnemySpawnTimer_timeout():
	$Path.spawn_enemy()


func _on_Elf_fire(elf_position, target_position):
	var arrow = Arrow.instance()
	add_child(arrow)
	arrow.position = elf_position
	arrow.look_at(target_position)
