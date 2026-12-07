extends Area2D

var direction = Vector2.RIGHT
var speed = 150

func _physics_process(delta):
	position += direction * speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		var level = get_tree().get_first_node_in_group("main")
		if level:
			level.game_over()
		queue_free()

func _on_screen_exited() -> void:
	queue_free()
