# Android Graphics
## Current settings
| Setting | Value | Mobile override |
|---|---|---|
| Renderer | not set in project | engine default on mobile is the Mobile renderer |
| Directional shadow size | 8192 | none in file; engine's built-in `.mobile` default applies (verify in editor) |
| Soft shadow quality | 3 | 1 |
| Positional atlas | 2048 | 1024 |
| MSAA 3D | 2× index (4×) | 0 |
| 3D scale | 1.0 | 0.67 |
| Anisotropy / mip bias | 4 / −0.5 | — |
| Texture compression | ETC2/ASTC import on | — |

SDFGI is Forward+ only, so it is unavailable with the Mobile renderer.

## Selection
Start with **Mobile**. Measure L1 at Night on the weakest device. Choose **Compatibility** as primary if Mobile fails to start or misses the budget while Compatibility meets it; the project already has Compatibility lighting compensation. Check the Mobile renderer's per-mesh light limits against the 10 lamps on the town meshes.

## Presets (starting values)
| | Low | Balanced | High |
|---|---|---|---|
| 3D scale | 0.55 | 0.67 | 0.85 |
| MSAA | off | off | 2× |
| Directional shadow | 1024 | 2048 | 4096 |
| Soft shadow | hard | low | medium |
| Lamp shadows | off | off | on |
| Headlight shadows | off | on | on |
| Exhaust particles | 40 | 80 | 125 |
| Glow | off | on | on |
| Draw distance | camera far 150 | 250 | 400 |

Each row is applied by `GraphicsSettings.apply()` and verified by a test. LOD uses Godot's automatic mesh LOD threshold. Texture filtering and reflections are not preset options.
