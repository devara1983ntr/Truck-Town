# Android Privacy and Security

## 1. Data

V1.0.0 collects and transmits **nothing**. The only stored data is settings and medals in app-private `user://`. No accounts, ads, analytics or crash reporting. The source contains no network calls.

## 2. Permissions

| Permission | Include | Reason |
|---|---|---|
| `VIBRATE` | Yes | Impact haptics |
| `INTERNET`, location, contacts, storage, camera, microphone | No | Not used |

Godot debug builds may add `INTERNET` for remote debugging. Verify the **release** artifact:

```bash
aapt2 dump permissions TruckTown-release.apk
```

## 3. Release hardening

Export with debug off; exclude `tests/` and debug overlays; no verbose logs; no secrets in the package; keystore and passwords kept outside the repository; decide whether Android auto-backup should include the save file and test restore.

## 4. Play declarations

A privacy policy and a Data safety form are needed for Play publication, even when nothing is collected. State exactly what this document states, and update it if behaviour changes. If children are a target audience, Families policy applies: decide this before submission.

## 5. Save tampering

A player can edit a local save on a rooted device. There is nothing of value to protect; validate values only to prevent crashes.
