extends Node

@export var level1 : PackedScene
# add more levels if you want
#@export var level2 : PackedScene 
@onready var dialog_manager := $"Dialog Manager"

func _ready() -> void:
	# instanctiate scene for level one	
	change_level(level1)

func change_level(level) -> void:
	var b = level.instantiate()
	var level_node = b.get_node(".")
	level_node.parent = self # for later if the level wants to call this change_level function
	add_child(b)
	dialog_manager.load_json(level_node.json)
	


