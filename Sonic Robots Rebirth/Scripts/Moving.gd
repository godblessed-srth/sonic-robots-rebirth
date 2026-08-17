extends KinematicBody

var jump = 8.0
var gravity = -20.0
var speed = 10.0
var max_speed = 30.0
var mouse_sensitivity = 0.003

var velocity = Vector3.ZERO
var cam
var jump_sound
# init camera
func _ready():
	cam = $Camera
	jump_sound = $Jump
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		cam.rotate_x(-event.relative.y * mouse_sensitivity)
		cam.rotation_degrees.x = clamp(cam.rotation_degrees.x, -120, -60)

func _physics_process(delta):
	var current_speed = Vector3(velocity.x, 0, velocity.z).length()
	var dir = Vector3.ZERO
	# keycodes
	if Input.is_action_pressed("move_forward"): dir += transform.basis.z
	if Input.is_action_pressed("move_backward"): dir -= transform.basis.z
	if Input.is_action_pressed("move_left"): dir -= transform.basis.x
	if Input.is_action_pressed("move_right"): dir += transform.basis.x
	
	dir.y = 0
	# moving
	if dir != Vector3.ZERO:
		dir = dir.normalized()
		
		velocity.x += dir.x * speed * delta
		velocity.z += dir.z * speed * delta
		# if current_speed > max_speed
		if current_speed > max_speed:
			var clamped = Vector3(velocity.x, 0, velocity.z).normalized() * max_speed
			velocity.x = clamped.x
			velocity.z = clamped.z
	else:
		# friction
		velocity.x = lerp(velocity.x, 0, 11.0 * delta)
		velocity.z = lerp(velocity.z, 0, 11.0 * delta)
		
		if abs(velocity.x) < 0.01: velocity.x = 0
		if abs(velocity.z) < 0.01: velocity.z = 0
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		jump_sound.play()
		velocity.y = jump
	
	velocity.y += gravity * delta
	# camera
	if current_speed > 10.0:
		cam.translation.y = lerp(cam.translation.y, 3.0, 6.0 * delta)
	else:
		cam.translation.y = lerp(cam.translation.y, 2.0, 4.0 * delta)
	
	velocity = move_and_slide(velocity, Vector3.UP)
# boosters & jump pads
func boost(boost_vector: Vector3):
	velocity.x += boost_vector.x
	velocity.z += boost_vector.z
	velocity.y = boost_vector.y
	
	var current_speed = Vector3(velocity.x, 0, velocity.z).length()
	if current_speed > max_speed:
		var clamped = Vector3(velocity.x, 0, velocity.z).normalized() * max_speed
		velocity.x = clamped.x
		velocity.z = clamped.z
