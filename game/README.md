# Truck Town 1.0.0

Offline, single-player 3D town driving game for Android phones (desktop for development).
Developer: **Jaya Prakash Sahu**. Built on the MIT-licensed Godot "Truck Town" demo (see LICENSE.md).

**Status: READY FOR CONTROLLED TESTING.** Not yet run on a physical Android device. See docs/FINAL-REPORT.md.

## Game
3 vehicles (MiniVan, Trailer Truck, Tow Truck), 6 timed jobs (2 gate runs, 2 deliveries, 2 parking),
Free Drive, 4 times of day, 3 cameras, multi-touch controls, local save.

## Requirements and running
- Godot **4.8-stable**, standard (GDScript) build. No plugins, no network, no paid dependency.
- Open `project.godot` and press F5.
- Tests: `godot --headless --fixed-fps 120 res://tests/tests.tscn` (exit code = failures).
- Screenshots: `godot --resolution 1600x720 res://tools/screenshots.tscn` (writes `.shots/`).
- Android build: docs/android/ANDROID-EXPORT.md.

## Controls
Touch: arrows steer, GAS, BRAKE/R (stops, then reverses), P handbrake, TURBO, HORN, LIGHT, CAM, RESET, II pause.
Keyboard: W/S or arrows, A/D, B handbrake, Shift turbo, H horn, L lights, C camera, M time of day,
U speed unit, R reset, P or Esc pause. Gamepad: triggers drive, stick steers, Start pauses, Back resets.

## Layout
    car_select/  menus and app controller     vehicles/  3 vehicle scenes, physics, camera
    town/        town scene, lighting, sound  scripts/   save, jobs, HUD, touch, UI
    tests/ tools/  test suite, screenshots    branding/  icons
    docs/        documentation (docs/android, docs/history = the earlier upload's papers)

## Known limitations
See docs/KNOWN-ISSUES.md.
