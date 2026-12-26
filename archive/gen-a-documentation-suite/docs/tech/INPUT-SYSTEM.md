# Input System
## Existing InputMap (read from project.godot)
| Action | Keyboard | Gamepad (Godot JoyButton index) |
|---|---|---|
| accelerate | W, Up | Right trigger |
| reverse | S, Down, Space | B(1), X(2), Left trigger |
| turn_left | A, Left | Left stick, D-pad Left(13) |
| turn_right | D, Right | Left stick, D-pad Right(14) |
| boost | Shift | A(0) |
| honk | H, Enter | Left stick press(7) |
| toggle_headlights | L | Right stick press(8) |
| cycle_camera | C | Y(3) |
| cycle_mood | M | D-pad Down(12) |
| cycle_speedometer_unit | U | Back/Select(4) |
| back | Escape | Start(6) |
| toggle_controls | F1 | Start(6) |
| ui_accept | Space, Enter | A(0) |
| ui_select | Space, Enter | Y(3) |
| ui_cancel | Escape | B(1) |
| ui_focus_next / prev | Tab / Shift+Tab | none |
| ui_left | Left | D-pad Right(14), stick |
| ui_right | Right | button 15 (Misc1), stick |
| ui_up | Up | D-pad Down(12), stick |
| ui_down | Down | D-pad Left(13), stick |
| ui_page_up / down | PageUp / PageDown | none |

Touch: `TouchScreenButton` nodes emit `turn_left`, `turn_right`, `reverse`. Speedometer is a tappable Button. On any device reporting a touchscreen, `vehicle.gd` applies throttle continuously.

## Binding defects
D-05 and D-06 in [DEFECTS](../audit/DEFECTS.md).

## Target design
- Gameplay code reads only `DriveInput` (child of the vehicle): `steer` −1..1, `throttle` 0..1, `brake` 0..1, `gear` D or R, `boost`, `horn` booleans.
- Sources: `TouchDriveSource`, `KeyboardPadSource`. The last source that produced input wins; no merging by addition.
- Touch availability selects which HUD is visible. It never changes throttle.
- `DriveInput.release_all()` is called on pause, focus loss, application pause, scene exit and controller disconnect.
- One-shot actions (camera, headlights, pause, reset) go through `_unhandled_input`, so dialogs consume them first.
- V1.0.0 does not include free remapping. Touch layout presets and control size/opacity are provided instead.
