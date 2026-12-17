extends CharacterBody2D


var vr = 0
var vl = 0
const RADIUS = 0.2
const ACC = 20

func _physics_process(delta: float) -> void:
	# Add the gravity.
	velocity = Vector2.ZERO
	if not is_on_floor():
		# velocity += get_gravity() * delta
		pass

	var v0 = Vector2(1, 0).rotated(rotation)
	if Input.is_action_pressed("ui_up"):
		vr += ACC * delta
		vl += ACC * delta
	if Input.is_action_pressed("ui_left"):
		vr += ACC * delta
		vl -= ACC * delta
	if Input.is_action_pressed("ui_right"):
		vr -= ACC * delta
		vl += ACC * delta
	if Input.is_action_pressed("ui_down"):
		vr -= vr * 0.9 * delta
		vl -= vl * 0.9 * delta
	
	velocity = (vr + vl) * 0.5 * v0
	rotation -= (vr - vl) * RADIUS * delta
	move_and_slide()
