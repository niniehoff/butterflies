extends RigidBody2D

@export var speed: int
var screen_size
var direction = 1

func _ready() -> void:
	screen_size = get_viewport_rect().size
	
func _integrate_forces(state):
	state.set_linear_velocity(Vector2(speed * direction, 0))
	if position.x < 0 and direction == -1:
		direction = 1
	elif position.x > screen_size.x and direction == 1:
		direction = -1
