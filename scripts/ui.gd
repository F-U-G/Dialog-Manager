extends Control

@export var name_label : Node
@export var text_label : Node

func _ready() -> void:
	Global.connect("display_dialog", display_dialog)
	self.visible = false


func display_dialog(npc_name: String, text: String) -> void:
	# display box
	self.visible = true
	name_label.set_text(npc_name + ":")
	text_label.set_text(text)
