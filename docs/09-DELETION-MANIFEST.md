# 09 — Deletion Manifest

Every removal is listed with its justification. Nothing was deleted silently.

Source material totalled about **64 MB across 974 files** in four extractions. The
consolidated tree is **~22 MB**. Every removal below is either a **duplicate**, a
**regenerable cache**, **unrelated code**, or a **verifiably broken copy that has a
better surviving equivalent**.

> **Reversibility:** all four source archives remain available in the upstream GitHub
> repository at commit `6d74c17`, with their SHA-256 hashes recorded in
> [04](04-ARTIFACT-CATALOG.md#1-source-archives). Nothing here is unrecoverable.

---

## 1. Removed — regenerable build caches

| Removed | Files | Size | Why |
|---|---|---|---|
| `.godot/` in every snapshot | **232** | **26.6 MB** | Godot's own `.gitignore` excludes it. Contains editor folding state, `project_metadata.cfg`, `global_script_class_cache.cfg`, and 43 `*.md5` import records. Rebuilds in ~5 s on first open. |

Largest single saving in this pass, at zero information cost.
Ref: [D-005](03-DEFECT-REGISTER.md#d-005).

---

## 2. Removed — unrelated code

| Removed | Files | Size | Why |
|---|---|---|---|
| Vite + React 19 + Tailwind 4 scaffold, in both persona archives | **16** | 0.18 MB | `index.html` is titled *"Arena Web Dev App"*; `App.tsx` renders *"Ready to build — Start prompting to build your app."* An untouched default web starter. Nothing in Truck Town imports it. |

Included `index.html`, `package.json`, `package-lock.json` (85,655 B), `tsconfig.json`,
`vite.config.ts`, `src/{App.tsx,main.tsx,utils/cn.ts}` — twice.
Ref: [D-004](03-DEFECT-REGISTER.md#d-004).

---

## 3. Removed — duplicate documentation

| Removed | Files | Size | Why |
|---|---|---|---|
| Gen A archived verbatim inside Gen B *and* Gen C | **184** | 0.33 MB | Same 92 documents, three times over. One copy kept. |
| `game/docs/` in the expanded build | 113 | 0.35 MB | Contained Gen B (13 docs, kept) **plus** another verbatim copy of Gen A. |
| Three of the four source `.zip` archives | 3 | 28.1 MB | Their contents are extracted into the tree. Keeping both form and content doubles storage and invites divergence. `TruckTown_FullProject.zip` retained in `docs-dist/` because it is the verified release artifact. |

Total documentation redundancy removed: **38.1%** of 247 document files
([D-003](03-DEFECT-REGISTER.md#d-003)). All unique content preserved.

---

## 4. Removed — broken duplicate game copy

| Removed | Files | Size | Why |
|---|---|---|---|
| `define-meticulous…/TruckTown-V1/game/` | **108** | 9.8 MB | The pristine demo **minus the five `.res` meshes** — a strict subset of the surviving, fully verified `game-baseline/`. It could not render a vehicle. |

This is the only removal of code, and it is deliberate: keeping a second, permanently
broken copy of the same demo would guarantee someone opens the wrong one.
Ref: [D-002](03-DEFECT-REGISTER.md#d-002).

Its documentation (Gen C) **was** retained — it is the most self-critical generation in
the repository and is the only set that audits the demo.

---

## 5. Consolidated / renamed

Not deletions — reorganisation, listed for completeness.

| Operation | Detail |
|---|---|
| `define-logical…/truck-town` → **`game/`** | Promoted to primary. `.godot` dropped, duplicated `docs/` dropped. |
| Five `.res` meshes **restored** into `game/vehicles/meshes/` | The repair for [D-001](03-DEFECT-REGISTER.md#d-001). An *addition*, not a removal. |
| `TruckTown_FullProject/TruckTown` → **`game-baseline/`** | Reference build. `.godot` dropped. |
| Gen A / B / C → **`archive/gen-{a,b,c}-…/`** | One copy each, verbatim, unedited. |
| `Pasted text{,(1),(2)}.txt` → **`archive/briefs/BRIEF-0{1,2,3}-…`** | Original briefs. Renamed: `Pasted text.*` conveys nothing. |
| `AUDIT-REPORT.md`, `VERIFICATION_REPORT.md` → **`archive/prior-reports/`** | Root clutter; retained as history. |
| `TruckTown_FullProject.zip` → **`docs-dist/`** | The only sound archive as shipped. |
| Root `README.md` (21 bytes) | Replaced by a real entry point. Ref: [D-007](03-DEFECT-REGISTER.md#d-007). |

---

## 6. Deliberately kept although it looks removable

Listed because an unexplained survivor is as suspicious as an unexplained deletion.

| Kept | Why not removed |
|---|---|
| `game/tests/`, `game/tools/` | Real code (automated tests, screenshot automation), not scaffolding. |
| `game/.shots/` (8 screenshots) | Visual evidence of the expanded build in its original working environment. NOT reproducible here (no GPU), so uniquely valuable. |
| `archive/gen-c-baseline-audit/` (31 docs) | Describes the pristine build and is the only generation that separates verified from proposed. |
| `archive/briefs/BRIEF-03-…session-log.txt` | A prior session transcript. Not a spec, but it is the provenance record of a refuted claim, so it is retained as evidence rather than discarded. |
| `game/LICENSE.md`, per-asset `license.txt` | Legal obligations. Never delete. |
| `game`/`game-baseline` screenshots | Part of the upstream demo; also the only visual reference for the baseline. |

---

## 7. Summary

| Category | Files | Size |
|---|---|---|
| Build caches | 232 | 26.6 MB |
| Unrelated web scaffold | 16 | 0.2 MB |
| Duplicate documentation | 297 | 0.7 MB |
| Broken duplicate game copy | 108 | 9.8 MB |
| Redundant source archives | 3 | 28.1 MB |
| **Total removed** | **~656** | **~65 MB** |

Nothing unique, working, licensed, or evidentiary was discarded. Every removal above is
either reproducible from the upstream commit or preserved in another form inside this
tree.
