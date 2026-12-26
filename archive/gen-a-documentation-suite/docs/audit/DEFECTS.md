# Defects and Broken Functionality
New findings of this audit. The headlight freed-node error fixed by the previous session is present in the shipped `vehicle.gd` and is not repeated here.

## D-01 — High
Street lamps stay off when the town is started in Sunset or Night. Lamp visibility is set only inside the `cycle_mood` branch of `town_scene.gd::_input`, not in `set_mood()`.

- **Evidence:** Confirmed by code. Not run.
- **Fix:** Move the lamp loop into `set_mood()`.
- **Pass condition:** Start at Night: all 10 lamp lights visible before any input.

## D-02 — Medium
Ambience is likely silent on town entry. `_ready` defers `set_mood`, which assigns `$AmbientSound.stream` after autoplay; assigning a stream stops an AudioStreamPlayer, and only `cycle_mood` calls `play()`.

- **Evidence:** Suspected; verify at runtime first.
- **Fix:** Call `play()` after assigning the stream in `set_mood()` when inside the tree.
- **Pass condition:** `AmbientSound.playing` is true 1 s after load, all 4 moods.

## D-03 — High
No braking. `brake` is never set; `BRAKE_STRENGTH` is unused; "brake" input is reverse force.

- **Evidence:** Confirmed by code.
- **Fix:** Brake when input opposes motion; reverse only near standstill. See [VEHICLE-LOGIC](../design/VEHICLE-LOGIC.md).
- **Pass condition:** Stops from 8 m/s in a measured distance shorter than coasting.

## D-04 — Low
Camera speed FOV uses change in distance from world origin, not speed, so it depends on driving direction.

- **Evidence:** Confirmed by code.
- **Fix:** Use `(global_position - previous_position).length()` or vehicle velocity.
- **Pass condition:** Same FOV at same speed on N, E, S, W headings.

## D-05 — High (gamepad)
Gamepad Start is bound to both `back` and `toggle_controls`, so it shows the sheet and leaves the town at once.

- **Evidence:** Confirmed by config.
- **Fix:** Start = pause; remove it from `toggle_controls`.
- **Pass condition:** Start opens pause only.

## D-06 — Medium
`ui_left/right/up/down` use shifted D-pad indices (14, 15, 12, 13).

- **Evidence:** Confirmed by config.
- **Fix:** Use 13, 14, 11, 12.
- **Pass condition:** D-pad moves focus in the pressed direction.

## D-07 — Low
Headlight press during the 0.2 s off-fade is read as "still on" and turns them off again, because state is derived from `light_energy`.

- **Evidence:** Confirmed by code.
- **Fix:** Keep a boolean as the source of truth; kill the previous tween.
- **Pass condition:** Two presses within 100 ms end in the starting state.

## D-08 — High (Android)
No `NOTIFICATION_WM_GO_BACK_REQUEST` handling and `quit_on_go_back` is at its default, so Android Back is expected to exit the app.

- **Evidence:** Confirmed by config and code; verify on device.
- **Fix:** Set `application/config/quit_on_go_back=false` and route Back through the navigator.
- **Pass condition:** Back never exits during play.

## D-09 — High (Android)
Any touchscreen forces throttle and ignores analog accelerate, including touch laptops and phones with a gamepad.

- **Evidence:** Confirmed by code.
- **Fix:** Remove the auto-throttle branch; see [ANDROID-CONTROLS](../android/ANDROID-CONTROLS.md).
- **Pass condition:** Vehicle stays still with no input on a touch device.

## D-10 — Medium (Android)
Touch buttons are fully transparent (`modulate` alpha 0) and cover almost the whole screen height; no visible affordance.

- **Evidence:** Confirmed by scene.
- **Fix:** Replace with a visible HUD.
- **Pass condition:** Every control is visible and sized per [DESIGN-SYSTEM](../ux/DESIGN-SYSTEM.md).

## D-11 — Medium
Esc in the menu quits immediately without confirmation.

- **Evidence:** Confirmed by code.
- **Fix:** Exit dialog.
- **Pass condition:** Cancel keeps the app open.

## D-12 — Low
Controls sheet lists only part of the keyboard bindings.

- **Evidence:** Confirmed by scene.
- **Fix:** Replace with tutorial and controls screen.
- **Pass condition:** Every bound action is documented in-game.

## D-13 — Low
`TWheel4` suspension stiffness is 20 while the other trailer wheels are 28.

- **Evidence:** Observed; may be intentional.
- **Fix:** Test symmetry before changing.
- **Pass condition:** Trailer rests level.
