# Build and run

Engine: **Godot 4.8-stable**. Nothing else is needed to run the game on desktop.

## Run it

```
godot --path game
```

## Test it

```
cd game
godot --headless --fixed-fps 120 res://tests/tests.tscn
```

Exit code is the number of failures. `--fixed-fps 120` matters: the suite drives real
physics and the job timers assume a fixed step.

Run one suite:

```
godot --headless --fixed-fps 120 res://tests/tests.tscn -- jobs
```

Available suites: `save`, `input_map`, `navigation`, `moods`, `vehicles`, `touch`,
`lifecycle`, `jobs`, `defects`.

## Refresh imports

```
godot --headless --path game --import
```

## Export a debug APK

Requires the Godot export templates for 4.8, a JDK, and an Android SDK with
**build-tools 36.1.0** (Godot 4.8 refuses older build-tools) plus a platform.

```
export ANDROID_HOME=/path/to/android-sdk
export JAVA_HOME=/path/to/jdk
godot --headless --path game --export-debug "Android" out/truck-town-debug.apk
```

The `Android` preset in `export_presets.cfg` keeps `use_gradle_build=false`, so the
export uses the prebuilt template APK and needs no Gradle.

## Verify the APK

```
apksigner verify --verbose --print-certs out/truck-town-debug.apk
aapt2 dump badging out/truck-town-debug.apk
```
