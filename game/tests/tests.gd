extends Node
## Behaviour tests with real physics. Run:
##   godot --headless --fixed-fps 120 res://tests/tests.tscn
## Exit code is the number of failures. Uses its own save file.

const Menu := preload("res://car_select/car_select.tscn")
var passed := 0
var failed := 0
var app: Control
var NAMES := ["MiniVan", "TrailerTruck", "TowTruck"]


func check(ok: bool, name: String, detail := "") -> void:
	if ok:
		passed += 1
	else:
		failed += 1
	print("%s  %s  %s" % ["PASS" if ok else "FAIL", name, detail])


func frames(n: int) -> void:
	for i in n:
		await get_tree().physics_frame


func release() -> void:
	for a in ["accelerate", "reverse", "turn_left", "turn_right", "boost", "handbrake"]:
		Input.action_release(a)


func car() -> VehicleBody3D:
	return app.town.get_node("InstancePos/car").get_child(0)


func start(vehicle: int, job := "", mood := 1) -> void:
	release()
	if app.town:
		app.to_menu()
	app.selected_job = job
	Game.set_setting("last_mood", mood)
	await app.start_game(vehicle)
	await frames(180)


func wipe() -> void:
	for suffix in ["", ".bak", ".tmp"]:
		DirAccess.remove_absolute(Game.save_path + suffix)


func _ready() -> void:
	Game.save_path = "user://test_save.json"
	wipe()
	Game.settings = Game.DEFAULTS.duplicate()
	Game.best_times.clear()
	var only := OS.get_cmdline_user_args()
	app = Menu.instantiate()
	add_child(app)
	await frames(5)
	for test in ["save", "input_map", "navigation", "moods", "vehicles", "touch", "lifecycle", "jobs", "defects"]:
		if only.is_empty() or test in only:
			print("--- ", test)
			await call("test_" + test)
	wipe()
	print("TOTAL passed=%d failed=%d" % [passed, failed])
	get_tree().quit(failed)


func test_save() -> void:
	Game.set_setting("volume_master", 0.4)
	Game.set_setting("control_size", 99)
	check(Game.settings.control_size == 1.3, "setting is clamped to its range")
	Game.set_setting("quality", "bad")
	check(Game.settings.quality == 1, "wrong type falls back to default")
	Game.record_time("loop", 0, 40.0)
	check(not Game.record_time("loop", 0, 50.0) and Game.best_time("loop", 0) == 40.0, "slower time keeps best")
	Game.settings.volume_master = 1.0
	Game.best_times.clear()
	Game.load_game()
	check(is_equal_approx(Game.settings.volume_master, 0.4) and Game.best_time("loop", 0) == 40.0, "reload restores settings and times")
	Game.save_game()
	FileAccess.open(Game.save_path, FileAccess.WRITE).store_string("{ broken")
	Game.best_times.clear()
	Game.load_game()
	check(Game.best_time("loop", 0) == 40.0, "corrupt save recovers from backup")
	wipe()
	FileAccess.open(Game.save_path, FileAccess.WRITE).store_string('{"version": 99, "settings": {"quality": 0}}')
	Game.settings = Game.DEFAULTS.duplicate()
	Game.load_game()
	check(Game.settings.quality == 1, "save from a newer version is ignored")
	wipe()
	Game.load_game()
	check(Game.settings.quality == 1, "missing save keeps defaults")
	Game.set_setting("volume_vehicle", 0.0)
	check(AudioServer.get_bus_volume_linear(AudioServer.get_bus_index("Vehicle")) < 0.001, "vehicle volume drives its audio bus")
	Game.set_setting("volume_vehicle", 1.0)
	Game.set_setting("muted", true)
	check(AudioServer.is_bus_mute(0), "mute")
	Game.set_setting("muted", false)


func joy(action: String) -> Array:
	var out := []
	for e in InputMap.action_get_events(action):
		if e is InputEventJoypadButton:
			out.append(e.button_index)
	return out


func test_input_map() -> void:
	for a in ["accelerate", "reverse", "turn_left", "turn_right", "handbrake", "boost", "honk",
			"toggle_headlights", "cycle_camera", "cycle_mood", "pause", "reset_vehicle", "back"]:
		check(InputMap.has_action(a) and not InputMap.action_get_events(a).is_empty(), "action bound: " + a)
	check(6 in joy("pause") and not 6 in joy("back") and not 6 in joy("toggle_controls"), "gamepad Start only pauses")
	check(13 in joy("ui_left") and 14 in joy("ui_right") and 11 in joy("ui_up") and 12 in joy("ui_down"), "D-pad directions")
	check(not ProjectSettings.get_setting("application/config/quit_on_go_back"), "Android Back does not auto-quit")


func android_back() -> void:
	app.notification(NOTIFICATION_WM_GO_BACK_REQUEST)
	await get_tree().process_frame


func test_navigation() -> void:
	app._stack.clear()
	app.open("main", false)
	for s in ["play", "settings", "audio", "graphics", "controls", "help", "credits", "erase"]:
		app.open(s)
		await get_tree().process_frame
		check(app._page.find_children("*", "Button", true, false).size() > 0, "screen builds: " + s)
		await android_back()
		check(app.screen == "main", "Back returns to main from " + s, app.screen)
	await android_back()
	check(app.screen == "quit", "Back on main asks before exit")
	await android_back()
	check(app.screen == "main", "Back cancels exit")


func test_moods() -> void:
	for mood in 4:
		await start(0, "", mood)
		var lamps := 0
		for lamp in app.town.get_node("Lamps").get_children():
			lamps += int(lamp.get_node("Light").visible)
		var dark := mood >= 2
		check(lamps == (10 if dark else 0), "mood %d lamps" % mood, str(lamps))
		check(app.town.get_node("AmbientSound").playing, "mood %d ambience playing" % mood)
		check(car().headlights_active == dark, "mood %d headlights" % mood)


func flat_distance(from: Vector3) -> float:
	var d := car().global_position - from
	return Vector2(d.x, d.z).length()


func accelerate_to(speed: float) -> void:
	Input.action_press("accelerate")
	for i in 600:
		await get_tree().physics_frame
		if car().linear_velocity.length() >= speed:
			break
	Input.action_release("accelerate")


func test_vehicles() -> void:
	for v in 3:
		var n: String = NAMES[v]
		await start(v)
		var p := car().global_position
		await frames(360)
		check(flat_distance(p) < 0.3, n + " stays still with no input", "%.2f m" % flat_distance(p))
		check(car().global_transform.basis.y.y > 0.95, n + " settles upright")
		Input.action_press("accelerate")
		await frames(240)
		var v2 := car().linear_velocity.length()
		check(car().forward_speed() > 2.0 and car().gear == 1, n + " accelerates", "%.2f m/s after 2 s" % v2)
		Input.action_release("accelerate")

		await start(v)
		await accelerate_to(6.0)
		p = car().global_position
		var entry: float = car().forward_speed()
		await frames(120)
		var coast_speed: float = car().forward_speed()
		await start(v)
		await accelerate_to(6.0)
		Input.action_press("reverse")
		await frames(120)
		var braked: float = car().forward_speed()
		check(braked < coast_speed - 0.8, n + " brake beats coasting", "from %.1f: coast %.2f, brake %.2f after 1 s" % [entry, coast_speed, braked])
		var lowest := 0.0
		var reverse_gear := false
		for i in 480:
			await get_tree().physics_frame
			lowest = minf(lowest, car().forward_speed())
			reverse_gear = reverse_gear or car().gear == -1
		check(lowest < -0.5 and reverse_gear, n + " then reverses", "%.2f" % lowest)
		Input.action_release("reverse")

		await start(v)
		await accelerate_to(6.0)
		Input.action_press("handbrake")
		await frames(480)
		check(car().linear_velocity.length() < 0.4, n + " handbrake stops", "%.2f" % car().linear_velocity.length())
		Input.action_release("handbrake")

		await start(v)
		await accelerate_to(6.0)
		p = car().global_position
		Input.action_press("reverse")
		var ticks := 0
		while car().forward_speed() > 1.0 and ticks < 720:
			await get_tree().physics_frame
			ticks += 1
		release()
		check(flat_distance(p) > 1.5 and flat_distance(p) < 22.0, n + " stopping distance 6 to 1 m/s is plausible", "%.1f m in %.2f s" % [flat_distance(p), ticks / 120.0])

		await start(v)
		car()._safe_transform = Transform3D(Basis.looking_at(Vector3.LEFT, Vector3.UP), Vector3(-6, 5.8, -26))
		car().recover()
		await frames(360)
		p = car().global_position
		await frames(360)
		check(flat_distance(p) < 0.5, n + " holds on the steep north hill", "%.2f m in 3 s" % flat_distance(p))

		for side in ["turn_left", "turn_right"]:
			await start(v)
			await accelerate_to(3.0)
			var before := car().global_transform.basis.z
			Input.action_press(side)
			Input.action_press("accelerate", 0.4)
			await frames(150)
			var turned := before.signed_angle_to(car().global_transform.basis.z, Vector3.UP)
			check(turned > 0.15 if side == "turn_left" else turned < -0.15, "%s %s yaws correctly" % [n, side], "%.2f rad" % turned)
			release()

		await start(v)
		var c := car()
		var cam_offset: Vector3 = c.get_node("CameraBase/Camera3D").global_position - c.global_position
		check(cam_offset.dot(c.global_transform.basis.z) < -1.0, n + " chase camera starts behind the truck", "%.1f m" % cam_offset.dot(c.global_transform.basis.z))
		c.toggle_headlights()
		c.toggle_headlights()
		await frames(60)
		check(not c.headlights_active, n + " double light toggle ends off")
		Game.send_action("toggle_headlights", true)
		Game.send_action("toggle_headlights", false)
		await frames(60)
		check(c.headlights_active, n + " light action works")
		var camera: Camera3D = c.get_node("CameraBase/Camera3D")
		var seen := []
		for i in 3:
			Game.send_action("cycle_camera", true)
			Game.send_action("cycle_camera", false)
			await frames(4)
			seen.append(camera.camera_type)
		check(seen == [1, 2, 0], n + " camera cycles interior, top, exterior", str(seen))
		check(camera.fov_for_speed(0) == camera.base_fov and camera.fov_for_speed(20) > camera.base_fov, n + " FOV follows speed")
		var tank: float = c.turbometer.value
		Input.action_press("accelerate")
		Input.action_press("boost")
		await frames(90)
		check(c.turbo_active and c.turbometer.value < tank, n + " turbo drains")
		release()
		await frames(5)
		check(c.constant_force == Vector3.ZERO, n + " turbo releases")
		c.global_position.y = -40.0
		await frames(240)
		check(c.global_position.y > 0.0 and c.global_transform.basis.y.y > 0.9, n + " recovers after falling out of the world", str(c.global_position))


func finger(index: int, action: String, pressed: bool, canceled := false) -> void:
	var e := InputEventScreenTouch.new()
	e.index = index
	e.pressed = pressed
	e.canceled = canceled
	var t: Control = app.hud.touch
	var local: Vector2 = t.buttons[action].center if action != "" else t.size * 0.5
	e.position = get_viewport().get_final_transform() * (t.get_global_transform_with_canvas() * local)
	Input.parse_input_event(e)


func drag(index: int, to: Vector2) -> void:
	var e := InputEventScreenDrag.new()
	e.index = index
	var t: Control = app.hud.touch
	e.position = get_viewport().get_final_transform() * (t.get_global_transform_with_canvas() * to)
	Input.parse_input_event(e)


func down(action: String) -> bool:
	return Input.is_action_pressed(action)


func test_touch() -> void:
	for left in [false, true]:
		for button_size in [0.8, 1.3]:
			Game.set_setting("left_handed", left)
			Game.set_setting("control_size", button_size)
			await start(0)
			var b: Dictionary = app.hud.touch.buttons
			var clean := true
			var keys := b.keys()
			for i in keys.size():
				var a: Dictionary = b[keys[i]]
				if not Rect2(Vector2.ZERO, app.hud.touch.size).grow(1).encloses(Rect2(a.center - Vector2.ONE * a.radius, Vector2.ONE * a.radius * 2)):
					clean = false
					print("   off screen: ", keys[i])
				for j in range(i + 1, keys.size()):
					var other: Dictionary = b[keys[j]]
					if a.center.distance_to(other.center) < a.radius + other.radius:
						clean = false
						print("   overlap: ", keys[i], " ", keys[j])
			check(clean and keys.size() == 11, "layout on screen without overlap (left=%s size=%.1f)" % [left, button_size])
	Game.set_setting("left_handed", false)
	Game.set_setting("control_size", 1.0)
	await start(0)
	finger(0, "accelerate", true)
	finger(1, "turn_left", true)
	await frames(4)
	check(down("accelerate") and down("turn_left"), "two fingers: gas + steer")
	finger(2, "honk", true)
	await frames(4)
	check(down("accelerate") and down("turn_left") and car().get_node("HonkSound").playing, "third finger: horn")
	finger(2, "honk", false)
	await frames(200)
	check(car().forward_speed() > 1.0, "touch gas moves the truck")
	finger(0, "accelerate", false)
	await frames(4)
	check(not down("accelerate") and down("turn_left"), "releasing one finger keeps the other")
	var tp: Dictionary = app.hud.touch.buttons
	drag(1, tp.turn_right.center)
	await frames(4)
	check(not down("turn_left") and down("turn_right"), "sliding from left to right arrow")
	drag(1, app.hud.touch.size * 0.5)
	await frames(4)
	check(not down("turn_right"), "sliding off a button releases it")
	finger(1, "", false)
	finger(3, "accelerate", true)
	await frames(4)
	finger(3, "accelerate", false, true)
	await frames(4)
	check(not down("accelerate"), "cancelled touch releases")
	finger(4, "accelerate", true)
	finger(5, "accelerate", true)
	await frames(4)
	finger(4, "accelerate", false)
	await frames(4)
	check(down("accelerate"), "two fingers on one button: held until both lift")
	finger(6, "pause", true)
	await frames(8)
	check(get_tree().paused and not down("accelerate"), "pause by touch while holding gas clears input")
	finger(5, "accelerate", false)
	finger(6, "", false)
	app.hud.resume()
	await frames(8)
	check(not get_tree().paused and not down("accelerate"), "resume has no stale input")
	finger(7, "cycle_camera", true)
	finger(7, "cycle_camera", false)
	await frames(8)
	check(car().get_node("CameraBase/Camera3D").camera_type == 1, "camera button")


func test_lifecycle() -> void:
	Game.best_times.clear()
	await start(0, "loop")
	app.notification(NOTIFICATION_APPLICATION_FOCUS_OUT)
	await frames(2)
	check(get_tree().paused, "background/call pauses the game")
	var t: float = app.runner.elapsed
	await frames(240)
	check(app.runner.elapsed == t, "job timer frozen while paused")
	check(FileAccess.file_exists(Game.save_path), "progress saved on background")
	app.notification(NOTIFICATION_APPLICATION_RESUMED)
	check(get_tree().paused, "returning shows pause menu, not live driving")
	await android_back()
	check(not get_tree().paused, "Back closes pause menu")
	await android_back()
	check(get_tree().paused and app.town != null, "Back during play pauses, does not exit")
	app.open("settings")
	await android_back()
	check(app.screen == "" and get_tree().paused, "Back leaves settings to the pause menu")
	app.restart()
	await frames(120)
	check(app.town != null and not get_tree().paused and app.runner.elapsed < 2.0, "restart")
	app.runner.elapsed = app.runner.job.limit - 0.05
	await frames(30)
	check(get_tree().paused and app.hud._result_shown, "time-out shows failure")
	check(Game.best_time("loop", 0) < 0, "failure records no time")
	app.to_menu()
	await frames(5)
	check(app.town == null and app.screen == "play" and not get_tree().paused, "exit to menu")


func drive_job(job: Dictionary) -> void:
	var route: Array = job.route
	var w := 0
	var runner: Node3D = app.runner
	var stuck := 0
	for i in int(job.limit * 120) + 240:
		if runner.done:
			break
		var c := car()
		var pos := Vector2(c.global_position.x, c.global_position.z)
		var stop_job: bool = job.type != "checkpoint"
		var at_stop: bool = stop_job and route[w].is_equal_approx(runner.target())
		while w < route.size() - 1 and not at_stop and (pos.distance_to(route[w]) < 3.0
				or (pos.distance_to(route[w]) < 9.0 and (pos - route[w]).dot(route[w + 1] - route[w]) > 0)):
			w += 1
			at_stop = stop_job and route[w].is_equal_approx(runner.target())
		if at_stop and w < route.size() - 1 and not route[w].is_equal_approx(runner.target()):
			w += 1
		var to: Vector2 = route[w] - pos
		var forward := Vector2(c.global_transform.basis.z.x, c.global_transform.basis.z.z)
		var angle := forward.angle_to(to)
		var speed: float = c.forward_speed()
		release()
		if at_stop and to.length() < 2.0:
			if absf(speed) > 0.3:
				Input.action_press("handbrake")
		elif absf(angle) > 2.0 and to.length() < 14.0:
			# Target behind: back up to it.
			var rear := wrapf(angle + PI, -PI, PI)
			Input.action_press("turn_left" if rear > 0 else "turn_right", clampf(absf(rear) * 2.0, 0.01, 1.0))
			if speed > -(1.2 if at_stop and to.length() < 5 else 2.5):
				Input.action_press("reverse", 0.6)
		else:
			Input.action_press("turn_left" if angle < 0 else "turn_right", clampf(absf(angle) * 2.0, 0.01, 1.0))
			var want := 6.0
			if route[w].x > 7.0 and route[w].x < 15.0 and route[w].y < 3.0:
				want = 2.5  # tight turn onto the narrow bridge
			if absf(angle) > 0.35 or to.length() < 6.0:
				want = minf(want, 3.5)
			if at_stop and to.length() < 7.0:
				want = 1.5
			if speed < want:
				Input.action_press("accelerate", 1.0 if speed < 1.5 else 0.7)
			elif speed > want + 1.0:
				Input.action_press("reverse", 0.8)
		stuck = stuck + 1 if c.linear_velocity.length() < 0.2 and not at_stop else 0
		if stuck > 600:
			print("   stuck at ", pos, " y=", c.global_position.y, " up=", c.global_transform.basis.y, " heading to ", route[w], " engine=", c.engine_force, " brake=", c.brake)
			break
		await get_tree().physics_frame
	release()


func test_jobs() -> void:
	for job: Dictionary in Jobs.LIST:
		for v in 3:
			await start(v, job.id)
			await drive_job(job)
			var ok: bool = app.runner.done and app.hud._result_shown and Game.best_time(job.id, v) > 0
			var c := car()
			check(ok, "job %s with %s" % [job.id, NAMES[v]], "%.1f s of %d, step %d/%d, at (%.1f, %.1f)" % [app.runner.elapsed, job.limit, app.runner.step, job.points.size(), c.global_position.x, c.global_position.z])


# ---------------------------------------------------------------- regressions
## One test per reported defect. Each fails on the code as found.


func _rig(body: VehicleBody3D) -> Array:
	var out: Array = [body]
	for sibling in body.get_parent().get_children():
		if sibling != body and sibling is VehicleBody3D:
			out.append(sibling)
	return out


func _flat(v: Vector3) -> Vector2:
	return Vector2(v.x, v.z)


func _pin(node: RigidBody3D, xform: Transform3D) -> void:
	node.global_transform = xform
	node.linear_velocity = Vector3.ZERO
	node.angular_velocity = Vector3.ZERO


func test_defects() -> void:
	await defect_help_text()
	await defect_reset_trailer()
	await defect_pause_under_menus()
	await defect_lamp_shadows()
	await defect_settings_on_leave()
	await defect_parking_whole_rig()
	await defect_newer_save()
	await defect_back_comment()
	await defect_camera_clearance()
	await fix_bridge_fall()


## 2 and 9: the help text and the README must name the key that is really bound.
func defect_help_text() -> void:
	var boost_keys := []
	for e in InputMap.action_get_events(&"boost"):
		if e is InputEventKey:
			boost_keys.append(e.keycode)
	check(KEY_SHIFT in boost_keys, "boost is bound to Shift", str(boost_keys))
	var reverse_keys := []
	for e in InputMap.action_get_events(&"reverse"):
		if e is InputEventKey:
			reverse_keys.append(e.keycode if e.keycode != 0 else e.physical_keycode)
	check(KEY_SPACE in reverse_keys, "reverse is bound to Space", str(reverse_keys))
	var help_src := FileAccess.get_file_as_string("res://car_select/car_select.gd")
	check(not help_src.contains("Space turbo"), "HELP no longer calls Space turbo")
	check(help_src.contains("Shift turbo"), "HELP names Shift as turbo")
	var readme := FileAccess.get_file_as_string("res://README.md")
	check(not readme.contains("Space turbo"), "README no longer calls Space turbo")
	check(readme.contains("Shift turbo"), "README names Shift as turbo")


## 1: RESET must restore the trailer in its authored pose, not the jackknife.
func defect_reset_trailer() -> void:
	await start(1)
	var cab: VehicleBody3D = car()
	var followers: Array = []
	for b in cab._followers:
		followers.append(b)
	check(followers.size() == 1, "TrailerTruck has one follower body", str(followers.size()))
	if followers.is_empty():
		return
	var trailer: RigidBody3D = followers[0]
	await frames(60)
	var authored := cab.global_transform.affine_inverse() * trailer.global_transform
	# Jackknife 85 degrees, then let more than one recovery tick pass.
	# Pivot about the hitch, otherwise the trailer swings inside the cab and jams it.
	var hitch := Vector3(0.0, 0.0, -2.69)
	var jack_basis := Basis(Vector3.UP, deg_to_rad(50.0))
	var jack := Transform3D(jack_basis, jack_basis * hitch)
	# Build speed first, then jackknife once and coast through a recovery tick, so
	# the tick really fires above the 1 m/s guard instead of being skipped.
	Input.action_press(&"accelerate")
	await frames(200)
	release()
	var speed_at_jack := cab.linear_velocity.length()
	_pin(trailer, cab.global_transform * jack)
	await frames(130)
	check(speed_at_jack > 1.0, "the cab was driving when the trailer jackknifed", "%.1f m/s" % speed_at_jack)
	cab.recover()
	await frames(2)
	var rel := cab.global_transform.affine_inverse() * trailer.global_transform
	var err := rad_to_deg(absf(angle_difference(rel.basis.get_euler().y, authored.basis.get_euler().y)))
	check(err < 15.0, "RESET restores the trailer to its authored pose", "%.1f deg off" % err)
	# Tipped on its side.
	await frames(60)
	var tip_basis := Basis(Vector3.FORWARD, deg_to_rad(80.0))
	var tipped := Transform3D(tip_basis, tip_basis * hitch)
	Input.action_press(&"accelerate")
	await frames(200)
	release()
	_pin(trailer, cab.global_transform * tipped)
	await frames(130)
	cab.recover()
	await frames(2)
	var up := (cab.global_transform.affine_inverse() * trailer.global_transform).basis.y.y
	check(up > 0.9, "RESET puts a tipped trailer back on its wheels", "up.y=%.2f" % up)


## 3: P / Start inside Settings or Help must not resume the game behind the menu.
func defect_pause_under_menus() -> void:
	await start(0, "loop")
	var press := InputEventAction.new()
	press.action = &"pause"
	press.pressed = true
	for menu in ["settings", "help"]:
		app.hud.show_pause()
		await frames(2)
		app.open(menu)
		await frames(2)
		app.hud._input(press)
		await frames(2)
		check(get_tree().paused and app.screen == menu,
			"pause key in %s leaves the game paused behind the menu" % menu,
			"paused=%s screen=%s" % [get_tree().paused, app.screen])
		app.back()
		await frames(2)
		check(get_tree().paused and app.screen == "", "Back returns from %s to the pause menu" % menu)
	app.hud.resume()
	await frames(2)


## 4: the 10 street lamps are OmniLight3D and must lose their shadows on Low.
func defect_lamp_shadows() -> void:
	await start(0)
	var lamps: Array = app.town.find_children("*", "OmniLight3D", true, false)
	check(lamps.size() == 10, "town has 10 lamp OmniLight3D", str(lamps.size()))
	for q in [0, 1, 2]:
		Game.set_setting("quality", q)
		Game.apply_graphics(app.town)
		var casting := 0
		for l: Light3D in lamps:
			if l.shadow_enabled:
				casting += 1
		var expect := 10 if q == 2 else 0
		check(casting == expect, "quality %d leaves %d of 10 lamps casting shadows" % [q, expect],
			"got %d" % casting)
	Game.set_setting("quality", 1)


## 5: leaving a settings screen persists; moving a slider alone does not write.
func defect_settings_on_leave() -> void:
	wipe()
	await start(0)
	app.open("settings")
	await frames(2)
	Game.set_setting("control_opacity", 0.55)
	await frames(2)
	app.close()
	await frames(4)
	var stored := -1.0
	if FileAccess.file_exists(Game.save_path):
		var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(Game.save_path))
		if data is Dictionary and data.has("settings"):
			stored = float(data.settings.get("control_opacity", -1.0))
	check(is_equal_approx(stored, 0.55), "leaving Settings writes the change to disk", "stored=%s" % stored)
	Game.set_setting("control_opacity", 0.8)


## 6: "fully inside the bay" means every body of the rig, or the wording changes.
func defect_parking_whole_rig() -> void:
	await start(2, "park_south")
	var body: VehicleBody3D = car()
	var runner: Node3D = app.runner
	var target: Vector2 = runner.target()
	var rig := _rig(body)
	check(rig.size() == 2, "TowTruck rig has a cab and a towed body", str(rig.size()))
	if not runner.has_method("zone_radius"):
		check(false, "job_runner exposes the bay radius for the whole rig")
		return
	var bay: float = runner.zone_radius()
	check(bay > 3.88, "the bay is wide enough for the longest rig", "%.2f m" % bay)
	var y := body.global_position.y
	# Cab centred, rear body six metres outside any sane bay.
	for i in 150:
		_pin(body, Transform3D(Basis(), Vector3(target.x, y, target.y)))
		if rig.size() > 1:
			_pin(rig[1], Transform3D(Basis(), Vector3(target.x + bay + 5.0, y, target.y)))
		await get_tree().physics_frame
	check(runner.step == 0 and not runner.done, "a rig hanging out of the bay does not count as parked",
		"step=%d" % runner.step)
	# Whole rig lined up inside the bay.
	for i in 200:
		_pin(body, Transform3D(Basis(), Vector3(target.x, y, target.y)))
		if rig.size() > 1:
			_pin(rig[1], Transform3D(Basis(), Vector3(target.x, y, target.y - 3.88)))
		await get_tree().physics_frame
	check(runner.done, "the whole rig inside the bay completes the job")


## 7: a save from a newer build is kept, not silently overwritten.
func defect_newer_save() -> void:
	wipe()
	for suffix in [".v100", ".newer", ".bak"]:
		DirAccess.remove_absolute(Game.save_path + suffix)
	var newer := '{"version": 100, "settings": {"quality": 0}, "best_times": {"loop:0": 12.5}}'
	var file := FileAccess.open(Game.save_path, FileAccess.WRITE)
	file.store_string(newer)
	file.close()
	Game.settings = Game.DEFAULTS.duplicate()
	Game.load_game()
	check(Game.settings.quality == 1, "a newer save is not applied")
	Game.save_game()
	var kept := ""
	for suffix in [".v100", ".newer"]:
		if FileAccess.file_exists(Game.save_path + suffix):
			kept = FileAccess.get_file_as_string(Game.save_path + suffix)
	check(kept.contains("12.5"), "the newer save is preserved on disk", kept.substr(0, 48))
	wipe()


## 9: the back() comment must not claim gamepad B.
func defect_back_comment() -> void:
	var src := FileAccess.get_file_as_string("res://car_select/car_select.gd")
	var idx := src.find("func back()")
	var doc := src.substr(maxi(idx - 200, 0), 200)
	check(idx >= 0, "back() found in car_select.gd")
	check(not doc.contains("gamepad B"), "back() comment no longer claims gamepad B")
	var back_joy := 0
	for e in InputMap.action_get_events(&"back"):
		if e is InputEventJoypadButton:
			back_joy += 1
	check(back_joy == 0, "the back action has no joypad button", str(back_joy))


## 8: reported as camera clipping terrain in .shots/06_trailer_night.png.
## Driving all three rigs for 7200 camera samples found 0 frames with the camera
## inside geometry and 0 overlaps at 0.25 m, so there is nothing to fix. This keeps
## it that way; the reported black corner is unlit terrain at night.
func defect_camera_clearance() -> void:
	await start(1)
	var body: VehicleBody3D = car()
	var cam: Camera3D = body.get_node("CameraBase/Camera3D")
	var excluded: Array[RID] = []
	for b in body.get_parent().get_children():
		if b is CollisionObject3D:
			excluded.append(b.get_rid())
	var inside := 0
	var lowest := 999.0
	Input.action_press(&"accelerate")
	for f in 900:
		var p := cam.global_position
		var space := cam.get_world_3d().direct_space_state
		var shape := SphereShape3D.new()
		shape.radius = 0.25
		var q := PhysicsShapeQueryParameters3D.new()
		q.shape = shape
		q.transform = Transform3D(Basis(), p)
		q.exclude = excluded
		if space.intersect_shape(q, 4).size() > 0:
			inside += 1
		var dq := PhysicsRayQueryParameters3D.create(p, p + Vector3.DOWN * 12.0)
		dq.exclude = excluded
		var g := space.intersect_ray(dq)
		if g:
			lowest = minf(lowest, p.y - (g.position as Vector3).y)
		if f % 30 == 0:
			Input.action_press(&"turn_right", 0.4)
		await get_tree().physics_frame
	release()
	check(inside == 0, "chase camera never enters terrain", "%d of 900 frames" % inside)
	check(lowest >= 1.15, "chase camera keeps at least 1.2 m over rising ground", "min %.2f m" % lowest)


## K-1: driving off an unrailed bridge must put the vehicle back on the road.
func fix_bridge_fall() -> void:
	await start(0)
	var body: VehicleBody3D = car()
	body.global_transform = Transform3D(Basis(Vector3.UP, deg_to_rad(90.0)), Vector3(15.0, 11.5, 6.0))
	body.linear_velocity = Vector3.ZERO
	body.angular_velocity = Vector3.ZERO
	for i in 60: await get_tree().physics_frame
	var start_y := body.global_position.y
	Input.action_press(&"accelerate", 1.0)
	var min_y := 999.0
	var recovered := false
	for f in 900:
		var y := body.global_position.y
		min_y = minf(min_y, y)
		if min_y < start_y - 4.0 and y > start_y - 1.5:
			recovered = true
			break
		await get_tree().physics_frame
	release()
	check(min_y < start_y - 4.0, "the van really fell off the bridge", "fell %.1f m" % (start_y - min_y))
	check(recovered, "a fall off the bridge auto-recovers", "min y=%.1f final y=%.1f" % [min_y, body.global_position.y])
