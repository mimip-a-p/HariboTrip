extends State
class_name CooldownState

@export var cooldown_time := 2.0

func transition():
	if time_in_state() >= cooldown_time:
		get_parent().change_state("Idle")
