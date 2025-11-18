extends "res://butterfly.gd"

var direction_y = 1

func _integrate_forces(state):
	state.set_linear_velocity(Vector2(speed * direction, speed * direction_y))
	if position.x < 0 and direction == -1:
		direction = 1
	elif position.x > screen_size.x and direction == 1:
		direction = -1
	if position.y < 0 and direction_y == -1: 
		direction_y = 1 
	elif position.y > screen_size.y and direction_y == 1: 
		direction_y = -1 
