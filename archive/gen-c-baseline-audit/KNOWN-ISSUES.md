# Known Issues

Full detail for each ID is in [GAP-ANALYSIS](GAP-ANALYSIS.md). All fixes are **planned**, none applied.

## Confirmed defects

| ID | Severity | Issue | Workaround today | Fix task |
|---|---|---|---|---|
| G-01 | Blocker | MIT notice missing | Do not distribute | T-03 |
| G-03 | Critical | Touch devices accelerate by themselves | Hold the screen centre | T-11 |
| G-06 | Critical | Back configured to quit | Use the on-screen Back | T-13 |
| G-07 | High | Lamps dark on Sunset or Night start | Cycle the mood (needs a key or pad) | T-04 |
| G-08 | High | No ambience on entry | Cycle the mood | T-04 |
| G-15 | High | Gamepad Start toggles help and leaves | Use Escape or the Back button | T-06 |
| G-16 | High | D-pad menu directions wrong | Use stick or touch | T-06 |
| G-12 | Medium | Speed FOV depends on heading | None | T-16 |
| G-14 | Low | Fast headlight double press lost | Press again after 0.2 s | T-05 |

On a phone there is no control for mood, so the G-07 and G-08 workarounds do not exist there.

## Missing essentials

Wheel braking (G-02), pause (G-05), full touch HUD (G-04), vehicle reset (G-09), saving (G-10), lifecycle handling (G-24), Android export (G-23).

## Design problems

Speeds and turbo far exceed the map (G-11); vehicles share core tuning (G-29); all content loads before the menu (G-26).

## Unverified concerns

| Concern | How to settle it |
|---|---|
| Lamp count exceeds Mobile per-mesh light limit (G-21) | Night capture on a phone |
| 120 Hz physics cost on weak phones | Profile at 120 and 60 Hz, then retune if changed |
| Camera clipping and interior view (G-13) | Visual test |
| `TWheel4` stiffness 20 against 28; two trailer wheels radius 0.1 | Inspect and drive; may be intentional |
| Jolt job-limit warning seen in the fast test harness | Watch device logs |
| Predictive Back on Android 16 with Godot 4.8 | Device test |
| Impact detection misses sideways velocity changes that keep speed constant | Collision tests |
