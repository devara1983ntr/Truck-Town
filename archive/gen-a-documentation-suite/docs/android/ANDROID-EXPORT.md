# Android Export
Verify current official pages at implementation time.

1. Install Godot 4.8 and matching export templates.
2. SDK and JDK: 4.8 can set them up from **Project > Setup Android Build**. Manual path per Godot 4.8 docs: JDK 17; platform-tools, build-tools 36.1.0, platform android-36, cmdline-tools, NDK 29.0.14206865, CMake 3.22.1.
3. Preset: package `in.jayaprakashsahu.townhaul`, name TownHaul, version per [VERSIONING](../release/VERSIONING.md), icons, splash, landscape, immersive, only VIBRATE.
4. Debug APK for testing (debug keystore).
5. Release keystore: `keytool -v -genkey -keystore townhaul.keystore -alias townhaul -keyalg RSA -validity 10000`. Store outside the repository; back up twice. Losing it blocks updates of sideloaded installs.
6. APK = directly installable. AAB = Google Play upload only; needs Gradle build.
7. Target API: third-party summaries state Google Play requires API 36 for new apps and updates since 31 August 2026. Confirm in the Play Console help before release.
8. Verify: `apksigner verify`, permissions, install, upgrade over previous build, uninstall removes data.

Never commit passwords; use the editor's local credential store or environment variables.
