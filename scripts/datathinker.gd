extends Node2D

signal combatended
signal tooltipopen
signal choicetargettingopp
signal choicetargetting
signal spellbeingplayed

static var statsnstuff: Array = []

func spellbeingplayedfunc() -> void:
	spellbeingplayed.emit()
	
func choicetargettingfunc() -> void:
	choicetargetting.emit()

func choicetargettingoppfunc() -> void:
	choicetargettingopp.emit()

func tooltip() -> void:
	tooltipopen.emit()

func endcombat() -> void:
	combatended.emit()

func _ready() -> void:
	loaddata("res://CI_database - Sheet1.csv")

func loaddata(file_path) -> void:
	var file = FileAccess.open(file_path, FileAccess.READ)
	while not file.eof_reached():
		var current_line = file.get_csv_line()
		statsnstuff.append(current_line)
