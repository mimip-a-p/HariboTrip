extends CharacterBody2D

const PROJECTILE = preload("res://scenes/bullet.tscn")

@export var screen_offset_x: float = 220.0

@onready var ray_cast = $RayCast2D
@onready var player = get_parent().find_child("Character")
@onready var shoot_point = $ShootPoint

var direction = Vector2.RIGHT

func _process(delta):
	# Boss stays in place while scrolling ground
	var cam := get_viewport().get_camera_2d()
	if cam:
		global_position.x = cam.global_position.x + screen_offset_x
		
	direction = (player.global_position - global_position).normalized()
	ray_cast.target_position = direction * 100

func shoot() -> void:
	print("shoot() called")
	var p = PROJECTILE.instantiate()
	get_tree().current_scene.add_child(p)
	p.global_position = shoot_point.global_position
	p.direction = (player.global_position - shoot_point.global_position).normalized()
