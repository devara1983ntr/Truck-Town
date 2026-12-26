# Architecture
Scene-based, small. **Two autoloads only:** `SaveService` (progress and settings) and `AppFlow` (navigator, scene changes, lifecycle). Everything else is owned by a scene and freed with it.

## New layout (existing paths stay where they are)
```text
app/        main.tscn, app_flow.gd, save_service.gd
game/       game_session.gd, mission_controller.gd, checkpoint.tscn, parking_bay.tscn
input/      drive_input.gd, touch_drive_source.gd, keyboard_pad_source.gd
data/       vehicle_data.gd, mission_data.gd, *.tres
ui/         screens/, hud/, theme/
car_select/ town/ vehicles/  (existing)
```
## Responsibilities
| Unit | Does | Does not |
|---|---|---|
| AppFlow | screens, loading, Back, app pause | game rules |
| GameSession | builds level + vehicle + HUD for one run; frees them | persist data |
| MissionController | objectives, state, score | touch UI directly |
| Vehicle | physics from DriveInput; emits `impacted`, `boost_changed` | read UI nodes |
| HUD | shows signals, produces touch input | decide rules |
| SaveService | validate, migrate, write | hold nodes |

## Signals
`Vehicle.impacted` → MissionController, haptics. `Vehicle.boost_changed` → HUD (replaces injected `turbometer` and `turbo_animator`). `Checkpoint.entered` → MissionController. `MissionController.finished(result)` → GameSession → SaveService → AppFlow.

## Lifecycle and memory
Load with `ResourceLoader.load_threaded_request`; one level instance at a time; connect signals once in `_ready`; tweens bound to their node; `await` continuations check `is_inside_tree()`. `car_select` currently adds the town as its sibling under root; GameSession replaces that ownership.

## Refactor order
Keep the demo playable after every task. No rewrite of physics.
