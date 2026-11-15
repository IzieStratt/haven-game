extends Label

func _process(_delta):
	text = "Time: " + str(Global.seconds()) + "s\nBumps: " + str(Global.bumps)
