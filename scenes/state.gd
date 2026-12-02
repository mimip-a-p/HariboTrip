extends Node2D
class_name State
# Absctract Class

@onready var player = owner.get_parent().find_child("Character")
@onready var ray_cast = owner.find_child("RayCast2D")
@onready var debug = owner.find_child("debug")
@onready var animated_sprite = owner.find_child("AnimatedSprite2D")

var entered_at := 0

func _ready():
	set_physics_process(false)
	
func enter():
	entered_at = Time.get_ticks_msec()
	set_physics_process(true)
	play_animation()

func exit():
	set_physics_process(false)
	
func time_in_state() -> float:
	return (Time.get_ticks_msec() - entered_at) / 1000.0	
	
func play_animation():
	if animated_sprite and animated_sprite.sprite_frames.has_animation(name):
		animated_sprite.play(name)

func animation_length() -> float:
	if animated_sprite == null or not animated_sprite.sprite_frames.has_animation(name):
		return 0.0
	var frames = animated_sprite.sprite_frames
	return frames.get_frame_count(name) / frames.get_animation_speed(name)

func transition():
	pass

func _physics_process(_delta):
	transition()	
	debug.text = name
