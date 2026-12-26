# Project Audit

**Date:** 2026-12-26 · **Engine used:** Godot 4.8-stable `6b1d9928d`, Linux, headless · **Subject:** `TruckTown_FullProject.zip`

## 1. Method and limits

| Done | Not done |
|---|---|
| Read all five GDScript files, `project.godot` and the input map | No Android device, emulator, SDK or APK |
| Inspected scene nodes and physics values for menu, town, lamp and vehicles | No GPU: nothing was rendered or judged visually |
| Parsed every script with `--check-only` | No audio was listened to |
| Ran runtime probes for moods, physics, camera, headlights, touch, layout | No gamepad or real touchscreen |
| Compared the project with the upstream demo repository | No FPS, memory, thermal or battery measurement |
| Checked licence files and the four Freesound pages | Binary art inspected by metadata only |

The earlier documentation suite and briefs were reviewed as secondary material. Where they disagree with the source or a probe, this audit follows the source.

## 2. Provenance and integrity

| Item | Result |
|---|---|
| Full project ZIP | 8,393,014 bytes; SHA-256 `de1ab6e9097ef4d140c9892b06f51d936151de9773f8bef5034c00c360baa2a0`; `unzip -t` clean; matches the earlier report |
| Documentation ZIP | 81,750 bytes; SHA-256 `88a7c90ced45575811e7ccaf5b1f56dd1419767995ebb59471fbbc36113929ea` |
| Extracted project | 114 files |
| Upstream comparison | Against `godot-demo-projects` commit `64e8cd6`: differences are `.import` metadata, one version string, the headlight tween fix in `vehicle.gd`, and a missing `.gitattribute` |
| Licence notice | **Absent.** Upstream's `LICENSE.md` sits at the repository root and was not copied |

**Rollback point:** `archive/original-zips/`. `game/` was copied from the ZIP and verified identical with `diff -r`.

## 3. Project inventory

### Scenes

| Path | Purpose | Depends on | Status |
|---|---|---|---|
| `car_select/car_select.tscn` | Main scene: vehicle, mood, SDFGI, volume | `car_select.gd`, button art | Works; incomplete |
| `town/town_scene.tscn` | World, HUD, touch zones | town model, lamps, trees, `town_scene.gd`, `speedometer.gd` | Works with defects |
| `town/lamp/lamp_scene.tscn` | Lamp mesh, omni light, collider | `scene.gltf` | Works |
| `town/model/racetrack_csg.tscn` | CSG authoring source for the track | None at runtime | Not referenced by the runtime town |
| `vehicles/car_base.tscn` | Mini Van | `vehicle.gd`, `follow_camera.gd` | Drives |
| `vehicles/trailer_truck.tscn` | Cab, trailer, `Generic6DOFJoint3D` | same scripts | Drives |
| `vehicles/tow_truck.tscn` | Tractor, 5 chain links, 6 pin joints, towed car | same scripts | Drives |

### Scripts

| Path | Lines of responsibility | Status |
|---|---|---|
| `car_select/car_select.gd` | Menu, loading panel, town instancing, back and quit, volume, mute | No persistence; quits without confirmation |
| `town/town_scene.gd` | Moods, sun, sky, fog, ambience, help sheet, Compatibility light | Two confirmed defects |
| `vehicles/vehicle.gd` | Steering, throttle, reverse, turbo, engine and impact audio, vibration, headlights, horn | No brake; forced touch throttle |
| `vehicles/follow_camera.gd` | Three camera modes, speed FOV | FOV calculation wrong |
| `speedometer.gd` | Speed text, colour, unit cycling | Works; unit not saved |

All five pass `--check-only` with no errors or warnings. Headless import reports no errors.

### Vehicles

| Vehicle | Bodies | Body mass | Wheel radius | Suspension stiffness | Engine force | Horn |
|---|---|---|---|---|---|---|
| Mini Van | 1 | 40 kg | 0.25 | 40 | 40 | `honk_2` |
| Trailer Truck | cab + trailer | 40 + 40 kg | 0.23 (two trailer wheels 0.1) | 28 (one trailer wheel 20) | 40 | `honk_3` |
| Tow Truck | tractor + 5 links + car | 40 + 5×1 + 10 kg | 0.18 (towed car 0.25) | 30 (towed car 40) | 40 | `honk_1` |

Controls are shared by all three. The van's collision box is 0.95 × 1.0 × 2.33 m, so the world reads as smaller than real scale.

### UI

| Screen or element | Contents | Status |
|---|---|---|
| Menu | 3 image buttons, mood radio group, SDFGI (Forward+ only), mute, volume, logo | No vehicle names or descriptions |
| Loading panel | Static text | Covers instancing only |
| Game HUD | Back, help sheet, turbo meter, speedometer button | No pause, no touch actions |
| Touch zones | TurnLeft, Reverse, TurnRight at alpha 0 | Invisible |

### Audio

Engine loop (0.77 s), 3 horns, 4 impacts via `AudioStreamRandomizer`, 4 ambience loops (7.6–22.2 s). Buses: Master (−6.25 dB), Ambient (+1.26 dB), Vehicle (−10.52 dB). No UI sounds or music.

### Physics

Jolt Physics, 120 ticks per second, physics interpolation on. No custom collision layers or masks. The town model has trimesh-style colliders for terrain, road, track, a huge tyre, five ramps and ten houses; trees and lamps use capsules.

### Rendering

Desktop: Forward+, MSAA 4×, directional shadow 8192, anisotropy 4×. Android (verified values): **Mobile renderer**, 3D scale 0.67, MSAA off, directional shadow 2048 (engine default override), positional atlas 1024. ETC2/ASTC import is enabled. Environment uses filmic-family tonemapping, glow and fog. SDFGI does not exist on the Mobile renderer, and the menu hides that option there.

### Android

| Item | Current value |
|---|---|
| Orientation | `0` (fixed landscape, not sensor landscape) |
| `quit_on_go_back` | `true` |
| Pause / focus handling | None |
| Safe-area handling | None |
| `export_presets.cfg` | Absent |
| Application icon | 128×128 |
| Vibration permission | Not configured (no preset) |

### Testing

No test files ship with the project. The earlier report states 179/179 checks passed, but its harness is not in either ZIP, so **that result cannot be reproduced**. It is historical evidence only.

### Dependencies

Godot 4.8 only. No plugins, addons, autoloads, network calls or third-party code libraries.

## 4. Findings from runtime probes

Full method and output are in the [Test Report](TEST-REPORT.md).

| Probe | Result |
|---|---|
| Start in Night or Day, any vehicle: lamp lights | **0 of 10 visible** |
| Town entry: `AmbientSound.playing` | **false** |
| Press mood key: lamps and ambience | Sunset/Night 10 lamps, ambience playing |
| Android ground meshes against lamp range | 10 lamps reach each of 3 ground meshes; Mobile limit is 8 omni per mesh |
| Driving touches, two fingers | Both actions register and release independently |
| Pause while a touch button is held | Action releases |
| Headlights off then on within 50 ms | Ends **off** |
| FOV at higher speed tangential to world origin | Lower than at slower radial speed |

## 5. Corrections to earlier documents

| Earlier statement | What the evidence shows |
|---|---|
| "No braking" | There is no wheel `brake`, but reverse force stops the van from 8 m/s in 6.3 m, against 77 m coasting. Braking exists functionally and is poor as a design |
| "Lamps and ambience verified" | Lamps work only after pressing the mood key; ambience is assigned but not playing on entry |
| "Ambience likely silent" (suspected) | Confirmed |
| Upstream README: trailer uses a cone-twist joint | The scene uses `Generic6DOFJoint3D` |
| Earlier suite renamed the game "TownHaul" | The current brief says **Truck Town**; this suite follows the brief |

## 6. Verdict on the earlier documentation suite

It contains 92 Markdown files, 35 of them under 500 bytes. Its defect list is mostly sound and is carried forward here with new evidence. The thin files fail the "no empty documents" rule, so the suite is archived and superseded.
