extends CharacterBody2D

const PROJECTILE = preload("res://scenes/bullet.tscn")

@export var screen_offset_x: float = 220.0
@export var shoot_interval: float = 2.0

@onready var ray_cast = $RayCast2D
@onready var player = get_parent().find_child("Character")

var direction = Vector2.RIGHT
var shoot_timer: float = 1.0

func _process(delta):
	# Boss stays in place while scrolling ground
	var cam := get_viewport().get_camera_2d()
	if cam:
		global_position.x = cam.global_position.x + screen_offset_x
		
	direction = (player.position - global_position).normalized()
	ray_cast.target_position = direction * 100

	shoot_timer -= delta
	if shoot_timer <= 0.0:
		shoot_timer = shoot_interval
		shoot()

func shoot() -> void:
	var p = PROJECTILE.instantiate()
	get_tree().current_scene.add_child(p)
	p.global_position = global_position
	p.direction = direction	
