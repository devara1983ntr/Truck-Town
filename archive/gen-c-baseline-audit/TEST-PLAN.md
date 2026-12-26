# Test Plan

Android device cases are specified in [ANDROID-TESTING](android/ANDROID-TESTING.md). This document covers strategy and engine-level tests.

## 1. Strategy

| Layer | Tool | When |
|---|---|---|
| Static | `--import`, `--check-only`, reference scan | Every change |
| Logic and physics | Headless GDScript tests, `--fixed-fps 120` | Every change |
| Integration | Scripted menu → town → menu | Every change |
| Device functional | Manual matrix on phones | End of phases 4–8 |
| Performance | On-device profiler and ADB | Phases 4, 7, 9 |

Without `--fixed-fps`, headless physics runs in real time.

## 2. Static checks

Import with zero errors; all scripts parse; no untyped declarations; every `res://` path resolves; input actions exist and have unique gamepad bindings; no debug autoload in release.

## 3. Functional tests

| ID | Test | Expected |
|---|---|---|
| F-01 | Start app | Menu, no errors |
| F-02 | Load each vehicle | Rig settles on the road |
| F-03 | Accelerate, brake, reverse per vehicle | Meets GDD §3 targets |
| F-04 | Idle 10 s with touch enabled | No movement |
| F-05 | Turbo on ground and airborne | Boost only when grounded; meter drains and refills |
| F-06 | Horn, headlights (including double press) | Sound plays; state matches presses |
| F-07 | Cycle cameras on a slope | Correct framing, no tilt |
| F-08 | Speedometer at 0, forward, reverse, after pause and restart | Matches body velocity × unit factor |
| F-09 | Each mood at start and by cycling | Lamps, headlights, sky and ambience agree |
| F-10 | Pause, resume, restart, menu | No stuck input, no orphan nodes |
| F-11 | Save, kill, relaunch; corrupt; delete | Restored, recovered, defaulted |
| F-12 | Each activity: win, fail, restart, quit | Saves only on a win |
| F-13 | Settings controls | Each changes real behaviour |

## 4. Physics tests

Full-lock turns at speed (no unexplained rollover); all five ramps; curb strikes; wall impacts repeated ten times (joints intact); trailer reverse and jackknife; tow chain after hard stop; reset from roof, side and out of world; identical results across three runs within tolerance.

## 5. Regression policy

1. Run the targeted test. 2. Run that system's integration tests. 3. Run the full headless suite. 4. Re-check affected device cases. A change is not merged with a new failure.

## 6. Evidence record

Name · environment · device or runtime · steps · expected · actual · PASS / FAIL / NOT TESTED / PARTIAL · evidence file · limitations.

## 7. Exit criteria

All P0 and P1 cases pass on a physical device; no open P0 or P1 defect; performance results recorded.
