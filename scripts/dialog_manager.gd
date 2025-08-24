extends Node

var data

func _ready() -> void:
	# open json file
	var file = FileAccess.open("res://dialog.json", FileAccess.READ)
	var dialog := ""

	# read json file into string
	while !file.eof_reached():
		dialog += file.get_line()

	var json = JSON.new()
	# parse json file 
	var error = json.parse(dialog)

	if error == OK:
		data = json.data
	else:
		print("can not parse dialog.json")
		return

	#print(data.npc1.name)
	#print(data.npc1.text)


