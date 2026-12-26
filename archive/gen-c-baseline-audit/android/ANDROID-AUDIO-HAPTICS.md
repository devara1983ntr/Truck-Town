# Android Audio and Haptics

## 1. Existing audio

| Sound | Source | Bus | Notes |
|---|---|---|---|
| Engine | `engine.wav`, 0.77 s loop, pitch by speed | Vehicle | No load or gear simulation |
| Horn | `honk_1/2/3.wav` | Vehicle | One per vehicle |
| Impact | 4 WAVs, random pitch and volume, polyphony 3 | Vehicle | Triggered by speed change over 1 m/s per physics tick |
| Ambience | 4 OGG loops | Ambient | Silent on entry (G-08) |

Nothing has been listened to in this audit.

## 2. Required changes

Fix ambience; add a UI bus with click, confirm, checkpoint and result sounds; volume sliders per bus, saved; fade out on pause (UI sounds remain). No separate brake sound exists or is planned for V1.0.0.

## 3. Interruption behaviour (device tests)

| Case | Expected |
|---|---|
| Call | Silent during call; paused on return |
| Other media starts | Verify how Godot 4.8 behaves with audio focus; document the result |
| Headphones unplugged | Game pauses or continues quietly; no crash |
| Bluetooth connect or disconnect | Audio resumes; note engine latency |
| Screen lock | No sound |

Godot exposes no direct audio-focus setting in this project. If focus handling proves inadequate, record it as a known issue before considering a plugin.

## 4. Haptics

*Existing:* 100 ms vibration on impact. *Required:* `VIBRATE` permission in the export preset, a Settings toggle, a 250 ms cool-down, and duration scaled 30–100 ms by impact strength. Optional tick on checkpoint. Devices without a vibrator must simply do nothing.

## 5. Accessibility

Every audio cue has a visual counterpart: checkpoint flash, bump counter, result text.
