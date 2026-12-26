extends VehicleBody3D

const BRAKE_REVERSE_THRESHOLD := 0.8

## Per-vehicle handling. Mass, suspension and collision stay as authored in each scene.
@export var engine_force_value := 40.0
@export var launch_limit := 100.0
@export var max_speed := 22.0
@export var max_reverse_speed := 7.0
@export var steer_limit := 0.4
@export var steer_speed := 1.5
@export var brake_strength := 1.0
@export var handbrake_strength := 2.5

var turbometer: Range
var turbo_animator: AnimationPlayer

var previous_speed := 0.0
var turbo_active := false
var headlights_active := false
## -1 reversing, 0 stationary, 1 forward. Read by the HUD.
var gear := 0
var is_compatibility := RenderingServer.get_current_rendering_method() == "gl_compatibility"
var _light_tweens: Dictionary = {}
var _safe_transform := Transform3D()
var _safe_timer := 0.0
var _impact_cooldown := 0.0
## Trailer bodies and the last pose they held while the rig was driving normally.
## Seeded with the authored pose in _ready() and refreshed only while the rig is
## still tracking straight, so RESET never restores a jackknife or a roll-over.
var _followers: Dictionary = {}
const POSE_TOLERANCE_DEG := 20.0
## Falling this far below the last safe altitude for this long means the vehicle
## has dropped off the world instead of driving downhill, and RESET is forced.
const FALL_DEPTH := 4.0
const FALL_SECONDS := 1.5
var _fall_timer := 0.0

@onready var desired_engine_pitch: float = $EngineSound.pitch_scale


func _ready() -> void:
	assert(turbometer)
	assert(turbo_animator)
	_safe_transform = global_transform
	for sibling in get_parent().get_children():
		if sibling != self and sibling is RigidBody3D:
			_followers[sibling] = global_transform.affine_inverse() * sibling.global_transform


func forward_speed() -> float:
	return linear_velocity.dot(global_transform.basis.z)


func _physics_process(delta: float) -> void:
	var speed := linear_velocity.length()
	var signed_speed := forward_speed()

	# Engine sound simulation (no gearbox or RPM model).
	desired_engine_pitch = 0.05 + speed / (engine_force_value * 0.5)
	$EngineSound.pitch_scale = lerpf($EngineSound.pitch_scale, desired_engine_pitch, 0.2)

	_impact_cooldown -= delta
	if absf(speed - previous_speed) > 1.0 and _impact_cooldown <= 0.0:
		_impact_cooldown = 0.25
		$ImpactSound.play()
		Game.vibrate(100)
		for joypad in Input.get_connected_joypads():
			Input.start_joy_vibration(joypad, 0.0, 0.5, 0.1)
	previous_speed = speed

	_update_turbo(delta)
	_update_drive(speed, signed_speed)

	# Less lock at speed keeps tall vehicles controllable.
	var lock := steer_limit * lerpf(1.0, 0.5, clampf((speed - 4.0) / (max_speed - 4.0), 0.0, 1.0))
	var target := Input.get_axis(&"turn_right", &"turn_left") * lock
	steering = move_toward(steering, target, steer_speed * delta)

	_update_recovery(delta, speed)


func _update_drive(speed: float, signed_speed: float) -> void:
	var throttle := Input.get_action_strength(&"accelerate")
	var reverse := Input.get_action_strength(&"reverse")
	var handbrake := Input.is_action_pressed(&"handbrake")
	if Game.settings.auto_accelerate and Game.settings.show_touch and DisplayServer.is_touchscreen_available() \
			and reverse == 0.0 and not handbrake:
		throttle = 1.0

	engine_force = 0.0
	brake = 0.0
	gear = 0 if speed < 0.3 else (1 if signed_speed > 0.0 else -1)

	if handbrake:
		brake = handbrake_strength
	elif reverse > 0.0:
		if signed_speed > BRAKE_REVERSE_THRESHOLD:
			brake = brake_strength * reverse
		else:
			gear = -1
			if -signed_speed < max_reverse_speed:
				engine_force = -_launch_force(speed) * reverse
	elif throttle > 0.0:
		if signed_speed < -BRAKE_REVERSE_THRESHOLD:
			brake = brake_strength * throttle
		else:
			gear = 1
			if signed_speed < max_speed:
				engine_force = _launch_force(speed) * throttle
	elif speed < 1.0:
		# Hill hold: stop a parked vehicle from creeping down slopes.
		brake = maxf(brake_strength, 1.0)


## Extra force at low speed for a quicker pull-away (kept from the original demo).
func _launch_force(speed: float) -> float:
	if speed < 5.0 and not is_zero_approx(speed):
		return clampf(engine_force_value * 5.0 / speed, 0.0, launch_limit)
	return engine_force_value


func _update_turbo(delta: float) -> void:
	var turbo_pressed := Input.is_action_pressed(&"boost")
	var new_active := turbo_pressed and turbometer.value > 0 and forward_speed() < max_speed * 1.25
	if new_active != turbo_active:
		turbo_animator.play(&"TURBO" if new_active else &"Idle")
	turbo_active = new_active
	if turbo_active:
		turbometer.value -= delta * 3.0
		constant_force = global_transform.basis.z * 400.0
	else:
		if not turbo_pressed:
			turbometer.value += delta
		constant_force = Vector3()


func _update_recovery(delta: float, speed: float) -> void:
	if global_position.y < -15.0:
		recover()
		return
	# The bridges have no rails and the ground under them is at about y = +1.7, so an
	# absolute floor of y < -15 can never catch a vehicle that has dropped off one.
	# Compare against the last safe altitude instead.
	if global_position.y < _safe_transform.origin.y - FALL_DEPTH:
		_fall_timer += delta
		if _fall_timer > FALL_SECONDS:
			_fall_timer = 0.0
			recover()
			return
	else:
		_fall_timer = 0.0
	_safe_timer += delta
	if _safe_timer < 1.0:
		return
	_safe_timer = 0.0
	var grounded := 0
	for child in get_children():
		if child is VehicleWheel3D and child.is_in_contact():
			grounded += 1
	if grounded >= 3 and global_transform.basis.y.y > 0.9 and speed > 1.0:
		_safe_transform = global_transform
		if _rig_is_tracking():
			for sibling: RigidBody3D in _followers:
				if is_instance_valid(sibling):
					_followers[sibling] = global_transform.affine_inverse() * sibling.global_transform


## True while every follower still holds roughly the pose it had when tracking
## normally. A jackknifed, rolled or airborne trailer fails and its good pose is
## kept instead of being overwritten with the wreck.
func _rig_is_tracking() -> bool:
	for sibling: RigidBody3D in _followers:
		if not is_instance_valid(sibling):
			return false
		if sibling.global_transform.basis.y.y < 0.7:
			return false
		var now := global_transform.affine_inverse() * sibling.global_transform
		var good: Transform3D = _followers[sibling]
		var yaw := rad_to_deg(absf(angle_difference(now.basis.get_euler().y, good.basis.get_euler().y)))
		if yaw > POSE_TOLERANCE_DEG:
			return false
	return true


## Puts the vehicle upright at the last position where it was driving safely.
func recover() -> void:
	var heading := _safe_transform.basis.z
	heading.y = 0.0
	if heading.length() < 0.1:
		heading = Vector3.LEFT
	var target := Transform3D(Basis.looking_at(-heading.normalized(), Vector3.UP), _safe_transform.origin + Vector3.UP * 0.8)
	linear_velocity = Vector3.ZERO
	angular_velocity = Vector3.ZERO
	global_transform = target
	# A separate trailer must move with the cab or the joint would fling both.
	for follower: RigidBody3D in _followers:
		follower.linear_velocity = Vector3.ZERO
		follower.angular_velocity = Vector3.ZERO
		follower.global_transform = target * _followers[follower]
		follower.reset_physics_interpolation()
	previous_speed = 0.0
	reset_physics_interpolation()


func _input(input_event: InputEvent) -> void:
	if input_event.is_action_pressed(&"toggle_headlights"):
		toggle_headlights()
	elif input_event.is_action_pressed(&"honk"):
		$HonkSound.play()
	elif input_event.is_action_pressed(&"reset_vehicle"):
		recover()


func toggle_headlights() -> void:
	set_headlights(not headlights_active)


func set_headlights(on: bool) -> void:
	headlights_active = on
	for node: Light3D in find_children("*", "Light3D", true, false):
		if not node.is_in_group(&"headlight"):
			continue
		if _light_tweens.has(node):
			_light_tweens[node].kill()
		# Bound to the light so it is discarded if the vehicle is freed mid-fade.
		var t := node.create_tween()
		_light_tweens[node] = t
		if on:
			node.visible = true
		var energy := (2.0 if on else 0.0) * (0.5 if is_compatibility else 1.0)
		t.tween_property(node, ^"light_energy", energy, 0.2).set_trans(Tween.TRANS_SINE)
		if not on:
			t.tween_callback(node.hide)
