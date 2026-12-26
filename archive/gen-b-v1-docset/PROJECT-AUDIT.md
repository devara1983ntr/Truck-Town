# Project audit (baseline = uploaded repository devara1983ntr/Truck-Town)

## What the upload contained
- `TruckTown_FullProject.zip` (8,393,014 bytes, SHA-256 de1ab6e9…baa2a0, `unzip -t` clean): the Godot project.
- `TruckTown_Documentation_Suite.zip` (103 entries, SHA-256 88a7c90c…29ea): plans only; its own status file said "Implementation: not started". It used the working name "TownHaul" and planned 18 jobs.
- AUDIT-REPORT.md, VERIFICATION_REPORT.md, three "Pasted text" briefs.
Copies of the reports, briefs and old suite are in docs/history/.

## Baseline inventory
| Category | Content |
|---|---|
| Scenes | car_select, town_scene, car_base (MiniVan), trailer_truck, tow_truck, lamp_scene, racetrack_csg, glTF models |
| Scripts | car_select.gd, town_scene.gd, vehicle.gd, follow_camera.gd, speedometer.gd |
| Physics | Jolt, 120 ticks/s, interpolation on, VehicleBody3D + 4 VehicleWheel3D; trailer on a cone-twist joint; towed car on a pin-joint chain |
| Rendering | Forward+ desktop, Godot default "mobile" on Android; 8192 px directional shadow; MSAA 2x; mobile 3D scale 0.67 |
| Audio | buses Master, Ambient, Vehicle; engine, 3 horns, 4 impacts, 4 ambience loops |
| Android | no export preset, no APK |
| Tests | none in the archive (the "179/179" claim had no test files to re-run) |

## Checks done on the unchanged project with Godot 4.8-stable
Night start: 0/10 lamps lit. Ambience not playing. Reverse input slows the van (5.59 to 2.79 m/s in 0.5 s) but
`brake` stays 0. `quit_on_go_back` true. Start button bound to two actions. D-pad indices shifted.
Full findings: GAP-ANALYSIS.md. Corrections to the earlier suite: its "no braking" was only partly right
(reverse force did slow the vehicle); its Android Back and forced-throttle items are code findings, not device tests.
