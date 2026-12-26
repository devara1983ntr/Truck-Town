extends Control
## Multi-touch driving buttons. Each finger is tracked by index, so steering,
## pedals and utility buttons work together. An action is held while at least one
## finger is on its button.

const MOUSE_ID := -100

## action -> {"label", "center", "radius", "hold"}
var buttons: Dictionary = {}
var _fingers: Dictionary = {}  # finger id -> action ("" if on nothing)


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	resized.connect(layout)
	Game.settings_changed.connect(layout)
	visibility_changed.connect(func() -> void:
		if not is_visible_in_tree():
			release_all())
	layout()


func layout() -> void:
	release_all()
	var inset := UI.safe_insets(self)
	var s: float = Game.settings.control_size
	var left := inset.x + 8.0
	var right := size.x - inset.z - 8.0
	var bottom := size.y - inset.w - 8.0
	var r := 66.0 * s
	var steer := [
		["turn_left", "◀", Vector2(left + r, bottom - r), r],
		["turn_right", "▶", Vector2(left + r * 3.25, bottom - r), r],
	]
	var pedals := [
		["accelerate", "GAS", Vector2(right - r, bottom - r * 1.25), r * 1.15],
		["reverse", "BRAKE\n  / R", Vector2(right - r * 3.4, bottom - r * 0.9), r * 0.92],
		["handbrake", "P", Vector2(right - r * 3.5, bottom - r * 2.85), r * 0.6],
		["boost", "TURBO", Vector2(right - r * 1.1, bottom - r * 3.45), r * 0.68],
	]
	if Game.settings.left_handed:
		# Mirror the two clusters; keep left/right arrows in their natural order.
		for p: Array in pedals:
			p[2].x = inset.x + (size.x - inset.z - p[2].x)
		var width := r * 4.25
		for p: Array in steer:
			p[2].x += size.x - inset.z - inset.x - width - 16.0
	var u := 36.0 * s
	var top := inset.y + u
	var utility := [
		["pause", "II", Vector2(size.x - inset.z - u, top), u],
		["cycle_camera", "CAM", Vector2(size.x - inset.z - u * 3.2, top), u],
		["toggle_headlights", "LIGHT", Vector2(size.x - inset.z - u * 5.4, top), u],
		["honk", "HORN", Vector2(size.x - inset.z - u * 7.6, top), u],
		["reset_vehicle", "RESET", Vector2(size.x - inset.z - u * 9.8, top), u],
	]
	buttons.clear()
	var all := utility + (steer + pedals if Game.settings.show_touch else [])
	for b: Array in all:
		buttons[b[0]] = {"label": b[1], "center": b[2], "radius": b[3]}
	queue_redraw()


func action_at(point: Vector2) -> String:
	for action: String in buttons:
		if point.distance_to(buttons[action].center) <= buttons[action].radius * 1.08:
			return action
	return ""


func held(action: String) -> bool:
	return action != "" and action in _fingers.values()


func _input(event: InputEvent) -> void:
	if not is_visible_in_tree():
		return
	if event is InputEventScreenTouch:
		if event.pressed and not event.canceled:
			_move(event.index, _local(event.position))
		else:
			_lift(event.index)
	elif event is InputEventScreenDrag:
		if _fingers.has(event.index):
			_move(event.index, _local(event.position))
	elif event is InputEventMouse and not DisplayServer.is_touchscreen_available() \
			and event.device != InputEvent.DEVICE_ID_EMULATION:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				_move(MOUSE_ID, _local(event.position))
			else:
				_lift(MOUSE_ID)
		elif event is InputEventMouseMotion and _fingers.has(MOUSE_ID):
			_move(MOUSE_ID, _local(event.position))


func _local(point: Vector2) -> Vector2:
	return get_global_transform_with_canvas().affine_inverse() * point


func _move(finger: int, point: Vector2) -> void:
	var action := action_at(point)
	var old: String = _fingers.get(finger, "")
	if old == action:
		_fingers[finger] = action
		return
	_fingers[finger] = action
	if old != "" and not held(old):
		Game.send_action(old, false)
	if action != "":
		var already := _fingers.values().count(action) > 1
		if not already:
			Game.send_action(action, true)
	queue_redraw()


func _lift(finger: int) -> void:
	if not _fingers.has(finger):
		return
	var old: String = _fingers[finger]
	_fingers.erase(finger)
	if old != "" and not held(old):
		Game.send_action(old, false)
	queue_redraw()


func release_all() -> void:
	for finger: int in _fingers.keys():
		_lift(finger)


func _notification(what: int) -> void:
	if what == NOTIFICATION_EXIT_TREE or what == NOTIFICATION_APPLICATION_PAUSED \
			or what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_PAUSED:
		release_all()


func _draw() -> void:
	var alpha: float = Game.settings.control_opacity
	var font := get_theme_default_font()
	for action: String in buttons:
		var b: Dictionary = buttons[action]
		var down := held(action)
		var fill := UI.ACCENT if down else UI.INK
		fill.a = alpha * (0.95 if down else 0.65)
		draw_circle(b.center, b.radius, fill, true, -1.0, true)
		draw_circle(b.center, b.radius, Color(1, 1, 1, alpha * 0.8), false, 2.5, true)
		var font_size := int(b.radius * (0.7 if b.label.length() < 3 else 0.3))
		var lines: PackedStringArray = b.label.split("\n")
		for i in lines.size():
			var width: float = b.radius * 2.0
			var y: float = b.center.y + font_size * (0.35 + i - (lines.size() - 1) * 0.5)
			draw_string(font, Vector2(b.center.x - b.radius, y), lines[i].strip_edges(),
					HORIZONTAL_ALIGNMENT_CENTER, width, font_size,
					UI.INK if down else Color(1, 1, 1, maxf(alpha, 0.85)))
