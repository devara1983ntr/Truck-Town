# 08 — Roadmap

Ordered by *consequence*, not by effort. Everything here is **proposed** unless marked
otherwise. Nothing in this list has been implemented during this audit.

---

## Phase 0 — Decide what the project is (blocking everything)

**0.1 Choose the project of record.**
There are two builds. Maintaining both indefinitely is a liability: every fix must be
written twice and will drift.

| Option | Consequence |
|---|---|
| `game/` (V1.0.0 rewrite) | Richest product; least verified |
| `game-baseline/` (pristine demo) | Fully verified; no jobs/HUD/save |
| Keep both | Accept permanent doubling of maintenance and verification |

**Recommendation:** promote `game/`, and demote `game-baseline/` to a
read-only verification fixture. The rewrite contains 758 lines of real work that a
demo-only path discards.

**0.2 Fix the author identity.** `project.godot` credits *"Jaya Prakash Sahu"*; the
GitHub account is *Roshan*. Store listings require one consistent author. Not a defect,
but unresolved ([02 §7](02-REPOSITORY-AUDIT.md#7-identity)).

**0.3 Confirm the name and package ID.** "Truck Town" is the upstream demo's name. A
Play Store listing needs a distinct title and a package ID that **cannot be changed
after first publication**.

---

## Phase 1 — Make the primary build trustworthy (highest value)

**1.1 Visual acceptance pass.** Open `game/` and confirm bodies, wheels, headlights and
lamps all render. The mesh repair ([D-001](03-DEFECT-REGISTER.md#d-001)) is verified at
the resource level; a human must confirm it visually once.

**1.2 Fix D-009 — lamps and ambience on the Night entry path.** Highest
impact-to-effort ratio in this document. One function, roughly four lines: move the
`$AmbientSound.play()` and lamp-visibility loop out of `_input()` and into
`set_mood()`. Restores the most visible feature of two of the four moods.

**1.3 Fix D-010 — headlight toggle state.** Replace the energy-inference
(`is_zero_approx(node.light_energy)`) with an explicit boolean.

**1.4 Extend the regression suite to `game/`.** The 179-check suite currently covers
only the baseline. Port it, then add coverage for the rewrite's own systems: jobs,
save/load round-trip, pause, navigation stack, touch controls.

**1.5 Add a resource-integrity check to CI.** Assert every `res://` path in every
`.tscn`/`.tres` resolves. This single check would have prevented D-001 from ever
shipping.

---

## Phase 2 — Prove the Android claim

The project self-describes as *Android first* while zero Android testing has occurred
([D-012](03-DEFECT-REGISTER.md#d-012)). Either prove it or drop the claim.

**2.1** Produce an `export_presets.cfg` Android entry and generate an APK/AAB.
**2.2** Identify at least one real test device.
**2.3** Test, in order of risk: app launch · pause/resume (`APPLICATION_PAUSED` saves) ·
Android Back (`NOTIFICATION_WM_GO_BACK_REQUEST`) · touch controls · audio ·
thermal behaviour over a 15-minute session.
**2.4** Record results in a device test matrix with device model, Android version and
observed frame rate.

Until 2.3 is complete, no performance or compatibility statement about Android may be
made.

---

## Phase 3 — Measure performance (currently unknown everywhere)

[D-013](03-DEFECT-REGISTER.md#d-013): no FPS, frame time, memory, thermal or battery
figure exists on any platform. Define a target (the graphics presets imply a 30 FPS low
tier), then measure on the device from Phase 2. Report measured values only — no
estimates.

---

## Phase 4 — Release hygiene

**4.1** Root-level `LICENSE.md` and a consolidated `THIRD-PARTY-LICENSES.md`
([D-011](03-DEFECT-REGISTER.md#d-011)). The in-game credits screen already contains the
correct attributions; it needs to become a distributable file.
**4.2** Add the licence header to source files.
**4.3** Establish a versioning and changelog discipline; today the only changelog entry
is minimal and the repository has one commit.
**4.4** Decide distribution: direct APK or Google Play (Play adds account, closed-testing
and AAB requirements).

---

## Explicitly out of scope

The inherited Generation A documents describe missions, progression, rewards,
achievements, weather, traffic, damage and multiple towns. The expanded build implements
**none** of these. They remain ideas. They must not be described as features, and no
roadmap date should be attached to them until Phases 1–4 are complete.

The six implemented jobs (`game/scripts/jobs.gd`) — Town Loop, West Sprint, Plaza
Delivery, West Side Delivery, Plaza Parking, South Yard Parking — are the entire
shipped activity set.

---

## Suggested order, condensed

```
0.1 choose build  ─┬─► 1.1 visual pass ─► 1.2 fix D-009 ─► 1.3 fix D-010
0.2 identity      ─┤
0.3 name/pkg id   ─┴─► 1.4 port suite ─► 1.5 CI resource check
                                              │
                                              ▼
                          2.x Android build + device test ─► 3. performance
                                              │
                                              ▼
                          4.x licence + changelog + distribution
```

Phase 1.2 is a few lines and visibly improves two of four moods. It should be done
first among the code work.
