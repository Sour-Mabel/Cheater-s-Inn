extends Area2D

var drag = false
var drag2 = false
var snap = false
var stuck = false
var cardid = 0
var grididplaced

func _enter_tree() -> void:
	await get_tree().process_frame
	cardid = randi_range(0, 2)
	_create_art()
	_createcost()
	_activate()
	_create_hitbox()
#what to do when a card spawns

func _create_art() -> void:
	var cardart = Sprite2D.new()
	#creates a sprite
	cardart.texture = load(Datathinker.statsnstuff[cardid][7])
	self.add_child(cardart)
	#puts the sprite as a child of the card
#creates the sprite for the card

func _createcost() -> void:
	var costart = Sprite2D.new()
	#creates a sprite
	costart.texture = preload("res://sprites/cost.png")
	self.add_child(costart)
	var costtext = Label.new()
	costtext.text = Datathinker.statsnstuff[cardid][2]
	costtext.position = Vector2(-75, -85)
	costtext.label_settings = preload("res://scripts/stattext.tres")
	self.add_child(costtext)

func _create_hitbox() -> void:
	var colshape = CollisionShape2D.new()
	#creates a collision shape
	var rect = RectangleShape2D.new()
	#creates a shape
	rect.size = Vector2(160, 160)
	#chooses the size of the sha[e
	colshape.shape = rect
	#changes the shape of the collision to the shape made
	self.add_child(colshape)
	#puts collision shape as a child of the card
#creates the collision for the card

func _activate() -> void:
	self.name = "othercards"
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
#checks if mouse is clicked

func _on_area_entered(area: Area2D):
	if "indigrid" in area.name:
		snap = true
		grididplaced = Indigrid.gridid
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
	if drag == true and drag2 == true:
		global_position.x = get_global_mouse_position().x
		global_position.y = get_global_mouse_position().y
		self.z_index = 9
		
		#teleports the card to the cursor when requirements are met
	if drag == false and snap == true:
		Cardmaker.placedid = cardid
		Indigrid.placed = grididplaced
		queue_free()
		#deletes the card
