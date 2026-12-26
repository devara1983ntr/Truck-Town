# 03 — Defect Register

Every entry is either **Verified** (reproduced here, with command and output in
[06](06-VERIFICATION-EVIDENCE.md)) or explicitly marked **Unverified**.

**Status key:** `FIXED` · `OPEN` · `SUPERSEDED` · `NOT-A-DEFECT`

| ID | Severity | Title | Status |
|---|---|---|---|
| [D-001](#d-001) | **Critical** | All five vehicle mesh assets stripped from both archives | **FIXED** |
| [D-002](#d-002) | High | Two of three game copies were unplayable as distributed | **FIXED / SUPERSEDED** |
| [D-003](#d-003) | High | 38% of documentation is duplicated content | **FIXED** |
| [D-004](#d-004) | Medium | Unrelated React web scaffold shipped as project content | **FIXED** |
| [D-005](#d-005) | Medium | Build caches (`.godot/`, 43 `.md5`) committed | **FIXED** |
| [D-006](#d-006) | Medium | A documentation generation described the wrong build | **FIXED** |
| [D-007](#d-007) | Low | Repository README is 21 bytes | **FIXED** |
| [D-008](#d-008) | Low | Archive names misrepresent their contents | **FIXED** |
| [D-009](#d-009) | **High** | Street lamps stay unlit and ambience silent when starting at Night | **OPEN** |
| [D-010](#d-010) | Medium | Headlight double-toggle loses state | **OPEN** |
| [D-011](#d-011) | Medium | No root-level licence; third-party licence file incomplete | **OPEN** |
| [D-012](#d-012) | High | No Android export preset / build / device test | **OPEN** |
| [D-013](#d-013) | Medium | No performance measurement exists | **OPEN** |

---

<a id="d-001"></a>
## D-001 — All five vehicle mesh assets stripped from both archives

**Severity: Critical · Status: FIXED**

### Symptom
Every vehicle renders with **no body and no wheels**. Godot cannot load the meshes.

### Evidence
`vehicles/{car_base,tow_truck,trailer_truck}.tscn` reference their geometry as
individual binary resources, not as the `.glb`:

```
car_base.tscn:5   path="res://vehicles/meshes/wheel.res"
car_base.tscn:6   path="res://vehicles/meshes/minivan.res"
tow_truck.tscn:5  path="res://vehicles/meshes/tow_truck.res"
tow_truck.tscn:7  path="res://vehicles/meshes/truck_cab.res"
trailer_truck.tscn:5 path="res://vehicles/meshes/truck_cab.res"
```

Upstream ships those five files. **Both persona archives ship zero `.res` files of any
kind:**

```
$ find define-logical-advisor-persona define-meticulous-advisor-persona \
       -name "*.res" -not -path "*/.godot/*"
(no output)
```

Running Godot 4.8 against the snapshot produces repeated failure:

```
ERROR: Cannot open file 'res://vehicles/meshes/wheel.res'.
ERROR: Failed loading resource: res://vehicles/meshes/wheel.res.
ERROR: res://vehicles/car_base.tscn:77 - Parse Error: [ext_resource] referenced
       non-existent resource at: res://vehicles/meshes/wheel.res.
```

The count of `[ext_resource] referenced non-existent resource` errors across the three
vehicle scenes exceeded thirty.

### Root cause
The archives were built with **`*.res` excluded**. `.res` is Godot's binary resource
extension and *usually* denotes a compiled/generated artifact — but in this project it
is a **hand-authored source asset** committed upstream, loaded directly by scenes.

This is a plausible, honest mistake with a catastrophic effect: it silently produced
archives that unpack to a project that cannot draw a vehicle.

### Why it was not caught
The scene files still *load* — `load()` returns a non-null `PackedScene` containing a
`VehicleBody3D` with four `VehicleWheel3D` nodes. Every structural check ("vehicle
exists", "four wheels", "body is a VehicleBody3D") passes. Only the **visual geometry**
is missing. A headless test that asserts node structure passes; a human looking at the
screen sees an invisible truck.

### Fix applied
The five `.res` files were restored from the verified upstream build into:

```
game/vehicles/meshes/{minivan,tow_truck,truck_cab,truck_trailer,wheel}.res
```

### Verification after fix
```
$ godot --headless --path game --import
  exit=0   'Cannot open file' count: 0   ERROR count: 0   WARNING count: 0
```

Session test:
```
town loaded: true   car body: VehicleBody3D   hud: true
drove: speed=9.02 m/s   moved=10.89 m
speedometer: Speed: 32 km/h
```

### Prevention
Never archive a Godot project with a `*.res` exclusion. Exclude only `.godot/`.
Add a CI assertion that every `res://` path in every `.tscn`/`.tres` resolves.

---

<a id="d-002"></a>
## D-002 — Two of three game copies were unplayable as distributed

**Severity: High · Status: FIXED / SUPERSEDED**

`define-logical…/truck-town` (expanded) and `define-meticulous…/TruckTown-V1/game`
both suffered D-001. Only `TruckTown_FullProject.zip` was sound, because it was
verified from a git clone that preserved the `.res` files.

- The expanded copy is **recovered** and is now `game/`.
- The `TruckTown-V1/game` copy is a *strict subset* of the pristine demo — identical
  content minus the five meshes — and is therefore **superseded**. Retaining a
  second, permanently-broken copy of the same demo would be clutter. It is documented
  here so its removal is a recorded decision rather than a silent loss.

---

<a id="d-003"></a>
## D-003 — 38% of documentation is duplicated content

**Severity: High · Status: FIXED**

247 document files, 153 unique contents, **94 redundant copies (38.1%)**. Generation A
(92 files) was archived verbatim inside both later generations.

Generation A → `archive/gen-a-documentation-suite/` (one copy, was three).
Generation B → `archive/gen-b-v1-docset/`.  Generation C → `archive/gen-c-baseline-audit/`.

---

<a id="d-004"></a>
## D-004 — Unrelated React web scaffold shipped as project content

**Severity: Medium · Status: FIXED**

`index.html`, `package.json`, `package-lock.json` (85,655 B), `tsconfig.json`,
`vite.config.ts`, `src/{App.tsx,main.tsx,utils/cn.ts}` — present identically in **both**
persona archives.

`<title>Arena Web Dev App</title>`; `App.tsx` renders *"Ready to build — Start
prompting to build your app."* This is an untouched default starter, unrelated to a
Godot game.

**Removed.** Nothing in Truck Town imports or references it.

---

<a id="d-005"></a>
## D-005 — Build caches committed

**Severity: Medium · Status: FIXED**

`.godot/editor/*.cfg` folding state, `project_metadata.cfg`,
`global_script_class_cache.cfg`, and 43 `.md5` import records under `.godot/imported/`.
Roughly 11 MB. Entirely regenerable; Godot's own `.gitignore` excludes `.godot/`.

**Removed from the consolidated tree.** Rebuilds on first open (~5 s).

---

<a id="d-006"></a>
## D-006 — A documentation generation described the wrong build

**Severity: Medium · Status: FIXED**

Generation C (31 documents, the most careful of the three) describes the **pristine
demo** and correctly marks pause, reset, saving, activities and Android export as
*not implemented*. But it was packaged alongside a tree (`TruckTown-V1/game`) that is
the pristine demo, while the *expanded* build — which **does** implement those things —
was packaged separately with the short Generation B set.

Reading C against the expanded build produces a false negative picture: a reader would
conclude the game has no job system, when 758 lines of job/HUD/save code exist in
`game/`. **Resolution:** this repository states explicitly which document describes
which build ([07-Provenance](07-PROVENANCE.md)) and does not merge the generations.

---

<a id="d-007"></a>
## D-007 — Repository README is 21 bytes

**Severity: Low · Status: FIXED**

Contents: `# Truck-Town` / `My game`. Replaced by the root `README.md` here.

---

<a id="d-008"></a>
## D-008 — Archive names misrepresent their contents

**Severity: Low · Status: FIXED**

`define-logical-advisor-persona.zip` and `define-meticulous-advisor-persona.zip`
contain **no persona definitions**. They are full workspace snapshots including a
game, documentation, screenshots and a web scaffold. Names retained in
[07-Provenance](07-PROVENANCE.md) for traceability, but the confusion they cause is
recorded.

---

<a id="d-009"></a>
## D-009 — Street lamps stay unlit and ambience silent when starting at Night

**Severity: High · Status: OPEN**

### Verified behaviour
Starting a session in Night mode — the normal path when the player picks "Night" in
the menu — leaves **0 of 10** lamp lights visible, and the town ambience stream
assigned but not playing.

Measured on `game-baseline/`:

```
mood                    : 3 (NIGHT)
turn_on_lights flag     : true
lamps visible           : 0/10
ambience                 : playing=false  stream=true
after one cycle_mood    : lamps 0/10, ambience playing=true
```

Note the last line: after cycling, lamps are **still** 0/10 — because `cycle_mood`
advanced Night → Sunrise, turning the flag back off.

### Root cause
In `town/town_scene.gd`, `set_mood()` correctly sets `turn_on_lights` and assigns the
ambience stream — but the two **actuating** statements live only in the `_input()`
handler:

```gdscript
func _input(input_event: InputEvent) -> void:
    if input_event.is_action_pressed(&"cycle_mood"):
        mood = wrapi(mood + 1, 0, Mood.size()) as Mood
        $AmbientSound.play()                                   # <- only here
        for l: Node3D in $Lamps.get_children():
            l.get_node("Light").visible = turn_on_lights        # <- only here
```

`set_mood()` never plays the stream and never touches the lamps. Any path that sets
mood **without** going through the input handler — the menu mood selection, a
programmatic `set_mood()`, or the initial `set_deferred(&"mood", mood)` in `_ready()` —
leaves the lamps and ambience in their previous state.

### Impact
The headline visual payoff of Night and Sunset modes does not appear on the most
common entry path. This is the difference between "night is atmospheric" and
"night is just darker".

### Proposed fix (not applied — behavioural change requires owner sign-off)
Move the two actuating statements into `set_mood()` so every mood path is consistent:

```gdscript
# at the end of set_mood(), after the match block:
$AmbientSound.play()
for l: Node3D in $Lamps.get_children():
    l.get_node("Light").visible = turn_on_lights
```

and remove them from `_input()`, leaving the handler to just advance the mood.

**This was deliberately not applied.** It changes runtime behaviour in two shipped
builds and the original brief for this task was organisation, audit and documentation.
Applying an untested behavioural change to a project whose owner has not approved it
would repeat exactly the kind of unverified change this audit criticises.

### Note on prior documentation
Generation C recorded this as two separate defects (`lamps off`, `ambience silent`).
They are in fact **one** root cause. Recording them separately would misdirect the fix.

---

<a id="d-010"></a>
## D-010 — Headlight double-toggle loses state

**Severity: Medium · Status: OPEN**

`toggle_headlights()` decides the current state by measuring light energy:

```gdscript
headlights_active = is_zero_approx(node.light_energy)
```

During the 0.2 s fade the energy is neither 0 nor 2, so `is_zero_approx()` is false and
the function interprets "mid-fade" as "on". Pressing the lights key twice in quick
succession therefore does not return to the original state; the second press is
swallowed into a fade in the same direction.

**Inherited claim, re-tested:** the Generation C document reports "double press lost".
The mechanism above is consistent with that report. A dedicated rapid-toggle timing
test was **not** completed in this audit, so this is recorded as
**Inherited + mechanism-consistent**, not fully Verified.

**Proposed fix:** track state in an explicit boolean rather than inferring it from
tween-driven energy.

### Related, already fixed
A separate headlight defect — a tree-bound tween emitting `finished` against a freed
node when the player left the town mid-fade — was fixed in the 4.8 upgrade pass by
binding the tween to the light node and guarding the callback
(see `archive/prior-reports/GODOT-4.8-UPGRADE-VERIFICATION.md`). That fix is present
in `game/`.

---

<a id="d-011"></a>
## D-011 — No root-level licence; third-party licence file incomplete

**Severity: Medium · Status: OPEN**

Present: `LICENSE.md` inside the expanded build, plus per-asset `license.txt` files for
the lamp, tree and menu icons, plus a working in-game credits screen that names the
Godot demo (MIT), the CC-BY 4.0 models with author and URL, the CC0 ambience and the
Kenney icons.

Missing: a licence file at the **repository root**, and a consolidated third-party
notice suitable for store submission.

**Correction to inherited documentation:** Generation C lists *"No licence notice —
cannot distribute legally"* as a hard blocker. That is overstated — `LICENSE.md` and
the asset licences do exist in the expanded build, and attribution is implemented
in-game. The true gap is narrower: root-level licence and a merged THIRD-PARTY file.
This is recorded as a **partial refutation** of the inherited claim.

---

<a id="d-012"></a>
## D-012 — No Android export preset, build, or device test

**Severity: High · Status: OPEN**

The project self-describes as *Android first*. Reality:

- No APK or AAB exists anywhere in the repository.
- Android-specific requirements (touch HUD, `NOTIFICATION_WM_GO_BACK_REQUEST`
  handling, `APPLICATION_PAUSED` save) **are implemented** in `game/car_select/car_select.gd`
  and `game/scripts/game.gd`.
- No device has been tested. **Android tests performed: 0.**

Implementation without verification. This is the single largest gap between the
project's stated identity and its evidence.

---

<a id="d-013"></a>
## D-013 — No performance measurement exists

**Severity: Medium · Status: OPEN**

There is **no FPS figure, frame time, memory number, thermal record or battery
measurement** for this project on any platform. Any performance claim made in
inherited documentation is either absent or explicitly marked *Not measured*, which is
the correct handling — but it means performance is entirely unknown, including whether
the target frame rate is achievable on the mid-range Android hardware the design
assumes.

Not measured here either: this audit ran on a machine with **no GPU** (software
Vulkan/llvmpipe under Xvfb), whose frame timings say nothing about real hardware.
Reporting them would be fabrication.

---

## Defects considered and dismissed

| Candidate | Verdict |
|---|---|
| Keyboard bindings rewritten on load | **NOT-A-DEFECT.** The project file keeps `device: 0` on all 23 keyboard events. Godot canonicalises to `device: 16` ("all devices") in memory for *every* project — reproduced on a scratch project. Raw `W/A/S/D` events still match their actions. |
| `VehicleBody3D` scenes "load" while missing meshes | **NOT-A-DEFECT** in the project; it is the *reason* D-001 was missed. Godot's behaviour is correct. |
| `physics/3d/physics_engine = "Jolt Physics"` unsupported | **NOT-A-DEFECT.** Verified working; vehicles drive. |
| Trailer `format=4` while other scenes are `format=3` | **NOT-A-DEFECT.** Godot 4.8 reads both; the trailer drives. |
