extends Node2D 

var gridvar2 = preload("res://scripts/indigrid.gd")
var datavar3 = preload("res://scripts/datathinker.gd")
var makervar3 = preload("res://scripts/cardmaker.gd")
var uivar2 = preload("res://scripts/uiingame.gd")
var passvar3 = preload("res://scripts/passbutton.gd")
var set1cardsvar = preload("res://scripts/individualcardscripts/set1cards.gd")
var dragvaropp = preload("res://scripts/carddrag.gd")
var gridhoverforopp
var placedcardoppid = 0
static var mycardid = 0
static var targetid
var newtexture
var attackart
var attacktext
var healthart
var healthtext
var delayart
var delaytext
var spritegrid: Sprite2D
var attacknumber: int
var attackmodifier: int
var healthnumber: int = 1
var healthmodifier: int
static var damage: int
var delaynumber: int
var delaymodifier: int
var attackhover
var helloimplaced = false
static var pingdamage
static var attackedcardwhich2
static var damagedone2
var arrowsprite
var currentrow
static var blockedrows: Array
var pingupdateoncards
static var oppnotlocal = false
static var myselfandiopp
static var choicemadeopp = false
static var shutitdownmark
var maxhealth
var privatecardid
var hoveringingeneral
var ttvar = preload("res://scripts/tooltip.gd")
var killscript
var arrowontop
static var targetchosenopp
static var spellidnew

func _ready() -> void:
	Datathinker.choicetargetting.connect(updateoppcardtargeted)
	helloimplaced = false
	_create_art()
	_create_hitbox()
	if self.name == "indigrid1" or self.name == "indigrid5":
		currentrow = 1
	if self.name == "indigrid2" or self.name == "indigrid6":
		currentrow = 2
	if self.name == "indigrid3" or self.name == "indigrid7":
		currentrow = 3
	if self.name == "indigrid4" or self.name == "indigrid8":
		currentrow = 4

func _create_art() -> void:
	spritegrid = Sprite2D.new()
	spritegrid.texture = load("res://icon.svg")
	spritegrid.name = "gridbase"
	self.add_child(spritegrid)

func _create_hitbox() -> void:
	var colshape = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(40, 40)
	colshape.shape = rect
	self.add_child(colshape)

func updateoppcardtargeted() -> void:
	if self.name in gridvar2.targetchosen:
		if helloimplaced == true:
			maxhealth = int(datavar3.statsnstuff[targetid][4])
			gridvar2.cardheretotarget = true
		else:
			gridvar2.cardheretotarget = false
		set1cardsvar.targettile = self
		choicemadeopp = true

func _process(_d) -> void:
	if gridvar2.oppgridplay == true:
		if not multiplayer.has_multiplayer_peer():
			return
		if multiplayer.multiplayer_peer.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED:
			return
		gridhoverforopp = gridvar2.gridhover
		placedcardoppid = makervar3.placedid
		secondoppvar.rpc(gridhoverforopp, placedcardoppid)
	if self.healthnumber <= 0 and helloimplaced == true: 
		blockedrows.erase(self.currentrow)
		if uivar2.delaycounter != delaynumber:
			_deleteeverything()
			helloimplaced = false
			_create_art()
	updatecardsset1()

func createarrowontop() -> void:
	arrowontop = Sprite2D.new()
	arrowontop.texture = preload("res://sprites/arrowmarker.png")
	arrowontop.name = "arrowontopofgrid"
	add_child(arrowontop)

func updatecardsset1() -> void:
	if pingupdateoncards == true and helloimplaced == true:
		await get_tree().create_timer(0.05).timeout
		healthtext.text = str(healthnumber)
		attacktext.text = str(attacknumber)
		delaytext.text = str(delaynumber)
		pingupdateoncards = false

func _deleteeverything() -> void:
	self.attackart.queue_free()
	self.attacktext.queue_free()
	self.healthart.queue_free()
	self.healthtext.queue_free()
	self.delayart.queue_free()
	self.delaytext.queue_free()
	self.newtexture.queue_free()
	killscript = true

func _on_area_entered(area: Area2D) -> void:
	if area.name == "cursor":
		hoveringingeneral = true
		if passvar3.battlephase == true:
			attackhover = true
		if gridvar2.choicemaker != 0:
			createarrowontop()


func _on_area_exited(cursor: Area2D) -> void:
	if cursor.name == "cursor":
		attackhover = false
		hoveringingeneral = false
		if has_node("arrowontopofgrid"):
			arrowontop.queue_free()


func _input(event) -> void:
	if event.is_action_pressed("drag"):
		if attackhover == true and helloimplaced == true and gridvar2.choosingattackers > 0 and gridvar2.attackerpicked == true:
			attackedcardwhich2 = self.name
			damagedone2 = 0
			damagedone2 = damage
			healthnumber -= damage
			healthtext.text = str(healthnumber)
			pingdamage = true
			gridvar2.choosingattackers -= 1
			dingus.rpc()
			gridvar2.attackerpicked = false
		if gridvar2.choicemaker != 0 and hoveringingeneral == true:
			set1cardsvar.targettile = self
			if helloimplaced == true:
				maxhealth = int(datavar3.statsnstuff[privatecardid][4])
				gridvar2.cardheretotarget = true
			else:
				gridvar2.cardheretotarget = false
			gridvar2.choicemade = true
			gridvar2.choicemaker -= 1
			spellidnew = makervar3.spellid
			choicemadeforhost.rpc(privatecardid, spellidnew)
	if event.is_action_pressed("rightclick") and helloimplaced == true and dragvaropp.tooltipready == true and hoveringingeneral == true:
		Datathinker.tooltip()
		ttvar.ttid = self.privatecardid
		dragvaropp.tooltipready = false

@rpc("any_peer","reliable")
func choicemadeforhost(privatecardid, spellidnew) -> void:
	gridvar2.targetid = privatecardid
	targetchosenopp = self.name
	makervar3.spellid = spellidnew
	Datathinker.choicetargettingoppfunc()


@rpc("any_peer", "call_local","reliable")
func dingus() -> void:
	gridvar2.anyoneattacking -= 1

@rpc("any_peer", "reliable")
func secondoppvar(gridhoverforopp, placedcardoppid) -> void:
	mycardid = placedcardoppid
	choicemadeopp = false
	if self.name in gridhoverforopp:
		privatecardid = placedcardoppid
		blockedrows.append(currentrow)
		if has_node("gridbase"):
			spritegrid.queue_free()
		helloimplaced = true
		newtexture = Sprite2D.new()
		newtexture.texture = load(datavar3.statsnstuff[placedcardoppid][7])
		self.add_child(newtexture)
		_makeattackopp(placedcardoppid)
		_makehealthopp(placedcardoppid)
		_makedelayopp(placedcardoppid)
		_assigncardscript()

func _assigncardscript() -> void:
	var set1script = Node.new()
	oppnotlocal = true
	gridvar2.myselfandi = null
	myselfandiopp = self
	set1script.script = preload("res://scripts/individualcardscripts/set1cards.gd")
	add_child(set1script)


func _makeattackopp(placedcardoppid) -> void:
	attackart = Sprite2D.new()
	attackart.texture = preload("res://sprites/attack.png")
	self.add_child(attackart)
	attacktext = Label.new()
	attacknumber = int(datavar3.statsnstuff[placedcardoppid][3]) + attackmodifier
	attacktext.text = str(attacknumber)
	attacktext.position = Vector2(-65, 63)
	attacktext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(attacktext)

func _makehealthopp(placedcardoppid) -> void:
	healthart = Sprite2D.new()
	healthart.texture = preload("res://sprites/health.png")
	self.add_child(healthart)
	self.healthtext = Label.new()
	self.healthnumber = int(datavar3.statsnstuff[placedcardoppid][4]) + healthmodifier
	self.healthtext.text = str(healthnumber)
	self.healthtext.position = Vector2(-5, 63)
	self.healthtext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(healthtext)

func _makedelayopp(placedcardoppid) -> void:
	delayart = Sprite2D.new()
	delayart.texture = preload("res://sprites/delay.png")
	self.add_child(delayart)
	delaytext = Label.new()
	delaynumber = int(datavar3.statsnstuff[placedcardoppid][5]) + delaymodifier
	delaytext.text = str(delaynumber)
	delaytext.position = Vector2(50, 63)
	delaytext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(delaytext)
