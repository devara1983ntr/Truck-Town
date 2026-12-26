extends Node3D
## Runs one job in the town: marker, objective, timer, success and failure.

signal finished(success: bool, seconds: float, new_best: bool)

const GATE_RADIUS := 4.5
const ZONE_RADIUS := 3.2
const STOP_SPEED := 0.6
const HOLD_SECONDS := 1.0

var job: Dictionary
var car: VehicleBody3D
var vehicle_index := 0
var step := 0
var elapsed := 0.0
var hold := 0.0
var done := false
var _marker: MeshInstance3D
## Every body of the rig: the cab plus any jointed trailer or towed body.
var _rig: Array = []
## Furthest body from the cab, in metres. Sizes the bay so "fully inside" is
## reachable with the longest rig and not only with the van.
var _rig_extent := 0.0


func begin(p_job: Dictionary, p_car: VehicleBody3D, p_vehicle: int) -> void:
	job = p_job
	car = p_car
	vehicle_index = p_vehicle
	_collect_rig()
	_marker = MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	var radius := zone_radius()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = 1.2
	mesh.cap_top = false
	mesh.cap_bottom = false
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.albedo_color = Color(1.0, 0.72, 0.1, 0.45)
	mesh.material = material
	_marker.mesh = mesh
	_marker.physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
	add_child(_marker)
	_place_marker()


func target() -> Vector2:
	return job.points[mini(step, job.points.size() - 1)]


func time_left() -> float:
	return maxf(job.limit - elapsed, 0.0)


func distance_to_target() -> float:
	return Vector2(car.global_position.x, car.global_position.z).distance_to(target())


func _flat(v: Vector3) -> Vector2:
	return Vector2(v.x, v.z)


## Cab plus every jointed follower it has to drag along.
func _collect_rig() -> void:
	_rig = [car]
	var parent := car.get_parent()
	if parent:
		for sibling in parent.get_children():
			if sibling != car and sibling is VehicleBody3D:
				_rig.append(sibling)
	_rig_extent = 0.0
	for body: Node3D in _rig:
		_rig_extent = maxf(_rig_extent, _flat(body.global_position - car.global_position).length())


## Radius the whole rig must fit inside. Only parking bays claim "fully inside",
## so only they grow, by the rig's own length, to fit a trailer or a towed car.
## Gates and pickups keep their existing radius and therefore their difficulty.
func zone_radius() -> float:
	if job.type == "parking":
		return ZONE_RADIUS + _rig_extent
	return GATE_RADIUS if job.type == "checkpoint" else ZONE_RADIUS


## True when the whole rig is inside the bay and stopped.
func rig_is_parked() -> bool:
	return rig_distance_to_target() < zone_radius() and rig_speed() < STOP_SPEED


## Distance from the target to the furthest body of the rig, not just the cab.
func rig_distance_to_target() -> float:
	var point := target()
	var worst := 0.0
	for body: Node3D in _rig:
		if is_instance_valid(body):
			worst = maxf(worst, _flat(body.global_position).distance_to(point))
	return worst


## The whole rig has to be stopped, not only the cab.
func rig_speed() -> float:
	var fastest := 0.0
	for body: RigidBody3D in _rig:
		if is_instance_valid(body):
			fastest = maxf(fastest, body.linear_velocity.length())
	return fastest


func objective() -> String:
	match job.type:
		"checkpoint":
			return "Gate %d of %d" % [mini(step + 1, job.points.size()), job.points.size()]
		"delivery":
			return "Stop at the pickup" if step == 0 else "Cargo loaded. Stop at the drop-off"
	return "Stop inside the bay"


func _place_marker() -> void:
	var point := target()
	var ground := 0.0
	if is_inside_tree():
		var query := PhysicsRayQueryParameters3D.create(
				Vector3(point.x, 40, point.y), Vector3(point.x, -10, point.y))
		query.exclude = [car.get_rid()]
		var hit := get_world_3d().direct_space_state.intersect_ray(query)
		if hit:
			ground = hit.position.y
	_marker.position = Vector3(point.x, ground + 0.6, point.y)


var _placed := false


func _physics_process(delta: float) -> void:
	if done or car == null:
		return
	if not _placed:
		# The physics space is only queryable after the first step, and the rig is
		# only fully parented then.
		_placed = true
		_collect_rig()
		_place_marker()
	elapsed += delta
	var reached := false
	if job.type == "checkpoint":
		reached = distance_to_target() < GATE_RADIUS
	elif job.type == "parking":
		if rig_is_parked():
			hold += delta
			reached = hold >= HOLD_SECONDS
		else:
			hold = 0.0
	elif distance_to_target() < ZONE_RADIUS and car.linear_velocity.length() < STOP_SPEED:
		hold += delta
		reached = hold >= HOLD_SECONDS
	else:
		hold = 0.0

	if reached:
		step += 1
		hold = 0.0
		Game.vibrate(40)
		if step >= job.points.size():
			_finish(true)
		else:
			_place_marker()
	elif elapsed >= job.limit:
		_finish(false)


func _finish(success: bool) -> void:
	done = true
	_marker.hide()
	var new_best := false
	if success:
		new_best = Game.record_time(job.id, vehicle_index, elapsed)
	finished.emit(success, elapsed, new_best)
