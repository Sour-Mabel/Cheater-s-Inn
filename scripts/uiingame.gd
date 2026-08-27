extends Node2D

static var gold: float = 3
var eco = 2
static var delaycounter = 0
var goldtext: Label
var delaycountertext: Label
var passvar69 = preload("res://scripts/passbutton.gd")
var gridvar5 = preload("res://scripts/indigrid.gd")
var timer = true
var storedgoldbruh = 0
var goldcombined = 0

func _ready() -> void:
	delaycounter = 0

func _process(_p) -> void:
	$goldtext.text = str(int(gold)) + "(" + str(int(goldcombined)) +")"
	$delaycountertext.text = str(int(ceil(delaycounter)))
	$storedgoldtext.text = str(int(storedgoldbruh))
	$ecotext.text = str(eco)
	goldcombined = gold + storedgoldbruh
	if passvar69.halvedgold == true:
		storedgoldbruh = floor(gold/2)
		gold = ceil(gold/2)
		passvar69.halvedgold = false
	if passvar69.turnstartgold == true:
		eco += 1
		gold += eco
		passvar69.turnstartgold = false
	if passvar69.goldcapped == true:
		gold += storedgoldbruh
		storedgoldbruh = 0
		gold = min(gold, eco)
		passvar69.goldcapped = false
	if passvar69.battlephase == false:
		delaycounter = 0
		passvar69.presser = false
	delaycounterforplayer()

func delaycounterforplayer() -> void:
	if timer == true:
		if gridvar5.anyoneattacking == 0 and passvar69.presser == true and passvar69.battlephase == true:
			delaycounterpairing.rpc()
			timer = false
			await get_tree().create_timer(0.025).timeout
			timer = true

@rpc("any_peer", "call_local","reliable")
func delaycounterpairing() -> void:
	delaycounter += 0.5
