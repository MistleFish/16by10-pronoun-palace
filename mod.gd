extends Mod

class_name SIXTEENTENMod

static var ISSIXTEENTEN:bool = false

func _ready():
	sixteenten()

func sixteenten():
	var args: PackedStringArray = OS.get_cmdline_args()
	#if we wanna force ignore sixteenten then we just dont do it...
	if "-ignoresixteenten" in args:
		return
	var woaImRoot = get_tree().root
	#this'll fix it to :10 ratio.
	woaImRoot.content_scale_size.y = 300
	ISSIXTEENTEN = true
	print("uhh i think we kinda did??")
