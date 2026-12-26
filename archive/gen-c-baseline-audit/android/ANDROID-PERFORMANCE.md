# Android Performance

**Measurements to date: none.** Targets below are goals, not results.

## 1. Targets

| Metric | Minimum device | Capable device |
|---|---|---|
| Frame rate | 30 FPS | 60 FPS |
| Frame time, 95th percentile | ≤ 36 ms | ≤ 18 ms |
| Hitches over 100 ms while driving | 0 | 0 |
| Cold start to menu | ≤ 8 s | ≤ 4 s |
| Town load | ≤ 8 s | ≤ 4 s |
| Memory across 10 load cycles | No upward trend | No upward trend |

## 2. Test scenes

Night with headlights, Trailer Truck on the racetrack, Tow Truck collision into houses, High preset sunset. Night is expected to be the worst case.

## 3. Method

Release-template build, unplugged, brightness 50 %, 5-minute warm-up, then 3-minute capture per scene. Use the Godot profiler over USB plus:

```bash
adb shell dumpsys meminfo <package>
adb shell dumpsys batterystats --reset
adb shell dumpsys thermalservice
```

Log `Performance.get_monitor()` values for FPS, physics time, draw calls, primitives and video memory to `user://` in debug builds.

## 4. Optimisation order (only after profiling)

1. Lamp and headlight shadows. 2. 3D scale. 3. Shadow distance. 4. Particle count. 5. Physics ticks: compare 120 and 60, and retune vehicles if changed. 6. Ground mesh tiling and culling. 7. Texture compression check.

Vehicle and town triangle counts are small, so mesh reduction and LOD are unlikely to help first.

## 5. Thermal and battery

30-minute session per device. Record FPS each minute, thermal status, battery percentage at start and end, preset and ambient temperature. Flag a sustained FPS drop above 20 %.
