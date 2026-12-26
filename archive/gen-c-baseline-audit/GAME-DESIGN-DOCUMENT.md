# Game Design Document

**Truck Town V1.0.0** · Everything here is **proposed** unless marked *existing*.

## 1. Concept

A relaxed, readable, offline driving game. You pick one of three very different rigs, learn to handle it in a small town, and earn medals by driving precisely.

**Pillars**
1. **Weight you can feel:** each rig handles differently.
2. **Thumb-first:** fully playable on a phone without instructions after one lesson.
3. **Short sessions:** an activity lasts 1–4 minutes.
4. **Honest:** no locked bait, no purchases, no fake progress.

**Audience:** casual players. No violence, chat or data collection.

## 2. Core loop

```
Launch → Main menu → Choose vehicle → Choose Free Drive or activity → Choose mood
   → Drive (tutorial on first run) → Result and medal → Save → Retry / Next / Menu
```

## 3. Vehicles

All three are available from the start. Measured values come from flat-plane probes; targets are design goals to tune against.

| | Mini Van | Tow Truck | Trailer Truck |
|---|---|---|---|
| Role | Agile, forgiving | Medium, swinging load | Long, deliberate |
| Rig (*existing*) | Single body | Chain with towed car | Jointed trailer |
| 0–8 m/s now | 1.67 s | 2.64 s | 3.93 s |
| 0–8 m/s target | 2.0 s | 3.0 s | 4.0 s |
| Top speed now (20 s) | 34.9 m/s | 25.3 m/s | 17.5 m/s |
| Top speed target | 22 m/s | 18 m/s | 15 m/s |
| Stop from 8 m/s now (reverse force) | 6.3 m | 7.4 m | 11.2 m |
| Stop target (wheel brake) | ≤ 6 m | ≤ 8 m | ≤ 10 m |
| Menu description | "Quick to turn. The best rig to learn in." | "Hauls a car on a chain. Mind the swing." | "Long and heavy. Plan your corners." |

The towed car is part of the Tow Truck rig. **The game does not offer hooking or unhooking**, and no screen may imply it does.

**Turbo:** top speed +25 %, only with wheels on the ground, 3.3 s reserve (*existing* meter), refills in 10 s.

## 4. Environment

The *existing* town is kept: ten houses, roads, trees, ten lamps, five ramps, a huge tyre and a racetrack. V1.0.0 adds activity markers, parking bays, a soft world boundary with automatic reset, and ground-mesh changes needed for lamp lighting.

| Mood (*existing*) | Sun energy | Lamps and headlights | Ambience |
|---|---|---|---|
| Sunrise | 4.0, warm | Off | Birds and distant city |
| Day | 1.45, white | Off | Wharf ambience |
| Sunset | 4.0, orange | On | Dusk wildlife |
| Night | 0.7, teal | On | Night insects |

Mood is chosen before driving. Free Drive also allows cycling it from the pause menu.

## 5. Activities

| Type | Levels | Objective | Failure | Gold / Silver / Bronze |
|---|---|---|---|---|
| Checkpoint Run | CP-1 Town loop, CP-2 Racetrack, CP-3 Ramp circuit | Pass gates in order | Time limit (2 × reference) | ≤ 1.10 × / ≤ 1.30 × / finish |
| Parking | PK-1 Open bay, PK-2 Between houses, PK-3 Reverse bay | Whole rig inside the bay, speed below 0.3 m/s for 2 s | Time limit 180 s | 0 bumps / ≤ 2 / finish |
| Delivery Route | DL-1 to DL-3 | Stop at pickup, drive to drop-off | 4th hard bump ("cargo damaged") | 0 bumps / 1 / 2–3 |

*Reference* means a clean developer run recorded per level and vehicle. It is stored in level data only after it has been driven; no invented times.

**Rules:** instructions shown before start; 3-2-1 countdown; live objective and timer; Restart always available; a bump is the *existing* velocity-change detection with a 1 s cool-down; results save only on success.

## 6. Progression

All levels of a type open in order: finishing level 1 unlocks level 2. Medals are kept per level per vehicle. No currency, unlockable vehicles or achievements in V1.0.0.

## 7. Cameras

| Camera | Design | Change from current |
|---|---|---|
| Exterior | Chase, 4–5 m | Ray-cast occlusion, velocity-based FOV (74–90°) |
| Interior | Driver-height marker | Visual review; reposition if the mesh blocks the road |
| Top-down | 15.8 m overhead | Heading-independent; recommended for parking |

Switching is instant, and the choice is saved.

## 8. Controls

See [ANDROID-CONTROLS](android/ANDROID-CONTROLS.md).

## 9. UI and screens

```
Splash/Loading → Main Menu ─┬ Play → Vehicle → Mode/Level → Mood → Drive
                            ├ Settings → Audio · Graphics · Controls
                            ├ How to Play
                            ├ Credits and Licences
                            └ Exit (confirm)
Drive → Pause → Resume · Restart · Settings · Main Menu
Drive → Results → Retry · Next · Main Menu
```

**Visual direction:** solid dark panels (`#14181F` at 92 %), one amber accent (`#FFB020`), white text, 8 dp spacing grid, 12 dp corners, no blur effects. Godot's default font is used until a licensed font is recorded in the asset inventory.

**HUD:** speed (km/h or mph), pause, camera, reset, turbo meter, objective and timer during activities. No gear or damage indicator, because neither system exists.

## 10. Audio

*Existing:* engine pitch by speed, per-vehicle horn, random impacts, mood ambience. *Added:* UI click and confirm, checkpoint chime, result sting, a UI bus. No music.

## 11. Release scope

In: the items above plus save, presets, tutorial and Android lifecycle. Out: see [GAP-ANALYSIS](GAP-ANALYSIS.md), "Deliberately excluded".
