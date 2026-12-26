# Mobile Controls
## Default layout
Left thumb: two steering buttons. Right thumb: accelerator (lower right), brake (left of it), D/R and boost above, horn. Top left: camera, headlights, reset. Top right: pause. Mirrored layout swaps sides.

## Choices
Buttons (default, P0), slider (P1), wheel (P1). Tilt is not included: no calibration value for this game. A steering option appears in settings only once it passes TC-CTL tests.

## Behaviour
| Control | Behaviour |
|---|---|
| Accelerator | throttle 1 while held; ramps over 150 ms |
| Brake | independent; overrides throttle; holds when stopped |
| D/R | only below 0.5 m/s |
| Boost | only with energy; meter shows real value |
| Steering | buttons ramp to full and return to 0; analog direct |
| Camera | never releases driving controls |

Every control releases on touch cancel, pause, focus loss and scene exit. Implement with one `Control` per button handling `InputEventScreenTouch/Drag` by finger index; GUI `Button` nodes respond only to the emulated first finger.
