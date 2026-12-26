# Android Compatibility

**Compatibility report:** no device has run the game. No device is supported or unsupported on evidence.

## Coverage to obtain

| Class | Why it matters | Minimum |
|---|---|---|
| Entry-level, Mali GPU, 3–4 GB | Sets the floor | 1 |
| Mid-range, Adreno | Common case | 1 |
| Recent Android 16 device | Back gesture, edge-to-edge | 1 |
| Older Android (7–10) | Min SDK claim | 1, or raise the minimum |
| 20:9 phone with cutout | Safe areas | 1 |
| Tablet | 4:3 or 16:10 layout | 1 if tablets are listed |

One device may fill several rows.

## Known risk areas

Vulkan driver quality on old devices; per-mesh light limit; inaccurate DPI reporting; vendor task killers; 16 KB page devices; audio latency on Bluetooth.

## Support statement rule

List only devices and Android versions with a passed smoke test. Say "not tested" for everything else. If Android 7 cannot be tested, raise the minimum SDK to the oldest version that was.
