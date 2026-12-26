# Android Lifecycle

**Current state:** no lifecycle code; `quit_on_go_back` is `true`. Behaviour below is **required**, not implemented.

## 1. States

`Booting → Menu ⇄ Driving ⇄ Paused → Results`, with `Suspended` able to interrupt any of them.

## 2. Events

| Event | Required behaviour |
|---|---|
| Cold start | Load settings, then menu |
| Home, app switch, screen lock, incoming call | Pause tree; release all actions; mute; flush save |
| Notification shade or dialog takes focus | Pause and release input |
| Return | Stay on the pause menu; player resumes deliberately |
| Resume | 3-2-1 countdown during timed activities |
| Process killed | Next launch opens the menu with last saved settings and medals; an unfinished run is discarded and the player is not told it was saved |
| Low memory | Flush save |

Release input with `Input.action_release()` for every driving action, because `Input.action_press` states set in code survive focus loss. Touch buttons released correctly on tree pause in the desktop probe; confirm on a device.

## 3. Saving moments

On settings change (debounced 0.5 s), on medal earned, on tutorial completion and on suspend. Never only on exit: Android may kill the process without notice.

## 4. Back behaviour

| Where | Back does |
|---|---|
| Driving or countdown | Open pause |
| Pause | Resume |
| Settings, Credits, How to Play | Previous screen |
| Vehicle, mode or mood selection | One step back, ending at main menu |
| Results | Activity list |
| Main menu | "Exit Truck Town?" dialog |
| Exit dialog | Close dialog |

Set `application/config/quit_on_go_back=false`. Verify both the gesture and the three-button Back on Android 16, where predictive back changes platform behaviour.
