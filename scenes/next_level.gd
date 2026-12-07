extends Area2D

const FILE_BEGIN = "res://scenes/level_"

var triggered := false

func _on_body_entered(body):
	if triggered:
		return
	if body.is_in_group("Player"):
		var current_scene_file = get_tree().current_scene.scene_file_path
		var next_level_number = current_scene_file.to_int() + 1
		var next_level_path = FILE_BEGIN + str(next_level_number) + ".tscn"
		
		if not ResourceLoader.exists(next_level_path):
			# Last level: send them somewhere else, e.g. a win or menu scene
			next_level_path = "res://scenes/main_menu.tscn"

		triggered = true
		TransitionScreen.change_level(next_level_path)
