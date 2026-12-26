# Testing
Levels: unit, integration, functional, regression (all automated tests plus TC-VEH and TC-CTL after each phase), gameplay, UI, performance, device, release. Run headless scripts with `godot --headless --path . -s tests/run.gd` (written in T-02); the earlier 179-check harness is not in the archive. A test is Passed only with recorded evidence; all start as **Not run**.

| ID | Level | Action | Pass criterion |
|---|---|---|---|
| TC-STA-1 | static | import and `--check-only` of all scripts | 0 errors |
| TC-RES-1 | static | resource reference scan | 0 missing |
| TC-INP-1 | unit | each action maps to documented keys and buttons | matches INPUT-SYSTEM |
| TC-VEH-1 | integration | each vehicle spawns and rests 5 s | all wheels in contact, no NaN |
| TC-VEH-2 | functional | accelerate, brake, reverse | brake stops; gear rule holds |
| TC-VEH-3 | functional | steer both ways at 3 m/s | yaw sign correct |
| TC-VEH-4 | functional | boost 0→empty→refill | stays 0..10 |
| TC-VEH-5 | functional | reset upright, overturned, out of bounds, each rig | stable within 2 s |
| TC-CAM-1 | functional | cycle 3 cameras, 4 headings | correct view; equal FOV at equal speed |
| TC-AUD-1 | functional | ambience, horn, mute, sliders | audible and saved |
| TC-ENV-1 | functional | start in each mood | lamps on only Sunset/Night |
| TC-LIT-1 | functional | headlights pressed twice within 100 ms | original state |
| TC-UI-1 | UI | Back from every screen | matches NAVIGATION |
| TC-UI-2 | UI | 16:9, 20:9, 4:3 with cutout | no clipping or overlap |
| TC-CTL-1 | UI | hold gas + steer + boost | all act at once |
| TC-CTL-2 | UI | interrupt while holding | no stuck input |
| TC-CTL-3 | UI | each gesture G01–G24 | as specified |
| TC-CTL-6 | UI | connect, disconnect controller | pause, then resume |
| TC-MIS-1 | gameplay | complete each job | one result, correct unlock |
| TC-MIS-2 | gameplay | fail by condition and time | Failed screen |
| TC-MIS-3 | gameplay | replay with worse result | best kept |
| TC-MIS-4 | unit | validator with broken data | rejected |
| TC-SAV-1 | unit | save, restart, load | identical |
| TC-SAV-2 | unit | truncated, wrong types, newer schema | recovery per SAVE-SYSTEM |
| TC-SAV-3 | integration | forced write error and kill during write | previous save intact |
| TC-ERR-1 | integration | missing scene path | dialog, no crash |
| TC-PERF-1 | performance | 90 s route per device and preset | meets budget |
| TC-PERF-2 | performance | 20 min play | no drop below tier target |
| TC-PERF-3 | performance | 20 load/quit cycles | orphans 0; memory growth <5 % |
| TC-REN-1 | device | Mobile and Compatibility renderers | all moods render |
| TC-REL-1 | release | install signed release, upgrade, uninstall | progress kept on upgrade |
