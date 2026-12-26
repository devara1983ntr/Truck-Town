# Changelog

## Unreleased - release hardening branch

### Fixed

- **RESET restored a wrecked trailer.** The trailer's "good pose" was overwritten
  every second in any state, so RESET could put a jackknifed or rolled trailer back
  exactly as it was. The pose is now recorded only while the whole rig is upright and
  tracking straight. Measured: 71.1 degrees off the authored pose before, 0.7 after.
- **Space was documented as turbo.** Space is brake; Shift is turbo. HELP text and
  README corrected.
- **Pause key resumed the game behind menus.** P or gamepad Start inside Settings or
  Help unpaused the world underneath.
- **Low and Medium quality left all 10 street lamps casting shadows.** The lamp
  `OmniLight3D` shadows were never touched by `apply_graphics()`.
- **Settings were lost when leaving a settings screen.** They were only written on a
  best-time record or when the app was backgrounded.
- **Parking only checked the cab.** The brief says "fully inside"; now every body of
  the rig must be inside the bay and stopped, with the bay sized to the rig.
- **A newer save was destroyed.** It is now quarantined as `save.json.v<N>`.
- **`back()` comment claimed gamepad B.** B is a brake; the comment is corrected.

### Changed

- **Trailer livery replaced.** The Godot logo rebadged as "Godot Freight Company" is
  gone; original artwork is in place.

### Added

- 30 regression checks in `tests/tests.gd`, one or more per defect.
- `docs/` set: BUILD, TESTING, KNOWN-ISSUES, RELEASE, LICENSES, CHANGELOG.
- `*.keystore`, `*.jks`, `*.p12` in `.gitignore`.

### Verified

- Full suite: **181 checks, 0 failures**, from a clean clone.
- Debug APK exports and verifies: package `com.jayaprakashsahu.trucktown`, minSdk 24,
  targetSdk 36, `arm64-v8a` and `armeabi-v7a`, VIBRATE only, no INTERNET permission.

### Not done

- Android export AAB: prepared and documented, deliberately not signed.
- Any on-device testing.
- Any performance, heat or audio measurement.
