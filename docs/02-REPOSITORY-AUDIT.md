# 02 — Repository Audit

A factual account of what the source repository contained, measured rather than
described by its own README.

**Source:** `https://github.com/devara1983ntr/Truck-Town.git`
**Commit:** `6d74c17` — *"Add files via upload"* — Roshan `<devara1983ramarao@gmail.com>`, 2026-12-26 17:32:18 +0530
**Branches:** `main` only. **Tests/CI:** none. **Licence at repository root:** none.

The repository is a single commit with no history, so nothing about how the files were
produced can be recovered from git. Everything below is inferred from file contents,
internal timestamps, and behaviour.

---

## 1. Surface inventory

Ten files at the root, four of them archives:

| File | Bytes | What it actually is |
|---|---|---|
| `README.md` | **21** | The entire content is `# Truck-Town` / `My game`. No entry point. |
| `AUDIT-REPORT.md` | 1,319 | Summary of an earlier audit of the **pristine demo**, not of this repository |
| `VERIFICATION_REPORT.md` | 7,660 | The Godot 4.8 upgrade report for `TruckTown_FullProject.zip` |
| `Pasted text.txt` | 34,940 | Original brief: *"MASTER PROJECT AUDIT & DOCUMENTATION PROMPT"* |
| `Pasted text (1).txt` | 17,330 | Original brief: *"ANDROID-FIRST GAME DEVELOPMENT"* specification |
| `Pasted text (2).txt` | 10,400 | A transcript of a prior assistant session (the 4.8 upgrade), not a specification |
| `TruckTown_Documentation_Suite.zip` | 81,750 | 92 markdown files — documentation generation **A** |
| `TruckTown_FullProject.zip` | 8,393,014 | Verified pristine 4.8 demo — **the only artifact that was sound as shipped** |
| `define-logical-advisor-persona.zip` | 17,335,619 | Full workspace snapshot: expanded game + doc generation **B** + React scaffold |
| `define-meticulous-advisor-persona.zip` | 10,678,463 | Full workspace snapshot: broken game copy + doc generation **C** + React scaffold |

The two files named `define-*-advisor-persona.zip` contain **no persona definition
whatsoever**. The name is misleading; they are workspace snapshots.

---

## 2. Archive integrity

All four archives passed `unzip -t` and were free of absolute paths and `../`
traversal entries:

| Archive | Entries | Compressed | Uncompressed | Ratio |
|---|---|---|---|---|
| `TruckTown_Documentation_Suite.zip` | 103 | 81,750 | 164,146 | 2.01× |
| `TruckTown_FullProject.zip` | 129 | 8,393,014 | 10,252,089 | 1.22× |
| `define-logical-advisor-persona.zip` | 405 | 17,335,619 | 17,261,877 | 1.00× |
| `define-meticulous-advisor-persona.zip` | 280 | 10,678,463 | 10,629,561 | 1.00× |

The two persona archives compress to a ratio of 1.00×, consistent with them being
largely re-packed already-compressed content rather than freshly compressed trees.

---

## 3. Documentation duplication

Three documentation generations were present. Measured by SHA-256 of file contents:

| Metric | Value |
|---|---|
| Total document files (`.md` + `.txt`) across the three doc trees | **247** |
| **Unique** contents | **153** |
| Redundant copies | **94 (38.1%)** |

Breakdown:

- **Generation A** — the 92-file "Documentation Suite" (`AGENT`, `PRD`, `PRD2`,
  `ROADMAP`, 14 `android/` files, 18 `design/` files, 7 `quality/`, 6 `release/`,
  11 `tech/`, 8 `ux/`, `audit/`, `assets/`).
- **Generation B** — 13 documents shipped inside `define-logical…/truck-town/docs/`.
- **Generation C** — 31 documents shipped inside `define-meticulous…/TruckTown-V1/docs/`.
- Each later generation **re-archived Generation A inside itself** — as
  `history/previous-suite/` in B and `archive/previous-docs-suite/` in C.

No file content appears in all three generations; each generation rewrote its own set.
Generation C is the most internally consistent and is the only one that consistently
separates *verified* from *proposed*.

**Consequence for scope:** the three generations disagree about what the product is.
Generation A describes an Android vehicle game with missions and progression.
Generation C describes the **pristine demo** and explicitly marks pause, reset, saving
and activities as *not implemented*. Generation B documents the V1.0.0 rewrite that
**does** implement them. Reading them interchangeably will produce a false picture.

---

## 4. Three copies of the game, in three states

| Copy | Files | `config/features` | State |
|---|---|---|---|
| `TruckTown_FullProject/TruckTown` | 114 | 4.8 | **Sound.** Pristine upstream demo + 4.8 upgrade. |
| `define-logical…/truck-town` | 269 | 4.8 | **Broken as shipped** (D-001), **recoverable**. V1.0.0 rewrite. |
| `define-meticulous…/TruckTown-V1/game` | 108 | 4.8 | **Broken as shipped** (D-001). Pristine demo minus assets. |

The expanded copy is a genuine rewrite, not a cosmetic edit: 5 original scripts were
modified and **8 new scripts totalling 758 lines** were added —
`scripts/game.gd` (185), `hud.gd` (177), `job_runner.gd` (117), `jobs.gd` (49),
`touch_controls.gd` (156), `ui.gd` (74), plus `tests/tests.gd` and `tools/screenshots.gd`.

---

## 5. Content that does not belong to this project

Both persona archives contain an identical Vite + React 19 + Tailwind 4 scaffold:

```
index.html           package.json       package-lock.json (85,655 B)
tsconfig.json        vite.config.ts     src/{App.tsx,main.tsx,utils/cn.ts}
```

`index.html` sets `<title>Arena Web Dev App</title>` and `src/App.tsx` renders
*"Ready to build"* / *"Start prompting to build your app."* This is an untouched
default web-app starter. It has **zero** relationship to a Godot game and was
probably captured accidentally when the workspace was zipped.

**Verdict: removed.** See [D-004](03-DEFECT-REGISTER.md#d-004).

---

## 6. Build caches shipped as content

- `.godot/` in the expanded game: editor folding state (`*.cfg`), project metadata,
  global script class cache, and 43 `*.md5` import records under `.godot/imported/`.
- These are regenerated automatically by Godot on first open.
- The `.godot` tree accounted for roughly **11 MB** of the expanded snapshot.

**Verdict: removed.** Godot's own `.gitignore` excludes it.

---

## 7. Identity

The project documents credit **"Jaya Prakash Sahu"** as developer (17 occurrences),
and `project.godot` in the expanded build sets
`config/description="Offline 3D town driving game. Developer: Jaya Prakash Sahu."` and
`config/version="1.0.0"`.

The GitHub account is `devara1983ntr`, display name **Roshan**, commit author
`devara1983ramarao@gmail.com`.

This is **not necessarily an error** — a display name and a credited author commonly
differ. It is recorded here only because a shipping product must have one consistent
author identity, and store listings will require one. **Needs owner confirmation.**
Tracked as an open question, not a defect.

---

## 8. Licensing position

- `LICENSE.md` exists in the expanded build (`define-logical…/truck-town/LICENSE.md`).
- Per-asset licences exist: `car_select/icon_license.txt`, `town/lamp/license.txt`,
  `town/tree/license.txt`.
- **No licence file at the repository root.**
- The in-game credits screen (implemented in the expanded build) already attributes
  the Godot demo (MIT), the lamp and tree models (CC-BY 4.0, with author and URL),
  CC0 ambience, and Kenney sound icons.

Inherited Generation C documentation lists *"No licence notice — cannot distribute
legally"* as a release blocker. With `LICENSE.md` present in the expanded build and
attributions implemented in-game, **that specific blocker is narrower than stated** —
what is actually missing is a root-level licence and a completed
third-party licence file. Recorded as [D-011](03-DEFECT-REGISTER.md#d-011).

---

## 9. Net assessment

| Dimension | Finding |
|---|---|
| Real engineering present | Yes — a working V1.0.0 rewrite, ~758 new lines |
| Documentation quality | Individually good, collectively contradictory and 38% duplicated |
| Packaging hygiene | Poor — caches, duplication, unrelated scaffold, stripped assets |
| Reproducibility | **Was zero** (assets missing); **now restored** |
| Release readiness | Not ready — no Android build, no device test, no performance data |

The repository was not dishonest, but it was **unshippable**: the archives it
distributed could not produce a running game.
