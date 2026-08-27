extends Node

var dragvarset1 = preload("res://scripts/carddrag.gd")
var datavarset1 = preload("res://scripts/datathinker.gd")
var makervarset1 = preload("res://scripts/cardmaker.gd")
var gridvarset1 = preload("res://scripts/indigrid.gd")
var oppvarset1 = preload("res://scripts/oppgrids.gd")
var passvarset1 = preload("res://scripts/passbutton.gd")
var uiset1var = preload("res://scripts/uiingame.gd")
var playerhealthset1 = preload("res://scripts/playershealth.gd")
var myselfandithing = gridvarset1.myselfandi
var myselfandithingopp = oppvarset1.myselfandiopp
var combatendabilitiesvar = false
var combatendabilitiesvaropp = false
static var pingupdateoncards
static var pingupdateoncardsforopp
static var whichgrid
static var whichgridforopp
static var updatestatstoopp
static var targettile

func _ready() -> void:
	Datathinker.combatended.connect(activatecombatendabilties)
	onplay()
	critical()
	flying()
	spells()

func spells() -> void:
	if makervarset1.spellid != 0:
		draw2ability()
		arrowability()
		ballistaability()

func draw2ability() -> void:
	if datavarset1.statsnstuff[makervarset1.spellid][1] == "draw 2":
		makervarset1.drawacardmf = 2
		makervarset1.spellid = 0
		queue_free()

func arrowability() -> void:
	if datavarset1.statsnstuff[makervarset1.spellid][1] == "arrow":
		gridvarset1.choicemaker = 1

func ballistaability() -> void:
	if datavarset1.statsnstuff[makervarset1.spellid][1] == "arrow":
		gridvarset1.choicemaker = 1
		makervarset1.drawacardmf = 1

func critical() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "imp":
			myselfandithing.critical = 1
		elif datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "butcher":
			myselfandithing.critical = 4
		elif datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "darkpriest":
			myselfandithing.critical = -3
		elif datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "hellhound":
			myselfandithing.critical = 2
		else:
			myselfandithing.critical = 0

func flying() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "drone":
			myselfandithing.flying = true
		elif datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "hydra":
			myselfandithing.flying = true
		else:
			myselfandithing.flying = false


func onplay() -> void:
	shroomyability()
	pixyability()
	darkcherability()
	generalability()
	sproutyability()

func shroomyability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "shroomy":
			myselfandithing.healthnumber -= 3
			myselfandithing.pingupdateoncards = true
	if myselfandithingopp != null:
		if datavarset1.statsnstuff[myselfandithingopp.privatecardid][1] == "shroomy":
			myselfandithingopp.healthnumber -= 3
			myselfandithingopp.pingupdateoncards = true

func pixyability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "pixy": 
			gridvarset1.choicemaker = 1

func darkcherability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "darkcher": 
			gridvarset1.choicemaker = 2

func generalability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "general": 
			makervarset1.drawacardmf = 1
			gridvarset1.choicemaker = 1

func sproutyability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "sprouty" and passvarset1.cheatphase == true:
			playerhealthset1.healplayer = 5
			playerhealthset1.pinghealth = true
			playerhealthset1.pinghealthopp = true

func _process(d) -> void:
	choicemakingonplays()
	combatendabilities()
	ondeathabilities()

func ondeathabilities() -> void:
	if myselfandithing != null:
		if myselfandithing.killscript == true:
			skeletonability()
			scottability()
			darkpriestability()
			myselfandithing.killscript = false
			queue_free()
	if myselfandithingopp != null:
		if myselfandithingopp.killscript == true:
			myselfandithingopp.killscript = false
			queue_free()

func darkpriestability() -> void:
	if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "darkpriest":
		playerhealthset1.healplayer = 3
		playerhealthset1.pinghealth = true
		playerhealthset1.pinghealthopp = true

func skeletonability() -> void:
	if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "skeleton":
		makervarset1.drawacardmf = 1

func scottability() -> void:
	if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "scott":
		uiset1var.gold += 3

func choicemakingonplays() -> void:
	pixychoice()
	darkcherchoice()
	generalchoice()
	arrowchoice()

func pixychoice() -> void:
	if myselfandithing != null:
		if myselfandithing.choicemade == true:
			if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "pixy" and gridvarset1.cardheretotarget == true:
				targettile.healthnumber = min(targettile.healthnumber + 3, targettile.maxhealth)
				targettile.pingupdateoncards = true
				myselfandithing.choicemade = false
	if myselfandithingopp != null:
		if myselfandithingopp.choicemadeopp == true:
			if datavarset1.statsnstuff[myselfandithingopp.privatecardid][1] == "pixy" and gridvarset1.cardheretotarget == true:
				targettile.healthnumber = min(targettile.healthnumber + 3, targettile.maxhealth)
				targettile.pingupdateoncards = true
				myselfandithingopp.choicemadeopp = false

func darkcherchoice() -> void:
	if myselfandithing != null:
		if myselfandithing.choicemade == true:
			if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "darkcher" and gridvarset1.cardheretotarget == true:
				targettile.healthnumber -= 1
				targettile.pingupdateoncards = true
				myselfandithing.choicemade = false
	if myselfandithingopp != null:
		if myselfandithingopp.choicemadeopp == true:
			if datavarset1.statsnstuff[myselfandithingopp.privatecardid][1] == "darkcher" and gridvarset1.cardheretotarget == true:
				targettile.healthnumber -= 1
				targettile.pingupdateoncards = true
				myselfandithingopp.choicemadeopp = false

func generalchoice() -> void:
	if myselfandithing != null:
		if myselfandithing.choicemade == true:
			if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "general" and gridvarset1.cardheretotarget == true:
				if "spell" in dragvarset1.cardtype:
					targettile.healthnumber -= 4
				else:
					targettile.healthnumber -= 2
				targettile.pingupdateoncards = true
				myselfandithing.choicemade = false
	if myselfandithingopp != null:
		if myselfandithingopp.choicemadeopp == true:
			if datavarset1.statsnstuff[myselfandithingopp.privatecardid][1] == "general" and gridvarset1.cardheretotarget == true:
				if "spell" in dragvarset1.cardtype:
					targettile.healthnumber -= 4
				else:
					targettile.healthnumber -= 2
				targettile.pingupdateoncards = true
				myselfandithingopp.choicemadeopp = false

func arrowchoice() -> void:
	if gridvarset1.choicemade == true:
		if datavarset1.statsnstuff[makervarset1.spellid][1] == "arrow" and gridvarset1.cardheretotarget == true:
			targettile.healthnumber -= 2
			targettile.pingupdateoncards = true
			gridvarset1.choicemade = false
			makervarset1.spellid = 0
			queue_free()
	if oppvarset1.choicemadeopp == true:
		if datavarset1.statsnstuff[makervarset1.spellid][1] == "arrow" and gridvarset1.cardheretotarget == true:
			targettile.healthnumber -= 2
			targettile.pingupdateoncards = true
			oppvarset1.choicemadeopp = false
			makervarset1.spellid = 0
			queue_free()

func ballistachoice() -> void:
	if gridvarset1.choicemade == true:
		if datavarset1.statsnstuff[makervarset1.spellid][1] == "ballista" and gridvarset1.cardheretotarget == true:
			targettile.healthnumber -= 5
			targettile.pingupdateoncards = true
			gridvarset1.choicemade = false
			makervarset1.spellid = 0
			queue_free()
	if oppvarset1.choicemadeopp == true:
		if datavarset1.statsnstuff[makervarset1.spellid][1] == "ballista" and gridvarset1.cardheretotarget == true:
			targettile.healthnumber -= 5
			targettile.pingupdateoncards = true
			oppvarset1.choicemadeopp = false
			makervarset1.spellid = 0
			queue_free()

func combatendabilities() -> void:
	if combatendabilitiesvar == true:
		turretability()
		droneability()
		androidability()
	combatendabilitiesvar = false

func activatecombatendabilties() -> void:
	combatendabilitiesvar = true
	combatendabilitiesvaropp = true

func turretability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "turret":
			myselfandithing.attacknumber -= 1
			myselfandithing.pingupdateoncards = true
	if myselfandithingopp != null:
		if datavarset1.statsnstuff[myselfandithingopp.privatecardid][1] == "turret":
			myselfandithingopp.attacknumber -= 1
			myselfandithingopp.pingupdateoncards = true

func droneability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "drone":
			myselfandithing.attacknumber -= 1
			myselfandithing.delaynumber += 1
			myselfandithing.pingupdateoncards = true
	if myselfandithingopp != null:
		if datavarset1.statsnstuff[myselfandithingopp.privatecardid][1] == "drone":
			myselfandithingopp.attacknumber -= 1
			myselfandithingopp.delaynumber += 1
			myselfandithingopp.pingupdateoncards = true

func androidability() -> void:
	if myselfandithing != null:
		if datavarset1.statsnstuff[myselfandithing.thiscardsid][1] == "android":
			myselfandithing.delaynumber += 2
			myselfandithing.pingupdateoncards = true
	if myselfandithingopp != null:
			if datavarset1.statsnstuff[myselfandithingopp.privatecardid][1] == "android":
				myselfandithingopp.delaynumber += 2
				myselfandithingopp.pingupdateoncards = true
