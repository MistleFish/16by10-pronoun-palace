extends "res://source/autoload/game.gd"

const MOVE_DOWN_BY = 30

func movethingdown(thing):
	thing.position.y += MOVE_DOWN_BY

func _ready():
	super._ready()
	#do nothing if not enabled...
	if not SIXTEENTENMod.ISSIXTEENTEN:
		return
	#move spells down when loading that scene
	main_scene_loaded.connect(func():
		movethingdown(main.find_child("SpellContainer"))
		movethingdown(main.find_child("SubmitButton"))
		movethingdown(main.find_child("PauseButton"))
		movethingdown(main.find_child("PauseMenu"))
		#movethingdown(main.find_child("SettingsMenu"))
	)
