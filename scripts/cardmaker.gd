extends Node2D

var placed = false
var placedid = 0
var grididmaker

func _ready() -> void:
	for i in range(3):
		var newcard = Area2D.new()
		#makes a new area2d node
		newcard.position.x = 600
		newcard.position.y = (i* 200) + 200
		newcard.script = preload("res://scripts/carddrag.gd")
		#places the code inside the area2ds
		self.add_child(newcard)
	for i in range(2):
		var newgrid = Area2D.new()
		grididmaker = i
		newgrid.script = load("res://scripts/indigrid.gd")
		newgrid.position.x = 300
		newgrid.position.y = (i * 175) +50
		self.add_child(newgrid)
	
