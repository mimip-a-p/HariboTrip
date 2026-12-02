extends State
class_name PrepareState

func transition():
	if time_in_state() >= animation_length():
		get_parent().change_state("Strike")
