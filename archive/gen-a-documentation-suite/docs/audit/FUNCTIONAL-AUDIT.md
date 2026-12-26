# Existing Functionality Audit
Evidence basis: static reading of every script and the scene files. Godot was **not available** during this audit, so nothing runtime is marked IMPLEMENTED_AND_VERIFIED. "Partially verified" means the code is present and the earlier [VERIFICATION_REPORT](../history/VERIFICATION_REPORT.md) reports a pass that was not reproduced here.

| Feature | Status | Evidence |
|---|---|---|
| Vehicle selection (3 buttons) | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | car_select.tscn/.gd; report claims pass |
| Mini Van | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | car_base.tscn |
| Trailer Truck with jointed trailer | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | Generic6DOFJoint3D (upstream README wrongly says cone-twist) |
| Tow Truck with chain and towed car | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | 5 RigidBody3D links, 6 PinJoint3D, Body2 |
| Town environment with ramps and racetrack | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | town_model.gltf colliders |
| 4 moods (sun, sky, fog) | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | set_mood() |
| Street lamps follow mood | IMPLEMENTED_BUT_BROKEN | D-01 |
| Mood ambience | IMPLEMENTED_BUT_BROKEN (suspected) | D-02, needs runtime confirmation |
| VehicleBody3D + Jolt at 120 Hz with interpolation | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | project.godot |
| Acceleration | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | low-speed force multiplier capped at 100 |
| Reverse | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | negative engine force even at forward speed |
| Braking | MISSING | D-03: BRAKE_STRENGTH is declared and never used |
| Steering | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | ±0.4 rad at 1.5 rad/s, not speed-sensitive |
| Turbo | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | 10 units, drains 3/s, refills 1/s, 400 N constant force even airborne |
| Headlights | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | D-07 |
| Horn | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | per-vehicle WAV |
| Engine audio | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | pitch from speed only |
| Impact audio and vibration | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | tractor body only; vibration needs Android permission |
| Exterior camera | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | D-04; no wall collision |
| Interior camera | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | marker view; no cockpit interior model |
| Top-down camera | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | follows x/z |
| Speedometer m/s, km/h, mph | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | unit not saved |
| Mute and volume | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | Master bus only, not saved |
| SDFGI option | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | shown on Forward+ only; never rendered in prior test; hidden on Mobile renderer |
| Loading panel | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | scenes are preloaded; panel covers instantiation only |
| Controls sheet | IMPLEMENTED_BUT_NEEDS_IMPROVEMENT | keyboard text only, F1 only |
| Gamepad driving | IMPLEMENTED_BUT_PARTIALLY_VERIFIED | no physical controller evidence |
| Gamepad menu navigation | IMPLEMENTED_BUT_BROKEN | D-06 |
| Touch driving | PARTIALLY_IMPLEMENTED | steer and reverse only, invisible buttons, forced throttle |
| Android Back handling | MISSING | D-08 |
| Pause | MISSING | no pause code |
| Vehicle reset / rollover recovery | MISSING | no code |
| Settings persistence / save system | MISSING | no FileAccess or ConfigFile use |
| Missions, progression, achievements | MISSING | no code |
| Android export preset | MISSING | no export_presets.cfg |

## What is missing
Braking, pause, reset, full touch HUD, lifecycle and Back handling, saving, settings screen, game modes, missions, progression, achievements, statistics, tutorial, accessibility options, Android export, app identity.
