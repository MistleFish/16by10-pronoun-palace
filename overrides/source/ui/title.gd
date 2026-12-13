extends "res://source/ui/title.gd"

const MenuStuffOffset = 30

func movethingdown(thing, tby:float = 1):
	thing.position.y += MenuStuffOffset*tby
#hackity hack hack but dont nworry im a cat its okay
var settingsMenuBeenMovedDown:bool = false

func _ready():
	super._ready()
	if not SIXTEENTENMod.ISSIXTEENTEN:
		return
	#print("im running. i know it!")
	var selParent:Control = get_parent()
	var theHUD:CanvasLayer = selParent.find_child("HUD")
	for child in theHUD.get_children(true):
		if "position" in child:
			child.position.y += MenuStuffOffset
	movethingdown(selParent.find_child("DifficultySelector"))
	var settingsButton:Control = selParent.find_child("SettingsButton")
	settingsButton.pressed.connect(func():
		if not settingsMenuBeenMovedDown:
			movethingdown(selParent.find_child("SettingsMenu"))
			settingsMenuBeenMovedDown = true
	)
	#var settingMenu:Control = selParent.find_child("SettingsMenu")
	#settingMenu.position.y += MenuStuffOffset
	#movethingdown(selParent.find_child("SettingsMenu"), 2)
