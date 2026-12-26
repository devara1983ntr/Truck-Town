extends Control
## Application controller: menus, navigation stack, game session and Android lifecycle.

const HUD := preload("res://scripts/hud.gd")
const JobRunner := preload("res://scripts/job_runner.gd")
const TOWN := preload("res://town/town_scene.tscn")
const VEHICLES := [
	{"name": "MiniVan", "scene": preload("res://vehicles/car_base.tscn"),
		"art": preload("res://car_select/choose_van.png"),
		"text": "Nimble all-rounder. Quickest steering and highest top speed."},
	{"name": "Trailer Truck", "scene": preload("res://vehicles/trailer_truck.tscn"),
		"art": preload("res://car_select/choose_trailer.png"),
		"text": "Cab with a jointed trailer. Slow, wide turns, long stops."},
	{"name": "Tow Truck", "scene": preload("res://vehicles/tow_truck.tscn"),
		"art": preload("res://car_select/choose_tow.png"),
		"text": "Always tows a small car on its hook. Middle weight and speed."},
]
const MOODS := ["Sunrise", "Day", "Sunset", "Night"]
const HELP := """Touch: ◀ ▶ steer. GAS drives forward. BRAKE / R stops, then reverses. P is the handbrake.
TURBO boosts while the bar lasts. HORN, LIGHT, CAM and RESET are at the top. II pauses.

Keyboard: W/S or ↑/↓ drive and brake, A/D or ←/→ steer, B handbrake, Shift turbo, H horn, L lights,
C camera, M time of day, U speed unit, R reset vehicle, P or Esc pause.

Jobs: follow the gold ring. Gates only need driving through. Pickups, drop-offs and parking bays need
a full stop for one second. RESET puts you back on the road if you get stuck."""

var town: Node3D = null
var hud: CanvasLayer = null
var runner: Node3D = null
var screen := ""
var selected_job := ""
var _stack: Array[String] = []
var _layer: CanvasLayer
var _page: Control
var _backdrop: ColorRect
var _loading := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_layer = CanvasLayer.new()
	_layer.layer = 10
	add_child(_layer)
	_backdrop = ColorRect.new()
	_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_layer.add_child(_backdrop)
	_page = Control.new()
	_page.theme = UI.theme()
	_page.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_layer.add_child(_page)
	Game.settings_changed.connect(_on_settings_changed)
	get_viewport().size_changed.connect(_refresh)
	Game.apply_graphics(null)
	open("main" if Game.settings.tutorial_seen else "welcome")


# --- Navigation ---------------------------------------------------------------

func open(name: String, remember := true) -> void:
	if remember and screen != "" and screen != name:
		_stack.append(screen)
	_leave_screen(screen, name)
	screen = name
	_refresh()


func close() -> void:
	var next: String = _stack.pop_back() if not _stack.is_empty() else ("" if town else "main")
	_leave_screen(screen, next)
	screen = next
	_refresh()


## Settings are persisted when the screen is left, not on every slider tick, so
## dragging a slider does not hammer the filesystem and the value still survives.
func _leave_screen(from: String, to: String) -> void:
	if from == "settings" and to != "settings":
		Game.save_game()


## The single handler for Android Back and Esc. Gamepad B is a brake, not Back.
func back() -> void:
	if _loading:
		return
	if screen != "":
		match screen:
			"main":
				open("quit")
			"welcome":
				_finish_welcome()
			_:
				close()
	elif hud:
		if not get_tree().paused:
			hud.show_pause()
		elif not hud._result_shown:
			hud.resume()


func _notification(what: int) -> void:
	match what:
		NOTIFICATION_WM_GO_BACK_REQUEST:
			back()
		NOTIFICATION_APPLICATION_PAUSED, NOTIFICATION_APPLICATION_FOCUS_OUT:
			# Calls, screen lock, app switch: pause, drop input, persist.
			if hud and screen == "" and not get_tree().paused:
				hud.show_pause()
			Game.save_game()
		NOTIFICATION_WM_CLOSE_REQUEST:
			Game.save_game()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"back"):
		back()
		get_viewport().set_input_as_handled()


func _refresh() -> void:
	if _page == null:
		return
	for child in _page.get_children():
		_page.remove_child(child)
		child.queue_free()
	if hud:
		hud.menu_open = screen != ""
	_backdrop.visible = screen != ""
	_backdrop.color = Color("0d141c") if town == null else Color(0.05, 0.08, 0.11, 0.96)
	_page.mouse_filter = Control.MOUSE_FILTER_STOP if screen != "" else Control.MOUSE_FILTER_IGNORE
	if screen == "":
		if hud:
			hud.focus_dialog.call_deferred()
		return
	var inset := UI.safe_insets(_page)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", int(inset.x) + 8)
	margin.add_theme_constant_override("margin_top", int(inset.y))
	margin.add_theme_constant_override("margin_right", int(inset.z) + 8)
	margin.add_theme_constant_override("margin_bottom", int(inset.w))
	_page.add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 12)
	margin.add_child(column)
	call("_screen_" + screen, column)
	_focus_first.call_deferred()


func _focus_first() -> void:
	var buttons := _page.find_children("*", "Button", true, false)
	if not buttons.is_empty() and buttons[0].is_inside_tree():
		buttons[0].grab_focus()


func _header(column: VBoxContainer, title: String) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 20)
	var button := UI.button("‹ Back", back)
	button.custom_minimum_size = Vector2(130, 56)
	row.add_child(button)
	row.add_child(UI.label(title, 34, UI.ACCENT))
	column.add_child(row)


func _scroll(column: VBoxContainer) -> VBoxContainer:
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.follow_focus = true
	column.add_child(scroll)
	var body := VBoxContainer.new()
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.add_theme_constant_override("separation", 12)
	scroll.add_child(body)
	return body


# --- Screens ------------------------------------------------------------------

func _screen_welcome(column: VBoxContainer) -> void:
	column.add_child(UI.label("How to drive", 34, UI.ACCENT))
	_scroll(column).add_child(UI.label(HELP, 21, Color.WHITE, true))
	column.add_child(UI.button("Got it", _finish_welcome, true))


func _finish_welcome() -> void:
	Game.set_setting("tutorial_seen", true)
	Game.save_game()
	_stack.clear()
	open("main", false)


func _screen_main(column: VBoxContainer) -> void:
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	var title := UI.label("TRUCK TOWN", 64, UI.ACCENT)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(title)
	var menu := VBoxContainer.new()
	menu.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	menu.custom_minimum_size.x = 340
	menu.add_theme_constant_override("separation", 10)
	column.add_child(menu)
	menu.add_child(UI.button("Play", open.bind("play"), true))
	menu.add_child(UI.button("Settings", open.bind("settings")))
	menu.add_child(UI.button("How to play", open.bind("help")))
	menu.add_child(UI.button("Credits", open.bind("credits")))
	menu.add_child(UI.button("Exit", open.bind("quit")))
	var credit := UI.label("Version %s   Developer: Jaya Prakash Sahu" %
			ProjectSettings.get_setting("application/config/version"), 16, Color(1, 1, 1, 0.6))
	credit.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(credit)


func _screen_play(column: VBoxContainer) -> void:
	_header(column, "Choose a job and a truck")
	var body := _scroll(column)
	var jobs := GridContainer.new()
	jobs.columns = 4
	body.add_child(jobs)
	var group := ButtonGroup.new()
	var entries: Array = [{"id": "", "name": "Free Drive", "brief": "No timer. Explore the town and race track."}]
	entries.append_array(Jobs.LIST)
	var brief := UI.label("", 19, Color(1, 1, 1, 0.85), true)
	var vehicle: int = Game.settings.last_vehicle
	for job: Dictionary in entries:
		var best := Game.best_time(job.id, vehicle)
		var button := UI.button(job.name + ("\nBest %.1f s" % best if best > 0 else ""), func() -> void:
			selected_job = job.id
			brief.text = job.brief)
		button.toggle_mode = true
		button.button_group = group
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.add_theme_stylebox_override("pressed", UI.box(Color("39536b"), 14, UI.ACCENT))
		if job.id == selected_job:
			button.button_pressed = true
			brief.text = job.brief
		jobs.add_child(button)
	body.add_child(brief)

	var moods := HBoxContainer.new()
	body.add_child(moods)
	moods.add_child(UI.label("Time of day  "))
	var mood_group := ButtonGroup.new()
	for i in MOODS.size():
		var button := UI.button(MOODS[i], Game.set_setting.bind("last_mood", i))
		button.toggle_mode = true
		button.button_group = mood_group
		button.button_pressed = i == Game.settings.last_mood
		button.custom_minimum_size = Vector2(130, 52)
		button.add_theme_stylebox_override("pressed", UI.box(Color("39536b"), 14, UI.ACCENT))
		moods.add_child(button)

	var cards := HBoxContainer.new()
	cards.add_theme_constant_override("separation", 14)
	body.add_child(cards)
	for i in VEHICLES.size():
		var card := VBoxContainer.new()
		card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		cards.add_child(card)
		var button := UI.button("Drive " + VEHICLES[i].name, start_game.bind(i), true)
		button.icon = VEHICLES[i].art
		button.expand_icon = true
		button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		button.vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP
		button.custom_minimum_size = Vector2(200, 190)
		card.add_child(button)
		card.add_child(UI.label(VEHICLES[i].text, 17, Color(1, 1, 1, 0.8), true))


func _screen_settings(column: VBoxContainer) -> void:
	_header(column, "Settings")
	var menu := _scroll(column)
	menu.add_child(UI.button("Audio", open.bind("audio")))
	menu.add_child(UI.button("Graphics", open.bind("graphics")))
	menu.add_child(UI.button("Controls", open.bind("controls")))


func _screen_audio(column: VBoxContainer) -> void:
	_header(column, "Audio")
	var body := _scroll(column)
	_slider(body, "Master volume", "volume_master", 0.0, 1.0)
	_slider(body, "Vehicle sounds", "volume_vehicle", 0.0, 1.0)
	_slider(body, "Town ambience", "volume_ambient", 0.0, 1.0)
	_toggle(body, "Mute all", "muted")


func _screen_graphics(column: VBoxContainer) -> void:
	_header(column, "Graphics")
	var body := _scroll(column)
	_choice(body, "Quality", "quality", ["Low (30 FPS)", "Medium", "High"])
	body.add_child(UI.label("Low: 60% resolution, no shadows. Medium: 77% resolution, short shadows. "
			+ "High: full resolution, anti-aliasing, glow and headlight shadows.", 18, Color(1, 1, 1, 0.75), true))
	if RenderingServer.get_current_rendering_method() == "forward_plus":
		_toggle(body, "SDFGI global illumination (High only)", "sdfgi")


func _screen_controls(column: VBoxContainer) -> void:
	_header(column, "Controls")
	var body := _scroll(column)
	_toggle(body, "Show driving buttons", "show_touch")
	_toggle(body, "Left-handed layout (pedals on the left)", "left_handed")
	_slider(body, "Button size", "control_size", 0.8, 1.3)
	_slider(body, "Button visibility", "control_opacity", 0.4, 1.0)
	_toggle(body, "Auto-accelerate on touchscreens", "auto_accelerate")
	_toggle(body, "Vibration", "vibration")
	_choice(body, "Speed unit", "speed_unit", ["m/s", "km/h", "mph"])
	body.add_child(UI.button("Erase best times", open.bind("erase")))


func _screen_help(column: VBoxContainer) -> void:
	_header(column, "How to play")
	_scroll(column).add_child(UI.label(HELP, 21, Color.WHITE, true))


func _screen_credits(column: VBoxContainer) -> void:
	_header(column, "Credits")
	var text := """Truck Town 1.0.0
Developer: Jaya Prakash Sahu

Based on the "Truck Town" demo from the Godot demo projects (MIT licence).
Copyright (c) 2014-present Godot Engine contributors.
Copyright (c) 2007-2014 Juan Linietsky, Ariel Manzur.

"Lowpoly lamp" by RitiWox, licensed under CC-BY 4.0
https://sketchfab.com/3d-models/lowpoly-lamp-c020f6af78f7482f8cf2ac84d05c08a5
"tree low-poly" by Ricardo Sanchez, licensed under CC-BY 4.0
https://sketchfab.com/3d-models/tree-low-poly-4cd243eb74c74b3ea2190ebcec0439fb
Licence: http://creativecommons.org/licenses/by/4.0/

Ambience (CC0, freesound.org): nyoz, pawsound, roisin.gleeson, DidntGoToFilmSchool.
Sound button icons: Kenney (CC0). App icon: AI-generated for this project.

Built with Godot Engine:
"""
	text += Engine.get_license_text()
	_scroll(column).add_child(UI.label(text, 18, Color.WHITE, true))


func _screen_quit(column: VBoxContainer) -> void:
	_confirm(column, "Exit Truck Town?", "Exit", func() -> void:
		Game.save_game()
		get_tree().quit())


func _screen_erase(column: VBoxContainer) -> void:
	_confirm(column, "Erase all best times?", "Erase", func() -> void:
		Game.reset_progress()
		close())


func _confirm(column: VBoxContainer, question: String, yes: String, action: Callable) -> void:
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	column.add_child(box)
	box.add_child(UI.label(question, 30))
	box.add_child(UI.button("Cancel", close, true))
	box.add_child(UI.button(yes, action))


# --- Setting widgets ----------------------------------------------------------

func _row(body: VBoxContainer, text: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	var label := UI.label(text)
	label.custom_minimum_size.x = 440
	row.add_child(label)
	body.add_child(row)
	return row


func _slider(body: VBoxContainer, text: String, key: String, low: float, high: float) -> void:
	var slider := HSlider.new()
	slider.min_value = low
	slider.max_value = high
	slider.step = 0.05
	slider.value = Game.settings[key]
	slider.custom_minimum_size = Vector2(320, 48)
	slider.value_changed.connect(func(value: float) -> void: Game.set_setting(key, value))
	_row(body, text).add_child(slider)


func _toggle(body: VBoxContainer, text: String, key: String) -> void:
	var check := CheckButton.new()
	check.button_pressed = Game.settings[key]
	check.text = "On" if check.button_pressed else "Off"
	check.custom_minimum_size = Vector2(140, 52)
	check.toggled.connect(func(on: bool) -> void:
		check.text = "On" if on else "Off"
		Game.set_setting(key, on))
	_row(body, text).add_child(check)


func _choice(body: VBoxContainer, text: String, key: String, options: Array) -> void:
	var row := _row(body, text)
	var group := ButtonGroup.new()
	for i in options.size():
		var button := UI.button(options[i], Game.set_setting.bind(key, i))
		button.custom_minimum_size = Vector2(150, 52)
		button.toggle_mode = true
		button.button_group = group
		button.button_pressed = Game.settings[key] == i
		button.add_theme_stylebox_override("pressed", UI.box(Color("39536b"), 14, UI.ACCENT))
		row.add_child(button)


func _on_settings_changed() -> void:
	Game.apply_graphics(town)
	if is_instance_valid(town):
		var speedometer: Button = town.get_node(^"%Speedometer")
		speedometer.speed_unit = Game.settings.speed_unit


# --- Game session -------------------------------------------------------------

func start_game(vehicle: int) -> void:
	if _loading or town:
		return
	_loading = true
	Game.set_setting("last_vehicle", vehicle)
	for child in _page.get_children():
		_page.remove_child(child)
		child.queue_free()
	var loading := UI.label("Loading the town…", 30)
	loading.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	_page.add_child(loading)
	# Two frames so the loading text is on screen before the blocking load.
	await get_tree().process_frame
	await get_tree().process_frame

	var car: Node3D = VEHICLES[vehicle].scene.instantiate()
	car.name = "car"
	town = TOWN.instantiate()
	town.mood = Game.settings.last_mood
	town.process_mode = Node.PROCESS_MODE_PAUSABLE
	town.setup(car, to_menu, Game.settings.sdfgi)
	get_parent().add_child(town)
	var body: VehicleBody3D = car.get_child(0)

	runner = null
	var job := Jobs.find(selected_job)
	if not job.is_empty():
		runner = JobRunner.new()
		town.add_child(runner)
		runner.begin(job, body, vehicle)

	hud = HUD.new()
	add_child(hud)
	hud.restart_requested.connect(restart)
	hud.menu_requested.connect(to_menu)
	hud.settings_requested.connect(open.bind("settings"))
	hud.help_requested.connect(open.bind("help"))
	hud.attach(town, body, runner)
	Game.apply_graphics(town)
	if Game.settings.last_mood >= 2:
		body.set_headlights(true)
	_stack.clear()
	_loading = false
	open("", false)


func _end_session() -> void:
	for action: StringName in [&"accelerate", &"reverse", &"turn_left", &"turn_right", &"boost", &"handbrake"]:
		Input.action_release(action)
	get_tree().paused = false
	if hud:
		remove_child(hud)
		hud.queue_free()
		hud = null
	if town:
		town.get_parent().remove_child(town)
		town.queue_free()
		town = null
	runner = null


func restart() -> void:
	_end_session()
	start_game(Game.settings.last_vehicle)


func to_menu() -> void:
	_end_session()
	Game.save_game()
	_stack.assign(["main"])
	open("play", false)
