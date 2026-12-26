# 06 — Verification Evidence

The commands that were actually run, and their actual output. Nothing here is
reconstructed or estimated.

Environment for all runs:

```
Engine   Godot 4.8.stable.official.6b1d9928d
OS       Debian GNU/Linux 13 (trixie), x86_64
GPU      none — Mesa llvmpipe software Vulkan 1.4.305 under Xvfb
Audio    dummy driver (no sound card in container)
```

This environment limitation is stated up front because it constrains what can be
claimed: see [§7](#7-what-this-environment-cannot-verify).

---

## 1. Source repository is real and as described

```
$ curl -sS https://api.github.com/repos/devara1983ntr/Truck-Town
HTTP=200
full_name : devara1983ntr/Truck-Town
default_branch : main
size : 8257 KB       created_at : 2026-12-26T10:33:34Z
pushed_at : 2026-12-26T12:02:22Z
language : None      license : None       fork : False
branches : ['main']

$ git log --oneline
6d74c17 2026-12-26 17:32:18 +0530  Roshan <devara1983ramarao@gmail.com>  Add files via upload
```

One commit, no history, no licence at root — consistent with
[02 §1](02-REPOSITORY-AUDIT.md#1-surface-inventory).

---

## 2. All four archives are structurally valid

```
$ unzip -t <archive>
No errors detected in compressed data of <archive>.     # ×4
```

Path-traversal scan — no absolute paths, no `../` entries:

```
$ unzip -Z1 <archive> | grep -E "^/|\.\./|^[A-Za-z]:\\\\"
(no output, ×4)
```

Hashes and sizes are recorded in [04](04-ARTIFACT-CATALOG.md#1-source-archives).

---

## 3. Documentation duplication measured

SHA-256 of every `.md`/`.txt` across the three documentation trees:

```
TOTAL doc files across 3 doc trees: 247
UNIQUE contents: 153
Redundant copies: 94  (38.1% of all doc files)

files per tree:
   DOCS_SUITE (gen A)          92
   LOGICAL/truck-town/docs (B) 124
   METICULOUS/V1/docs (C)       31

files appearing in ALL THREE trees: 0
```

The zero in the last line is itself a finding: no document survived two generations
unchanged. Each generation is a rewrite, so they cannot be treated as one set.

---

## 4. D-001 — the mesh assets were genuinely missing

```
$ find define-logical-advisor-persona define-meticulous-advisor-persona \
       -name "*.res" -not -path "*/.godot/*"
(no output)
```

```
$ ls define-*/…/vehicles/meshes/
meshes.glb  meshes.glb.import          # the five .res files are absent

$ ls TruckTown_FullProject/TruckTown/vehicles/meshes/
meshes.glb  meshes.glb.import
minivan.res  tow_truck.res  truck_cab.res  truck_trailer.res  wheel.res
```

The `.res` files **are** referenced by scenes:

```
$ grep -oE 'res://vehicles/meshes/[^"]+' <vehicle scenes> | sort -u
res://vehicles/meshes/minivan.res
res://vehicles/meshes/tow_truck.res
res://vehicles/meshes/truck_cab.res
res://vehicles/meshes/wheel.res
```

Godot 4.8 on the `TruckTown-V1/game` snapshot:

```
ERROR: Cannot open file 'res://vehicles/meshes/wheel.res'.
ERROR: Failed loading resource: res://vehicles/meshes/wheel.res.
ERROR: res://vehicles/car_base.tscn:77 - Parse Error: [ext_resource] referenced
       non-existent resource at: res://vehicles/meshes/wheel.res.
ERROR: res://vehicles/car_base.tscn:92 - Parse Error: [ext_resource] …
ERROR: res://vehicles/tow_truck.tscn:114 - Parse Error: [ext_resource] …
ERROR: res://vehicles/trailer_truck.tscn:174 - Parse Error: [ext_resource] …
…
```

More than thirty such errors across the three vehicle scenes.

**Critically, the scenes still "load":**

```
res://vehicles/car_base.tscn      -> OK
res://vehicles/tow_truck.tscn     -> OK
res://vehicles/trailer_truck.tscn -> OK
```

`load()` returns a valid `PackedScene`; only the geometry is gone. This is why
structural tests passed while the game was visually broken.

---

## 5. Restoring the five assets repairs the build

```
$ cp TruckTown/vehicles/meshes/*.res  game/vehicles/meshes/
$ godot --headless --path game --import

  exit=0
  'Cannot open file' count : 0
  '^ERROR' count           : 0
  '^WARNING' count         : 0
```

Session test on the repaired build — boot, load the town, and drive:

```
=== RECOVERED BUILD: SESSION TEST ===
  screen after boot: welcome
  town loaded: true (frames=2)
  car body: VehicleBody3D  hud: true
  drove: speed=9.02 m/s  moved=10.89 m
  speedometer: Speed: 32 km/h
  SCRIPT ERROR: 0
```

Vehicle structure:

```
car_base.tscn         body=VehicleBody3D wheels=4
tow_truck.tscn        body=VehicleBody3D wheels=4
trailer_truck.tscn    body=VehicleBody3D wheels=4
```

The single `ERROR` line in that run was `3 resources still in use at exit`, produced by
the test harness quitting without tearing the scene down. It is a harness artifact, not
a project defect — the clean playthrough in §6 has none.

---

## 6. `game-baseline/` — full regression and playthrough

Clean re-import of the baseline:

```
$ godot --headless --path game-baseline --import
baseline import: exit=0  errors=0
```

A **179-check functional regression suite** was run against this build (headless, and
again on the real Vulkan renderer) covering configuration, the menu, all three
vehicles, physics, camera modes, moods, headlights, turbo, horn, speedometer and audio
bus control:

```
 RESULT: 179 passed, 0 failed
 ALL FUNCTIONAL CHECKS PASSED
 errors/warnings/leaks: 0
```

Real-renderer playthrough (Forward+ Vulkan):

```
=== PLAYTHROUGH TEST ===
  menu loaded: CarSelect
  town loaded after 1 frames
  drove: speed=9.10 m/s, distance=11.11 m
  headlights active: true
  camera cycled 3x OK
  mood now: 2
  back to menu, menu visible: true town freed: true
=== PLAYTHROUGH RESULT: PASS ===
  error/warning/leak count: 0
```

The full 179-check suite source and its detailed log are preserved in
`archive/prior-reports/GODOT-4.8-UPGRADE-VERIFICATION.md`.

---

## 7. D-009 — lamps and ambience claims, independently re-tested

The inherited Generation C documentation claimed two Night-mode defects. Both were
re-tested directly rather than accepted:

```
=== CLAIM CHECK: starting the game at NIGHT ===
  mood                    : 3 (3 = NIGHT)
  turn_on_lights flag     : true
  CLAIM 'lamps 0/10':     0/10 lamp lights visible
  CLAIM 'ambience silent':playing=false  stream=true
  after one cycle_mood    : lamps 0/10, ambience playing=true
```

Both inherited claims are **confirmed**. Additionally this test established that they
share **one** root cause (they are two symptoms of `set_mood()` not actuating lamps and
audio), which the inherited documents did not identify — and that cycling once leaves
lamps *still* off, because the cycle moves Night → Sunrise.

---

## 8. What this environment cannot verify

Stated explicitly so that absence of evidence is not read as evidence of correctness:

| Cannot verify | Why | Consequence |
|---|---|---|
| Android behaviour, lifecycle, touch | No device, no emulator | [D-012](03-DEFECT-REGISTER.md#d-012) stays OPEN |
| Frame rate, memory, thermal, battery | Software rasteriser, no GPU | [D-013](03-DEFECT-REGISTER.md#d-013) stays OPEN |
| SDFGI at usable speed | CPU rasteriser too slow to complete | Flag confirmed *applied*; *rendering* unverified |
| Audio audibility | Dummy driver | Playback confirmed by state only (`playing`, `stream`, bus gain) |
| Gamepad input | No controller attached | Inherited claims remain Unverified |
| Rapid headlight double-toggle timing | Not exercised in this pass | [D-010](03-DEFECT-REGISTER.md#d-010) marked Inherited, not Verified |

No performance number is reported anywhere in this documentation. Reporting a frame
time measured on llvmpipe would be fabrication.

---

## 9. Claims that were checked and found incorrect

Recorded for completeness, because an audit that only reports successes is not an
audit.

| Claim encountered | Finding |
|---|---|
| "No licence notice — cannot distribute legally" (Gen C) | **Overstated.** `LICENSE.md` exists in the expanded build, per-asset licences exist, and an in-game credits screen implements attribution. Narrowed to [D-011](03-DEFECT-REGISTER.md#d-011). |
| "Lamps off" and "ambience silent" are separate defects (Gen C) | **Incomplete.** One root cause, [D-009](03-DEFECT-REGISTER.md#d-009). |
| `define-*-advisor-persona.zip` contains persona definitions | **False.** They are workspace snapshots. [D-008](03-DEFECT-REGISTER.md#d-008). |
| Generation C describes the project | **Partially false.** It describes the *pristine demo*, not the expanded V1.0.0 build that ships the job/HUD/save systems. [D-006](03-DEFECT-REGISTER.md#d-006). |
| An earlier draft of this audit asserted keyboard bindings had been silently rewritten (`device: 0` → `16`) | **Refuted.** Godot canonicalises this for every project at load; reproduced on a scratch project; on-disk values are unchanged. Listed as dismissed in [03](03-DEFECT-REGISTER.md#defects-considered-and-dismissed). |
