extends Node2D


func _on_EnemySpawnTimer_timeout():
	$Path.spawn_enemy()
