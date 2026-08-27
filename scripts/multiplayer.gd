extends Node2D

var carddragvar = preload("res://scripts/carddrag.gd")
var peer = ENetMultiplayerPeer.new()
const PORT = 5353
const SERVER_ADDRESS = "157.10.160.101"
@export var hostscene: PackedScene
@export var oppscene: PackedScene
var ttscene: PackedScene = preload("res://tooltip.tscn")

func _ready() -> void:
	Datathinker.tooltipopen.connect(tooltipappear)

func _on_hostbutton_pressed() -> void:
	_disablebuttons()
	peer.create_server(PORT)
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(_test)
	var playerscene = hostscene.instantiate()
	if $enterdecklist.text != "":
		carddragvar.decklist = $enterdecklist.text.split(",", false)
	add_child(playerscene)

func tooltipappear() -> void:
	var tooltipscene = ttscene.instantiate()
	add_child(tooltipscene)

func _on_oppbutton_pressed() -> void:
	_disablebuttons()
	peer.create_client(SERVER_ADDRESS, PORT)
	multiplayer.multiplayer_peer = peer
	var playerscene = hostscene.instantiate()
	add_child(playerscene)
	var oppscene2 = oppscene.instantiate()
	add_child(oppscene2)

func _test(_peer_id):
	var oppscene3 = oppscene.instantiate()
	add_child(oppscene3)
	$connectionlabel.text = "connected"

func _disablebuttons() -> void:
	$hostbutton.disabled = true
	$hostbutton.visible = false
	$oppbutton.disabled = true
	$oppbutton.visible = false
