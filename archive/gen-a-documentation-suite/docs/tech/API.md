# Interfaces
**No runtime backend API is used or required.** The game makes no network requests.

| Interface | Contract |
|---|---|
| `DriveInput` | `steer, throttle, brake: float`; `gear: int`; `boost, horn: bool`; `release_all()` |
| `Vehicle.apply(data: VehicleData)` | sets tuning before `_ready` |
| `Vehicle` signals | `impacted(delta_v)`, `boost_changed(value)` |
| `MissionController.start(data: MissionData)` | emits `finished(result: Dictionary)` once |
| `SaveService` | `get_setting`, `set_setting`, `record_result`, `flush() -> Error` |
| `AppFlow` | `open(screen)`, `back()`, `start_run(mission_id)` |
