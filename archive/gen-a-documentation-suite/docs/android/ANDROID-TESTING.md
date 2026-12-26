# Android Testing
Real devices are required; emulators are not sufficient. Record per test: Test ID, device, Android version, preconditions, actions, expected, actual, evidence, status.

| ID | Precondition | Actions | Expected |
|---|---|---|---|
| AT-01 | not installed | install, first launch | M01 only, no permission prompt |
| AT-02 | menu | every screen and vehicle | TC-UI-1, TC-VEH-1 |
| AT-03 | driving | all controls, multi-touch | TC-CTL-1..3 |
| AT-04 | holding gas | Home, return | paused, no stale input |
| AT-05 | driving | call, notification, lock | paused, muted, resumable |
| AT-06 | any screen | Back | NAVIGATION hierarchy |
| AT-07 | job end | finish, fail, relaunch | saved once |
| AT-08 | job end | force-stop during results | previous or new save valid |
| AT-09 | storage full | change setting | banner, no loss |
| AT-10 | low memory | switch heavy apps | clean relaunch |
| AT-11 | 20 min play | monitor | meets tier, temperature and battery recorded |
| AT-12 | cutout device, tablet | both landscape directions | nothing clipped |
| AT-13 | controller paired | drive, menus, disconnect | works, pauses |
| AT-14 | release APK | install, upgrade | progress kept |
| AT-15 | AAB | bundletool or Play internal test | installs and runs |
