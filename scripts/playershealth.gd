extends Node
var local = false
var localhealthtext
var opp = false
var health = 20
var opphealthtext
var passvar7 = preload("res://scripts/passbutton.gd")
var gridvar8 = preload("res://scripts/indigrid.gd")
var oppvar8 = preload("res://scripts/oppgrids.gd")
var attackplayerhover
static var damagetakenopp
static var damagetakenlocal
static var pingdamageforlocalplayer
static var switchattack
static var pinghealth
static var pinghealthopp
static var healplayer = 0

func _ready() -> void:
	if self.name == "playerhealth":
		local = true
		$playernumber.text = str(health)
		if multiplayer.get_unique_id() == 1:
			$playername.text = "Player 1"
		else:
			$playername.text = "Player 2"
	if self.name == "opphealth":
		opp = true
		$oppnumber.text = str(health)
		if multiplayer.get_unique_id() != 1:
			$oppname.text = "Player 1"
		else:
			$oppname.text = "Player 2"
	

func _on_area_entered(area: Area2D) -> void:
	if area.name == "cursor" and passvar7.battlephase == true and opp == true:
		attackplayerhover = true

func _on_area_exited(area: Area2D) -> void:
	if area.name == "cursor" and opp == true:
		attackplayerhover = false

func _input(event) -> void:
	if event.is_action_pressed("drag"):
		if attackplayerhover == true and gridvar8.choosingattackers > 0 and gridvar8.attackerpicked == true:
			if gridvar8.attackingrow not in oppvar8.blockedrows or gridvar8.attackerisflying == true:
				health -= damagetakenopp
				damagetakenlocal = damagetakenopp
				$oppnumber.text = str(health)
				gridvar8.choosingattackers -= 1
				switchattack = true
				pingdamageforlocalplayer = true
				dingus.rpc()
				gridvar8.attackerpicked = false

@rpc("any_peer", "call_local","reliable")
func dingus() -> void:
	gridvar8.anyoneattacking -= 1

func _process(d) -> void:
	if pingdamageforlocalplayer == true:
		localtakesdamage.rpc(damagetakenlocal)
		pingdamageforlocalplayer = false
	if pinghealth == true:
		if local == true:
			health = min(20,  health + healplayer)
			$playernumber.text = str(health)
			pinghealth = false
	if pinghealthopp == true:
		oppheals.rpc(healplayer)
		pinghealthopp = false

@rpc("any_peer", "reliable")
func oppheals(healplayer) -> void:
	if opp == true:
		health = min(20, health + healplayer)
		$oppnumber.text = str(health)

@rpc("any_peer", "reliable")
func localtakesdamage(damagetakenlocal) -> void:
	if local == true:
		health -= damagetakenlocal
		$playernumber.text = str(health)
