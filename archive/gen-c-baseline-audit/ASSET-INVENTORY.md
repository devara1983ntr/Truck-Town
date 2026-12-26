# Asset Inventory

Measured on 2026-12-26 by loading each resource in Godot 4.8-stable (`6b1d9928d`). Paths are relative to [`game/`](../game). `.import` and `.uid` sidecar files are omitted. Sizes are source-file bytes, not memory use.

## Summary of quality findings

- `icon.webp` is 128×128 px. Android needs at least 192×192 px for the main icon and 432×432 px for adaptive layers, so new icon art is required (G-23).
- `tree_material_baseColor.jpeg` (1.17 MB, 1024×1024) is the largest texture. Check its VRAM cost before changing it.
- Vehicle meshes are 140–187 triangles each and each wheel is 240. Geometry is not a likely mobile bottleneck.
- Ambience loops are short (7.6–22.2 s), so repetition may be audible. This has not been listened to.
- No UI sounds, activity markers or adaptive launcher icons exist.

## Files


### (root)

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `README.md` | md | 2,848 | not applicable | Project configuration / code | MIT, Godot demo repository* |

### car_select

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `car_select/audio_off.png` | png | 249 | 50x50 px | Mute button icon | CC0, Kenney (icon_license.txt) |
| `car_select/audio_on.png` | png | 309 | 50x50 px | Mute button icon | CC0, Kenney (icon_license.txt) |
| `car_select/car_select.gd` | gd | 2,589 | not applicable | Main menu | MIT, Godot demo repository* |
| `car_select/car_select.tscn` | tscn | 8,044 | not applicable | Main menu | MIT, Godot demo repository* |
| `car_select/choose_tow.png` | png | 45,564 | 320x235 px | Vehicle selection button image | MIT, Godot demo repository* |
| `car_select/choose_trailer.png` | png | 44,310 | 320x235 px | Vehicle selection button image | MIT, Godot demo repository* |
| `car_select/choose_van.png` | png | 36,256 | 320x235 px | Vehicle selection button image | MIT, Godot demo repository* |
| `car_select/icon_license.txt` | txt | 203 | not applicable | Main menu | MIT, Godot demo repository* |

### (root)

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `default_bus_layout.tres` | tres | 387 | not applicable | Project configuration / code | MIT, Godot demo repository* |
| `icon.webp` | webp | 18,766 | 128x128 px | Application icon | MIT, Godot demo repository* |
| `project.godot` | godot | 16,256 | not applicable | Project configuration / code | MIT, Godot demo repository* |

### screenshots

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `screenshots/tow.png` | png | 702,559 | not applicable | Documentation only (not used by game) | MIT, Godot demo repository* |
| `screenshots/trailer.png` | png | 786,740 | not applicable | Documentation only (not used by game) | MIT, Godot demo repository* |
| `screenshots/truck_town.webp` | webp | 247,618 | not applicable | Documentation only (not used by game) | MIT, Godot demo repository* |

### (root)

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `speedometer.gd` | gd | 944 | not applicable | Project configuration / code | MIT, Godot demo repository* |

### town

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `town/lamp/lamp_scene.tscn` | tscn | 1,317 | not applicable | Street lamp | CC-BY-4.0, RitiWox (license.txt) |
| `town/lamp/license.txt` | txt | 665 | not applicable | Street lamp | CC-BY-4.0, RitiWox (license.txt) |
| `town/lamp/scene.bin` | bin | 11,376 | not applicable | Street lamp | CC-BY-4.0, RitiWox (license.txt) |
| `town/lamp/scene.gltf` | gltf | 4,034 | not applicable | Street lamp | CC-BY-4.0, RitiWox (license.txt) |
| `town/lamp/textures/Palette_baseColor.png` | png | 267 | 8x8 px | Street lamp | CC-BY-4.0, RitiWox (license.txt) |
| `town/materials/cement.tres` | tres | 299 | not applicable | Ground and road material | MIT, Godot demo repository* |
| `town/materials/cement.webp` | webp | 457,306 | 1024x1024 px | Ground and road material | MIT, Godot demo repository* |
| `town/materials/grass.tres` | tres | 296 | not applicable | Ground and road material | MIT, Godot demo repository* |
| `town/materials/grass.webp` | webp | 516,940 | 1024x1024 px | Ground and road material | MIT, Godot demo repository* |
| `town/model/racetrack_csg.tscn` | tscn | 31,654 | not applicable | Town geometry, colliders, racetrack | MIT, Godot demo repository* |
| `town/model/textures/cement_lossy.webp` | webp | 468,268 | 1024x1024 px | Town geometry, colliders, racetrack | MIT, Godot demo repository* |
| `town/model/textures/grass_lossy.webp` | webp | 512,596 | 1024x1024 px | Town geometry, colliders, racetrack | MIT, Godot demo repository* |
| `town/model/town_model.gltf` | gltf | 99,907 | not applicable | Town geometry, colliders, racetrack | MIT, Godot demo repository* |
| `town/model/town_model0.bin` | bin | 2,554,764 | not applicable | Town geometry, colliders, racetrack | MIT, Godot demo repository* |
| `town/sky_day.tres` | tres | 296 | not applicable | Mood sky | MIT, Godot demo repository* |
| `town/sky_morning.tres` | tres | 260 | not applicable | Mood sky | MIT, Godot demo repository* |
| `town/sky_night.tres` | tres | 259 | not applicable | Mood sky | MIT, Godot demo repository* |
| `town/sky_sunset.tres` | tres | 263 | not applicable | Mood sky | MIT, Godot demo repository* |
| `town/sound/mood_day.ogg` | ogg | 110,838 | 7.64 s | Mood ambience | CC0 (Freesound page checked) |
| `town/sound/mood_night.ogg` | ogg | 135,535 | 10.01 s | Mood ambience | CC0 (Freesound page checked) |
| `town/sound/mood_sunrise.ogg` | ogg | 287,084 | 22.20 s | Mood ambience | CC0 (Freesound page checked) |
| `town/sound/mood_sunset.ogg` | ogg | 260,830 | 19.46 s | Mood ambience | CC0 (Freesound page checked) |
| `town/town_scene.gd` | gd | 4,778 | not applicable | Town scene | MIT, Godot demo repository* |
| `town/town_scene.tscn` | tscn | 18,567 | not applicable | Town scene | MIT, Godot demo repository* |
| `town/tree/Leav_material.tres` | tres | 364 | not applicable | Tree | CC-BY-4.0, Ricardo Sanchez (license.txt) |
| `town/tree/license.txt` | txt | 695 | not applicable | Tree | CC-BY-4.0, Ricardo Sanchez (license.txt) |
| `town/tree/scene.bin` | bin | 44,632 | not applicable | Tree | CC-BY-4.0, Ricardo Sanchez (license.txt) |
| `town/tree/scene.gltf` | gltf | 6,292 | not applicable | Tree | CC-BY-4.0, Ricardo Sanchez (license.txt) |
| `town/tree/textures/Leav_material_baseColor.png` | png | 669,312 | 512x1024 px | Tree | CC-BY-4.0, Ricardo Sanchez (license.txt) |
| `town/tree/textures/tree_material_baseColor.jpeg` | jpeg | 1,175,491 | 1024x1024 px | Tree | CC-BY-4.0, Ricardo Sanchez (license.txt) |
| `town/tree/tree_material.tres` | tres | 334 | not applicable | Tree | CC-BY-4.0, Ricardo Sanchez (license.txt) |
| `town/ui/turbometer.webp` | webp | 9,146 | 256x64 px | Turbo meter | MIT, Godot demo repository* |
| `town/ui/turbometer_background.webp` | webp | 6,554 | 260x68 px | Turbo meter | MIT, Godot demo repository* |

### (root)

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `trucktown.png` | png | 229,687 | 1136x667 px | Menu logo | MIT, Godot demo repository* |

### vehicles

| File | Format | Bytes | Properties | Use | License |
|---|---|---:|---|---|---|
| `vehicles/blob_shadow.png` | png | 607 | 16x16 px | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/car_base.tscn` | tscn | 8,268 | not applicable | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/engine.wav` | wav | 67,522 | 0.77 s | Engine loop | MIT, Godot demo repository* |
| `vehicles/follow_camera.gd` | gd | 3,039 | not applicable | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/honk_1.wav` | wav | 45,778 | 0.52 s | Horn (one per vehicle) | MIT, Godot demo repository* |
| `vehicles/honk_2.wav` | wav | 41,894 | 0.22 s | Horn (one per vehicle) | MIT, Godot demo repository* |
| `vehicles/honk_3.wav` | wav | 35,730 | 0.37 s | Horn (one per vehicle) | MIT, Godot demo repository* |
| `vehicles/impact_1.wav` | wav | 46,756 | 0.53 s | Random impact sound | MIT, Godot demo repository* |
| `vehicles/impact_2.wav` | wav | 62,382 | 0.71 s | Random impact sound | MIT, Godot demo repository* |
| `vehicles/impact_3.wav` | wav | 75,722 | 0.86 s | Random impact sound | MIT, Godot demo repository* |
| `vehicles/impact_4.wav` | wav | 43,324 | 0.49 s | Random impact sound | MIT, Godot demo repository* |
| `vehicles/meshes/meshes.glb` | glb | 46,544 | not applicable | Vehicle meshes | MIT, Godot demo repository* |
| `vehicles/meshes/minivan.res` | res | 11,162 | 140 triangles | Vehicle meshes | MIT, Godot demo repository* |
| `vehicles/meshes/tow_truck.res` | res | 14,245 | 187 triangles | Vehicle meshes | MIT, Godot demo repository* |
| `vehicles/meshes/truck_cab.res` | res | 11,473 | 149 triangles | Vehicle meshes | MIT, Godot demo repository* |
| `vehicles/meshes/truck_trailer.res` | res | 15,631 | 168 triangles | Vehicle meshes | MIT, Godot demo repository* |
| `vehicles/meshes/wheel.res` | res | 13,732 | 240 triangles | Vehicle meshes | MIT, Godot demo repository* |
| `vehicles/particle_smoke.png` | png | 26,441 | 512x512 px | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/tow_truck.tscn` | tscn | 16,071 | not applicable | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/trailer_truck.tscn` | tscn | 29,263 | not applicable | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/truck_trailer.png` | png | 65,088 | 1024x512 px | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/truck_trailer.tres` | tres | 274 | not applicable | Vehicle scenes and effects | MIT, Godot demo repository* |
| `vehicles/vehicle.gd` | gd | 4,777 | not applicable | Vehicle scenes and effects | MIT, Godot demo repository* |

\* No per-file licence statement exists for these. They are identical in origin to the `3d/truck_town` folder of `godotengine/godot-demo-projects`, whose repository root carries the MIT licence. This is a repository-level inference. See [THIRD-PARTY-LICENSES](THIRD-PARTY-LICENSES.md).

## Assets that must be created for V1.0.0

| Asset | Specification | Licence route |
|---|---|---|
| Launcher icon | 192×192 main; 432×432 foreground and background; monochrome optional | Original work by the developer |
| Splash image | Landscape, safe centre area | Original work |
| Touch control glyphs | Steer, gas, brake, boost, horn, lights, camera, reset, pause | Original SVG, or a CC0 pack recorded here on import |
| UI click and confirm sounds | Short OGG or WAV | Original or CC0, recorded here on import |
| Checkpoint and parking markers | Simple unlit meshes built in Godot | Original work |
