# Design System
Godot `Theme` resource `ui/theme/townhaul_theme.tres`; no third-party UI framework.
| Token | Value |
|---|---|
| Primary / secondary | #FFB000 / #2A9D8F |
| Background / surface / raised | #1F2328 / #2A3037 / #353C45 |
| Text / muted / danger | #F4F1E8 / #B8BEC6 / #D7433B |
| Type at 1280×720 base | 48 title, 32 heading, 24 body, 20 caption |
| Spacing | 8, 16, 24, 32 |
| Grid | 12 columns, 24 margin |
| Corner radius | 12 panels, 16 buttons, circle pedals |
| Border | 2 px focus outline amber; none otherwise |
| Shadow | none except dialogs |
| Buttons | primary amber on asphalt text; secondary surface; disabled 40 % plus lock icon |
| Cards, dialogs | surface; dialog on 60 % scrim, Cancel left |
| HUD | 70 % opacity default (40–100 %), 2 px dark outline for bright scenes |
| Touch controls | pedals 96–112 dp, steering 96 dp, small 56 dp, ≥12 dp gap |
| Loading | determinate bar |

Components: `PrimaryButton`, `CardButton`, `StarRow`, `SettingRow`, `ConfirmDialog`, `HudButton`, `ObjectiveBanner`. Scripts `snake_case.gd`, classes `PascalCase`. Dark theme only in V1.0.0; a light theme doubles contrast testing for little value. Contrast target 4.5:1 for text.
