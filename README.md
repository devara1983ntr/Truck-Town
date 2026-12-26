# Town Haul

An offline, Android-first driving game. Drive three vehicles around one small town,
complete six jobs, and chase a best time on each.

Developer: Jaya Prakash Sahu. Engine: Godot 4.8-stable, GDScript.

The game is the **`game/`** folder. Everything else in this repository is history.

## Run it

```
godot --path game
```

## Test it

```
cd game
godot --headless --fixed-fps 120 res://tests/tests.tscn
```

185 checks, 0 failures. Exit code is the number of failures.

## Build an Android APK

See [`game/docs/BUILD.md`](game/docs/BUILD.md).

## Documentation

All of it lives in [`game/`](game/docs):

| Document | Read it to |
|---|---|
| [`README.md`](game/README.md) | learn the controls and the three vehicles |
| [`docs/BUILD.md`](game/docs/BUILD.md) | run, test, import and export |
| [`docs/TESTING.md`](game/docs/TESTING.md) | see what the suite covers, and the phone test sheet |
| [`docs/KNOWN-ISSUES.md`](game/docs/KNOWN-ISSUES.md) | see what is still broken, with reproduction steps |
| [`docs/RELEASE.md`](game/docs/RELEASE.md) | sign, build an AAB, meet Play requirements |
| [`docs/LICENSES.md`](game/docs/LICENSES.md) | check audio credits and engine notices |
| [`docs/CHANGELOG.md`](game/docs/CHANGELOG.md) | see what changed and when |

## Status

The Android build is **unproven**: a debug APK exports and verifies, but no physical
device has ever run this game. There are no frame-rate, heat or audio measurements.
See `game/docs/KNOWN-ISSUES.md`.

## Name

The project was previously called "Truck Town". That is a registered children's book
brand, so the product was renamed. `game/LICENSE.md` is the Godot Engine MIT licence
and credits the upstream demo, which really is named "Truck Town".
