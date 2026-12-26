# Feature Status

**As of 2026-12-26.** "Verified" means observed by a headless probe on desktop Linux. **Nothing is verified on Android.**

| Legend | Meaning |
|---|---|
| ✅ Verified | Behaviour observed in a probe |
| 🟡 Code only | Present; not exercised or not judgeable headlessly |
| 🟠 Incomplete | Partly implemented |
| 🔴 Broken | Defect confirmed |
| ⚪ Missing | No implementation |

## Existing features

| Feature | Status | Location | Test evidence | Remaining work |
|---|---|---|---|---|
| Three vehicles spawn and drive | ✅ | `vehicles/*.tscn` | Speed probes | Tune (G-11, G-29) |
| Trailer joint | ✅ drives, stays upright | `trailer_truck.tscn` | Full-lock probe, min up.y 0.99 | Jackknife and reverse tests |
| Tow chain and towed car | 🟡 | `tow_truck.tscn` | Rig settles and drives; chain not inspected visually | Stress and reset tests |
| Acceleration | ✅ | `vehicle.gd` | 0–8 m/s: 1.67 / 3.93 / 2.64 s | Speed limits |
| Reverse force used as brake | 🟠 | `vehicle.gd` | 6.3 / 11.2 / 7.4 m from 8 m/s | G-02 |
| Steering | ✅ | `vehicle.gd` | Turn radius about 8.4 / 4.6 / 5.3 m | Speed-sensitive lock |
| Turbo | ✅ works, unbalanced | `vehicle.gd` | 17.1→48.9 m/s (van) | G-11 |
| Horn | 🟡 | `vehicle.gd` | Not audibly tested | Touch button |
| Headlights | 🔴 | `vehicle.gd` | Double press lost | G-14 |
| Engine and impact audio | 🟡 | `vehicle.gd` | Not audibly tested | Listening test |
| Impact vibration | 🟠 | `vehicle.gd` | No device | G-27 |
| Exterior camera | 🔴 | `follow_camera.gd` | FOV probe | G-12, G-13 |
| Interior camera | 🟡 | `follow_camera.gd` | Not rendered | Visual review |
| Top-down camera | 🟡 | `follow_camera.gd` | Not rendered | Visual review |
| Speedometer and units | 🟡 | `speedometer.gd` | Source is body velocity magnitude | Save unit; hide m/s by default |
| Four moods (sun, sky, fog) | ✅ state changes | `town_scene.gd` | Mood cycle probe | Visual review |
| Street lamps | 🔴 | `town_scene.gd` | 0/10 at Night start | G-07, G-21 |
| Ambience | 🔴 | `town_scene.gd` | `playing=false` | G-08 |
| Volume and mute | 🟠 | `car_select.gd` | Code | G-25 |
| SDFGI toggle | 🟡 desktop only | `car_select.gd` | Code | Keep for desktop |
| Gamepad driving | 🟡 | `project.godot` | No controller | Hardware test |
| Gamepad menu D-pad | 🔴 | `project.godot` | Constant comparison | G-16 |
| Keyboard bindings | ✅ resolve | `project.godot` | Device-16 key events match actions | None |
| Touch steering and reverse | 🟠 | `town_scene.tscn` | Two-finger injection passed | G-04, G-17 |
| Touch auto-throttle | 🔴 | `vehicle.gd` | Code | G-03 |
| Headlight tween lifetime fix | 🟡 present | `vehicle.gd` | Code; matches earlier report | Keep, add regression test |

## V1.0.0 features not yet implemented

| Feature | Status | Planned location | Gap |
|---|---|---|---|
| Pause menu | ⚪ | `ui/pause_menu.tscn` | G-05 |
| Android Back navigation | ⚪ | `core/navigator.gd` | G-06 |
| Lifecycle handling | ⚪ | `core/app.gd` | G-24 |
| Vehicle reset | ⚪ | `gameplay/rig_reset.gd` | G-09 |
| Save and settings | ⚪ | `core/save_service.gd` | G-10 |
| Main menu, vehicle select, settings screens | ⚪ | `ui/` | G-18 |
| Activities and results | ⚪ | `gameplay/activities/` | G-19 |
| Tutorial | ⚪ | `gameplay/tutorial.gd` | G-20 |
| Graphics presets | ⚪ | `core/graphics_presets.gd` | G-22 |
| Credits and licences screen | ⚪ | `ui/credits.tscn` | G-01 |
| Android export preset | ⚪ | `export_presets.cfg` | G-23 |
| Automated tests | ⚪ | `tests/` | G-28 |
