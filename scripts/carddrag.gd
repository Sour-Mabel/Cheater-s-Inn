extends Area2D

var drag = false
var drag2 = false
var snap = false
var stuck = false
var cardid = 0
static var placed
static var grididplaced
static var cardnum = 0
var gridvar = preload("res://scripts/indigrid.gd")
var makervar = preload("res://scripts/cardmaker.gd")
var datavar = preload("res://scripts/datathinker.gd")
var uivar = preload("res://scripts/uiingame.gd")
var passvar2 = preload("res://scripts/passbutton.gd")
var ttvar = preload("res://scripts/tooltip.gd")
static var decklist: Array = ["0","0","0","0","0","0","0","0","0","0","0","0"]
var ogposx
var ogposy
var xposthing = 1
static var openslots: Array
static var tooltipready = true
static var cardtype

func _ready() -> void:
	for i in (10):
		if xposthing in openslots:
			xposthing += 1
		else:
			openslots.append(xposthing)
			self.position.x = (100*xposthing) + 300
			break
	z_index = 2
	ogposx = global_position.x
	ogposy = global_position.y
	self.name = "card"
	await get_tree().process_frame
	cardid = int(decklist[cardnum])
	cardnum += 1
	_create_art()
	_createcost()
	_activate()
	_create_hitbox()
	if not multiplayer.has_multiplayer_peer():
		return
	if multiplayer.multiplayer_peer.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED:
		return
	generalcarddraw.rpc(cardid)
#what to do when a card spawns

@rpc("any_peer","call_local","reliable")
func generalcarddraw(cardid) -> void:
	cardtype = datavar.statsnstuff[cardid][6]

func _create_art() -> void:
	var cardart = Sprite2D.new()
	#creates a sprite
	cardart.texture = load(datavar.statsnstuff[cardid][7])
	self.add_child(cardart)
	#puts the sprite as a child of the card
#creates the sprite for the card

func _createcost() -> void:
	var costart = Sprite2D.new()
	costart.texture = preload("res://sprites/cost.png")
	self.add_child(costart)
	var costtext = Label.new()
	costtext.text = datavar.statsnstuff[cardid][2]
	costtext.position = Vector2(-75, -85)
	costtext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(costtext)

func _create_hitbox() -> void:
	var colshape = CollisionShape2D.new()
	#creates a collision shape
	var rect = RectangleShape2D.new()
	#creates a shape
	rect.size = Vector2(80, 80)
	#chooses the size of the sha[e
	colshape.shape = rect
	#changes the shape of the collision to the shape made
	self.add_child(colshape)
	#puts collision shape as a child of the card
#creates the collision for the card

func _activate() -> void:
	set_process(true)
	set_process_input(true)
	self.area_entered.connect(self._on_area_entered)
	self.area_exited.connect(self._on_area_exited)
#activates the code below when created

func _input(event) -> void:
	if event.is_action_pressed("drag") and drag2 == true:
		drag = true
	if event.is_action_released("drag"):
		drag = false
	if event.is_action_pressed("rightclick") and tooltipready == true and drag2 == true:
		Datathinker.tooltip()
		ttvar.ttid = self.cardid
		tooltipready = false
#checks if mouse is clicked

func _on_area_entered(area: Area2D):
	if "f indigrid" in area.name:
		if area.cardhere == false:
			snap = true
			gridvar.gridhover = area.name
	else:
		snap = false
	if area.name == "cursor":
		drag2 = true

#checks if cursor/grid is touching

func _on_area_exited(cursoroff: Area2D):
	if cursoroff.name == "cursor":
		drag2 = false
	if "indigrid" in cursoroff.name:
		snap = false
#checks if cursor/grid is not touching

func _process(_delta):
	if openslots.size() == 8:
		makervar.cannotdraw = true
	else:
		makervar.cannotdraw = false
	if drag == false and uivar.gold >= int(datavar.statsnstuff[cardid][2]) and "spell" in datavar.statsnstuff[cardid][6] and global_position.y <= 300:
			makervar.spellid = cardid
			uivar.gold -= int(datavar.statsnstuff[cardid][2])
			openslots.erase(xposthing)
			Datathinker.spellbeingplayedfunc()
			queue_free()
	if passvar2.playersturn == passvar2.playerno:
		if passvar2.battlephase == false and drag == true and drag2 == true:
			global_position.x = get_global_mouse_position().x
			global_position.y = get_global_mouse_position().y
		else:
			global_position.x = ogposx
			global_position.y = ogposy
		if drag == false and snap == true and uivar.gold >= int(datavar.statsnstuff[cardid][2]) and "spell" not in datavar.statsnstuff[cardid][6]:
			makervar.placedid = cardid
			placed = true
			uivar.gold -= int(datavar.statsnstuff[cardid][2])
			openslots.erase(xposthing)
			queue_free()
