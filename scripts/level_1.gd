extends Node2D

@export_file var json : String
@export var npcs : Array[Node]
var parent : Node
var id_gen := 1 # the ints in this gen will match with the json file and will be passed to the dialog manager

func _ready() -> void:
	for npc in npcs:
		npc.set_meta("id", id_gen)	
		id_gen += 1

# Add parent.change_level here to change to other levels that you add

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		for npc in npcs:
			if npc.has_overlapping_bodies(): # checks for player in its area2d
				Global.send_dialog.emit(npc.get_meta("id"))
				pass
