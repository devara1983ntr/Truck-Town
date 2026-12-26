# Android Lifecycle
Handle `NOTIFICATION_APPLICATION_PAUSED/RESUMED`, `APPLICATION_FOCUS_OUT/IN`, `WM_GO_BACK_REQUEST`.

| Event | Vehicle / physics / timer | Audio | Input and UI | Camera | Save |
|---|---|---|---|---|---|
| Home, app switch, lock, call | tree paused at once | muted | release all; show Pause | unchanged | flush |
| Notification shade / focus loss | paused | muted | release all; Pause | unchanged | flush settings |
| Return | stays paused until Resume, then 3 s countdown | restored after Resume | no stale input | unchanged | none |
| Process killed | run lost | — | next launch opens menu | default | last flush |
| Back | see [NAVIGATION](../ux/NAVIGATION.md) | — | — | — | — |

An incoming call reaches the app as pause or focus loss; no phone permission is used. Mid-mission state is not persisted in 1.0.0.
