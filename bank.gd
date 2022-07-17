extends Node

var START_COINS = 100

var coins = START_COINS
var elf_cost = 70
var dwarf_cost = 60
	
func can_buy(tower):
	match tower:
		"Dwarf":
			return coins >= dwarf_cost
		"Elf":
			return coins >= elf_cost
