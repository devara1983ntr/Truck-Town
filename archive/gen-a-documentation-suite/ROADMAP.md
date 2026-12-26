# Roadmap
Android phases A1–A10 are folded into phases 0–13 (shown in each task).

```mermaid
flowchart LR
  T01-->T02-->T03-->T04-->T05-->T06-->T07-->T09-->T10-->T20-->T21
  T02-->T08-->T09
  T04-->T12-->T13 & T14 & T15
  T08-->T16-->T17-->T18 & T23 & T25
  T10-->T24-->T26
  T25-->T27
  T24-->T27
```
| Phase | Tasks |
|---|---|
| 0 Baseline | T-01 |
| 1 Specification | this suite; owner approves [DECISION-LOG](docs/DECISION-LOG.md) open items |
| 2 Foundation | T-02, T-03, T-04, T-08, T-16 |
| 3 Vehicles | T-05–T-07 |
| 4 Mobile controls | T-12–T-15 |
| 5 Gameplay | T-09–T-11 |
| 6 Vehicle expansion | T-22, T-26 |
| 7 Environments | T-10, T-26 |
| 8 Progression | T-20, T-21 |
| 9 UI/UX | T-17–T-19 |
| 10 Polish | T-23 |
| 11 Performance | T-24 |
| 12–13 Test and release | T-25, T-27 |

**First playable Android milestone:** T-01–T-05, T-12, then a debug APK on a phone. Do this before building content.

"Files to create/modify" are the intended set; inspect before editing. Each task is one or a few commits.

## T-01 Baseline and runtime check
- **Phase:** 0 Audit / A1 · **Prerequisites / dependencies:** none · **Parallel:** no
- **Objective:** baseline and runtime check
- **Inspect:** all files
- **Create:** docs/history/baseline notes
- **Modify:** none
- **Requirements:** git init; tag baseline; open in 4.8; reproduce or refute D-01..D-08; record screenshots
- **Expected behaviour and acceptance:** each defect marked confirmed or refuted
- **Tests:** TC-STA-1, TC-RES-1
- **Risks:** editor may rewrite files; diff before commit
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-02 Test runner
- **Phase:** 2 Foundation · **Prerequisites / dependencies:** T-01 · **Parallel:** no
- **Objective:** test runner
- **Inspect:** vehicle.gd, town_scene.gd
- **Create:** tests/run.gd
- **Modify:** none
- **Requirements:** headless runner covering spawn, drive, moods, menu
- **Expected behaviour and acceptance:** runs from clean checkout, non-zero exit on failure
- **Tests:** TC-STA-1, TC-VEH-1
- **Risks:** await on frame_post_draw stalls headless
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-03 Fix D-01, D-02, D-04 to D-07
- **Phase:** 2 Foundation · **Prerequisites / dependencies:** T-02 · **Parallel:** no
- **Objective:** fix d-01, d-02, d-04 to d-07
- **Inspect:** town_scene.gd, follow_camera.gd, vehicle.gd, project.godot
- **Create:** none
- **Modify:** town_scene.gd, follow_camera.gd, vehicle.gd, project.godot [input]
- **Requirements:** apply fixes in DEFECTS; edit input map in the editor, keep other events
- **Expected behaviour and acceptance:** pass conditions in DEFECTS
- **Tests:** TC-ENV-1, TC-AUD-1, TC-CAM-1, TC-LIT-1, TC-INP-1
- **Risks:** ProjectSettings.save rewrites device ids; review diff
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-04 Input abstraction
- **Phase:** 2 / A2 · **Prerequisites / dependencies:** T-03 · **Parallel:** no
- **Objective:** input abstraction
- **Inspect:** vehicle.gd, InputMap
- **Create:** input/drive_input.gd, keyboard_pad_source.gd
- **Modify:** vehicle.gd
- **Requirements:** vehicle reads DriveInput only; release_all; remove auto-throttle (D-09) together with T-12 in one release
- **Expected behaviour and acceptance:** keyboard and pad behave as before; no motion without input
- **Tests:** TC-INP-1, TC-CTL-2
- **Risks:** touch builds undrivable until T-12
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-05 Brake, gear, steering, boost
- **Phase:** 3 Vehicle · **Prerequisites / dependencies:** T-04 · **Parallel:** no
- **Objective:** brake, gear, steering, boost
- **Inspect:** vehicle.gd
- **Create:** none
- **Modify:** vehicle.gd, vehicle scenes
- **Requirements:** VEHICLE-LOGIC and VEHICLE-PHYSICS changes; signals for boost
- **Expected behaviour and acceptance:** state table holds for 3 rigs
- **Tests:** TC-VEH-2, TC-VEH-3, TC-VEH-4
- **Risks:** jointed rigs jackknife under braking
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-06 VehicleData and tuning
- **Phase:** 3 / A4 · **Prerequisites / dependencies:** T-05 · **Parallel:** no
- **Objective:** vehicledata and tuning
- **Inspect:** 3 vehicle scenes
- **Create:** data/vehicle_data.gd, 3 tres
- **Modify:** vehicle.gd
- **Requirements:** move tuning to data; tune on a phone
- **Expected behaviour and acceptance:** measured values recorded, rigs clearly differ
- **Tests:** TC-VEH-2
- **Risks:** feel is device dependent
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-07 Reset and recovery
- **Phase:** 3 Vehicle · **Prerequisites / dependencies:** T-06 · **Parallel:** no
- **Objective:** reset and recovery
- **Inspect:** tow and trailer scenes
- **Create:** game/game_session.gd
- **Modify:** car_select.gd
- **Requirements:** re-instance rig at saved transform; rollover and kill volumes
- **Expected behaviour and acceptance:** 20 resets per rig without explosion
- **Tests:** TC-VEH-5
- **Risks:** joint instability
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-08 SaveService
- **Phase:** 2 / A5 · **Prerequisites / dependencies:** T-02 · **Parallel:** yes, beside T-04..T-07
- **Objective:** saveservice
- **Inspect:** car_select.gd, speedometer.gd
- **Create:** app/save_service.gd
- **Modify:** project.godot [autoload]
- **Requirements:** SAVE-SYSTEM and DATABASE
- **Expected behaviour and acceptance:** fault tests pass
- **Tests:** TC-SAV-1, TC-SAV-2, TC-SAV-3
- **Risks:** data loss
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-09 Mission system
- **Phase:** 5 Gameplay · **Prerequisites / dependencies:** T-07, T-08 · **Parallel:** no
- **Objective:** mission system
- **Inspect:** town_scene.tscn
- **Create:** mission_controller.gd, checkpoint, parking_bay, mission_data.gd
- **Modify:** town_scene.tscn
- **Requirements:** MISSION-LOGIC; validator
- **Expected behaviour and acceptance:** one of each job type playable
- **Tests:** TC-MIS-1, TC-MIS-2, TC-MIS-4
- **Risks:** trigger misses with trailers
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-10 Author 18 jobs and Free Drive
- **Phase:** 5 / 7 · **Prerequisites / dependencies:** T-09 · **Parallel:** yes, after T-09
- **Objective:** author 18 jobs and free drive
- **Inspect:** town model
- **Create:** data/missions
- **Modify:** town_scene.tscn
- **Requirements:** MISSIONS table; place markers in editor; thresholds from 5 runs
- **Expected behaviour and acceptance:** each job completed by a human
- **Tests:** TC-MIS-1
- **Risks:** town may be too small for 18 distinct routes; cut duplicates
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-11 Time Trial
- **Phase:** 5 Gameplay · **Prerequisites / dependencies:** T-09 · **Parallel:** yes
- **Objective:** time trial
- **Inspect:** racetrack
- **Create:** 2 route resources
- **Modify:** mission_controller.gd
- **Requirements:** medals per route and vehicle
- **Expected behaviour and acceptance:** records persist
- **Tests:** TC-MIS-3
- **Risks:** none notable
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-12 Touch driving HUD
- **Phase:** 4 / A3 · **Prerequisites / dependencies:** T-04 · **Parallel:** no
- **Objective:** touch driving hud
- **Inspect:** town_scene.tscn touch nodes
- **Create:** ui/hud/*, touch_drive_source.gd
- **Modify:** town_scene.tscn
- **Requirements:** MOBILE-CONTROLS default layout, multi-touch
- **Expected behaviour and acceptance:** TC-CTL-1 on device
- **Tests:** TC-CTL-1, TC-CTL-2
- **Risks:** first-finger-only GUI buttons
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-13 Layouts, sliders, editor
- **Phase:** 4 / A3 · **Prerequisites / dependencies:** T-12, T-08 · **Parallel:** yes
- **Objective:** layouts, sliders, editor
- **Inspect:** HUD
- **Create:** layout_editor.gd
- **Modify:** hud.gd
- **Requirements:** ANDROID-CONTROLS options
- **Expected behaviour and acceptance:** each option changes play and persists
- **Tests:** TC-CTL-3, TC-UI-2
- **Risks:** overlap
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-14 Camera gestures and avoidance
- **Phase:** 4 / A3 · **Prerequisites / dependencies:** T-12 · **Parallel:** yes
- **Objective:** camera gestures and avoidance
- **Inspect:** follow_camera.gd
- **Create:** none
- **Modify:** follow_camera.gd
- **Requirements:** G16-G18
- **Expected behaviour and acceptance:** never steals driving fingers
- **Tests:** TC-CTL-3, TC-CAM-1
- **Risks:** jitter
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-15 Safe area and scaling
- **Phase:** 4 / A7 · **Prerequisites / dependencies:** T-12 · **Parallel:** yes
- **Objective:** safe area and scaling
- **Inspect:** display settings
- **Create:** none
- **Modify:** app_flow.gd, project.godot
- **Requirements:** ANDROID-ARCHITECTURE
- **Expected behaviour and acceptance:** no overlap on cutout device
- **Tests:** TC-UI-2
- **Risks:** vendor differences
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-16 Lifecycle, pause, Back
- **Phase:** 2 / A5 · **Prerequisites / dependencies:** T-04, T-08 · **Parallel:** no
- **Objective:** lifecycle, pause, back
- **Inspect:** car_select.gd
- **Create:** app/app_flow.gd, pause screen
- **Modify:** project.godot
- **Requirements:** ANDROID-LIFECYCLE, NAVIGATION
- **Expected behaviour and acceptance:** AT-04..AT-06
- **Tests:** TC-CTL-2, TC-UI-1
- **Risks:** double pause events
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-17 Screens, theme, loading, errors
- **Phase:** 9 UI / A7 · **Prerequisites / dependencies:** T-16 · **Parallel:** screens in parallel after navigator
- **Objective:** screens, theme, loading, errors
- **Inspect:** car_select.tscn
- **Create:** ui/screens, theme
- **Modify:** car_select.tscn
- **Requirements:** SCREENS S01-S12, S17-S19, S23-S25
- **Expected behaviour and acceptance:** every button works
- **Tests:** TC-UI-1, TC-ERR-1
- **Risks:** scope; split per screen
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-18 Accessibility and Hindi
- **Phase:** 9 UI · **Prerequisites / dependencies:** T-17 · **Parallel:** yes
- **Objective:** accessibility and hindi
- **Inspect:** all UI strings
- **Create:** translations.csv
- **Modify:** theme
- **Requirements:** ACCESSIBILITY
- **Expected behaviour and acceptance:** no clipping in both languages
- **Tests:** TC-UI-2
- **Risks:** font glyphs
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-19 Tutorial
- **Phase:** 9 UI · **Prerequisites / dependencies:** T-12, T-09 · **Parallel:** yes
- **Objective:** tutorial
- **Inspect:** M01
- **Create:** tutorial.gd
- **Modify:** hud.gd
- **Requirements:** 6 steps driven by real input
- **Expected behaviour and acceptance:** first-time player finishes unaided
- **Tests:** TC-MIS-1
- **Risks:** blocking play
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-20 Unlocks and stars
- **Phase:** 8 Progression · **Prerequisites / dependencies:** T-10 · **Parallel:** no
- **Objective:** unlocks and stars
- **Inspect:** save service
- **Create:** none
- **Modify:** save_service.gd, selection screens
- **Requirements:** PROGRESSION
- **Expected behaviour and acceptance:** no duplicate or skipped unlock
- **Tests:** TC-MIS-1, TC-MIS-3
- **Risks:** soft lock
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-21 Achievements and statistics
- **Phase:** 8 Progression · **Prerequisites / dependencies:** T-20 · **Parallel:** yes
- **Objective:** achievements and statistics
- **Inspect:** save service
- **Create:** screens S20, S21
- **Modify:** save_service.gd
- **Requirements:** REWARDS-AND-ACHIEVEMENTS
- **Expected behaviour and acceptance:** values match play
- **Tests:** TC-SAV-1
- **Risks:** float drift in distance
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-22 Paint colours
- **Phase:** 6 Vehicle · **Prerequisites / dependencies:** T-20 · **Parallel:** yes
- **Objective:** paint colours
- **Inspect:** mesh surfaces
- **Create:** palette resource
- **Modify:** vehicle scenes
- **Requirements:** only body surface; skip unsupported mesh
- **Expected behaviour and acceptance:** glass and tyres unchanged
- **Tests:** TC-SAV-1
- **Risks:** single-material meshes
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-23 Audio buses, sounds, haptics
- **Phase:** 10 Polish · **Prerequisites / dependencies:** T-17 · **Parallel:** yes
- **Objective:** audio buses, sounds, haptics
- **Inspect:** bus layout
- **Create:** ui sounds
- **Modify:** default_bus_layout.tres
- **Requirements:** AUDIO-DESIGN; verify licences first
- **Expected behaviour and acceptance:** sliders audible
- **Tests:** TC-AUD-1
- **Risks:** licence
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-24 Renderer and presets
- **Phase:** 11 / A6 A8 · **Prerequisites / dependencies:** T-12, T-10 · **Parallel:** no
- **Objective:** renderer and presets
- **Inspect:** project rendering
- **Create:** graphics_settings.gd
- **Modify:** project.godot
- **Requirements:** ANDROID-GRAPHICS; profile
- **Expected behaviour and acceptance:** device matrix filled
- **Tests:** TC-PERF-1, TC-PERF-2, TC-REN-1
- **Risks:** lamp light cost
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-25 Identity, licences, export
- **Phase:** 13 / A9 · **Prerequisites / dependencies:** T-17 · **Parallel:** no
- **Objective:** identity, licences, export
- **Inspect:** ANDROID-EXPORT
- **Create:** export_presets.cfg, icons, About
- **Modify:** project.godot name and icon
- **Requirements:** BRAND; add MIT text; signed APK and AAB
- **Expected behaviour and acceptance:** installs on device
- **Tests:** TC-REL-1
- **Risks:** keystore loss
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-26 Optional Depot Yard or extra vehicles
- **Phase:** 7 / 6 later · **Prerequisites / dependencies:** T-24 · **Parallel:** yes
- **Objective:** optional depot yard or extra vehicles
- **Inspect:** budget results
- **Create:** level or vehicle scenes
- **Modify:** data
- **Requirements:** only with budget headroom and licences
- **Expected behaviour and acceptance:** same tests as base content
- **Tests:** TC-PERF-1, TC-VEH-1
- **Risks:** style mismatch
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated

## T-27 Full QA and release
- **Phase:** 12-13 / A10 · **Prerequisites / dependencies:** all P0 · **Parallel:** no
- **Objective:** full qa and release
- **Inspect:** all docs
- **Create:** release record
- **Modify:** PROJECT-STATUS
- **Requirements:** run QA, AT and release checklists
- **Expected behaviour and acceptance:** every gate evidenced
- **Tests:** all
- **Risks:** late device issues
- [ ] implemented [ ] tests run with evidence [ ] docs and tracker updated
