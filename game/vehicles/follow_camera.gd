extends Camera3D

# Degrees of extra field of view per m/s above FOV_CHANGE_MIN_SPEED.
const FOV_SPEED_FACTOR = 0.6

# Higher values cause the field of view to adapt to speed changes faster.
const FOV_SMOOTH_FACTOR = 0.2

# Don't change FOV below this speed (m/s). This prevents shadows from flickering when driving slowly.
const FOV_CHANGE_MIN_SPEED = 6.0

# Lowest the camera may sit above static geometry directly beneath it. On rising
# ground the camera could otherwise graze a slope and fill the lower frame with
# near-field terrain, which is what .shots/06_trailer_night.png shows.
const MIN_CLEARANCE := 1.2

@export var min_distance := 2.0
@export var max_distance := 4.0
@export var angle_v_adjust := 0.0
@export var height := 1.5

var camera_type := CameraType.EXTERIOR

var initial_transform := transform

var base_fov := fov

# The field of view to smoothly interpolate to.
var desired_fov := fov

enum CameraType {
	EXTERIOR,
	INTERIOR,
	TOP_DOWN,
	MAX,  # Represents the size of the CameraType enum.
}

func _ready() -> void:
	update_camera()


func _input(input_event: InputEvent) -> void:
	if input_event.is_action_pressed(&"cycle_camera"):
		camera_type = wrapi(camera_type + 1, 0, CameraType.MAX) as CameraType
		update_camera()


func _physics_process(_delta: float) -> void:
	if camera_type == CameraType.EXTERIOR:
		var target: Vector3 = get_parent().global_transform.origin
		var pos := global_transform.origin

		var from_target := pos - target

		# Check ranges.
		if from_target.length() < min_distance:
			from_target = from_target.normalized() * min_distance
		elif from_target.length() > max_distance:
			from_target = from_target.normalized() * max_distance

		from_target.y = height

		pos = _avoid_walls(target, target + from_target)
		# Keep the eye above the terrain instead of skimming it.
		var air := clearance(pos)
		if air < MIN_CLEARANCE:
			pos.y += MIN_CLEARANCE - air

		look_at_from_position(pos, target, Vector3.UP)
	elif camera_type == CameraType.TOP_DOWN:
		position.x = get_parent().global_transform.origin.x
		position.z = get_parent().global_transform.origin.z
		# Force rotation to prevent camera from being slanted after switching cameras while on a slope.
		rotation_degrees = Vector3(270, 180, 0)

	# Dynamic field of view from the vehicle's real velocity, smoothed to hide impacts.
	desired_fov = fov_for_speed(_body().linear_velocity.length())
	fov = lerpf(fov, desired_fov, FOV_SMOOTH_FACTOR)

	# Turn a little up or down.
	transform.basis = Basis(transform.basis[0], deg_to_rad(angle_v_adjust)) * transform.basis


func fov_for_speed(speed: float) -> float:
	return clampf(base_fov + maxf(speed - FOV_CHANGE_MIN_SPEED, 0.0) * FOV_SPEED_FACTOR, base_fov, 100.0)


func _body() -> RigidBody3D:
	return get_node(^"../..") as RigidBody3D


## Pulls the camera in front of static geometry between the vehicle and the camera.
func _avoid_walls(target: Vector3, wanted: Vector3) -> Vector3:
	var from := target + Vector3.UP * 0.5
	var query := PhysicsRayQueryParameters3D.create(from, wanted)
	var excluded: Array[RID] = []
	for body in _body().get_parent().get_children():
		if body is CollisionObject3D:
			excluded.append(body.get_rid())
	query.exclude = excluded
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit and hit.collider is StaticBody3D:
		var near := from.lerp(hit.position, 0.9)
		# Gain height for the distance lost, so the truck stays in view.
		return near + Vector3.UP * minf((wanted - near).length(), 3.0)
	return wanted


## Metres of air between a point and the static geometry directly below it.
func clearance(point: Vector3) -> float:
	var query := PhysicsRayQueryParameters3D.create(point, point + Vector3.DOWN * 25.0)
	var excluded: Array[RID] = []
	for body in _body().get_parent().get_children():
		if body is CollisionObject3D:
			excluded.append(body.get_rid())
	query.exclude = excluded
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit == null:
		return 999.0
	return point.y - (hit.position as Vector3).y


func update_camera() -> void:
	match camera_type:
		CameraType.EXTERIOR:
			transform = initial_transform
		CameraType.INTERIOR:
			global_transform = get_node(^"../../InteriorCameraPosition").global_transform
		CameraType.TOP_DOWN:
			global_transform = get_node(^"../../TopDownCameraPosition").global_transform

	# This detaches the camera transform from the parent spatial node, but only
	# for exterior and top-down cameras.
	set_as_top_level(camera_type != CameraType.INTERIOR)

	# The camera transition is meant to be instant, so make sure physics interpolation
	# doesn't change its appearance.
	reset_physics_interpolation()
