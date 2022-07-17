extends Node


export (PackedScene) var MainMenu
export (PackedScene) var GameScene


func _ready():
	load_main_menu()


func load_main_menu():
	$MainMenu/M/H/VB/NewGame.connect("pressed", self, "on_new_game_pressed")
	$MainMenu/M/H/VB/Settings.connect("pressed", self, "on_settings_pressed")
	$MainMenu/M/H/VB/Quit.connect("pressed", self, "on_quit_pressed")
	$Settings/M/H/VB/Back.connect("pressed", self, "on_settings_back_pressed")


func on_new_game_pressed():
	Bank.coins = Bank.START_COINS
	$ButtonClickSound.play()
	$MainMenu.queue_free()
	var game_scene = GameScene.instance()
	game_scene.connect("game_finished", self, "on_game_finished")
	add_child(game_scene)


func on_settings_pressed():
	$ButtonClickSound.play()
	$MainMenu.visible = false
	$Settings.visible = true


func on_settings_back_pressed():
	$ButtonClickSound.play()
	$MainMenu.visible = true
	$Settings.visible = false


func on_quit_pressed():
	$ButtonClickSound.play()
	get_tree().quit()


func on_game_finished(result):
	get_node("GameScene").queue_free()
	var main_menu = MainMenu.instance()
	add_child(main_menu)
	load_main_menu()
