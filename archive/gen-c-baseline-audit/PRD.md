# Product Requirements Document

**Product:** Truck Town V1.0.0 · **Developer credit:** Jaya Prakash Sahu · **Base:** Godot Engine demo (MIT)

## 1. Problem and goal

The demo drives, but it has no objective, cannot be paused, accelerates by itself on phones, forgets every setting and cannot be exported as configured. **Goal:** a small, complete, stable, offline Android driving game.

## 2. Users and needs

| User | Need |
|---|---|
| First-time phone player | Understand the controls within a minute |
| Casual returning player | Resume progress and finish something in 3 minutes |
| Left-handed player | Mirror the controls |
| Player on a modest phone | Lower graphics for a steady frame rate |
| Interrupted player | Come back to a paused game with nothing lost |

## 3. Functional requirements

| ID | Requirement | Priority | Acceptance criterion | Gap |
|---|---|---|---|---|
| FR-01 | Select any of three vehicles with name, preview and description | P0 | Chosen rig loads | G-18 |
| FR-02 | Multi-touch steering, gas, brake/reverse | P0 | Steering + gas and steering + brake work together | G-04 |
| FR-03 | No motion without input | P0 | 10 s idle, vehicle stationary | G-03 |
| FR-04 | Wheel braking with deliberate reverse | P0 | Stop targets met; no accidental reverse | G-02 |
| FR-05 | Touch turbo, horn, lights, camera, reset | P0 | Each works while steering | G-04 |
| FR-06 | Pause, resume, restart, menu | P0 | World frozen while paused | G-05 |
| FR-07 | Screen-aware Android Back | P0 | Never exits mid-drive | G-06 |
| FR-08 | Auto-pause on interruption | P0 | Returns paused, inputs clear | G-24 |
| FR-09 | Vehicle reset and fall recovery | P0 | Rig upright within 2 s | G-09 |
| FR-10 | Persist settings and progress | P0 | Survives force-stop | G-10 |
| FR-11 | Credits and licences in-game | P0 | MIT and CC-BY texts readable | G-01 |
| FR-12 | Lamps and ambience correct in all moods | P1 | 10/10 or 0/10 lamps; ambience playing | G-07, G-08 |
| FR-13 | Nine activities with results | P1 | Win, lose and restart each | G-19 |
| FR-14 | Skippable tutorial, replayable | P1 | New user completes unaided | G-20 |
| FR-15 | Low, Medium, High graphics | P1 | Engine values change | G-22 |
| FR-16 | Per-bus volume | P2 | Persists | G-25 |

## 4. Non-functional requirements

| ID | Requirement | Measure |
|---|---|---|
| NFR-01 | Frame rate | ≥ 30 FPS on the minimum test device; 60 FPS target on capable devices |
| NFR-02 | Stability | No crash in a 30-minute session or the full test plan |
| NFR-03 | Memory | No sustained growth over 10 town load/unload cycles |
| NFR-04 | Offline | All features work in flight mode; no `INTERNET` permission |
| NFR-05 | Privacy | No personal data collected or sent |
| NFR-06 | Touch targets | At least 48 × 48 dp |
| NFR-07 | Maintainability | Statically typed GDScript; no untyped-declaration warnings |
| NFR-08 | Honesty | No control or screen without working behaviour |

## 5. Platform requirements

Android phones first, tablets second; sensor landscape; `arm64-v8a`; Godot 4.8 defaults of minimum SDK 24 and target SDK 36. Details: [ANDROID-REQUIREMENTS](android/ANDROID-REQUIREMENTS.md).

## 6. Dependencies and constraints

Godot 4.8-stable; no backend, paid asset, paid API or plugin. Release needs a physical Android device, a signing key owned by the developer, and for Google Play a developer account.

## 7. Release definition

Every P0 and P1 requirement has a passing, recorded test on at least one physical device, and every item in [RELEASE-CHECKLIST](RELEASE-CHECKLIST.md) is closed. Anything less is reported as controlled testing or partial completion.
