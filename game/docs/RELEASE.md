# Release

## Current Play requirement (checked 26 Dec 2026)

From **31 August 2026**, new apps and app updates must target **API 36 (Android 16)**.
Existing apps must target API 35 or higher to stay available to new users, with an
extension available to 1 November 2026. Source: Google Play Console Help,
"Target API level requirements for Google Play apps".

The `Android` preset targets **36**, so it meets the current rule.

## What the debug build actually contains

Verified with `apksigner` and `aapt2` on a locally exported APK:

| Field | Value |
|---|---|
| package | `com.jayaprakashsahu.townhaul` |
| versionCode / versionName | 1 / 1.0.0 |
| minSdk | 24 |
| targetSdk | 36 |
| compileSdk | 36 |
| ABIs | `arm64-v8a`, `armeabi-v7a` |
| permissions | `android.permission.VIBRATE` only |
| INTERNET permission | absent |
| signature schemes | APK Signature Scheme v2 and v3 |

Because there is no INTERNET permission, the packaged app cannot open a network
connection. That is what makes the privacy statement below verifiable rather than
aspirational.

**Note on the debug signature:** Godot signs debug exports with the Godot Foundation's
bundled debug certificate (`CN=Godot, O=Stichting Godot`). It is not unique to this
project. That is fine for local testing and irrelevant for Play, which uses your
release key and Play App Signing, but do not redistribute the debug APK as though it
were a release build.

## Debug APK

```
export ANDROID_HOME=/path/to/android-sdk
export JAVA_HOME=/path/to/jdk
godot --headless --path game --export-debug "Android" out/town-haul-debug.apk
```

## Release AAB (prepared, not signed)

Play takes an AAB, not an APK. The release preset needs `gradle_build/use_gradle_build=true`
and `gradle_build/export_format=1`, which requires a Gradle build with the Android
build templates. It is **not** enabled in `export_presets.cfg` yet, because AAB
builds must be signed with your key and you said you would create and keep it.

Steps for you, once you have the key:

1. Create the upload key:
   `keytool -genkeypair -v -keystore upload-keystore.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000`
2. Add a `Android AAB` preset with `use_gradle_build=true`, `export_format=1`.
3. Export:
   `godot --headless --path game --export-release "Android AAB" out/truck-town.aab`
4. Upload to Play Console and enrol in Play App Signing.

`*.jks` and `*.keystore` are already in `.gitignore`.

## Store listing drafts

### Privacy statement

> Town Haul does not collect, transmit or share any personal data. The app has no
> internet permission, so it cannot send anything off the device. Progress, best
> times and settings are stored only in the app's private storage on your phone and
> are removed when you uninstall it. The only permission the app requests is
> VIBRATE, used for haptic feedback.

Verify this again against whatever build you actually upload, rather than trusting
this document.

### Short description (under 80 characters)

> Drive, tow and park around a small town. Six jobs. Beat your best time.

### Full description

> Town Haul is a small, offline driving game. Pick one of three vehicles - a nimble
> mini van, a long trailer truck, or a tow truck that always drags a car behind it -
> and work through six jobs around one compact town.
>
> Drive through gates on the town loop, run deliveries across the map, or thread a
> long rig into a marked parking bay. Every job is timed and every job keeps a best
> time per vehicle, so a clean run is worth going back for.
>
> - Three handling-distinct vehicles
> - Six jobs, each timed, with a best time per vehicle
> - Four times of day, from sunrise to street-lit night
> - Touch controls with configurable size, opacity and handedness
> - Works entirely offline, with no ads and no data collection

### Name conflict

"Truck Town"/"Trucktown" is a registered children's book brand, so publishing under that name is
not safe. Alternatives, for you to choose:

- **Town Haul**, **Haul Town**, **Six Jobs**, **Bay & Gate**, **Freight Pocket**,
  **Small Haul**, **Kerbside**, **Depot Run**

Note that a name change also changes the package ID if you want them to match, and a
package ID cannot be changed on Play after the first upload.

## Before you upload

- Confirm the author name is "Jaya Prakash Sahu" everywhere it appears.
- Decide the game name and final package ID.
- Run the phone test sheet in TESTING.md on at least one real device.
- Confirm the licence position for the project itself.
