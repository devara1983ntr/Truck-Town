# Android Controls
## Existing
| Node | Action | Area at default 1152×648 | Visible |
|---|---|---|---|
| TouchTurnLeft | turn_left | left 320 px, height 512 | no (alpha 0) |
| TouchReverse | reverse | centre 512×512 | no |
| TouchTurnRight | turn_right | right 320 px, height 512 | no |

All use `visibility_mode` touchscreen-only and `passby_press`. Throttle is automatic. Speedometer is tappable; Back is a small button. Missing: accelerator, brake, D/R, boost, horn, headlights, camera, pause, reset.

## Target
[MOBILE-CONTROLS](../ux/MOBILE-CONTROLS.md) and [GESTURES](../ux/GESTURES.md). Automatic throttle is removed; an "auto accelerate" assist may be offered as an explicit, off-by-default setting with a working brake.
