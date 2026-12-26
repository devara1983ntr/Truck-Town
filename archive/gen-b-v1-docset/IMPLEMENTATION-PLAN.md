# Implementation plan and outcome
| # | Task | Files | Validation | Outcome |
|---|---|---|---|---|
| 1 | Preserve original, git baseline | - | tag `baseline` | done |
| 2 | Reproduce defects, gap analysis | docs/GAP-ANALYSIS.md | runtime probe | done |
| 3 | Save and settings | scripts/game.gd | tests: save | done |
| 4 | Braking, hill hold, recovery, tuning | vehicles/ | tests: vehicles | done |
| 5 | Lamp, ambience, camera, input-map fixes | town/, follow_camera.gd, project.godot | tests | done |
| 6 | Multi-touch HUD, pause, results | scripts/hud.gd, touch_controls.gd | tests: touch | done |
| 7 | Menus, Back, lifecycle | car_select/ | tests: navigation, lifecycle | done |
| 8 | Jobs | scripts/jobs.gd, job_runner.gd | tests: jobs | done |
| 9 | Visual check at 20:9 | tools/screenshots | images | done (software renderer) |
| 10 | APK | export_presets.cfg | apksigner, aapt2 | done |
| 11 | Real-device testing and profiling | DEVICE-TEST-MATRIX | owner's phone | open |
| 12 | Release signing and Play submission | ANDROID-EXPORT | owner's key | open |
Note: the master prompt asks for documents before implementation. The audit and gap analysis were written first;
the remaining documents were written after the code so that they describe what exists.
