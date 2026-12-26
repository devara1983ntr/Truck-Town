# Android Export

**Checked:** 2026-12-26 against the Godot 4.8-stable source and documentation. **Nothing here has been executed; no APK exists.**

## 1. Toolchain

| Tool | Version |
|---|---|
| Godot and export templates | 4.8-stable, matching exactly |
| JDK | 17 |
| Android SDK platform | 36 |
| Build-tools | 36.1.0 |
| NDK (Gradle builds) | 29.0.14206865 |
| CMake | 3.22.1 |

Godot 4.8 can set up the Android and Java SDKs from **Project → Setup Android Build**. The export reads the Java path from Editor Settings. Docs: <https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html>.

## 2. Preset values

| Field | Value |
|---|---|
| Package ID | `io.github.devara1983ntr.trucktown` (proposed; confirm before first publish) |
| Name | Truck Town |
| Version name / code | 1.0.0 / 1, incremented for every upload |
| Min / target SDK | 24 / 36 |
| Architectures | `arm64-v8a` |
| Orientation | Project setting: sensor landscape |
| Immersive mode | On |
| App category | Game |
| Permissions | `VIBRATE` only |
| Icons | 192 main; 432 adaptive foreground and background |
| Exclude from export | `tests/*`, `screenshots/*` |

## 3. Build commands

```bash
godot --headless --path game --export-debug "Android Debug" ../build/TruckTown-debug.apk
godot --headless --path game --export-release "Android APK" ../build/TruckTown-1.0.0.apk
godot --headless --path game --export-release "Android AAB" ../build/TruckTown-1.0.0.aab
```

These need the three presets to exist. AAB requires "Use Gradle Build" and the installed Android build template.

## 4. Signing

The owner generates and keeps the key. Never commit it.

```bash
keytool -genkeypair -v -keystore trucktown-upload.jks -alias trucktown \
  -keyalg RSA -keysize 2048 -validity 10000
```

Supply it at build time with `GODOT_ANDROID_KEYSTORE_RELEASE_PATH`, `_USER` and `_PASSWORD`. Back the key up in two places. Play App Signing is recommended for Play distribution.

## 5. Verify the artifact

```bash
apksigner verify --print-certs TruckTown-1.0.0.apk
aapt2 dump badging TruckTown-1.0.0.apk
zipalign -c -P 16 -v 4 TruckTown-1.0.0.apk
sha256sum TruckTown-1.0.0.apk
adb install -r TruckTown-1.0.0.apk
```

## 6. Distribution rules that affect planning

| Rule | Consequence |
|---|---|
| Play requires AAB and target API 36 | Set up Gradle build |
| Personal Play accounts created after 2023-11-13 need 12 testers opted in for 14 consecutive days before production access ([source](https://support.google.com/googleplay/android-developer/answer/14151465)) | Recruit testers early |
| Android developer verification began in four countries on 2026-09-30, with global rollout from 2027 (secondary reports) | Direct APK distribution will also need a verified developer and registered package |
