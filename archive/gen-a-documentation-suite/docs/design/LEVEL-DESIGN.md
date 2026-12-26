# Level Design
## L1 Hillside Town (existing, P0)
| Aspect | Specification |
|---|---|
| Concept | compact hillside town with houses and a racetrack |
| Terrain, roads | existing `town_model.gltf`, ramps, racetrack, huge tyre |
| Traffic | none |
| Vegetation, lighting | 5 trees, 10 lamps, 4 moods |
| Weather, audio | clear only; mood ambience |
| Navigation | ordered checkpoints and arrow; no navmesh |
| Spawns | existing `InstancePos` plus authored `Marker3D` points |
| Boundaries | kill plane below the lowest terrain and Area3D edge volumes that trigger reset |
| Budget | see [ANDROID-PERFORMANCE](../android/ANDROID-PERFORMANCE.md) |
| Completion | per job |

## L2 Depot Yard (P1)
Flat industrial yard for trailer parking and tow practice, built from Kenney City Kit Roads and Industrial (CC0) after a scale and style test. Ships only if L1 meets its performance budget. Until then M09 and M10 use bays in L1.

Highway, mountain, countryside, construction, off-road and parking complex are FUTURE.
