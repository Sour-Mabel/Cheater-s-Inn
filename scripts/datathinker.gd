extends Node2D

var statsnstuff: Array = []

func _ready() -> void:
	loaddata("res://CI_database - Sheet1.csv")

func loaddata(file_path) -> void:
	var file = FileAccess.open(file_path, FileAccess.READ)
	while not file.eof_reached():
		var current_line = file.get_csv_line()
		statsnstuff.append(current_line)
