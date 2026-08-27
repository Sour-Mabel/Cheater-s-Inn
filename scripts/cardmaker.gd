extends Node2D

static var placed = false
static var placedid = 1
static var myselfandi
var dragvar2 = preload("res://scripts/carddrag.gd")
var passvar9 = preload("res://scripts/passbutton.gd")
static var cannotdraw
static var drawacardmf = 0
static var spellid = 0

func _ready() -> void:
	Datathinker.spellbeingplayed.connect(spellplayed)
	dragvar2.decklist.shuffle()
	for i in range(4):
		var newcard = Area2D.new()
		#makes a new area2d node
		newcard.position.y = 840
		newcard.script = preload("res://scripts/carddrag.gd")
		#places the code inside the area2ds
		self.add_child(newcard)

func spellplayed() -> void:
	var set1script = Node.new()
	set1script.script = preload("res://scripts/individualcardscripts/set1cards.gd")
	add_child(set1script)

func _process(_d) -> void:
	if passvar9.turnstartdraw == true:
		if cannotdraw == false:
			var newgrid = Area2D.new()
			newgrid.position.y = 840
			newgrid.script = preload("res://scripts/carddrag.gd")
			self.add_child(newgrid)
		passvar9.turnstartdraw = false
	if drawacardmf != 0:
		if cannotdraw == false:
			var newgrid = Area2D.new()
			newgrid.position.y = 840
			newgrid.script = preload("res://scripts/carddrag.gd")
			self.add_child(newgrid)
		drawacardmf -= 1
