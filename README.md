# Truck Town — Consolidated Project Repository

A single, audited, de-duplicated home for the **Truck Town** 3D vehicle-driving game
(Godot 4.8 · Android-first · developer: Jaya Prakash Sahu).

This repository was assembled from `github.com/devara1983ntr/Truck-Town` by
extracting all four archives, reading every document, verifying claims against the
actual code and engine, and rebuilding one clean, truthful structure.

---

## Start here

| If you want to… | Go to |
|---|---|
| Understand what this repo is, in one page | [`docs/01-EXECUTIVE-SUMMARY.md`](docs/01-EXECUTIVE-SUMMARY.md) |
| Know exactly what is broken and how it was proven | [`docs/03-DEFECT-REGISTER.md`](docs/03-DEFECT-REGISTER.md) |
| Open and run the game | [`docs/05-BUILD-AND-RUN.md`](docs/05-BUILD-AND-RUN.md) |
| See the test evidence | [`docs/06-VERIFICATION-EVIDENCE.md`](docs/06-VERIFICATION-EVIDENCE.md) |
| Know what was deleted and why | [`docs/09-DELETION-MANIFEST.md`](docs/09-DELETION-MANIFEST.md) |
| Trace where every file came from | [`docs/07-PROVENANCE.md`](docs/07-PROVENANCE.md) |
| Full document map | [`docs/00-INDEX.md`](docs/00-INDEX.md) |

---

## Layout

```
.
├── game/                 PRIMARY — V1.0.0 expanded build, asset defect repaired
├── game-baseline/        REFERENCE — pristine upstream Godot 4.8 demo (fully verified)
├── docs/                 This documentation set (10 documents)
├── docs-dist/            TruckTown_FullProject.zip — verified release archive
└── archive/              Three earlier documentation generations, briefs, prior reports
```

### `game/` — primary, playable
The most developed build: a full V1.0.0 rewrite with a navigation stack, nine
screens, a six-job activity system, save/progress persistence, HUD, touch controls
and Android lifecycle handling.

> **It is only playable because of a repair made during this audit.** As shipped in
> the original repository, this build was **missing all five `.res` mesh files**, so
> every vehicle rendered with no body and no wheels. See
> [D-001](docs/03-DEFECT-REGISTER.md#d-001). The mesh files have been restored from
> upstream and the build now imports with **0 errors**.

**Status: boots, loads the town, and drives. Not yet feature-verified end to end.**

### `game-baseline/` — reference
The unmodified official Godot demo, upgraded to 4.8 and put through a **179-check
functional regression suite** plus a real Forward+ Vulkan playthrough. Use it as the
known-good control when something in `game/` misbehaves.

**Status: fully verified, zero errors.**

---

## Engine

Everything here targets **Godot 4.8-stable** (official build `6b1d9928d`), Forward+
renderer. `game/` and `game-baseline/` both declare `config/features` = `4.8`.

---

## Honest summary

The original repository contained real, substantial work — a genuine game rewrite and
thoughtful, self-critical documentation — sitting inside a large amount of
duplication and two verifiable packaging failures.

What was fixed: the missing-mesh defect that made both game snapshots unplayable.
What was removed: 38% duplicate documentation, a build cache, and an unrelated
web-app scaffold. What is still genuinely unfinished is listed, not hidden, in the
defect register and roadmap.

Nothing in this repository's documentation was written from assumption. Every "works"
or "broken" statement is tied to a command and its output in
[`docs/06-VERIFICATION-EVIDENCE.md`](docs/06-VERIFICATION-EVIDENCE.md).
