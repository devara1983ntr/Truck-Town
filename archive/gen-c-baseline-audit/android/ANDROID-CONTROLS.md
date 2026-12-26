# Android Controls

## 1. Audit of existing controls

| Node | Action | Zone at 20:9 (1440×648) | Visibility |
|---|---|---|---|
| `TouchTurnLeft/TurnLeft` | `turn_left` | x 0–320, y 68–580 | Alpha 0 |
| `TouchReverse/Reverse` | `reverse` | x 464–976, y 68–580 | Alpha 0 |
| `TouchTurnRight/TurnRight` | `turn_right` | x 1120–1440, y 68–580 | Alpha 0 |

**Works (desktop injection):** two fingers at once; independent release; release on pause.
**Fails:** forced throttle; invisible; no gas, turbo, horn, lights, camera or pause; right zone overlaps part of the turbo meter; `passby_press` lets a sliding finger trigger zones.
**Untested:** comfort, touch cancel, edge gestures, real-device release.

## 2. Proposed layout (default, right-handed)

```
┌──────────────────────────────────────────────────────────────┐
│ [II]                 objective · timer           [CAM][RST]  │
│                                                              │
│ [LIGHT]                                             [TURBO]  │
│ [HORN]                    speed                              │
│  ┌──────┐ ┌──────┐                         ┌───────┐ ┌─────┐ │
│  │  ◄   │ │  ►   │                         │ BRAKE │ │ GAS │ │
│  └──────┘ └──────┘                         └───────┘ └─────┘ │
└──────────────────────────────────────────────────────────────┘
```

Left thumb steers; right thumb drives. **Mirrored** swaps the two groups.

| Control | Size (dp) | Type |
|---|---|---|
| Steer left / right | 96 × 112 each | Hold |
| Gas | 96 × 128 | Hold |
| Brake / Reverse | 96 × 96 | Hold |
| Turbo, Horn | 64 | Hold / tap |
| Lights, Camera, Reset, Pause | 56 | Tap; Reset needs a 0.8 s hold |

Spacing at least 12 dp, margins 16 dp beyond the safe area. These sizes are starting values to validate with users.

`canvas_size = dp × (screen_dpi / 160) × (canvas_height / window_height)`. Reported DPI is unreliable on some devices, so clamp the factor and keep the size slider.

## 3. Behaviour

- Steering ramps through the existing `steering` smoothing.
- Brake slows; stop, release and press again to reverse.
- No handbrake in V1.0.0: the brake holds the vehicle at rest.
- Sliding between left and right switches direction; sliding elsewhere never starts gas or turbo.
- Haptic tick optional, off by default for buttons.

## 4. Customisation and alternatives

V1.0.0: mirror, size 80–130 %, opacity 30–100 %, optional auto-accelerate (default off). Not included: free repositioning, on-screen wheel, joystick, tilt. Tilt needs calibration and varied-sensor testing; revisit after release.

## 5. Acceptance matrix (device)

| Case | Pass condition |
|---|---|
| Left + Gas; Right + Brake | Both act |
| Left + Gas + Turbo | All three act |
| Right + Gas + Horn | All three act |
| Lift one of three fingers | Only that action ends |
| Slide finger off any button | Action ends |
| Gesture or call cancels a touch | No stuck input |
| Pause while holding | All released; still released after resume |
| Rotate 180° | Layout follows, nothing stuck |
| Gamepad connected | Vehicle idle without input |
