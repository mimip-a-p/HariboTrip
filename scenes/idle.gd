extends State
class_name IdleState

@export var wait_time := 5.0

func transition():
	if time_in_state() >= wait_time:
		get_parent().change_state("Prepare")
