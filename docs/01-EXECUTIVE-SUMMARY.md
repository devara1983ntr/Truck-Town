# 01 — Executive Summary

**Project:** Truck Town — 3D vehicle driving game
**Engine:** Godot 4.8-stable (official, build `6b1d9928d`), Forward+ renderer
**Origin:** derived from the official Godot demo `3d/truck_town` (MIT)
**Developer credited in project:** Jaya Prakash Sahu
**Source repository:** `github.com/devara1983ntr/Truck-Town` (single commit, `main`, created 2026-12-26)

---

## The one-paragraph version

The source repository is not a codebase, it is a **pile of session snapshots**. It
contained four ZIP archives holding three successive generations of documentation,
three copies of the game in three different states, build caches, and an unrelated
React web scaffold. Both game snapshots that claimed to be playable were in fact
**missing all five mesh `.res` files**, so every vehicle rendered with no body and no
wheels. That defect has been found, explained, and repaired; the recovered build now
imports and runs with zero errors. The real work contained in the repository — a
substantial V1.0.0 rewrite with 758 lines of new gameplay code — is genuine and now
sits in a clean, documented structure.

---

## Status at a glance

| Build | Files | State | Evidence tier |
|---|---|---|---|
| `game/` — V1.0.0 expanded | 153 | Boots → town loads → drives 9.02 m/s → HUD live. Asset defect repaired. | **Verified** (smoke) |
| `game-baseline/` — upstream 4.8 demo | 114 | 179/179 functional checks pass; Vulkan playthrough clean | **Verified** (full) |
| Removed: `TruckTown-V1/game` | 108 | Broken; permanently unplayable without the same repair | **Refuted** as ship-ready |

Neither build is ready for store release. `game/` in particular has had no Android
build, no device test, and no save-migration test.

---

## What was genuinely wrong (all proven, see [03](03-DEFECT-REGISTER.md))

1. **D-001 — Mesh assets stripped from both archives.** All five `vehicles/meshes/*.res`
   files were absent from *both* persona snapshots. Godot emitted 30+ `Parse Error:
   [ext_resource] referenced non-existent resource`. Root cause: the archives were
   built with `*.res` excluded, because `.res` *looks* like a compiled artifact. In
   this project it is a **source asset** referenced directly by three scene files.
   **Repaired and verified.**

2. **D-003 — 38% documentation duplication.** 247 document files across the three
   trees contained only 153 unique contents. The 92-file "Documentation Suite" was
   archived verbatim inside two later generations.

3. **D-004 — Unrelated code shipped as project content.** Both persona archives
   contained a Vite/React/TypeScript scaffold titled *"Arena Web Dev App"*, whose
   rendered page reads *"Ready to build — Start prompting to build your app."* It has
   no connection to Truck Town. Removed.

4. **D-005 — Build caches committed.** `.godot/` editor state and 43 import
   `.md5` records were shipped inside the game folders (16 MB). Regenerable; removed.

5. **D-006 — A known-good build was lost.** `TruckTown-V1/game` was broken by the
   same D-001 defect and had no compensating copy. It is superseded by `game/`.

---

## What was genuinely right

The inherited V1.0.0 documentation generation was unusually honest — it declares
*"NOT READY FOR RELEASE"* on its own index page, distinguishes "verified" from
"proposed", and lists its own blockers. That standard has been adopted here rather
than replaced.

Two of its specific defect claims were **independently re-tested and confirmed** during
this audit ([D-009, D-010](03-DEFECT-REGISTER.md#d-009)):

- Starting directly in Night mode leaves **0 of 10** street lamps lit.
- Town ambience is assigned a stream but is **not playing** at start.

Both are real. Both are caused by the same root cause, documented in D-009.

---

## Do this next, in order

1. Run `game/` in the Godot 4.8 editor on a desktop and confirm the repaired meshes
   render ([05](05-BUILD-AND-RUN.md)).
2. Decide whether `game/` (V1.0.0 rewrite) or `game-baseline/` (verified demo) is the
   project of record. Maintaining both indefinitely is a liability.
3. Fix D-009 — one function, ~4 lines, unlocks both lamps and ambience.
4. Produce one Android export preset and one physical device test, or drop the
   Android-first claim.

Full ordering in [08-Roadmap](08-ROADMAP.md).
