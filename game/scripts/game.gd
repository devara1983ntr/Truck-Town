extends Node
## Autoload "Game": persistent settings and progress, audio and graphics application.

signal settings_changed

const SAVE_VERSION := 1
const DEFAULTS := {
	"volume_master": 1.0,
	"volume_vehicle": 1.0,
	"volume_ambient": 1.0,
	"muted": false,
	"quality": 1,
	"sdfgi": false,
	"left_handed": false,
	"control_size": 1.0,
	"control_opacity": 0.8,
	"auto_accelerate": false,
	"show_touch": true,
	"vibration": true,
	"speed_unit": 1,
	"last_vehicle": 0,
	"last_mood": 1,
	"tutorial_seen": false,
}
const LIMITS := {
	"volume_master": [0.0, 1.0], "volume_vehicle": [0.0, 1.0], "volume_ambient": [0.0, 1.0],
	"quality": [0, 2], "control_size": [0.8, 1.3], "control_opacity": [0.4, 1.0],
	"speed_unit": [0, 2], "last_vehicle": [0, 2], "last_mood": [0, 3],
}

var save_path := "user://save.json"
## Set by _quarantine_newer() when a save from a newer build had to be set aside.
var newer_save_kept := ""
var settings: Dictionary = DEFAULTS.duplicate()
## "<job id>:<vehicle index>" -> best time in seconds.
var best_times: Dictionary = {}
var _bus_base: Dictionary = {}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for i in AudioServer.bus_count:
		_bus_base[AudioServer.get_bus_name(i)] = AudioServer.get_bus_volume_linear(i)
	if OS.has_feature("mobile"):
		settings.quality = 1
	else:
		settings.quality = 2
	load_game()
	apply_audio()


func set_setting(key: String, value: Variant) -> void:
	if not DEFAULTS.has(key):
		push_warning("Unknown setting: " + key)
		return
	settings[key] = _validated(key, value)
	if key.begins_with("volume") or key == "muted":
		apply_audio()
	settings_changed.emit()


func _validated(key: String, value: Variant) -> Variant:
	var fallback: Variant = DEFAULTS[key]
	if fallback is bool:
		return value if value is bool else fallback
	if not (value is float or value is int):
		return fallback
	if not is_finite(float(value)):
		return fallback
	var v := clampf(float(value), LIMITS[key][0], LIMITS[key][1])
	if fallback is int:
		return int(v)
	return v


## Returns true if this is a new best time.
func record_time(job_id: String, vehicle: int, seconds: float) -> bool:
	var key := "%s:%d" % [job_id, vehicle]
	var is_best: bool = not best_times.has(key) or seconds < float(best_times[key])
	if is_best:
		best_times[key] = seconds
	save_game()
	return is_best


func best_time(job_id: String, vehicle: int) -> float:
	return float(best_times.get("%s:%d" % [job_id, vehicle], -1.0))


func reset_progress() -> void:
	best_times.clear()
	save_game()


## Writes to a temporary file, keeps the previous good save as .bak, then renames.
func save_game() -> bool:
	var tmp := save_path + ".tmp"
	var file := FileAccess.open(tmp, FileAccess.WRITE)
	if file == null:
		push_warning("Save failed: %s" % error_string(FileAccess.get_open_error()))
		return false
	file.store_string(JSON.stringify({"version": SAVE_VERSION, "settings": settings, "best_times": best_times}))
	file.flush()
	var write_error := file.get_error()
	file.close()
	if write_error != OK:
		return false
	if FileAccess.file_exists(save_path) and not _read(save_path).is_empty():
		DirAccess.copy_absolute(save_path, save_path + ".bak")
	return DirAccess.rename_absolute(tmp, save_path) == OK


func load_game() -> void:
	_quarantine_newer(save_path)
	_quarantine_newer(save_path + ".bak")
	var data := _read(save_path)
	if data.is_empty():
		data = _read(save_path + ".bak")
	if data.is_empty():
		return
	var stored: Variant = data.get("settings", {})
	if stored is Dictionary:
		for key: String in DEFAULTS:
			if stored.has(key):
				settings[key] = _validated(key, stored[key])
	best_times.clear()
	var times: Variant = data.get("best_times", {})
	if times is Dictionary:
		for key: Variant in times:
			var t: Variant = times[key]
			if key is String and (t is float or t is int) and float(t) > 0.0:
				best_times[key] = float(t)


## A save written by a newer build is never applied and must never be destroyed.
## Park a copy beside it with the version in the name before anything can rename
## over the original, and remember where it went.
func _quarantine_newer(path: String) -> void:
	if not FileAccess.file_exists(path):
		return
	var json := JSON.new()
	if json.parse(FileAccess.get_file_as_string(path)) != OK or not json.data is Dictionary:
		return
	var version: Variant = json.data.get("version", 0)
	if not (version is float or version is int):
		return
	if int(version) <= SAVE_VERSION:
		return
	var kept := "%s.v%d" % [save_path, int(version)]
	if not FileAccess.file_exists(kept):
		DirAccess.copy_absolute(path, kept)
	newer_save_kept = kept


## Empty result means missing, corrupt, or written by a newer version.
func _read(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var json := JSON.new()
	if json.parse(FileAccess.get_file_as_string(path)) != OK or not json.data is Dictionary:
		return {}
	var version: Variant = json.data.get("version", 0)
	if not (version is float or version is int) or int(version) < 1 or int(version) > SAVE_VERSION:
		return {}
	return json.data


func apply_audio() -> void:
	var map := {"Master": "volume_master", "Vehicle": "volume_vehicle", "Ambient": "volume_ambient"}
	for bus: String in map:
		var i := AudioServer.get_bus_index(bus)
		if i >= 0:
			AudioServer.set_bus_volume_linear(i, _bus_base.get(bus, 1.0) * float(settings[map[bus]]))
	AudioServer.set_bus_mute(0, settings.muted)


## Applies the quality preset to the viewport and to a loaded town.
func apply_graphics(town: Node3D) -> void:
	var q: int = settings.quality
	var viewport := get_viewport()
	viewport.scaling_3d_scale = [0.6, 0.77, 1.0][q]
	viewport.msaa_3d = Viewport.MSAA_2X if q == 2 else Viewport.MSAA_DISABLED
	RenderingServer.directional_shadow_atlas_set_size([1024, 2048, 4096][q], true)
	Engine.max_fps = 30 if q == 0 else 60
	if town == null:
		return
	for light: Node in town.find_children("*", "DirectionalLight3D", true, false):
		light.shadow_enabled = q > 0
		light.directional_shadow_max_distance = [30.0, 50.0, 80.0][q]
	var environment: Environment = town.get_node(^"WorldEnvironment").environment
	environment.glow_enabled = q == 2
	environment.sdfgi_enabled = q == 2 and settings.sdfgi \
			and RenderingServer.get_current_rendering_method() == "forward_plus"
	for light: Node in town.find_children("*", "SpotLight3D", true, false):
		light.shadow_enabled = q == 2
	# The 10 street lamps are OmniLight3D and carry their own shadows, which the
	# directional/spot loops above never touched. No device has shown headroom for
	# 10 omni shadow casters, so only High keeps them.
	for light: Node in town.find_children("*", "OmniLight3D", true, false):
		light.shadow_enabled = q == 2


func vibrate(milliseconds: int) -> void:
	if settings.vibration:
		Input.vibrate_handheld(milliseconds)


## Sends an action through the normal input pipeline, so polling and _input() both see it.
func send_action(action: StringName, pressed: bool) -> void:
	var event := InputEventAction.new()
	event.action = action
	event.pressed = pressed
	event.strength = 1.0 if pressed else 0.0
	Input.parse_input_event(event)
