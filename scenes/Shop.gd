extends VBoxContainer


func _ready():
	$Dwarf/HBoxContainer/Label.text = "$" + str(Bank.dwarf_cost)
	$Elf/HBoxContainer/Label.text = "$" + str(Bank.elf_cost)
