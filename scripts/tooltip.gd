extends Node2D
var carddragtt = preload("res://scripts/carddrag.gd")
var datavar = preload("res://scripts/datathinker.gd")
static var ttid

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.05).timeout
	$name.text = datavar.statsnstuff[ttid][1].capitalize()
	$type.text = datavar.statsnstuff[ttid][6]
	$ability.text = datavar.statsnstuff[ttid][8]
	$spriteofthecard.texture = load(datavar.statsnstuff[ttid][7])
	$spriteofthecard/cost/costtext.text = datavar.statsnstuff[ttid][2]
	$spriteofthecard/attack/attacktext.text = datavar.statsnstuff[ttid][3]
	$spriteofthecard/health/healthtext.text = datavar.statsnstuff[ttid][4]
	$spriteofthecard/delay/delaytext.text = datavar.statsnstuff[ttid][5]
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_closebutton_pressed() -> void:
	queue_free()
	carddragtt.tooltipready = true
