extends Path2D


export (PackedScene) var EnemyFollow


func spawn_enemy():
	add_child(EnemyFollow.instance())
