extends CharacterBody2D

var vr := 0.0
var vl := 0.0
const ACC := 1.0
const R := 0.2
const MMP := 0.01  # meter per pixel
var bodyEst: Polygon2D
var headEst: Polygon2D
var pose := Vector3(0, 0, 0) # estimated pose
const R2S := Vector3(1 / MMP, -1 / MMP, -1)
const S2R := Vector3(MMP, -MMP, -1)


func _ready():
	bodyEst = $Body.duplicate()
	headEst = $Head.duplicate()
	bodyEst.color = Color("#ffff0080")
	headEst.color = Color("#ff808080")
	add_child(bodyEst)
	add_child(headEst)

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

	# self-localization (update pose)
	var dr := vr * delta
	var dl := vl * delta
	var dth := (dr - dl) / (2 * R)
	var a := (dr + dl) / 2
	var dx := a * cos(pose.z + dth / 2)
	var dy := a * sin(pose.z + dth / 2)
	# pose += Vector3(dx, dy, dth)

	move_and_slide()


func _process(delta):
	var p := pose * R2S
	p.x -= position.x
	p.y -= position.y
	p.z -= rotation
	p = p.rotated(Vector3i(0, 0, 1), -rotation)
	bodyEst.position.x = p.x
	bodyEst.position.y = p.y
	bodyEst.rotation = p.z
	headEst.position.x = p.x
	headEst.position.y = p.y
	headEst.rotation = p.z
	
