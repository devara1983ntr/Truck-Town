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


func begin(p_job: Dictionary, p_car: VehicleBody3D, p_vehicle: int) -> void:
	job = p_job
	car = p_car
	vehicle_index = p_vehicle
	_marker = MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	var radius := GATE_RADIUS if job.type == "checkpoint" else ZONE_RADIUS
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
		# The physics space is only queryable after the first step.
		_placed = true
		_place_marker()
	elapsed += delta
	var reached := false
	if job.type == "checkpoint":
		reached = distance_to_target() < GATE_RADIUS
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
