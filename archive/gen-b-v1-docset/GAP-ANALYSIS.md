# Gap analysis (baseline = unchanged upload, git tag `baseline`)

Current status after implementation is in FEATURE-STATUS.md.

## G-01 Street lamps at start
- **Feature:** Street lamps at start
- **Category:** EXISTS BUT BROKEN
- **Existing implementation:** Lamp loop only in cycle_mood input branch
- **Scene/script:** town/town_scene.gd
- **Observed behaviour:** Runtime probe: Night start, 0/10 lamps lit
- **Missing or defective:** Lamps ignore the starting mood
- **Gameplay impact:** Night town is dark
- **Priority:** P1
- **Proposed solution:** Apply lamps in set_mood()
- **Dependencies:** None
- **Complexity:** Low
- **Test method:** Automated: start Night
- **Acceptance criteria:** 10/10 lamps visible

## G-02 Ambience audio
- **Feature:** Ambience audio
- **Category:** EXISTS BUT BROKEN
- **Existing implementation:** autoplay, then stream reassigned by deferred set_mood
- **Scene/script:** town/town_scene.gd
- **Observed behaviour:** Runtime probe: AmbientSound.playing = false
- **Missing or defective:** No ambience until mood is cycled
- **Gameplay impact:** Silent town
- **Priority:** P1
- **Proposed solution:** play() after assigning stream
- **Dependencies:** None
- **Complexity:** Low
- **Test method:** Automated
- **Acceptance criteria:** playing is true in all 4 moods

## G-03 Braking
- **Feature:** Braking
- **Category:** EXISTS BUT INCOMPLETE
- **Existing implementation:** 'reverse' applies negative engine force; VehicleBody3D.brake never set
- **Scene/script:** vehicles/vehicle.gd
- **Observed behaviour:** Probe: 5.59 to 2.79 m/s in 0.5 s under reverse input; brake property 0
- **Missing or defective:** No real brake, no handbrake, BRAKE_STRENGTH unused
- **Gameplay impact:** Poor stopping, rolls on slopes
- **Priority:** P0
- **Proposed solution:** Brake when input opposes motion; reverse near standstill; handbrake; hill hold
- **Dependencies:** None
- **Complexity:** Medium
- **Test method:** Automated stop and hold tests
- **Acceptance criteria:** Full stop, then reverse; handbrake stops

## G-04 Forced throttle on touch devices
- **Feature:** Forced throttle on touch devices
- **Category:** EXISTS BUT BROKEN
- **Existing implementation:** Touchscreen presence forces acceleration
- **Scene/script:** vehicles/vehicle.gd
- **Observed behaviour:** Code inspection (not run on a device)
- **Missing or defective:** Vehicle drives with no input; no accelerator pedal
- **Gameplay impact:** Game is not controllable on phones
- **Priority:** P0
- **Proposed solution:** Remove; add Gas pedal; keep auto-accelerate as an opt-in setting
- **Dependencies:** Touch HUD
- **Complexity:** Low
- **Test method:** Automated: no input, no motion
- **Acceptance criteria:** Vehicle stays still with no input

## G-05 Touch controls
- **Feature:** Touch controls
- **Category:** EXISTS BUT INCOMPLETE
- **Existing implementation:** Three invisible TouchScreenButtons (alpha 0)
- **Scene/script:** town/town_scene.tscn
- **Observed behaviour:** Scene inspection
- **Missing or defective:** No gas, brake, horn, lights, camera, pause; nothing visible
- **Gameplay impact:** Unusable on phones
- **Priority:** P0
- **Proposed solution:** Visible multi-touch HUD with safe-area margins
- **Dependencies:** Input actions
- **Complexity:** High
- **Test method:** Injected multi-finger touch events; real phone
- **Acceptance criteria:** Simultaneous inputs; no stuck input

## G-06 Android Back
- **Feature:** Android Back
- **Category:** EXISTS BUT BROKEN
- **Existing implementation:** quit_on_go_back default true
- **Scene/script:** project.godot
- **Observed behaviour:** Probe: setting is true
- **Missing or defective:** Back is expected to kill the app
- **Gameplay impact:** Progress and session lost
- **Priority:** P0
- **Proposed solution:** Disable quit_on_go_back; route Back to screen stack
- **Dependencies:** Menu controller
- **Complexity:** Low
- **Test method:** Automated notification; real phone
- **Acceptance criteria:** Back pauses, returns, or confirms exit

## G-07 Pause
- **Feature:** Pause
- **Category:** MISSING
- **Existing implementation:** None
- **Scene/script:** -
- **Observed behaviour:** No pause action or menu
- **Missing or defective:** Cannot pause
- **Gameplay impact:** Interruptions lose control
- **Priority:** P0
- **Proposed solution:** Pause menu; auto-pause on background
- **Dependencies:** Touch HUD
- **Complexity:** Medium
- **Test method:** Automated lifecycle notifications
- **Acceptance criteria:** Tree paused; inputs released

## G-08 Gamepad Start
- **Feature:** Gamepad Start
- **Category:** EXISTS BUT BROKEN
- **Existing implementation:** Button 6 bound to both back and toggle_controls
- **Scene/script:** project.godot
- **Observed behaviour:** Probe: back joy [6], toggle_controls joy [6]
- **Missing or defective:** One press does two things, including leaving the town
- **Gameplay impact:** Accidental exit
- **Priority:** P1
- **Proposed solution:** Start = pause only
- **Dependencies:** Pause
- **Complexity:** Low
- **Test method:** InputMap assertion
- **Acceptance criteria:** Start mapped only to pause

## G-09 Gamepad D-pad in menus
- **Feature:** Gamepad D-pad in menus
- **Category:** EXISTS BUT BROKEN
- **Existing implementation:** ui_left/right/up/down use indices 14,15,12,13
- **Scene/script:** project.godot
- **Observed behaviour:** Probe confirms; Godot uses 13,14,11,12
- **Missing or defective:** Wrong directions
- **Gameplay impact:** Menu navigation wrong
- **Priority:** P2
- **Proposed solution:** Correct indices
- **Dependencies:** None
- **Complexity:** Low
- **Test method:** InputMap assertion
- **Acceptance criteria:** 13,14,11,12

## G-10 Camera speed FOV
- **Feature:** Camera speed FOV
- **Category:** EXISTS BUT BROKEN
- **Existing implementation:** Difference of distances from world origin
- **Scene/script:** vehicles/follow_camera.gd
- **Observed behaviour:** Code inspection
- **Missing or defective:** Depends on driving direction
- **Gameplay impact:** Inconsistent feel
- **Priority:** P2
- **Proposed solution:** Use vehicle velocity
- **Dependencies:** None
- **Complexity:** Low
- **Test method:** Automated FOV per speed
- **Acceptance criteria:** FOV depends on speed only

## G-11 Camera collision
- **Feature:** Camera collision
- **Category:** MISSING
- **Existing implementation:** None
- **Scene/script:** vehicles/follow_camera.gd
- **Observed behaviour:** Code inspection
- **Missing or defective:** Camera can pass through walls
- **Gameplay impact:** Obstructed view
- **Priority:** P2
- **Proposed solution:** Ray test from vehicle to camera
- **Dependencies:** None
- **Complexity:** Low
- **Test method:** Automated wall test
- **Acceptance criteria:** Camera stays in front of obstacle

## G-12 Headlight toggling
- **Feature:** Headlight toggling
- **Category:** EXISTS BUT INCOMPLETE
- **Existing implementation:** State derived from light_energy during tween
- **Scene/script:** vehicles/vehicle.gd
- **Observed behaviour:** Code inspection
- **Missing or defective:** Fast double press gives wrong state
- **Gameplay impact:** Minor
- **Priority:** P3
- **Proposed solution:** Boolean state and tween cancel
- **Dependencies:** None
- **Complexity:** Low
- **Test method:** Automated double toggle
- **Acceptance criteria:** Two presses restore start state

## G-13 Main menu
- **Feature:** Main menu
- **Category:** EXISTS BUT INCOMPLETE
- **Existing implementation:** Fixed 1024x600 vehicle picker; Esc quits at once
- **Scene/script:** car_select/
- **Observed behaviour:** Scene inspection
- **Missing or defective:** No play/settings/help/credits; no exit confirm; no safe area
- **Gameplay impact:** Feels like a demo
- **Priority:** P0
- **Proposed solution:** Responsive screen stack
- **Dependencies:** Save system
- **Complexity:** High
- **Test method:** Automated navigation; screenshots
- **Acceptance criteria:** Every button reaches a working screen

## G-14 Settings
- **Feature:** Settings
- **Category:** EXISTS BUT INCOMPLETE
- **Existing implementation:** Mute, one volume slider, SDFGI checkbox
- **Scene/script:** car_select/
- **Observed behaviour:** Scene inspection
- **Missing or defective:** No separate volumes, graphics or control options; not saved
- **Gameplay impact:** Player cannot adapt game
- **Priority:** P1
- **Proposed solution:** Settings screens bound to real values
- **Dependencies:** Save system
- **Complexity:** Medium
- **Test method:** Automated apply and reload
- **Acceptance criteria:** Values change engine state and persist

## G-15 Save system
- **Feature:** Save system
- **Category:** MISSING
- **Existing implementation:** None
- **Scene/script:** -
- **Observed behaviour:** No file writes
- **Missing or defective:** Nothing persists
- **Gameplay impact:** Settings and progress lost
- **Priority:** P0
- **Proposed solution:** Versioned JSON with temp file, backup and validation
- **Dependencies:** None
- **Complexity:** Medium
- **Test method:** Corrupt, missing and restart tests
- **Acceptance criteria:** Data survives restart and corruption

## G-16 Gameplay activities
- **Feature:** Gameplay activities
- **Category:** MISSING
- **Existing implementation:** None
- **Scene/script:** -
- **Observed behaviour:** Free driving only
- **Missing or defective:** No goals
- **Gameplay impact:** No gameplay loop
- **Priority:** P1
- **Proposed solution:** 2 checkpoint, 2 delivery, 2 parking jobs
- **Dependencies:** Save, HUD
- **Complexity:** High
- **Test method:** Autopilot completes every job with every vehicle
- **Acceptance criteria:** 18 of 18 runs pass

## G-17 Vehicle recovery
- **Feature:** Vehicle recovery
- **Category:** MISSING
- **Existing implementation:** None
- **Scene/script:** -
- **Observed behaviour:** No reset
- **Missing or defective:** Flipped truck ends session
- **Gameplay impact:** Soft lock
- **Priority:** P0
- **Proposed solution:** Reset to last safe pose; auto reset on fall
- **Dependencies:** HUD
- **Complexity:** Low
- **Test method:** Automated fall test
- **Acceptance criteria:** Vehicle upright on road

## G-18 Vehicle identity
- **Feature:** Vehicle identity
- **Category:** NEEDS IMPROVEMENT
- **Existing implementation:** Scenes differ in mass, shape, suspension; same script values
- **Scene/script:** vehicles/*.tscn
- **Observed behaviour:** Scene inspection
- **Missing or defective:** No per-vehicle steering, speed or brake tuning
- **Gameplay impact:** Vehicles feel similar
- **Priority:** P1
- **Proposed solution:** Per-vehicle exports; keep suspension untouched
- **Dependencies:** Braking
- **Complexity:** Medium
- **Test method:** Measured acceleration and top speed
- **Acceptance criteria:** Three measurably different vehicles

## G-19 Tow mechanics
- **Feature:** Tow mechanics
- **Category:** NOT REQUIRED FOR V1.0.0
- **Existing implementation:** A small car is permanently jointed to the hook and dragged
- **Scene/script:** vehicles/tow_truck.tscn
- **Observed behaviour:** Scene inspection and screenshot
- **Missing or defective:** No hooking or releasing of other vehicles
- **Gameplay impact:** Cannot pick up cars
- **Priority:** P3
- **Proposed solution:** Keep the fixed towed car; do not claim pick-up
- **Dependencies:** -
- **Complexity:** High
- **Test method:** Recovery test moves the towed car too
- **Acceptance criteria:** Description claims only a permanently towed car

## G-20 Android graphics cost
- **Feature:** Android graphics cost
- **Category:** NEEDS IMPROVEMENT
- **Existing implementation:** 8192 px shadow map default; MSAA; duplicate light in Compatibility
- **Scene/script:** project.godot
- **Observed behaviour:** Software renderer could not finish ~400 frames in 4.6 min (not a phone measurement)
- **Missing or defective:** No quality presets
- **Gameplay impact:** Risk of low FPS and heat
- **Priority:** P1
- **Proposed solution:** Low/Medium/High presets; mobile override
- **Dependencies:** Settings
- **Complexity:** Medium
- **Test method:** Assert values; profile on phone
- **Acceptance criteria:** Presets change real rendering state

## G-21 Android export
- **Feature:** Android export
- **Category:** MISSING
- **Existing implementation:** No export_presets.cfg
- **Scene/script:** project root
- **Observed behaviour:** File listing
- **Missing or defective:** No APK
- **Gameplay impact:** Cannot ship
- **Priority:** P0
- **Proposed solution:** arm64 preset; debug APK
- **Dependencies:** JDK, SDK, templates
- **Complexity:** Medium
- **Test method:** Export, apksigner, aapt
- **Acceptance criteria:** APK builds, signed, targets API 36

## G-22 Real device behaviour
- **Feature:** Real device behaviour
- **Category:** UNVERIFIED
- **Existing implementation:** -
- **Scene/script:** -
- **Observed behaviour:** No Android device available in this environment
- **Missing or defective:** Touch, FPS, audio, thermals unknown
- **Gameplay impact:** Release risk
- **Priority:** P0
- **Proposed solution:** Owner runs DEVICE-TEST-MATRIX
- **Dependencies:** APK
- **Complexity:** -
- **Test method:** Manual
- **Acceptance criteria:** All rows recorded

## G-23 3 vehicles, turbo, horn, 3 cameras, 4 moods, speed units
- **Feature:** 3 vehicles, turbo, horn, 3 cameras, 4 moods, speed units
- **Category:** EXISTS AND VERIFIED
- **Existing implementation:** Upstream demo logic
- **Scene/script:** vehicles/, town/
- **Observed behaviour:** Vehicles load and drive in runtime probe; rest re-verified by the new test suite
- **Missing or defective:** Defects listed above
- **Gameplay impact:** Foundation
- **Priority:** P0
- **Proposed solution:** Preserve
- **Dependencies:** -
- **Complexity:** -
- **Test method:** Regression suite
- **Acceptance criteria:** No regression
