extends Area2D

var spritegrid: Sprite2D
var datavar2 = preload("res://scripts/datathinker.gd")
var dragvar = preload("res://scripts/carddrag.gd")
var makervar2 = preload("res://scripts/cardmaker.gd")
var oppvar2 = preload("res://scripts/oppgrids.gd")
var uivar3 = preload("res://scripts/uiingame.gd")
var passvar4 = preload("res://scripts/passbutton.gd")
var playerhealthvar = preload("res://scripts/playershealth.gd")
var set1cardsvar = preload("res://scripts/individualcardscripts/set1cards.gd")
var attackedcardwhich
var damagedone
var gridno = 1
static var allgrids: Array
static var gridhover
static var oppgridplay
static var anyoneattacking = 0
var selfnamelol
var hoveringovergrid
var amiattacking = 0
var attacknumber: int
var attackmodifier: int
var healthnumber: int
var healthmodifier: int
var damage: int
var delaynumber: int
var delaymodifier: int
var newtexture
var attackart
var attacktext
var healthart
var healthtext
var delayart
var delaytext
var cardhere = false
var arrowontop: Sprite2D
var arrowontop2: Sprite2D
var closeitout = true
static var choosingattackers = 0
var attackedyet
static var attackerpicked
var currentrow
static var attackingrow
static var myselfandi
static var pingupdateoncardsforopp
static var gridname
var pingupdateoncards
static var choicemaker = 0
static var choicemade
static var targetchosen = "lol"
var maxhealth
var thiscardsid = 0
var killscript
var ttvar = preload("res://scripts/tooltip.gd")
var critical = 0
var flying = false
static var attackerisflying = false
static var targetid
static var cardheretotarget
static var spellidnew

func _ready() -> void:
	Datathinker.choicetargettingopp.connect(updateoppcardtargeted)
	for i in (8):
		if gridno in allgrids:
			gridno += 1
		else:
			allgrids.append(gridno)
			break
	amiattacking = 0
	if self.name == "indigrid1" or self.name == "indigrid5":
		currentrow = 1
	if self.name == "indigrid2" or self.name == "indigrid6":
		currentrow = 2
	if self.name == "indigrid3" or self.name == "indigrid7":
		currentrow = 3
	if self.name == "f indigrid4" or self.name == "f indigrid8":
		currentrow = 4


func _enter_tree() -> void:
	await get_tree().process_frame
	_create_hitbox()
	_create_art()

func _create_hitbox() -> void:
	var colshape = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(40, 40)
	colshape.shape = rect
	self.add_child(colshape)

func _create_art() -> void:
	spritegrid = Sprite2D.new()
	spritegrid.texture = load("res://icon.svg")
	spritegrid.name = "gridbase"
	self.add_child(spritegrid)

func _process(_d) -> void:
	diesfocringe()
	cardplaced()
	cardattacked()
	playerattacked()
	whenattacking()
	reseteverything()
	highlightornot()
	updatecards()

func updateoppcardtargeted() -> void:
	if oppvar2.targetchosenopp in self.name:
		if cardhere == true:
			maxhealth = int(datavar2.statsnstuff[targetid][4])
			cardheretotarget = true
		else:
			cardheretotarget = false
		set1cardsvar.targettile = self
		oppvar2.choicemadeopp = true

func updatecards() -> void:
	if pingupdateoncards == true and cardhere == true:
		myselfandi = null
		await get_tree().create_timer(0.05).timeout
		healthtext.text = str(healthnumber)
		attacktext.text = str(attacknumber)
		delaytext.text = str(delaynumber)
		self.pingupdateoncards = false

func reseteverything() -> void:
	if passvar4.battlephase == false:
		amiattacking = 0
		choosingattackers = 0
		self.attackedyet = false

func whenattacking() -> void:
	if passvar4.battlephase == true:
		if uivar3.delaycounter == delaynumber and cardhere == true:
			if amiattacking == 0:
				self.attackedyet = false
				amiattacking = 1
				choosingattackers += 1
				await get_tree().process_frame
				anyoneattackingopp.rpc() 
				if choosingattackers == 1 and delaynumber != 10:
					if flying == true:
						attackerisflying = true
					attackingrow = currentrow
					attackerpicked = true
					self.attackedyet = true
					createarrowontop2()
					oppvar2.damage = attacknumber
					playerhealthvar.damagetakenopp = attacknumber + critical

func diesfocringe() -> void:
	if self.healthnumber <= 0 and cardhere == true: 
		if uivar3.delaycounter != delaynumber:
			_deleteeverything()
			killscript = true
			cardhere = false
			_create_art()

func playerattacked() -> void:
	if playerhealthvar.switchattack == true:
		removearrowcons()
		if choosingattackers == 1 and self.cardhere == true and self.attackedyet == false and attackedyet == false and uivar3.delaycounter == delaynumber and delaynumber != 10:
			if flying == true:
				attackerisflying = true
			attackingrow = currentrow
			createarrowontop2()
			oppvar2.damage = attacknumber
			self.attackedyet = true
			attackerpicked = true
			playerhealthvar.damagetakenopp = attacknumber + critical
		await get_tree().process_frame
		playerhealthvar.switchattack = false

func cardattacked() -> void:
	if oppvar2.pingdamage == true:
		removearrowcons()
		if choosingattackers == 1 and self.cardhere == true and self.attackedyet == false and attackedyet == false and uivar3.delaycounter == delaynumber and delaynumber != 10:
			if flying == true:
				attackerisflying = true
			attackingrow = currentrow
			createarrowontop2()
			oppvar2.damage = attacknumber
			self.attackedyet = true
			attackerpicked = true
			playerhealthvar.damagetakenopp = attacknumber + critical
		if not multiplayer.has_multiplayer_peer():
			return
		if multiplayer.multiplayer_peer.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED:
			return
		attackedcardwhich = oppvar2.attackedcardwhich2
		damagedone = oppvar2.damagedone2
		takedamage.rpc(attackedcardwhich, damagedone)
		await get_tree().process_frame
		oppvar2.pingdamage = false

func cardplaced() -> void:
	if gridhover == self.name and dragvar.placed == true and cardhere == false:
		critical = 0
		_makeartofcard()
		_makeattack()
		_makehealth()
		_makedelay()
		assigncardscript()
		choicemade = false
		dragvar.placed = false
		oppgridplay = true
		await get_tree().process_frame
		oppgridplay = false
		cardhere = true
	

func highlightornot()-> void:
	if self.attackedyet == true and cardhere == true:
		newtexture.modulate = Color(0.5,0.5,0.5, 1)
	if self.attackedyet == false and cardhere == true:
		newtexture.modulate = Color(1,1,1,1)

func removearrowcons() -> void:
	if has_node("differenttypeofarrow"):
		self.arrowontop2.queue_free()

func createarrowontop() -> void:
	arrowontop = Sprite2D.new()
	arrowontop.texture = preload("res://sprites/arrowmarker.png")
	arrowontop.name = "arrowontopofgrid"
	add_child(arrowontop)

func createarrowontop2() -> void:
	arrowontop2 = Sprite2D.new()
	arrowontop2.texture = preload("res://sprites/arrowmarker.png")
	arrowontop2.name = "differenttypeofarrow"
	add_child(arrowontop2)

func _input(event) -> void:
	if event.is_action_pressed("drag"):
		if choosingattackers > 1 and hoveringovergrid == true and attackedyet == false and uivar3.delaycounter == delaynumber:
			if flying == true:
				attackerisflying = true
			attackingrow = currentrow
			createarrowontop2()
			oppvar2.damage = attacknumber
			self.attackedyet = true
			attackerpicked = true
			playerhealthvar.damagetakenopp = attacknumber + critical
		if choicemaker != 0 and hoveringovergrid == true:
			set1cardsvar.targettile = self
			if cardhere == true:
				maxhealth = int(datavar2.statsnstuff[thiscardsid][4])
				cardheretotarget = true
			else:
				cardheretotarget = false
			choicemade = true
			choicemaker -= 1
			spellidnew = makervar2.spellid
			choicemadefortheopp.rpc(thiscardsid, spellidnew)
	if event.is_action_pressed("rightclick") and cardhere == true and dragvar.tooltipready == true and hoveringovergrid == true:
		Datathinker.tooltip()
		ttvar.ttid = self.thiscardsid
		dragvar.tooltipready = false

@rpc("any_peer","reliable")
func choicemadefortheopp(thiscardsid, spellidnew) -> void:
	oppvar2.targetid = thiscardsid
	makervar2.spellid = spellidnew
	targetchosen = self.name
	Datathinker.choicetargettingfunc()

func _on_area_entered(cursor:Area2D):
	if cursor.name == "cursor" :
		hoveringovergrid = true
		if choosingattackers > 1 and attackedyet == false and uivar3.delaycounter == delaynumber:
			createarrowontop()
		if choicemaker != 0:
			createarrowontop()

func _on_area_exited(cursor:Area2D):
	if cursor.name == "cursor":
		hoveringovergrid = false
		if has_node("arrowontopofgrid"):
			arrowontop.queue_free()

@rpc("any_peer","call_local","reliable")
func anyoneattackingopp() -> void:
	anyoneattacking += 1

func _makeartofcard() -> void:
	if has_node("gridbase"):
		spritegrid.queue_free()
	newtexture = Sprite2D.new()
	newtexture.texture = load(datavar2.statsnstuff[makervar2.placedid][7])
	self.add_child(newtexture)

func _deleteeverything() -> void:
	self.attackart.queue_free()
	self.attacktext.queue_free()
	self.healthart.queue_free()
	self.healthtext.queue_free()
	self.delayart.queue_free()
	self.delaytext.queue_free()
	self.newtexture.queue_free()

@rpc("any_peer", "reliable")
func takedamage(attackedcardwhich, damagedone) -> void:
	if attackedcardwhich in self.name and cardhere == true:
		self.healthnumber -= damagedone
		self.healthtext.text = str(self.healthnumber)

func _makeattack() -> void:
	attackart = Sprite2D.new()
	attackart.texture = preload("res://sprites/attack.png")
	self.add_child(attackart)
	self.attacktext = Label.new()
	self.attacknumber = int(datavar2.statsnstuff[makervar2.placedid][3]) + attackmodifier
	self.attacktext.text = str(attacknumber)
	self.attacktext.position = Vector2(-65, 63)
	self.attacktext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(attacktext)

func _makehealth() -> void:
	healthart = Sprite2D.new()
	healthart.texture = preload("res://sprites/health.png")
	self.add_child(healthart)
	self.healthnumber = int(datavar2.statsnstuff[makervar2.placedid][4]) + healthmodifier - damage
	self.healthtext = Label.new()
	self.healthtext.text = str(self.healthnumber)
	self.healthtext.position = Vector2(-5, 63)
	self.healthtext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(healthtext)

func _makedelay() -> void:
	delayart = Sprite2D.new()
	delayart.texture = preload("res://sprites/delay.png")
	self.add_child(delayart)
	self.delaytext = Label.new()
	self.delaynumber = int(datavar2.statsnstuff[makervar2.placedid][5]) + delaymodifier
	self.delaytext.text = str(delaynumber)
	self.delaytext.position = Vector2(50, 63)
	self.delaytext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(delaytext)

func assigncardscript() -> void:
	thiscardsid = makervar2.placedid
	var set1script = Node.new()
	oppvar2.myselfandiopp = null
	myselfandi = self
	set1script.script = preload("res://scripts/individualcardscripts/set1cards.gd")
	add_child(set1script)
