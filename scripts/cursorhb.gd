extends Node2D

func _process(_delta):
	global_position.x = get_global_mouse_position().x
	global_position.y = get_global_mouse_position().y 
#basically becopmes a cursor thats easier to read
