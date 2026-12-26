# Vehicles
## Current values (from scene files)
| Property | Mini Van | Trailer Truck | Tow Truck |
|---|---|---|---|
| Body mass | 40 kg (engine default for VehicleBody3D; confirm) | 40 + trailer 40 | 40 + towed car 10 |
| engine_force_value | 40 (script default) | 40 | 40 |
| Wheel radius m | 0.25 | 0.23; trailer 0.1/0.23 | 0.18 |
| Suspension stiffness / travel | 40 / 2.0 | 28 / default | 30 / default |
| Friction slip, roll influence | 1.0, 0.4 | 1.0, 0.4 | 1.0, 0.4 |
| Drive / steering wheels | 4 / front 2 | 4 / front 2 | 4 / front 2 |
| Collision | one box 0.95×1.0×2.33 | 3 cab + 2 trailer boxes | box 1.18×0.70×2.24 |
| Camera distance / height | 4–5 / 1.25 | 5–7 / 2.5 | 5–7 / 1.75 |
| Horn | honk_2 | honk_3 | honk_1 |
| Engine sound | engine.wav | same | same |

## V1.0.0 targets (proposed, to tune)
| Property | Van | Trailer | Tow |
|---|---|---|---|
| Character | nimble | slow, wide turns | steady, swinging load |
| Top speed km/h (forward cap) | 60 | 45 | 50 |
| 0–30 km/h s | 4 | 7 | 6 |
| Steering limit rad | 0.45 | 0.38 | 0.40 |
| Braking strength (tune) | 1.0 | 1.4 | 1.2 |
| Engine pitch base | 1.0 | 0.8 | 0.9 |
| Interior camera | existing marker | existing marker | existing marker |

Turning radius is measured after tuning (full lock at 3 m/s) and recorded in [PROJECT-STATUS](../PROJECT-STATUS.md).

## Count
3 committed. A pickup and a compact car from Kenney Car Kit are **candidates** (P2): no such assets are in the project, and their style may not match.

## Customization
V1.0.0: body paint from a fixed palette, only if the body material surface can be overridden without recolouring glass and tyres (verify per mesh first; otherwise defer). Wheels, decals, accessories, interior and performance upgrades: FUTURE, no assets.
