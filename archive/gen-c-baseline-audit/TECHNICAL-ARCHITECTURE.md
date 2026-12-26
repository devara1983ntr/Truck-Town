# Technical Architecture

## 1. Current architecture (existing)

```
CarSelect (main scene, persists)
 ├─ preloads three vehicle scenes and town_scene
 └─ adds TownScene as a sibling and hides itself
TownScene ── setup(car, back_callback, sdfgi)
 ├─ WorldEnvironment · DirectionalLight3D · AmbientSound · Lamps · TownModel
 ├─ InstancePos/<vehicle>  (Body: VehicleBody3D, group "car")
 └─ GameUI · CarUI · touch zones
```

Coupling to fix: the town injects HUD nodes into the vehicle (`turbometer`, `turbo_animator`); the vehicle reads `Input` and `DisplayServer` directly; headlights are addressed by a global group.

It is small and readable. **Evolve it; do not rewrite it.**

## 2. Target architecture (proposed)

```
game/
├─ core/       app.gd · navigator.gd · settings.gd · save_service.gd · graphics_presets.gd   (autoloads: App, Navigator, Settings, Save)
├─ car_select/ existing, becomes the vehicle screen
├─ ui/         main_menu · pause_menu · settings · results · credits · hud/ (touch_controls)
├─ town/       existing
├─ vehicles/   existing + vehicle_spec.gd + specs/*.tres
├─ gameplay/   activity.gd · checkpoint_run.gd · parking.gd · delivery.gd · rig_reset.gd · tutorial.gd
└─ tests/      run_tests.gd and cases
```

Existing files stay where they are so scene references and UIDs remain valid.

## 3. Scene architecture

`Main` hosts one screen at a time under a `CanvasLayer`. `TownScene` gains `HudLayer`, `PauseLayer` (`PROCESS_MODE_ALWAYS`) and an optional `Activity` child. World nodes stay pausable.

## 4. Script architecture and contracts

| Unit | Responsibility | Interface |
|---|---|---|
| `App` | OS notifications, focus, quit | signals `suspended`, `resumed` |
| `Navigator` | Screen stack and Back | `push(screen)`, `back()` |
| `Settings` | Validated preferences | `get_value(key)`, `set_value(key, value)`, signal `changed` |
| `Save` | Disk format and recovery | `load_data()`, `request_save()`, `flush()` |
| `Vehicle` | Physics from intent | `brake_state`, signals `impact(strength)`, `turbo_changed(ratio)` |
| `Activity` | Rules | signals `started`, `progressed`, `finished(result)` |
| `RigReset` | Move every body of a rig | `remember()`, `restore()` |

Signals replace HUD injection: the HUD observes the vehicle.

## 5. Input architecture

All sources feed Input Map actions. Vehicle code never asks which device produced them.

| Action | State | Note |
|---|---|---|
| `accelerate`, `reverse`, `turn_left`, `turn_right`, `boost` | existing | `reverse` keeps its name and means brake, then reverse |
| `honk`, `toggle_headlights`, `cycle_camera`, `cycle_mood`, `cycle_speedometer_unit`, `back` | existing | Fix gamepad conflicts |
| `pause`, `reset_vehicle` | new | |

Touch uses `TouchScreenButton`, which already handles two simultaneous fingers and releases on pause (probed). Ordinary `Button` nodes receive only the first finger through mouse emulation, so **no in-drive control may be a plain `Button`**.

## 6. Vehicle architecture

```
forward_speed = velocity · body_forward
if reverse pressed and forward_speed > 0.5   → brake = spec.brake × strength, engine = 0
elif accelerate and forward_speed < -0.5     → brake = spec.brake × strength, engine = 0
elif reverse pressed                         → reverse drive, limited to spec.max_reverse
elif accelerate                              → drive, fading to zero near spec.top_speed
else                                         → light rolling brake; hold brake below 0.2 m/s
```

`VehicleSpec` holds engine force, brake, speed limits, steering limit and boost. Trailer and towed-car wheels may need a small brake value to prevent push-through; decide by test.

## 7. UI architecture

One `Theme` resource; a safe-area root that converts `DisplayServer.get_display_safe_area()` from screen pixels into canvas units; sizes expressed from a dp factor. Stretch stays `canvas_items` / `expand`.

## 8. Save architecture

`user://save.json`:

```json
{
  "version": 1,
  "settings": {
    "vehicle": "mini_van", "mood": "day", "camera": 0, "unit": "kmh",
    "volume": {"master": 0.8, "ambient": 1.0, "vehicle": 1.0, "ui": 1.0},
    "muted": false, "preset": "medium", "haptics": true,
    "controls": {"mirrored": false, "scale": 1.0, "opacity": 0.6, "auto_accelerate": false},
    "tutorial_done": false
  },
  "progress": { "CP-1": { "mini_van": {"medal": "silver", "best_ms": 0} } }
}
```

`best_ms` is written only from a real completed run. **Write:** serialise to `save.tmp`, re-read and parse it, copy the current file to `save.bak`, rename the temporary file over `save.json`. **Read:** try main, then backup, then defaults; clamp every value; ignore unknown keys; migrate older `version` numbers in order.

## 9. Resource management

Threaded loading for town and vehicle; `preload` only for tiny UI resources. Free the town on exit and verify with `Performance.OBJECT_NODE_COUNT` over repeated cycles. Do not mutate shared `.tres` resources to apply presets; set values at runtime on instances or through `RenderingServer`.

## 10. Error handling

A missing or corrupt save falls back to defaults with one notice. A failed threaded load returns to the menu with a message. Replace `assert(turbometer)` dependencies with signals so release builds cannot dereference null.

## 11. Dependencies

Godot 4.8-stable and Jolt Physics (built in). No third-party code. See [THIRD-PARTY-LICENSES](THIRD-PARTY-LICENSES.md).
