extends CharacterBody2D
class_name Player


@export var SPEED := 250.0
@export var JUMP_VELOCITY := -500.0

var speed_multiplier: float = 1.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() and Main.isGameStarted:
		velocity.y = JUMP_VELOCITY
		
	var speed_modulator = int(position.x / 10 / 400)
	var current_speed = max(speed_modulator, 0) * 50 + SPEED

	velocity.x = current_speed
	
	speed_multiplier = current_speed / SPEED
	


	if move_and_slide():
		resolve_collisions()


func resolve_collisions() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is Meteor or collider is Rock:
			Main.finish_game()
			
			break
	
