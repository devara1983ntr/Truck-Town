# Implementation Plan

**Not started. Begins on your approval.** After every task: run the test suite, run the task's validation, commit, update [FEATURE-STATUS](FEATURE-STATUS.md) and [CHANGELOG](CHANGELOG.md).

## Phase 3: Foundation

| Task | Work (files) | Depends | Validation | Complete when |
|---|---|---|---|---|
| T-01 | `git init`, `.gitignore` (`.godot/`, keystores, `export_presets.cfg` secrets), baseline commit | — | `git status` clean | Rollback exists |
| T-02 | `tests/run_tests.gd` from the probes in TEST-REPORT | T-01 | Runs headless | Known defects fail as expected |
| T-03 | `LICENSE`, `NOTICE` | — | Review | Godot MIT, CC-BY, CC0 recorded |
| T-04 | Lamps and ambience in `town_scene.gd::set_mood` | T-02 | Mood tests | G-07, G-08 pass |
| T-05 | Headlight boolean and tween in `vehicle.gd` | T-02 | Double-press test | G-14 passes; freed-node fix kept |
| T-06 | Gamepad map in `project.godot` | T-02 | Binding test | G-15, G-16 pass |
| T-07 | `core/save_service.gd`, `core/settings.gd` | T-02 | Round-trip, corrupt, missing, interrupted | G-10 passes |

Edit `project.godot` with minimal text changes and diff it. A previous session found that `ProjectSettings.save()` rewrote input event devices.

## Phase 4: Android-first play

| Task | Work | Depends | Validation | Complete when |
|---|---|---|---|---|
| T-08 | Android preset, sensor landscape, `quit_on_go_back=false`, `VIBRATE` | T-03 | Debug APK installs | Launches on a phone |
| T-09 | Record baseline FPS, load time, memory | T-08 | Device log | Numbers in DEVICE-TEST-MATRIX |
| T-10 | Brake and reverse state machine; `VehicleSpec` | T-02 | Flat-plane probes | Stop and speed targets met |
| T-11 | Remove auto-throttle; `ui/hud/touch_controls.tscn` | T-10 | Multi-touch matrix | G-03, G-04 pass |
| T-12 | Safe-area root, theme | T-11 | Cutout device and three aspect ratios | G-17 passes |
| T-13 | `core/app.gd`, `core/navigator.gd`, pause menu | T-07 | Lifecycle matrix | G-05, G-06, G-24 pass |
| T-14 | `gameplay/rig_reset.gd` | T-13 | Flip and fall tests per rig | G-09 passes |

## Phase 5: Content

| Task | Work | Depends | Validation | Complete when |
|---|---|---|---|---|
| T-15 | Threaded loading, main menu, vehicle screen | T-13 | Navigation walk | G-18, G-26 pass |
| T-16 | Camera velocity FOV and occlusion | T-10 | Heading test, visual | G-12, G-13 pass |
| T-17 | `Activity` base and Checkpoint Run | T-14 | Win and fail per level | 3 levels pass |
| T-18 | Parking (whole-rig containment) | T-17 | Trailer partially outside must fail | 3 levels pass |
| T-19 | Delivery Route | T-17 | Bump counting | 3 levels pass |
| T-20 | Record reference times by driving | T-17–19 | Replay check | Real data only |
| T-21 | Tutorial | T-11 | New-user run | G-20 passes |

## Phases 6–9

| Task | Work | Depends | Validation | Complete when |
|---|---|---|---|---|
| T-22 | Settings screens, UI bus and sounds, credits | T-15 | Every control changes behaviour | G-25, G-01 pass |
| T-23 | Graphics presets, lamp mitigation | T-09 | Readback and device captures | G-21, G-22 pass |
| T-24 | Speed, boost and identity tuning | T-10 | Probes and play feel | G-11, G-29 pass |
| T-25 | Icons, splash | — | Device launcher | Meets size rules |
| T-26 | Performance and thermal pass | T-23 | ANDROID-PERFORMANCE method | Results recorded |
| T-27 | Full regression | All | TEST-PLAN | No open P0/P1 |
| T-28 | Signed release APK and AAB, checksums | T-27 | ANDROID-RELEASE-CHECKLIST | Verified install |
