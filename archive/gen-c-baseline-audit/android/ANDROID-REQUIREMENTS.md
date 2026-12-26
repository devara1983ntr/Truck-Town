# Android Requirements

**External facts checked:** 2026-12-26. Recheck before every release.

## 1. Platform targets

| Item | Requirement | Basis |
|---|---|---|
| Minimum SDK | 24 (Android 7.0) | Godot 4.8 `config.gradle` default; **not device-tested** |
| Target SDK | 36 | Godot default; Google Play requires 36+ for new apps and updates since 2026-08-31 |
| ABI | `arm64-v8a`; add `armeabi-v7a` only if a test device needs it | Size and testability |
| 16 KB pages | Native libraries must be aligned | Play blocks non-compliant updates from 2027-02-01 (secondary source) |
| Orientation | Sensor landscape | Driving layout |
| Graphics | Vulkan (Mobile renderer); OpenGL ES 3 (Compatibility) as fallback | Godot |
| Network | None | Offline game |

Primary source for the target level: <https://developer.android.com/google/play/requirements/target-sdk>. A further raise to API 37 in August 2027 has been reported; confirm when it is published.

## 2. Hardware specification

Minimum and recommended devices are **not defined**, because nothing has been profiled. They will be derived from [DEVICE-TEST-MATRIX](DEVICE-TEST-MATRIX.md).

## 3. Experience requirements

| ID | Requirement |
|---|---|
| AR-01 | Every function reachable by touch |
| AR-02 | Steering plus pedal plus one action at once |
| AR-03 | Nothing interactive under cutouts, rounded corners or gesture areas |
| AR-04 | Targets at least 48 dp; driving controls at least 96 dp |
| AR-05 | Back never exits during a drive |
| AR-06 | Interruption pauses the game and releases input |
| AR-07 | Full function in flight mode |
| AR-08 | Progress survives process death |

## 4. Screen variety

16:9 to 21:9 phones and 4:3 or 16:10 tablets. On large screens (600 dp smallest width and above) Android 16 may ignore orientation locks for apps not classed as games, so declare the app as a game and still make the layout resize correctly. Foldables: handle size changes; no hinge-specific design.
