# Test Report

**Date:** 2026-12-26 · **Runtime:** Godot 4.8-stable `6b1d9928d`, Linux x86_64, headless · **Subject:** scratch copy of the unmodified project · **Device testing:** none

## Results

| Test | Expected | Actual | Result |
|---|---|---|---|
| Import | No errors | 0 errors | PASS |
| `--check-only`, 5 scripts | Clean | No errors or warnings | PASS |
| Lamps on Night start, 3 vehicles | 10/10 | 0/10 | **FAIL** (G-07) |
| Ambience on entry | Playing | Not playing | **FAIL** (G-08) |
| Lamps and ambience after mood key | Match mood | Sunset/Night 10, Sunrise/Day 0, playing | PASS |
| Keyboard events (device 16) against actions | Match | Match | PASS |
| D-pad `ui_*` indices | 11, 12, 13, 14 | 12, 13, 14, 15 (up, down, left, right) | **FAIL** (G-16) |
| `quit_on_go_back` | false | true | **FAIL** (G-06), device behaviour not tested |
| Two-finger steer + reverse, independent release | Both work | Both work | PASS |
| Pause with touch held | Released | Released | PASS |
| Headlights off, then on after 50 ms | On | Off | **FAIL** (G-14) |
| FOV independent of heading | Equal at equal speed | 74.6 at 14.5 m/s; 76.9 at 11.3 m/s | **FAIL** (G-12) |
| Mini Van full lock, 6 s | Upright | min up.y 1.00 | PASS |
| Trailer full lock | Upright | min up.y 0.99 | PASS |
| Tow Truck full lock | Upright | min up.y 0.97 | PASS |

## Physics measurements (flat plane, 120 Hz)

| Measure | Mini Van | Trailer Truck | Tow Truck |
|---|---|---|---|
| 0 to 8 m/s | 1.67 s | 3.93 s | 2.64 s |
| Speed after 20 s | 34.9 m/s | 17.5 m/s | 25.3 m/s |
| Coast 8 → 0.3 m/s | 32.9 s, 77.4 m | 32.8 s, 77.2 m | 16.8 s, 52.0 m |
| Reverse force 8 → 0.3 m/s | 1.33 s, 6.3 m | 2.41 s, 11.2 m | 1.66 s, 7.4 m |
| Approximate full-lock radius | 8.4 m | 4.6 m | 5.3 m |
| Turbo held 3 s after 5 s of driving | 17.1 → 48.9 m/s | 9.2 → 24.8 m/s | 12.5 → 34.0 m/s |

Radius is path length divided by yaw during the turn and depends on speed; use it for comparison only.

## Static geometry

- Logical canvas: 1152×648 (16:9), 1440×648 (20:9), 1152×864 (4:3).
- Touch zones at 20:9: left x 0–320, reverse x 464–976, right x 1120–1440; all y 68–580.
- Town plus Mini Van: 45 mesh instances, 37,267 triangles (source meshes, not rendered triangles).
- GrassMesh, RoadMesh and OuterGroundMesh are each within range of all 10 lamps.

## Harness notes and limitations

- A first physics run inside the town hit obstacles near the spawn point, so its speeds were discarded and repeated on a flat plane.
- A first flat-plane run exceeded the tool time limit and was repeated with `--fixed-fps 120`.
- That fast run printed a Jolt "exceeded the maximum number of jobs" warning. It appeared only with the render loop disabled and fixed stepping. Whether it can occur in normal play is **unverified**.
- Probes printed leaked-object and resource-in-use messages at exit, from scripts that quit without full teardown. They are not evidence about the game either way.
- Touch events were injected, with `visibility_mode` forced to always so that zones exist without a touchscreen.
- Not tested: rendering, sound, vibration, gamepad hardware, Android, performance, ramps, collisions, long sessions.

## Probe sources

Save a block as a `.gd` file in a **copy** of `game/`, then run:

```bash
godot --headless --path <copy> --import
godot --headless --fixed-fps 120 --disable-render-loop --path <copy> -s <file>.gd
```

### Configuration, bindings, moods (`p_probe.gd`)

```gdscript
extends SceneTree
func _init(): run()
func wait(n):
	for i in n: await physics_frame
func run():
	await process_frame
	for k in ["rendering/renderer/rendering_method","rendering/renderer/rendering_method.mobile","rendering/lights_and_shadows/directional_shadow/size","rendering/lights_and_shadows/directional_shadow/size.mobile","rendering/scaling_3d/scale.mobile","rendering/anti_aliasing/quality/msaa_3d.mobile","application/config/quit_on_go_back","rendering/limits/opengl/max_lights_per_object","display/window/handheld/orientation","display/window/size/viewport_width","display/window/size/viewport_height","audio/general/text_to_speech"]:
		print(k," = ",ProjectSettings.get_setting(k))
	print("KBD device const: ", InputEvent.DEVICE_ID_KEYBOARD if ClassDB.class_has_integer_constant("InputEvent","DEVICE_ID_KEYBOARD") else "none")
	for a in ["accelerate","reverse","turn_left","honk","boost","cycle_camera","back","toggle_headlights","cycle_mood"]:
		var r=[]
		for e in InputMap.action_get_events(a):
			if e is InputEventKey:
				var n=InputEventKey.new(); n.keycode=e.keycode; n.physical_keycode=e.physical_keycode; n.pressed=true
				var res=[]
				for d in [0,16]:
					n.device=d; res.append(n.is_action(a))
				r.append([OS.get_keycode_string(e.keycode if e.keycode else e.physical_keycode), e.device, "d0/d16",res])
		print(a,r)
	for v in ["car_base","trailer_truck","tow_truck"]:
		for mood in [1,3]:
			var town=load("res://town/town_scene.tscn").instantiate()
			var car=load("res://vehicles/%s.tscn"%v).instantiate(); car.name="car"
			town.mood=mood
			town.setup(car,func():pass,false)
			root.add_child(town)
			await wait(10); await process_frame
			var b=car.get_child(0)
			var lv=0
			for l in town.get_node("Lamps").get_children():
				if l.get_node("Light").visible: lv+=1
			print("== ",v," mood ",mood," lamps_visible ",lv,"/",town.get_node("Lamps").get_child_count()," ambient_playing ",town.get_node("AmbientSound").playing," headlights ",b.headlights_active)
			if mood==1:
				await wait(360)
				var vb=[]
				for c in car.get_children():
					if c is RigidBody3D: vb.append([c.name,c.mass])
				print("masses ",vb," engine ",b.engine_force_value," upY ",b.global_transform.basis.y.y," rest speed ",b.linear_velocity.length())
				var p0=b.global_position
				Input.action_press("accelerate")
				var t=""
				for s in 6:
					await wait(120); t+="%.1f "%b.linear_velocity.length()
				print("accel speed per s: ",t," upY ",b.global_transform.basis.y.y)
				# coast vs reverse from same state
				Input.action_release("accelerate")
				var sv=b.linear_velocity.length(); p0=b.global_position
				Input.action_press("reverse")
				var n=0
				while b.linear_velocity.dot(b.global_transform.basis.z)>0.2 and n<1200:
					await wait(1); n+=1
				print("stop with reverse from %.1f: %.2fs %.1fm"%[sv,n/120.0,p0.distance_to(b.global_position)])
				Input.action_release("reverse")
			else:
				print("is brake ever set: ",b.brake)
			town.queue_free(); await process_frame; await process_frame
	# head-on of lamp fix: cycle mood path
	quit()
```

### Flat-plane physics, turbo, headlights, FOV (`f_probe.gd`)

```gdscript
extends SceneTree
func _init(): run()
func wait(n):
	for i in n: await physics_frame
func mk(v):
	var w=Node3D.new(); root.add_child(w)
	var f=StaticBody3D.new(); var c=CollisionShape3D.new(); var s=BoxShape3D.new(); s.size=Vector3(4000,1,4000); c.shape=s; f.add_child(c); f.position.y=-0.5; w.add_child(f)
	var car=load("res://vehicles/%s.tscn"%v).instantiate(); car.name="car"
	var b=car.get_child(0)
	var tm=ProgressBar.new(); tm.max_value=10; tm.step=0; tm.value=10; w.add_child(tm); b.turbometer=tm
	var ap=AnimationPlayer.new(); var lib=AnimationLibrary.new(); lib.add_animation("TURBO",Animation.new()); lib.add_animation("Idle",Animation.new()); ap.add_animation_library("",lib); w.add_child(ap); b.turbo_animator=ap
	car.position.y=0.3
	w.add_child(car); return [w,car,b]
func spd(b): return b.linear_velocity.length()
func fwd(b): return b.linear_velocity.dot(b.global_transform.basis.z)
func to_speed(b,v):
	Input.action_press("accelerate"); var n=0
	while spd(b)<v and n<3600: await wait(1); n+=1
	Input.action_release("accelerate"); return n/120.0
func run():
	await process_frame
	for v in ["car_base","trailer_truck","tow_truck"]:
		var a=mk(v); var b=a[2]; await wait(480)
		print("== ",v," rest speed %.3f"%spd(b))
		var d=b.global_position
		var t="";Input.action_press("accelerate")
		for s in 20:
			await wait(120); if s%2==1: t+="%.1f "%spd(b)
		print(" speed every 2s: ",t)
		Input.action_release("accelerate"); a[0].free()
		for mode in ["coast","reverse"]:
			a=mk(v); b=a[2]; await wait(480)
			var tt=await to_speed(b,8.0); var p=b.global_position
			if mode=="reverse": Input.action_press("reverse")
			var n=0
			while fwd(b)>0.3 and n<7200: await wait(1); n+=1
			print(" to8=%.2fs  %s stop %.2fs %.1fm endfwd %.2f"%[tt,mode,n/120.0,p.distance_to(b.global_position),fwd(b)])
			Input.action_release("reverse"); a[0].free()
		a=mk(v); b=a[2]; await wait(480)
		await to_speed(b,8.0)
		Input.action_press("accelerate"); Input.action_press("turn_left")
		var minup=1.0; var prev=b.global_rotation.y; var yaw=0.0; var dist=0.0; var last=b.global_position
		for i in 720:
			await wait(1); minup=min(minup,b.global_transform.basis.y.y); yaw+=abs(wrapf(b.global_rotation.y-prev,-PI,PI)); prev=b.global_rotation.y; dist+=last.distance_to(b.global_position); last=b.global_position
		print(" full-lock 6s: min up.y %.2f yaw %.0f deg approx radius %.1f m end speed %.1f"%[minup,rad_to_deg(yaw),dist/max(yaw,0.001),spd(b)])
		Input.action_release("accelerate"); Input.action_release("turn_left"); a[0].free()
		a=mk(v); b=a[2]; await wait(480); Input.action_press("accelerate"); await wait(600); var s0=spd(b); Input.action_press("boost"); await wait(360)
		print(" turbo: %.1f -> %.1f after 3s, meter %.1f"%[s0,spd(b),b.turbometer.value]); Input.action_release("boost"); Input.action_release("accelerate"); a[0].free()
	# headlight double press
	var h=mk("car_base"); var hb=h[2]; await wait(30)
	hb.toggle_headlights(); await create_timer(0.4).timeout; hb.toggle_headlights(); await create_timer(0.05).timeout; hb.toggle_headlights(); await create_timer(0.4).timeout
	print("headlight on,off,on(50ms) => state ",hb.headlights_active," energy ",hb.get_node("HeadlightL").light_energy)
	# camera FOV by heading
	for dir in [Vector3(1,0,0),Vector3(0,0,1),Vector3(-1,0,0)]:
		h[0].free(); h=mk("car_base"); hb=h[2]
		var cam=hb.get_node("CameraBase/Camera3D")
		h[1].position=Vector3(50,0.3,0); await wait(240)
		hb.linear_velocity=dir*15.0; await wait(40)
		print("dir ",dir," speed %.1f fov %.1f"%[spd(hb),cam.fov])
	quit()
```

### Layout, mood cycle, lamp reach (`u_probe.gd`)

```gdscript
extends SceneTree
func _init(): run()
func run():
	await process_frame
	print("DPAD up/down/left/right ",JOY_BUTTON_DPAD_UP," ",JOY_BUTTON_DPAD_DOWN," ",JOY_BUTTON_DPAD_LEFT," ",JOY_BUTTON_DPAD_RIGHT," START ",JOY_BUTTON_START," A ",JOY_BUTTON_A)
	for sz in [Vector2i(1920,1080),Vector2i(2400,1080),Vector2i(2048,1536)]:
		root.size=sz
		var town=load("res://town/town_scene.tscn").instantiate()
		var car=load("res://vehicles/car_base.tscn").instantiate(); car.name="car"
		town.setup(car,func():pass,false); root.add_child(town)
		for i in 5: await process_frame
		var vr=root.get_visible_rect()
		print("== window ",sz," logical ",vr.size)
		for p in ["TouchTurnLeft/TurnLeft","TouchReverse/Reverse","TouchTurnRight/TurnRight"]:
			var t=town.get_node(p)
			print(p," rect ",Rect2(t.get_global_transform().origin,t.texture_normal.get_size()*t.get_global_transform().get_scale()))
		for p in ["GameUI/Back","CarUI/Turbometer","CarUI/Speedometer"]:
			print(p," ",town.get_node(p).get_global_rect())
		if sz.x==2400:
			var ev=InputEventAction.new(); ev.action="cycle_mood"; ev.pressed=true
			for i in 4:
				town._input(ev); await process_frame
				var lv=0
				for l in town.get_node("Lamps").get_children():
					if l.get_node("Light").visible: lv+=1
				print("after cycle: mood ",town.mood," lamps ",lv," ambient ",town.get_node("AmbientSound").playing)
			var mi=town.find_children("*","MeshInstance3D",true,false)
			var lights=town.get_node("Lamps").get_children().map(func(l):return l.get_node("Light").global_position)
			for m in mi:
				var ab=m.global_transform*m.get_aabb()
				var c=0
				for lp in lights:
					if ab.grow(15.0).has_point(lp): c+=1
				if c>8: print("mesh ",m.name," aabb ",ab.size," omni lamps in range ",c)
			var tris=0
			for m in town.find_children("*","MeshInstance3D",true,false):
				for s in m.mesh.get_surface_count():
					var a=m.mesh.surface_get_arrays(s); tris+=(a[Mesh.ARRAY_INDEX].size() if a[Mesh.ARRAY_INDEX] else a[Mesh.ARRAY_VERTEX].size())/3
			print("town+car triangles ",tris," mesh instances ",town.find_children("*","MeshInstance3D",true,false).size())
			print("lamp positions y ",lights.map(func(v):return Vector3i(v)))
		town.queue_free(); await process_frame; await process_frame
	quit()
```

### Multi-touch and pause (`t_probe.gd`)

```gdscript
extends SceneTree
func _init(): run()
func t(i,pos,down):
	var e=InputEventScreenTouch.new(); e.index=i; e.position=pos; e.pressed=down; root.push_input(e,true)
func st(l): print(l," L=",Input.is_action_pressed("turn_left")," R=",Input.is_action_pressed("turn_right")," REV=",Input.is_action_pressed("reverse"))
func run():
	await process_frame
	root.size=Vector2i(1152,648)
	var town=load("res://town/town_scene.tscn").instantiate()
	var car=load("res://vehicles/car_base.tscn").instantiate(); car.name="car"
	town.setup(car,func():pass,false)
	for p in ["TouchTurnLeft/TurnLeft","TouchReverse/Reverse","TouchTurnRight/TurnRight"]: town.get_node(p).visibility_mode=0
	root.add_child(town)
	for i in 5: await process_frame
	t(0,Vector2(100,300),true); await process_frame; st("finger0 left")
	t(1,Vector2(576,300),true); await process_frame; st("+finger1 centre")
	t(0,Vector2(100,300),false); await process_frame; st("lift finger0")
	t(1,Vector2(576,300),false); await process_frame; st("lift finger1")
	t(0,Vector2(100,300),true); await process_frame; paused=true; await process_frame; st("tree paused while held"); paused=false; await process_frame; st("resumed"); t(0,Vector2(100,300),false); await process_frame; st("released")
	print("emulate_mouse_from_touch ",ProjectSettings.get_setting("input_devices/pointing/emulate_mouse_from_touch"))
	quit()
```
