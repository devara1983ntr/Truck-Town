# Android Architecture

Extends [TECHNICAL-ARCHITECTURE](../TECHNICAL-ARCHITECTURE.md). No custom Java or Kotlin and no plugins are needed for V1.0.0.

## 1. Layers

```
Android OS ──► Godot Android runtime ──► notifications and input events
                                             │
                     App (autoload) ◄────────┘
                      ├─ pause tree, release input, flush save
                      └─ Navigator: Back → current screen
Touch HUD ──► Input Map actions ──► Vehicle
Settings ──► graphics presets · audio buses · haptics · control layout
Save ──► user:// (app-private storage, no permission needed)
```

## 2. Platform boundaries

| Concern | API | Rule |
|---|---|---|
| Lifecycle | `NOTIFICATION_APPLICATION_PAUSED / RESUMED / FOCUS_OUT` | Only `App` handles them |
| Back | `NOTIFICATION_WM_GO_BACK_REQUEST` | Only `Navigator` handles it |
| Safe area | `DisplayServer.get_display_safe_area()` | One root container converts it |
| Haptics | `Input.vibrate_handheld()` | One helper checks the setting |
| Storage | `user://` | Only `Save` writes |

## 3. Desktop parity

Touch controls show on touch devices, with a debug override for layout work. Keyboard and gamepad remain valid everywhere. Never infer "no keyboard or pad" from "has touchscreen": that assumption caused G-03.

## 4. Build shape

APK from the prebuilt template for testing. AAB for Play needs Godot's Gradle build.
