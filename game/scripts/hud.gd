extends CanvasLayer
## In-town overlay: objective panel, touch controls, pause menu and results.
## The application controller (car_select.gd) owns the menus this asks for.

signal restart_requested
signal menu_requested
signal settings_requested
signal help_requested

const TouchControls := preload("res://scripts/touch_controls.gd")

var car: VehicleBody3D
var runner: Node3D
## Set by the application controller while a menu covers the pause dialog, so the
## pause key does not resume driving behind Settings or Help.
var menu_open := false
var town: Node3D
var touch: Control
var overlay: Control
var objective_label: Label
var detail_label: Label
var gear_label: Label
var _root: Control
var _panel: PanelContainer
var _result_shown := false


func _ready() -> void:
	layer = 5
	process_mode = Node.PROCESS_MODE_ALWAYS
	_root = Control.new()
	_root.theme = UI.theme()
	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_root)

	var info := PanelContainer.new()
	info.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.add_child(info)
	var column := VBoxContainer.new()
	info.add_child(column)
	objective_label = UI.label("", 22, UI.ACCENT)
	detail_label = UI.label("", 18)
	gear_label = UI.label("", 18)
	column.add_child(objective_label)
	column.add_child(detail_label)
	column.add_child(gear_label)
	var inset := UI.safe_insets(_root)
	info.position = Vector2(inset.x, inset.y)

	touch = TouchControls.new()
	# Pausable: stops accepting touches and releases everything while paused.
	touch.process_mode = Node.PROCESS_MODE_PAUSABLE
	_root.add_child(touch)

	overlay = ColorRect.new()
	overlay.color = Color(0, 0, 0, 0.6)
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.hide()
	_root.add_child(overlay)


func attach(p_town: Node3D, p_car: VehicleBody3D, p_runner: Node3D) -> void:
	town = p_town
	car = p_car
	runner = p_runner
	if runner:
		runner.finished.connect(_on_job_finished)
	# Speed and turbo gauges from the original scene, moved clear of the pedals.
	var gauges: Control = town.get_node(^"CarUI")
	gauges.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	gauges.offset_left = -180
	gauges.offset_right = 180
	gauges.offset_top = -84
	gauges.offset_bottom = -16
	gauges.alignment = BoxContainer.ALIGNMENT_CENTER


func _process(_delta: float) -> void:
	if not is_instance_valid(car):
		return
	var gear_name: String = {-1: "R", 0: "N", 1: "D"}[car.gear]
	gear_label.text = "Gear %s%s" % [gear_name, "   Lights on" if car.headlights_active else ""]
	if runner:
		objective_label.text = runner.job.name + ": " + runner.objective()
		var to: Vector2 = runner.target() - Vector2(car.global_position.x, car.global_position.z)
		var forward := Vector2(car.global_transform.basis.z.x, car.global_transform.basis.z.z)
		detail_label.text = "%s  %d m    Time left %d s" % [
				_direction(forward.angle_to(to)), int(to.length()), int(ceil(runner.time_left()))]
	else:
		objective_label.text = "Free Drive"
		detail_label.text = "Explore the town. Pause for jobs and settings."


## Words instead of colour or icons so the hint is readable by everyone.
func _direction(angle: float) -> String:
	if absf(angle) < PI / 6:
		return "↑ Ahead"
	if absf(angle) > PI * 5 / 6:
		return "↓ Behind"
	return "→ Right" if angle > 0 else "← Left"


func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"pause") or event.is_action_pressed(&"toggle_controls"):
		if not get_tree().paused:
			show_pause()
		elif not _result_shown and not menu_open:
			resume()
		# While a menu is open the key is swallowed, so it cannot unpause the game
		# underneath; the menu's own Back button is the way out.
		get_viewport().set_input_as_handled()


func show_pause() -> void:
	if _result_shown:
		return
	touch.release_all()
	get_tree().paused = true
	_dialog("Paused", "", [
		["Resume", resume, true],
		["Restart", restart_requested.emit, false],
		["Change time of day", _cycle_mood, false],
		["Settings", settings_requested.emit, false],
		["How to play", help_requested.emit, false],
		["Exit to main menu", menu_requested.emit, false],
	])


func resume() -> void:
	overlay.hide()
	_panel = null
	get_tree().paused = false


func focus_dialog() -> void:
	if overlay.visible and _panel:
		var first: Array[Node] = _panel.find_children("*", "Button", true, false)
		if not first.is_empty():
			first[0].grab_focus()


func _cycle_mood() -> void:
	town.mood = wrapi(town.mood + 1, 0, town.Mood.size())
	Game.set_setting("last_mood", town.mood)


func _on_job_finished(success: bool, seconds: float, new_best: bool) -> void:
	_result_shown = true
	touch.release_all()
	get_tree().paused = true
	var text := "Time %.1f s%s" % [seconds, "   New best!" if new_best else ""] if success \
			else "Time ran out. Try again."
	_dialog("Job complete" if success else "Job failed", text, [
		["Drive it again", restart_requested.emit, true],
		["Main menu", menu_requested.emit, false],
	])


func _dialog(title: String, body: String, entries: Array) -> void:
	for child in overlay.get_children():
		child.queue_free()
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(center)
	_panel = PanelContainer.new()
	center.add_child(_panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 10)
	_panel.add_child(column)
	column.add_child(UI.label(title, 34, UI.ACCENT))
	if body:
		column.add_child(UI.label(body))
	var grid := GridContainer.new()
	grid.columns = 2 if entries.size() > 3 else 1
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	column.add_child(grid)
	for e: Array in entries:
		grid.add_child(UI.button(e[0], e[1], e[2]))
	overlay.show()
	focus_dialog.call_deferred()
