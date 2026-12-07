extends State
class_name StrikeState

@export var strike_time := 10.0
@export var bullet_node : PackedScene
@onready var timer = $Timer

func enter():
	super.enter()
	timer.start()

func exit():
	super.exit()
	timer.stop()

func transition():
	if time_in_state() >= strike_time:
		get_parent().change_state("Cooldown")

func _on_timer_timeout() -> void:
	strike()

func strike():
	var bullet = bullet_node.instantiate()

	bullet.global_position = owner.global_position + Vector2(-65, -60)
	bullet.direction = (player.global_position - bullet.global_position).normalized()

	get_tree().current_scene.call_deferred("add_child", bullet)
