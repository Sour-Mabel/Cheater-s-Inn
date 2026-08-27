extends Node2D
var passvar = preload("res://scripts/passbutton.gd")
var spritecursor: Sprite2D
var clawsprite: Sprite2D
var keepitthatway = false

func _process(_delta):
	global_position.x = get_global_mouse_position().x
	global_position.y = get_global_mouse_position().y 
	if passvar.battlephase == true and keepitthatway == false:
		clawsprite = Sprite2D.new()
		clawsprite.texture = load("res://sprites/attackcursorsprite.png")
		clawsprite.name = "claw"
		self.add_child(clawsprite)
		clawsprite.z_index = 6
		keepitthatway = true
	if passvar.battlephase == false:
		if has_node("claw"):
			clawsprite.queue_free()
			keepitthatway = false
#basically becopmes a cursor thats easier to read
