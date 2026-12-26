# 07 — Provenance

Where every artifact came from, which lineage it belongs to, and — importantly —
**which document describes which build**.

---

## 1. Lineage

The repository holds three successive generations of work. Order is derived from
internal file timestamps and from which generation archives which:

```
upstream  godot-demo-projects / 3d/truck_town  (MIT)
   │
   ├─► Godot 4.8 upgrade  ──────────────►  TruckTown_FullProject.zip   ◄── SOUND
   │      (pristine demo, 114 files)              │
   │                                              └──►  game-baseline/   (verified)
   │
   ├─► Gen A  "Documentation Suite"  (92 docs)  ──► TruckTown_Documentation_Suite.zip
   │      │
   │      ├─► Gen C  "meticulous" (31 docs)  ──► define-meticulous-advisor-persona.zip
   │      │      audits the PRISTINE DEMO; marks pause/reset/save/activities as
   │      │      NOT IMPLEMENTED. Ships a demo copy broken by D-001.
   │      │
   │      └─► Gen B  "logical"    (13 docs)  ──► define-logical-advisor-persona.zip
   │             ships the V1.0.0 REWRITE (jobs, HUD, save, touch, 758 new lines)
   │             which DOES implement those features. Broken by D-001; recovered
   │             here as  game/.
```

Chronological ordering by internal timestamps:

| Generation | Timestamp | Artifact |
|---|---|---|
| Godot 4.8 upgrade | 07:16–07:20 | `TruckTown_FullProject.zip`, `VERIFICATION_REPORT.md` |
| Gen A | 09:06 | `TruckTown_Documentation_Suite.zip` |
| Gen C | 11:30 | `define-meticulous-advisor-persona.zip` |
| Gen B | 11:55 | `define-logical-advisor-persona.zip` |

Gen B is the **latest** by timestamp and carries the most developed code, despite
being alphabetically and nominally second.

---

## 2. Which document describes which build — read before quoting

This is the single most important table in the repository. Quoting a document against
the wrong build produces a false picture of the product.

| Documentation set | Location | Describes | Says about jobs/save/pause |
|---|---|---|---|
| **This set (00–09)** | `docs/` | Both builds, explicitly separated | Accurate for each |
| Gen A (92 docs) | `archive/gen-a-documentation-suite/` | An aspirational Android product | Describes them as the plan |
| Gen B (13 docs) | `archive/gen-b-v1-docset/` | **The V1.0.0 rewrite** (= `game/`) | Implemented |
| Gen C (31 docs) | `archive/gen-c-baseline-audit/` | **The pristine demo** (= `game-baseline/`) | Marked *not implemented* |

**Therefore:** Gen C is not wrong, it is answering a different question. It audit the
demo. Gen B documents the rewrite. Neither is a superset of the other, which is why all
three are preserved rather than merged.

---

## 3. Prior reports

| File | Origin | Status |
|---|---|---|
| `archive/prior-reports/GODOT-4.8-UPGRADE-VERIFICATION.md` | The 4.8 upgrade pass | **Authoritative** for the upgrade; source of the 179-check result |
| `archive/prior-reports/FINAL-AUDIT-REPORT.md` | An earlier audit of the pristine demo | Historical; its findings are superseded where this set differs |

The `FINAL-AUDIT-REPORT.md` concluded *"Next task: open the unchanged project in Godot
4.8 and confirm or refute D-01 to D-08."* This audit performed that confirmation for
the subset it could test, and records per-claim outcomes in
[06 §9](06-VERIFICATION-EVIDENCE.md#9-claims-that-were-checked-and-found-incorrect).

---

## 4. Briefs

| File | Nature |
|---|---|
| `archive/briefs/BRIEF-01-master-audit-prompt.txt` | The original product/audit brief. A **requirement**, not a description of reality. |
| `archive/briefs/BRIEF-02-android-first-spec.txt` | Android-first requirements. Requirements only — nothing in it constitutes evidence of implementation. |
| `archive/briefs/BRIEF-03-godot48-upgrade-session-log.txt` | A transcript of a prior assistant session. **Not** a specification; contains assistant output (and one later-refuted assertion), not requirements. |

Do not treat BRIEF-01 or BRIEF-02 as a statement of what exists. They are the target.

---

## 5. Asset provenance and licensing

The project is derived from the official Godot demo `3d/truck_town`, which is MIT
licensed. Individual assets carry their own terms, and the expanded build already
implements an in-game credits screen naming them:

| Asset | Author / licence |
|---|---|
| Godot Truck Town demo (code, town, vehicles, UI) | Godot Engine contributors — MIT |
| "Lowpoly lamp" | RitiWox — CC-BY 4.0 (sketchfab URL credited in-game) |
| "tree low-poly" | Ricardo Sanchez — CC-BY 4.0 (sketchfab URL credited in-game) |
| Ambience (4 tracks) | nyoz, pawsound, roisin.gleeson, DidntGoToFilmSchool — CC0 (freesound.org) |
| Sound button icons | Kenney — CC0 |
| App icon | AI-generated for this project (per in-game credits) |

Per-asset licence files remain in-tree: `game/car_select/icon_license.txt`,
`game/town/lamp/license.txt`, `game/town/tree/license.txt`, and `game/LICENSE.md`.

**Open gap:** no licence file at repository root, and no consolidated third-party
notice suitable for store submission — [D-011](03-DEFECT-REGISTER.md#d-011).

---

## 6. Reproduction

To rebuild this consolidated tree from the source repository:

1. Clone `https://github.com/devara1983ntr/Truck-Town.git` (commit `6d74c17`).
2. Verify the four archive SHA-256 hashes against [04](04-ARTIFACT-CATALOG.md#1-source-archives).
3. Extract all four archives to separate directories.
4. Copy `define-logical…/truck-town` → `game/`; delete `game/.godot` and `game/docs`.
5. **Copy the five `.res` meshes** from `TruckTown_FullProject/TruckTown/vehicles/meshes/`
   into `game/vehicles/meshes/` — omitting this step reproduces [D-001](03-DEFECT-REGISTER.md#d-001).
6. Copy `TruckTown_FullProject/TruckTown` → `game-baseline/`; delete its `.godot`.
7. Copy the three documentation trees into `archive/` (one copy each).

Step 5 is the step the original packaging missed.
