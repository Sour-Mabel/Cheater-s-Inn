extends Area2D

var spritegrid
var placed
var gridid

func _enter_tree() -> void:
	_activate()
	self.name = "indigrid"
	await get_tree().process_frame
	_create_hitbox()
	_create_art()
	
func _activate() -> void:
	set_process(true)

func _create_hitbox() -> void:
	var colshape = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(160, 160)
	colshape.shape = rect
	self.add_child(colshape)

func _create_art() -> void:
	spritegrid = Sprite2D.new()
	spritegrid.texture = load("res://icon.svg")
	self.add_child(spritegrid)

func _process(_d) -> void:
	spritegrid.texture = load(Datathinker.statsnstuff[Cardmaker.placedid][7])
	_makeattack()
	_makehealth()
	_makedelay()


func _makeattack() -> void:
	var attackart = Sprite2D.new()
	attackart.texture = preload("res://sprites/attack.png")
	self.add_child(attackart)
	var attacktext = Label.new()
	attacktext.text = Datathinker.statsnstuff[Cardmaker.placedid][3]
	attacktext.position = Vector2(-65, 63)
	attacktext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(attacktext)


func _makehealth() -> void:
	var healthart = Sprite2D.new()
	healthart.texture = preload("res://sprites/health.png")
	self.add_child(healthart)
	var healthtext = Label.new()
	healthtext.text = Datathinker.statsnstuff[Cardmaker.placedid][4]
	healthtext.position = Vector2(-5, 63)
	healthtext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(healthtext)

func _makedelay() -> void:
	var delayart = Sprite2D.new()
	delayart.texture = preload("res://sprites/delay.png")
	self.add_child(delayart)
	var delaytext = Label.new()
	delaytext.text = Datathinker.statsnstuff[Cardmaker.placedid][5]
	delaytext.position = Vector2(50, 63)
	delaytext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(delaytext)
