extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		# velocity += get_gravity() * delta
		pass

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if Input.is_action_pressed("ui_up"):
		var v0 = Vector2(1, 0)
		var v = v0.rotated(rotation)
		position += v * SPEED * delta

	
	move_and_slide()
