# 04 — Artifact Catalog

Every source archive, its hash, what it yielded, and its verdict.

All hashes are SHA-256 of the archive file as downloaded from
`github.com/devara1983ntr/Truck-Town` at commit `6d74c17`.

---

## 1. Source archives

### `TruckTown_FullProject.zip`
- **SHA-256** `de1ab6e9097ef4d140c9892b06f51d936151de9773f8bef5034c00c360baa2a0`
- **Size** 8,393,014 bytes · 129 entries · 10,252,089 bytes uncompressed (1.22×)
- **Yields** 114 files — the pristine Godot demo, upgraded to 4.8, `.godot/` excluded
- **Verdict: SOUND — retained as `docs-dist/`**

This is the only archive in the repository that was correct as shipped. It is a
verbatim copy of the artifact produced by the earlier Godot 4.8 upgrade, whose MD5
(`419718a562cbfdf0776773400efbcb16`) was confirmed against Google Drive at upload time.
Contents: 114 files, 5 GDScript files, `config/features` = `4.8`.

### `define-logical-advisor-persona.zip`
- **SHA-256** `9d9e01e7aa045d6c980a75f4ff70564c58c16583ea8808822ac8ee7e10bf6351`
- **Size** 17,335,619 bytes · 405 entries · 17,261,877 bytes uncompressed (1.00×)
- **Yields** 363 files
- **Verdict: RECOVERABLE — source of `game/`**

Contains the most advanced build (V1.0.0 rewrite), documentation generation B, eight
screenshots, branding icons, automated tests, screenshot tooling, and the unrelated
React scaffold. **Broken by D-001** on extraction; repaired.

> The name is misleading — it contains no persona definition.

### `define-meticulous-advisor-persona.zip`
- **SHA-256** `16519fdb3bbf73615ed696d966df76f14dae6472a556d52d3b457831ca672e65`
- **Size** 10,678,463 bytes · 280 entries · 10,629,561 bytes uncompressed (1.00×)
- **Yields** 246 files
- **Verdict: SUPERSEDED**

Contains documentation generation C (the most careful of the three) and a game copy
that is the pristine demo **minus the five mesh assets** — a strict subset of
`docs-dist/TruckTown_FullProject.zip`. Genuinely new material from this archive is
preserved in `archive/gen-c-baseline-audit/`; the broken game copy was not retained
(see [D-002](03-DEFECT-REGISTER.md#d-002)).

### `TruckTown_Documentation_Suite.zip`
- **SHA-256** `88a7c90ced45575811e7ccaf5b1f56dd1419767995ebb59471fbbc36113929ea`
- **Size** 81,750 bytes · 103 entries · 164,146 bytes uncompressed (2.01×)
- **Yields** 93 files — documentation generation A
- **Verdict: DUPLICATE — preserved once as `archive/gen-a-documentation-suite/`**

Its 92 documents also appear verbatim inside *both* other archives.

---

## 2. Consolidated tree

| Path | Files | Size | Purpose |
|---|---|---|---|
| `game/` | 153 | 16 MB | Primary playable build (V1.0.0), mesh defect repaired |
| `game-baseline/` | 114 | 9.9 MB | Verified reference build (pristine 4.8 demo) |
| `archive/` | 142 | 471 KB | Three documentation generations, briefs, prior reports |
| `docs/` | 10 | — | This documentation set |
| `docs-dist/` | 1 | 8.1 MB | `TruckTown_FullProject.zip`, verified release archive |

---

## 3. `game/` — what the expanded build contains beyond the demo

Modified from upstream (5 scripts) plus new (8 scripts, 758 lines):

| Script | Lines | Role |
|---|---|---|
| `car_select/car_select.gd` | — | Rewritten as application controller: navigation stack, 9 screens, session lifecycle, Android lifecycle hooks |
| `scripts/game.gd` | 185 | Autoload `Game`: settings, save/load (`user://save.json`), audio + graphics application |
| `scripts/hud.gd` | 177 | In-game HUD, pause, results |
| `scripts/job_runner.gd` | 117 | Runtime for an active activity |
| `scripts/jobs.gd` | 49 | Six job definitions with waypoint routes |
| `scripts/touch_controls.gd` | 156 | On-screen driving controls |
| `scripts/ui.gd` | 74 | Shared theme and widget factory |
| `tests/tests.gd` | — | Automated test entry point |
| `tools/screenshots.gd` | — | Screenshot automation |

Plus: `export_presets.cfg`, `LICENSE.md`, `branding/` (5 icons), `.shots/` (8 captured
screenshots), `vehicles/meshes/*.res` (5 meshes, **restored**).

---

## 4. `game-baseline/` — verification baseline

The pristine upstream demo at Godot 4.8. 114 files, 5 GDScript files, no additions.

This is the **only** build in the repository that has been put through a full
functional regression suite (179 checks) and a real-renderer playthrough. It is
retained specifically as a control: if `game/` misbehaves, this build tells you
whether the cause is the demo or the rewrite.

---

## 5. `archive/` — preserved history

| Directory | Files | Content |
|---|---|---|
| `gen-a-documentation-suite/` | 92 | Generation A — 11 root docs + `docs/{android,assets,audit,design,history,quality,release,tech,ux}` |
| `gen-b-v1-docset/` | 13 | Generation B — shipped with the expanded build |
| `gen-c-baseline-audit/` | 31 | Generation C — audits the pristine demo; most self-critical |
| `briefs/` | 3 | Original task briefs (`MASTER PROJECT AUDIT…`, `ANDROID-FIRST…`) and one prior session transcript |
| `prior-reports/` | 2 | The Godot 4.8 upgrade verification report and the earlier final audit |

Kept **verbatim and unedited.** They contradict each other on scope; see
[07-Provenance](07-PROVENANCE.md) before quoting any of them.

---

## 6. Reproducing every hash

```bash
sha256sum TruckTown_FullProject.zip TruckTown_Documentation_Suite.zip \
          define-logical-advisor-persona.zip define-meticulous-advisor-persona.zip
```

Expected output is listed per-archive above. Any mismatch means the artifact differs
from the audited version and this document's findings do not apply to it.
