extends Node

var data

func _ready() -> void:
	Global.connect("player_interact", start_dialog)

func load_json(level_json: String) -> void:
	# open json file
	var file = FileAccess.open(level_json, FileAccess.READ)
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

# this function will access data in the data var using params to find the right data.
func start_dialog(npc_name: String) -> void: 
	# add error checking here if npc_name does not exist in json file
	var npc = data.get(npc_name)

	# emit signal that gives the data to the UI
	Global.display_dialog.emit(npc.name, npc.text)
	return 


