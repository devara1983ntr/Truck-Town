# Technical architecture
- Autoload `Game` (scripts/game.gd): settings, best times, audio buses, graphics presets, vibration, `send_action`.
- Main scene car_select: controller and menu screens with a back stack; builds the town, job runner and HUD per session.
- town_scene: map, lights, moods (kept). vehicle.gd: driving, turbo, lights, recovery. follow_camera.gd: three cameras.
- hud.gd: objective panel, pause and result dialogs, hosts touch_controls.gd.
- job_runner.gd + jobs.gd: data-driven jobs; emits `finished`.
- ui.gd: theme, widgets, safe-area insets.

## Input
One set of InputMap actions for keyboard, gamepad and touch. Touch sends InputEventAction, so polled and
event-driven handlers behave identically. The pad tracks finger indices; an action is released when the last
finger leaves it. The pad is pausable and releases everything on pause, focus loss or removal.

## Save (user://save.json)
`{"version":1,"settings":{…},"best_times":{"<job>:<vehicle>":seconds}}`. Write to .tmp, keep previous good file
as .bak, rename. Every value is type-checked and clamped. Corrupt main file falls back to .bak; a newer version is ignored.

## Process modes
Controller, HUD: always. Town and touch pad: pausable.

## Dependencies
Godot 4.8 only.
