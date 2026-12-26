# Testing

## Automated suite

`game/tests/tests.gd` drives the real game with real physics.

```
cd game
godot --headless --fixed-fps 120 res://tests/tests.tscn
```

**Current state: 181 checks, 0 failures.** Suites: save, input_map, navigation,
moods, vehicles, touch, lifecycle, jobs, defects.

The suite covers: input bindings, menu navigation and Back, mood cycling, all three
vehicles (camera, lights, turbo, recovery), multi-touch handling, Android lifecycle
(background, calls, Back, restart, time-out, exit), all six jobs with all three
vehicles, and one regression test per defect listed in KNOWN-ISSUES.

### What it does not cover

- **No device has ever run this game.** Everything above is a headless desktop run.
- No frame-rate, heat or battery measurement exists anywhere in this repository.
- No audio was listened to; the suite only asserts audio state, not sound.
- The job tests use an autopilot. A route being drivable is not proof a job is
  *fair* to a human.

### A note on suite order

Running `-- jobs` on its own makes `job west with TowTruck` fail, while the full run
passes. That is a pre-existing fragility in the autopilot's route-advance heuristic,
not a game defect: it was reproduced on unmodified code. Treat the full-suite result
as the signal.

## Phone test sheet

One page. Run every row on a real handset before claiming Android support. Record
pass/fail and the device model.

| # | Check | How | Expected |
|---|-------|-----|----------|
| 1 | Install | `adb install -r truck-town-debug.apk` | Installs; icon and label "Truck Town" |
| 2 | Cold start | Launch from the drawer | Menu within a few seconds, no black screen |
| 3 | Steer | Hold left arrow, then right | Wheels turn the direction of the arrow |
| 4 | Throttle | Hold GAS | Van accelerates forward |
| 5 | Brake and reverse | Hold BRAKE from a stop | Reverses; gear indicator changes |
| 6 | Turbo | Hold TURBO while moving | Bar drains, speed rises, bar refills when released |
| 7 | Multi-touch | GAS + steer together, then add HORN | All three act at once; none cancels another |
| 8 | Multi-touch release | Lift one finger of three | The other two keep working |
| 9 | Slide off a button | Drag off GAS without lifting | Gas releases |
| 10 | Camera | Cycle CAM | Interior, top-down, exterior |
| 11 | Lights | Press LIGHT twice | Headlights on, then off (not stuck) |
| 12 | RESET | Drive off a bridge, wait, press RESET | Vehicle returns upright to the road |
| 13 | Trailer RESET | Jackknife the trailer, then RESET | Trailer comes back straight, not jackknifed |
| 14 | Home | Press Home mid-job, return | Pause menu, not live driving |
| 15 | Incoming call | Call the phone mid-job | Pauses; job timer frozen |
| 16 | Lock screen | Lock and unlock mid-job | Pause menu on return |
| 17 | Back during play | Press Back | Pauses, does not exit |
| 18 | Back in a menu | Press Back in Settings/Help | Returns to the pause menu |
| 19 | Save after force-stop | Finish a job, force-stop, relaunch | Best time still shown |
| 20 | Night frame rate | Night mood, drive the town 60 s | Smooth; record actual fps if you can |
| 21 | Heat | Play 20 minutes continuously | Note whether the body becomes uncomfortable |
| 22 | Cutout safe area | On a notched/punch-hole phone | No control or label under the cutout |

Rows 20 and 21 have no baseline: there is no measured performance data for this
project on any device, so the first measurements you take define it.
