# 05 — Build and Run

Practical instructions. Everything below assumes **Godot 4.8-stable**.

---

## 1. Which build do I open?

| Choose | When |
|---|---|
| **`game/`** | You are working on the product. V1.0.0: menus, jobs, HUD, save, touch controls. |
| **`game-baseline/`** | You need a known-good control, or you are reproducing a demo-level issue. |

Both declare `config/features = 4.8` and run in the **Forward+** renderer.

---

## 2. Get the engine

Download `Godot_v4.8-stable_linux.x86_64.zip` (or your platform's build) from the
official release page, extract, and `chmod +x` the binary. Verify:

```bash
godot --version
# 4.8.stable.official.6b1d9928d
```

Notify the exact build hash matters when comparing results. A different build may
produce different warnings.

---

## 3. First open — the import pass

Godot needs to import assets before the project will run. `.godot/` is **not** shipped
(it is a regenerable cache — see [D-005](03-DEFECT-REGISTER.md#d-005)), so the first
open does real work.

**Editor:** open `project.godot` and wait for the import bar to finish (~5 s).

**Headless:**

```bash
godot --headless --path game --import
```

A correct result is **exit 0 and no output**. If you see
`Cannot open file 'res://vehicles/meshes/*.res'`, the mesh assets are missing —
that is [D-001](03-DEFECT-REGISTER.md#d-001) and the build will render invisible
vehicles.

---

## 4. Run

```bash
# Editor, then press F5
godot --path game

# Headless smoke test — boots the main scene, quits after N frames
godot --headless --path game --quit-after 900

# Script parse validation on every script
for f in $(cd game && find . -name '*.gd'); do
  godot --headless --path game --check-only --script "res://${f#./}"
done
```

---

## 5. Controls (as implemented)

**Keyboard:** `W/S` or `↑/↓` drive & brake · `A/D` or `←/→` steer · `Space` turbo ·
`H` horn · `L` lights · `C` camera · `M` time of day · `U` speed unit · `R` reset ·
`P`/`Esc` pause · `B` handbrake

**Touch** (expanded build): `◀ ▶` steer · `GAS` throttle · `BRAKE/R` brake then
reverse · `TURBO`, `HORN`, `LIGHT`, `CAM`, `RESET` · `II` pause

> Keyboard bindings were verified to resolve correctly after the 4.8 upgrade. The
> `device: 16` value you may see in memory is Godot's normal "any device"
> canonicalisation, not a modification — see the dismissed entries in
> [03](03-DEFECT-REGISTER.md#defects-considered-and-dismissed).

---

## 6. Verifying a build is healthy

Three checks, in increasing cost:

**a) Import is silent**
```bash
godot --headless --path game --import; echo "exit=$?"
```
Expect `exit=0` and nothing printed.

**b) Every script parses**
```
godot --headless --path game --check-only --script res://scripts/game.gd
```
Repeat per file. Expect no `error`/`warning` text.

**c) The town loads and a vehicle drives** — the real acceptance test. In the editor:
launch, start a session, and confirm **you can see the vehicle body and four wheels**.
That visual check is the one automated structural tests cannot make (see D-001's
"why it was not caught").

---

## 7. Headless versus real rendering — important limitation

`--headless` uses the dummy renderer. In that mode:

- `RenderingServer.frame_post_draw` **never fires**, so any code awaiting it (the demo's
  loading-screen path) will hang forever.
- Shader compilation, SDFGI, and every visual defect are **invisible**.

To test rendering on a machine without a GPU (CI containers), use Xvfb with Mesa's
software Vulkan:

```bash
export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/lvp_icd.json
xvfb-run -a --server-args="-screen 0 1280x720x24" \
  godot --path game --rendering-driver vulkan --audio-driver Dummy
```

Two caveats when you do this:

- **SDFGI is impractically slow** on a CPU rasteriser — it does not indicate a project
  defect, only the absence of a GPU.
- **`--audio-driver Dummy`** is required in containers; otherwise ALSA errors about a
  missing sound card flood the console and can be mistaken for project errors.

Frame-rate figures taken under software rendering are **meaningless** and must never be
reported as performance data ([D-013](03-DEFECT-REGISTER.md#d-013)).

---

## 8. Common problems

| Symptom | Cause | Fix |
|---|---|---|
| Vehicles invisible, no wheels | Mesh `.res` files missing (D-001) | Restore `vehicles/meshes/*.res`; re-import |
| `Parse Error … non-existent resource` | Same | Same |
| Console floods with ALSA errors | No sound card | `--audio-driver Dummy` |
| Test hangs awaiting a frame | `frame_post_draw` in headless | Await `process_frame` instead, or run under Xvfb |
| Project opens at 4.7 prompt | Stale copy from another archive | Use `game/` or `game-baseline/` only |
