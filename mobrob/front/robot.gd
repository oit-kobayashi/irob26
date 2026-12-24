extends CharacterBody2D

var vr := 0.0
var vl := 0.0
const ACC := 3.0
const R := 0.2
const MMP := 0.01  # meter per pixel
const R2S := Vector3(1 / MMP, -1 / MMP, -1)
const S2R := Vector3(MMP, -MMP, -1)
var bodyEstimate: Polygon2D

var pose := Vector3(0, 0, 0)

	
func _ready():
	bodyEstimate = $Body.duplicate()
	bodyEstimate.color = Color("#ffff0040")
	add_child(bodyEstimate)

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
	velocity = v0 * (vr + vl) * 0.5 / MMP
	rotation -= (vr - vl) / (2 * R) * delta	

	var dr := vr * delta
	var dl := vl * delta
	var a := (dr + dl) / 2
	var dth := (dr - dl) / (2 * R)
	var dx := a * cos(pose.z + dth / 2)
	var dy := a * sin(pose.z + dth / 2)
	pose += Vector3(dx, dy, dth)
	
	move_and_slide()

func _process(delta: float) -> void:
	var true_pose := Vector3(position.x, position.y, rotation)
	var est_pose := pose * R2S - true_pose
	bodyEstimate.position.x = est_pose.x
	bodyEstimate.position.y = est_pose.y
	bodyEstimate.rotation = est_pose.z
