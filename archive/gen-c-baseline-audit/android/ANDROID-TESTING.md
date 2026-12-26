# Android Testing

**Executed so far: none.** Every row is NOT TESTED until evidence is attached.

| ID | Category | Procedure | Required evidence | Status |
|---|---|---|---|---|
| A-01 | Installation | Clean `adb install` | Command output | NOT TESTED |
| A-02 | Startup | Cold launch five times | Video, times | NOT TESTED |
| A-03 | Touch | Every control alone | Video with touches shown | NOT TESTED |
| A-04 | Multi-touch | ANDROID-CONTROLS §5 | Video | NOT TESTED |
| A-05 | Lifecycle | Home, lock, call, shade, kill | Video, `adb logcat` | NOT TESTED |
| A-06 | Back | Gesture and button on each screen | Video | NOT TESTED |
| A-07 | Audio | Speaker, wired, Bluetooth, interruptions | Tester notes | NOT TESTED |
| A-08 | Performance | ANDROID-PERFORMANCE method | Profiler export | NOT TESTED |
| A-09 | Memory | 10 town load cycles | `meminfo` series | NOT TESTED |
| A-10 | Thermal and battery | 30 minutes | Log | NOT TESTED |
| A-11 | Save | Force-stop, relaunch, corrupt, upgrade | Video, file contents | NOT TESTED |
| A-12 | Compatibility | Core path per matrix device | Matrix rows | NOT TESTED |
| A-13 | Safe area | Cutout, gesture bar, rounded corners | Screenshots | NOT TESTED |
| A-14 | Upgrade | Install build N+1 over N | Data retained | NOT TESTED |
| A-15 | Uninstall and reinstall | Remove, install | Defaults restored or backup behaviour as decided | NOT TESTED |
| A-16 | Offline | Flight mode full path | Video | NOT TESTED |

## Core path (smoke test)

Launch → vehicle → Free Drive → steer, gas, brake, reverse → camera → lights → horn → turbo → reset → pause → resume → menu → relaunch → settings retained.

## Useful commands

```bash
adb logcat -s godot
adb shell settings put system show_touches 1
adb shell am force-stop <package>
```

## Evidence rules

Name files `<test-id>_<device>_<build>.ext`. A screenshot cannot prove timing, sound or multi-touch. Record failures as they happened; do not replace them with a later pass without a new build number.
