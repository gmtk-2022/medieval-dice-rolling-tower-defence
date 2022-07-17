extends Node2D


export (PackedScene) var Arrow

var waves = [
	[0.8, 0.3, 0.8, 0.3],
	[0.3, 0.3, 0.8, 0.3, 0.6, 0.3, 0.8],
	[0.8, 0.3, 0.8, 0.3, 0.8, 0.3, 0.8, 0.3, 0.8, 0.3],
]


func _on_Elf_fire(elf_position, target_position):
	var arrow = Arrow.instance()
	add_child(arrow)
	arrow.position = elf_position
	arrow.look_at(target_position)
