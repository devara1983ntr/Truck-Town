# Product requirements 1.0.0
User: casual phone player, sessions of a few minutes, offline, landscape.

| ID | Requirement | Acceptance | Evidence |
|---|---|---|---|
| F1 | Three drivable vehicles | each accelerates, brakes, reverses, steers both ways | tests: vehicles |
| F2 | Multi-touch driving | gas + steer + third button at once; no stuck input after slide, cancel, pause | tests: touch (injected events) |
| F3 | Six completable jobs | every job finishes with every vehicle | tests: jobs (autopilot, 18 runs) |
| F4 | Pause, Back, background handling | Back never exits during play; focus loss pauses | tests: lifecycle (simulated notifications) |
| F5 | Persistent settings and best times | survive reload and a corrupt main file | tests: save |
| F6 | Quality presets change rendering | values applied to viewport and lights | code review; visual phone check pending |
| F7 | Offline, minimal permissions | APK declares VIBRATE only | aapt2 dump |
| N1 | Android 7.0+ (API 24), target API 36 | manifest | aapt2 dump |
| N2 | Playable frame rate on phones (30 low-end, 60 capable) | measured on devices | NOT MEASURED |
| N3 | No crash in a 30-minute session | device run | NOT TESTED |
