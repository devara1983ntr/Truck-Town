# Test plan
| Layer | How | Covers |
|---|---|---|
| Static | headless import and boot | parse errors, broken resources |
| Automated behaviour | tests/tests.tscn (real physics, 120 ticks/s) | save, input map, navigation, moods, vehicles, touch, lifecycle, all jobs |
| Visual | tools/screenshots.tscn at 1600x720 | layout, lighting, overlap |
| Package | apksigner, aapt2, readelf | signature, API levels, permissions, ABIs, page size |
| Device (manual) | android/ANDROID-TESTING.md | everything the above cannot: touch feel, FPS, audio, heat, install |

Regression rule: run the whole suite after any change to vehicles, town, input or jobs.
The job autopilot proves a route is drivable; it does not prove a human finds the time limits fair.
