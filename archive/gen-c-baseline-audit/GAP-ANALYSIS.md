# Gap Analysis

Thirty findings, each with the twelve required fields. Classes: EXISTS BUT INCOMPLETE, EXISTS BUT BROKEN, MISSING, NEEDS IMPROVEMENT, UNVERIFIED. Items that already work are listed in [FEATURE-STATUS](FEATURE-STATUS.md). Complexity: S (local change), M (one system), L (several systems).

## Priority summary

- **P0 (blocks release):** G-01, G-02, G-03, G-04, G-05, G-06, G-09, G-10, G-17, G-23, G-24
- **P1 (essential for V1.0.0):** G-07, G-08, G-11, G-15, G-16, G-18, G-19, G-20, G-21, G-22, G-28, G-29
- **P2 (important):** G-12, G-13, G-14, G-25, G-26, G-27, G-30

## Deliberately excluded from V1.0.0

| Item | Class | Reason |
|---|---|---|
| Traffic and pedestrians | NOT REQUIRED FOR V1.0.0 | Needs navigation, AI and new art; high performance risk |
| Hooking and unhooking with the tow truck | NOT REQUIRED FOR V1.0.0 | Only a pre-attached chain exists |
| Additional maps and vehicles | NOT REQUIRED FOR V1.0.0 | Finish the existing three first |
| Damage model, weather, music | NOT REQUIRED FOR V1.0.0 | No assets; not needed for the core loop |
| Online services, accounts, ads, purchases | NOT REQUIRED FOR V1.0.0 | Conflicts with offline and privacy goals |
| Editable control layout | NOT REQUIRED FOR V1.0.0 | Size, opacity and mirroring cover the main needs with less risk |

## Findings

### G-01 · MIT licence notice absent

**Class:** MISSING · **Priority:** P0

- **Existing implementation:** Lamp, tree and Kenney notices exist
- **Relevant scene or script:** project root
- **Observed behaviour:** No MIT text or Godot demo attribution anywhere in the ZIP
- **Missing or defective:** Copyright and permission notice; in-game credits
- **Gameplay impact:** Distributing without the notice breaches the MIT condition
- **Proposed solution:** Add `LICENSE`, `NOTICE` and a Credits screen with demo, engine and asset attributions
- **Dependencies:** None
- **Complexity:** S
- **Testing method:** Inspect APK and Credits screen
- **Acceptance criteria:** Notice text ships in the APK and is readable in-game

### G-02 · Braking is only reverse force

**Class:** EXISTS BUT INCOMPLETE · **Priority:** P0

- **Existing implementation:** Negative `engine_force` on `reverse`; `BRAKE_STRENGTH` declared and unused
- **Relevant scene or script:** `vehicles/vehicle.gd`
- **Observed behaviour:** Van stops from 8 m/s in 6.3 m; holding the key then reverses
- **Missing or defective:** Wheel braking, brake/reverse state logic, hold when stopped
- **Gameplay impact:** No modulation, no parking on slopes
- **Proposed solution:** Apply `brake` while input opposes motion above 0.5 m/s; engage reverse only near standstill
- **Dependencies:** G-03
- **Complexity:** M
- **Testing method:** Flat-plane stop-distance probe per vehicle, then a slope hold test
- **Acceptance criteria:** Each vehicle stops without reversing until the brake is released and pressed again; distances recorded

### G-03 · Touchscreen forces throttle

**Class:** EXISTS BUT BROKEN · **Priority:** P0

- **Existing implementation:** Auto-accelerate branch
- **Relevant scene or script:** `vehicle.gd`, `DisplayServer.is_touchscreen_available()`
- **Observed behaviour:** Code: any touchscreen device gets full engine force with no input, and analog strength is ignored
- **Missing or defective:** Player-controlled accelerator
- **Gameplay impact:** Cannot stop or park without holding reverse; affects touch laptops and phones with gamepads
- **Proposed solution:** Remove the branch; add a gas pedal. Offer auto-accelerate only as an opt-in setting
- **Dependencies:** G-04
- **Complexity:** S
- **Testing method:** Touch device, no input for 10 s
- **Acceptance criteria:** Vehicle stays still

### G-04 · Incomplete, invisible touch controls

**Class:** EXISTS BUT INCOMPLETE · **Priority:** P0

- **Existing implementation:** `TouchScreenButton` left, reverse, right
- **Relevant scene or script:** `town/town_scene.tscn`
- **Observed behaviour:** Alpha 0; they cover y=68–580 of 648; centre 512×512 reverses; two-finger press and release works
- **Missing or defective:** Gas, brake, turbo, horn, lights, camera, pause, reset; visible art
- **Gameplay impact:** A new player cannot discover controls; secondary actions are unreachable
- **Proposed solution:** Visible multi-touch HUD per ANDROID-CONTROLS; keep `TouchScreenButton` behaviour
- **Dependencies:** G-17
- **Complexity:** L
- **Testing method:** Device multi-touch matrix
- **Acceptance criteria:** Every combination in ANDROID-CONTROLS §5 passes with no stuck input

### G-05 · No pause

**Class:** MISSING · **Priority:** P0

- **Existing implementation:** None
- **Relevant scene or script:** whole project
- **Observed behaviour:** No code pauses the tree
- **Missing or defective:** Pause menu: resume, restart, settings, main menu
- **Gameplay impact:** Interruptions continue the simulation
- **Proposed solution:** `PauseLayer` with `process_mode = ALWAYS`; `get_tree().paused`
- **Dependencies:** None
- **Complexity:** M
- **Testing method:** Pause with controls held, resume
- **Acceptance criteria:** Physics frozen; no action pressed after resume

### G-06 · Android Back quits the app

**Class:** EXISTS BUT BROKEN · **Priority:** P0

- **Existing implementation:** `back` action handles Escape and Start
- **Relevant scene or script:** `project.godot`, `car_select.gd`
- **Observed behaviour:** `quit_on_go_back` is `true`; no `NOTIFICATION_WM_GO_BACK_REQUEST` handler. Device behaviour unverified
- **Missing or defective:** Screen-aware Back
- **Gameplay impact:** Accidental exit and lost run
- **Proposed solution:** Set `quit_on_go_back=false`; route Back through one navigator
- **Dependencies:** G-05
- **Complexity:** M
- **Testing method:** Gesture and button Back on each screen
- **Acceptance criteria:** Behaviour matches ANDROID-LIFECYCLE §4

### G-07 · Lamps dark when starting at Sunset or Night

**Class:** EXISTS BUT BROKEN · **Priority:** P1

- **Existing implementation:** Lamp toggle inside `_input`
- **Relevant scene or script:** `town_scene.gd`
- **Observed behaviour:** Probe: 0/10 visible at Night start; 10/10 after cycling
- **Missing or defective:** Lamp state in `set_mood()`
- **Gameplay impact:** Night start looks broken
- **Proposed solution:** Move the lamp loop into `set_mood()`
- **Dependencies:** None
- **Complexity:** S
- **Testing method:** Start in each mood
- **Acceptance criteria:** Sunset/Night 10/10, Sunrise/Day 0/10, before any input

### G-08 · Ambience silent on town entry

**Class:** EXISTS BUT BROKEN · **Priority:** P1

- **Existing implementation:** `autoplay` player; stream swapped in `set_mood()`
- **Relevant scene or script:** `town_scene.gd`
- **Observed behaviour:** Probe: `playing=false` in every run
- **Missing or defective:** `play()` after assigning the stream
- **Gameplay impact:** No ambience unless mood key is pressed
- **Proposed solution:** Call `play()` in `set_mood()` when inside the tree
- **Dependencies:** None
- **Complexity:** S
- **Testing method:** Check `playing` 1 s after load
- **Acceptance criteria:** True for all four moods

### G-09 · No vehicle recovery

**Class:** MISSING · **Priority:** P0

- **Existing implementation:** None
- **Relevant scene or script:** whole project
- **Observed behaviour:** No reset action
- **Missing or defective:** Manual reset; flip and fall-out detection
- **Gameplay impact:** A rolled or stuck rig forces a restart
- **Proposed solution:** Store safe transforms; reset every body of the rig together with zero velocity
- **Dependencies:** Rig reset helper
- **Complexity:** M
- **Testing method:** Flip each rig; drive off the world
- **Acceptance criteria:** Upright and drivable within 2 s; trailer and chain intact

### G-10 · No saving

**Class:** MISSING · **Priority:** P0

- **Existing implementation:** None
- **Relevant scene or script:** no `FileAccess` or `ConfigFile` use
- **Observed behaviour:** Volume, mood, unit and camera reset each launch
- **Missing or defective:** Settings and progress persistence
- **Gameplay impact:** Player loses choices
- **Proposed solution:** Versioned JSON in `user://` with atomic replace and backup
- **Dependencies:** None
- **Complexity:** M
- **Testing method:** Kill and relaunch; corrupt the file
- **Acceptance criteria:** Values restored; corrupt file recovers without crash

### G-11 · Speed and turbo exceed the map

**Class:** NEEDS IMPROVEMENT · **Priority:** P1

- **Existing implementation:** Constant 400 N boost; no limit
- **Relevant scene or script:** `vehicle.gd`
- **Observed behaviour:** Van 34.9 m/s after 20 s and still rising; turbo 17.1→48.9 m/s in 3 s; town roads span about 105×72 m
- **Missing or defective:** Speed limiting and mass-aware boost
- **Gameplay impact:** Van crosses the town in seconds; crashes feel random
- **Proposed solution:** Per-vehicle top speed; fade engine force near it; boost only when grounded
- **Dependencies:** G-29
- **Complexity:** M
- **Testing method:** Flat-plane speed probe
- **Acceptance criteria:** Within 5 % of targets in GAME-DESIGN-DOCUMENT §3

### G-12 · Speed FOV measures the wrong value

**Class:** EXISTS BUT BROKEN · **Priority:** P2

- **Existing implementation:** Difference of distances from world origin
- **Relevant scene or script:** `follow_camera.gd`
- **Observed behaviour:** FOV 74.6 at 14.5 m/s tangential, 76.9 at 11.3 m/s radial
- **Missing or defective:** True vehicle speed
- **Gameplay impact:** FOV depends on heading
- **Proposed solution:** Use `linear_velocity.length()` mapped to FOV
- **Dependencies:** None
- **Complexity:** S
- **Testing method:** Four headings at equal speed
- **Acceptance criteria:** FOV differs by less than 0.5°

### G-13 · Camera has no collision; interior unverified

**Class:** UNVERIFIED · **Priority:** P2

- **Existing implementation:** Distance-clamped chase camera and interior marker
- **Relevant scene or script:** `follow_camera.gd`
- **Observed behaviour:** No ray or spring arm; vehicle meshes are 140–187 triangles with no modelled cockpit claim verified
- **Missing or defective:** Occlusion handling; visual review
- **Gameplay impact:** Camera may clip houses
- **Proposed solution:** Ray-cast from target to camera; review interior on device
- **Dependencies:** None
- **Complexity:** M
- **Testing method:** Drive beside houses in each mode
- **Acceptance criteria:** No clipping through walls; road visible from interior

### G-14 · Fast headlight double press is lost

**Class:** EXISTS BUT BROKEN · **Priority:** P2

- **Existing implementation:** State derived from `light_energy`
- **Relevant scene or script:** `vehicle.gd`
- **Observed behaviour:** Off then on within 50 ms ends off
- **Missing or defective:** Boolean source of truth
- **Gameplay impact:** Button feels unresponsive
- **Proposed solution:** Store the boolean, kill the previous tween
- **Dependencies:** None
- **Complexity:** S
- **Testing method:** Automated double press
- **Acceptance criteria:** End state matches press count

### G-15 · Gamepad Start fires two actions

**Class:** EXISTS BUT BROKEN · **Priority:** P1

- **Existing implementation:** Button 6 in `back` and `toggle_controls`
- **Relevant scene or script:** `project.godot`
- **Observed behaviour:** Config: one press both toggles help and leaves the town
- **Missing or defective:** Start mapped to pause only
- **Gameplay impact:** Accidental exit
- **Proposed solution:** Add `pause`; remove Start from the other two
- **Dependencies:** G-05
- **Complexity:** S
- **Testing method:** Press Start in game
- **Acceptance criteria:** Only the pause menu opens

### G-16 · D-pad menu navigation indices shifted

**Class:** EXISTS BUT BROKEN · **Priority:** P1

- **Existing implementation:** `ui_left/right/up/down` use 14, 15, 12, 13
- **Relevant scene or script:** `project.godot`
- **Observed behaviour:** Engine constants are up 11, down 12, left 13, right 14
- **Missing or defective:** Correct indices
- **Gameplay impact:** Focus moves the wrong way
- **Proposed solution:** Set up 11, down 12, left 13, right 14
- **Dependencies:** None
- **Complexity:** S
- **Testing method:** Physical gamepad in menu
- **Acceptance criteria:** Focus follows the pressed direction

### G-17 · HUD too small and ignores safe area

**Class:** NEEDS IMPROVEMENT · **Priority:** P0

- **Existing implementation:** Back, turbo meter, speedometer
- **Relevant scene or script:** `town_scene.tscn`
- **Observed behaviour:** Back is 58×31 logical px (about 35×19 dp on a 393 dp-high phone); fixed 24 px margins
- **Missing or defective:** 48 dp targets; cutout-aware layout
- **Gameplay impact:** Mis-taps; controls under notches
- **Proposed solution:** Safe-area root container and dp-based sizing
- **Dependencies:** None
- **Complexity:** M
- **Testing method:** Cutout and gesture-navigation devices
- **Acceptance criteria:** No control intersects insets; all targets at least 48 dp

### G-18 · Minimal vehicle selection and menu

**Class:** EXISTS BUT INCOMPLETE · **Priority:** P1

- **Existing implementation:** Three icon buttons
- **Relevant scene or script:** `car_select.*`
- **Observed behaviour:** No names, descriptions or stats; Escape quits at once
- **Missing or defective:** Main menu, vehicle screen, settings, exit dialog
- **Gameplay impact:** Player cannot compare vehicles
- **Proposed solution:** Screen flow in GAME-DESIGN-DOCUMENT §9
- **Dependencies:** G-10
- **Complexity:** L
- **Testing method:** Navigate every screen by touch and gamepad
- **Acceptance criteria:** Every button acts; every screen has a way back

### G-19 · No objectives

**Class:** MISSING · **Priority:** P1

- **Existing implementation:** Free roaming only
- **Relevant scene or script:** whole project
- **Observed behaviour:** No goals, results or progress
- **Missing or defective:** Activities with rules and results
- **Gameplay impact:** Demo, not a game
- **Proposed solution:** Checkpoint Run, Parking, Delivery Route: three levels each
- **Dependencies:** G-09, G-10
- **Complexity:** L
- **Testing method:** Complete and fail every level
- **Acceptance criteria:** Start, success, failure, restart and saved medal all work

### G-20 · No tutorial

**Class:** MISSING · **Priority:** P1

- **Existing implementation:** F1 keyboard help sheet
- **Relevant scene or script:** `town_scene.tscn`
- **Observed behaviour:** Text omits bindings and all touch controls
- **Missing or defective:** Touch-first guided lesson
- **Gameplay impact:** New players are lost
- **Proposed solution:** Five-step skippable lesson
- **Dependencies:** G-04
- **Complexity:** M
- **Testing method:** First-launch run by a new person
- **Acceptance criteria:** Person completes it without help

### G-21 · Lamp lighting exceeds Mobile per-mesh limit

**Class:** UNVERIFIED · **Priority:** P1

- **Existing implementation:** 10 shadowed omni lights
- **Relevant scene or script:** `lamp_scene.tscn`, town
- **Observed behaviour:** All 10 are in range of GrassMesh, RoadMesh and OuterGroundMesh; documented limit is 8
- **Missing or defective:** Device rendering check and mitigation
- **Gameplay impact:** Some lamps may not light the ground; 10 shadow casters cost GPU time
- **Proposed solution:** Split ground meshes or bake lamps; disable lamp shadows on Low and Medium
- **Dependencies:** G-22
- **Complexity:** M
- **Testing method:** Night capture on an Android device
- **Acceptance criteria:** All lamps light the road; frame time recorded

### G-22 · No graphics presets

**Class:** MISSING · **Priority:** P1

- **Existing implementation:** One SDFGI checkbox, desktop only
- **Relevant scene or script:** `car_select.gd`
- **Observed behaviour:** Android has no quality choice
- **Missing or defective:** Low, Medium, High
- **Gameplay impact:** Weak devices cannot adapt
- **Proposed solution:** Preset resource applied at runtime, per ANDROID-GRAPHICS
- **Dependencies:** G-10
- **Complexity:** M
- **Testing method:** Read back engine values per preset
- **Acceptance criteria:** Each preset changes measurable settings

### G-23 · No Android export or identity

**Class:** MISSING · **Priority:** P0

- **Existing implementation:** ETC2/ASTC import enabled
- **Relevant scene or script:** project root
- **Observed behaviour:** No preset, package ID, signing or adequate icon
- **Missing or defective:** Full export setup
- **Gameplay impact:** No APK can be produced
- **Proposed solution:** Follow ANDROID-EXPORT
- **Dependencies:** G-01
- **Complexity:** M
- **Testing method:** Export and install
- **Acceptance criteria:** Debug APK installs and launches on a device

### G-24 · No lifecycle handling

**Class:** MISSING · **Priority:** P0

- **Existing implementation:** None
- **Relevant scene or script:** whole project
- **Observed behaviour:** No focus or pause notifications handled
- **Missing or defective:** Auto-pause, input release, save flush
- **Gameplay impact:** Calls and screen lock disrupt play
- **Proposed solution:** Autoload `App` handling application notifications
- **Dependencies:** G-05, G-10
- **Complexity:** M
- **Testing method:** Call, lock, Home, process kill
- **Acceptance criteria:** Game returns paused with progress intact

### G-25 · Audio settings are a single slider

**Class:** EXISTS BUT INCOMPLETE · **Priority:** P2

- **Existing implementation:** Master volume and mute
- **Relevant scene or script:** `car_select.gd`
- **Observed behaviour:** No per-bus control, no UI sounds, settings lost
- **Missing or defective:** Bus sliders and UI feedback
- **Gameplay impact:** Ambient and engine cannot be balanced
- **Proposed solution:** Sliders for Master, Ambient, Vehicle, UI
- **Dependencies:** G-10
- **Complexity:** S
- **Testing method:** Move each slider; relaunch
- **Acceptance criteria:** Bus gain changes and persists

### G-26 · All content loads before the menu

**Class:** NEEDS IMPROVEMENT · **Priority:** P2

- **Existing implementation:** `preload()` of vehicles and town
- **Relevant scene or script:** `car_select.gd`
- **Observed behaviour:** Loading panel appears only for instancing
- **Missing or defective:** Threaded loading with progress
- **Gameplay impact:** Slow start on weak phones (time unmeasured)
- **Proposed solution:** `ResourceLoader.load_threaded_request`
- **Dependencies:** None
- **Complexity:** M
- **Testing method:** Time cold start and town load
- **Acceptance criteria:** Progress moves; times recorded

### G-27 · Vibration permission and setting missing

**Class:** EXISTS BUT INCOMPLETE · **Priority:** P2

- **Existing implementation:** `Input.vibrate_handheld(100)` on impact
- **Relevant scene or script:** `vehicle.gd`
- **Observed behaviour:** No Android preset, so no `VIBRATE` permission; no off switch
- **Missing or defective:** Permission and toggle
- **Gameplay impact:** Haptics silently absent
- **Proposed solution:** Enable `VIBRATE`; add toggle
- **Dependencies:** G-23
- **Complexity:** S
- **Testing method:** Crash on device with toggle on and off
- **Acceptance criteria:** Vibrates only when enabled

### G-28 · No automated tests in the project

**Class:** MISSING · **Priority:** P1

- **Existing implementation:** Historical report only
- **Relevant scene or script:** archive
- **Observed behaviour:** The 179-check harness was not delivered
- **Missing or defective:** Repeatable tests
- **Gameplay impact:** Regressions go unnoticed
- **Proposed solution:** Commit headless GDScript tests under `game/tests/`
- **Dependencies:** None
- **Complexity:** M
- **Testing method:** Run in one command
- **Acceptance criteria:** Non-zero exit on any failure

### G-29 · Weak vehicle identity

**Class:** NEEDS IMPROVEMENT · **Priority:** P1

- **Existing implementation:** Different rigs and wheel values
- **Relevant scene or script:** vehicle scenes
- **Observed behaviour:** Same engine force, steering limit and tractor mass in all three
- **Missing or defective:** Per-vehicle tuning resource
- **Gameplay impact:** Choice matters less than it looks
- **Proposed solution:** `VehicleSpec` resource per vehicle
- **Dependencies:** G-02
- **Complexity:** M
- **Testing method:** Comparative probes
- **Acceptance criteria:** 0–8 m/s, top speed and stop distance differ as designed

### G-30 · Landscape does not follow rotation

**Class:** NEEDS IMPROVEMENT · **Priority:** P2

- **Existing implementation:** Orientation `0`
- **Relevant scene or script:** `project.godot`
- **Observed behaviour:** Flipped landscape is not supported by this value
- **Missing or defective:** Sensor landscape
- **Gameplay impact:** Charger port may sit under a thumb
- **Proposed solution:** Set sensor landscape
- **Dependencies:** G-23
- **Complexity:** S
- **Testing method:** Rotate 180° on device
- **Acceptance criteria:** UI follows and insets update
