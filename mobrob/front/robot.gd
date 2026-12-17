extends CharacterBody2D

var vr = 0
var vl = 0
const ACC = 30
const R = 0.2
const MMP = 0.01  # meter per pixel

func _physics_process(delta: float) -> void:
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
		vr -= (vr * 0.9) * delta
		vl -= (vl * 0.9) * delta


	var v0 = Vector2(1, 0).rotated(rotation)
	velocity = v0 * (vr + vl) * 0.5
	rotation -= (vr - vl) / (2 * R / MMP) * delta
	
	move_and_slide()
