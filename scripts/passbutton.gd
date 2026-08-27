extends Node
var uivar7 = preload("res://scripts/uiingame.gd")
var gridvar6 = preload("res://scripts/indigrid.gd")
var multivar = preload("res://scripts/multiplayer.gd")
var set1cards = preload("res://scripts/individualcardscripts/set1cards.gd")
static var combatend
static var battlephase = false
var oppbattlephase
static var presser
static var changesrpiteoncursor
static var playerno
static var playersturn = 1
static var mainphase = true
static var cheatphase = false
var whosfirst = 1
var whossecond = 2
static var turnstartgold = false
static var turnstartdraw = false
static var halvedgold
static var goldcapped

func _ready() -> void:
	if multiplayer.get_unique_id() == 1:
		playerno = 1
	else:
		playerno = 2


func _on_pressed() -> void:
	if playersturn == playerno and gridvar6.choicemaker == 0:
		if mainphase == true and playersturn == whosfirst: 
			p1pass.rpc()
			halvedgold = true
		elif mainphase == true and playersturn == whossecond:
			mainp2pass.rpc()
			halvedgold = true
		elif cheatphase == true and playersturn == whosfirst:
			p1pass.rpc()
			goldcapped = true
		elif cheatphase == true and playersturn == whossecond:
			goldcapped = true
			battlephase = true
			gridvar6.anyoneattacking = 0
			oppbattlephase = true
			if not multiplayer.has_multiplayer_peer():
				return
			if multiplayer.multiplayer_peer.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED:
				return
			gooner.rpc(oppbattlephase)
			presser = true
			

@rpc("any_peer", "call_local", "reliable")
func turnstartfunc() -> void: 
	if whosfirst == 1:
		whossecond = 1
		whosfirst = 2
	else:
		whosfirst = 1
		whossecond = 2
	playersturn = whosfirst
	mainphase = true
	cheatphase = false
	turnstartgold = true
	turnstartdraw = true
	Datathinker.endcombat()

@rpc("any_peer", "call_local", "reliable")
func p1pass() -> void: 
	playersturn = whossecond

@rpc("any_peer", "call_local", "reliable")
func mainp2pass() -> void: 
	cheatphase = true
	mainphase = false
	playersturn = whosfirst
	

@rpc("any_peer", "reliable")
func gooner(oppbattlephase) -> void:
	battlephase = oppbattlephase
	gridvar6.anyoneattacking = 0

func _process(_d) -> void:
	if mainphase == true:
		$Label.text = "main" + str(playersturn)
	if cheatphase == true:
		$Label.text = "cheat" + str(playersturn)
	if battlephase == true:
		$Label.text = "FIGHT"
	if uivar7.delaycounter == 10:
		gridvar6.anyoneattacking = 0
		battlephase = false
		oppbattlephase = false
		if not multiplayer.has_multiplayer_peer():
			return
		if multiplayer.multiplayer_peer.get_connection_status() != MultiplayerPeer.CONNECTION_CONNECTED:
			return
		gooner.rpc(oppbattlephase)
		turnstartfunc.rpc()
