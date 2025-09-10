extends Node

var data

func _ready() -> void:
	Global.connect("send_dialog", start_dialog)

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

func start_dialog(npc_id: int) -> String:
	var npc = data.npc_name
	# this function is very messed up and is a work in progress

	print(npc.name)
	print(npc.text)



	return "" # this function will access data in the data var using params to find the right data.


