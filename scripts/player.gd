extends CharacterBody2D

@export var speed = 400
@onready var interact_zone = $Area2D

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed

func interact():
	if Input.is_action_just_pressed("interact"):
		if interact_zone.has_overlapping_bodies(): # checks for player in its area2d
			var npc = interact_zone.get_overlapping_bodies()
			Global.player_interact.emit(npc[0].name)

func _physics_process(delta):
	get_input()
	interact()
	move_and_slide()

