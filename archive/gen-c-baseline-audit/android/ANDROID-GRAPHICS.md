# Android Graphics

## 1. Effective configuration today

| Setting | Android value |
|---|---|
| Renderer | **Mobile** (Godot default; project does not override) |
| 3D resolution scale | 0.67 |
| MSAA | Off |
| Directional shadow | 2048 (engine `.mobile` default overrides the project's 8192) |
| Positional shadow atlas | 1024 |
| Soft shadow quality | 1 |
| Lamps | 10 shadow-casting omni lights |
| SDFGI | Unavailable on Mobile; checkbox hidden |

## 2. Renderer decision

Keep **Mobile** and measure. Forward+ is not intended for Android phones. Test **Compatibility** on a weak device as an alternative; the town script already has a lighting workaround for it. Switch only on recorded evidence.

## 3. Lamp light risk (G-21)

Mobile applies at most 8 omni lights per mesh. All 10 lamps are within range of the grass, road and outer ground meshes, so at least two cannot light any one of them. Options in order of preference:

1. Split ground and road meshes into tiles (also improves culling).
2. Bake static lamps with LightmapGI.
3. Reduce lamp range so fewer overlap.

Confirm the symptom on a device first. Independently, disable lamp shadows on Low and Medium: ten shadowed omni lights are expensive.

## 4. Presets (proposed; values to be validated)

| Setting | Low | Medium (default) | High |
|---|---|---|---|
| 3D scale | 0.55 | 0.70 | 0.85 |
| MSAA | Off | Off | 2× |
| Sun shadow | Off, blob shadow only | On, 60 m, 2048 | On, 80 m, 2048 |
| Lamp shadows | Off | Off | On, nearest 4 |
| Headlight shadows | Off | Off | On |
| Glow | Off | On | On |
| Smoke particles | 30 | 60 | 125 |
| Frame cap | 30 | 60 | 60 |

Apply through viewport properties, light nodes, `Environment` and `RenderingServer`. There is no runtime texture-quality level, so none is offered.

## 5. Mood review on device

For each mood check sky, shadow direction, readability of the road and HUD, headlight cones, lamp pools, fog and banding. Record screenshots with device and preset.

## 6. Visual checklist

No missing textures or magenta materials; no z-fighting on road layers; tree alpha edges acceptable; colliders match visible walls; rig wheels touch the ground.
