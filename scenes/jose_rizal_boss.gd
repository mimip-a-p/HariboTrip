extends CharacterBody2D

@export var screen_offset_x: float = 220.0
@export var shoot_direction: Vector2 = Vector2.LEFT

@onready var ray_cast = $RayCast2D
@onready var player = get_parent().find_child("Character")

func _process(delta):
	# Boss stays in place while scrolling ground
	var cam := get_viewport().get_camera_2d()
	if cam:
		global_position.x = cam.global_position.x + screen_offset_x
