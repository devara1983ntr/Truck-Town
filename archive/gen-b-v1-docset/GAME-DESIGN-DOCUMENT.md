# Game design

## Concept
Short offline driving jobs in a small, hilly, multi-level town. Skill comes from vehicle weight, narrow bridges and slopes.

## Loop
Menu → choose job, time of day, truck → drive → gold ring marks the target → result and best time → retry or menu.

## Vehicles (mass, suspension and shapes unchanged from the source)
| | top speed m/s | reverse | steering lock rad | brake | handbrake |
|---|---|---|---|---|---|
| MiniVan | 22 | 7 | 0.44 | 0.4 | 0.9 |
| Trailer Truck (jointed trailer; launch force cap 180 for hills) | 16 | 5 | 0.50 | 0.55 | 1.2 |
| Tow Truck (permanently tows a small car) | 19 | 6 | 0.44 | 0.25 | 0.6 |
Steering lock reduces above 4 m/s, down to half at top speed. Turbo: 400 N while the meter lasts.

## Jobs (scripts/jobs.gd)
Town Loop (6 gates, 90 s), West Sprint (3 gates, 50 s), Plaza Delivery (150 s), West Side Delivery (120 s),
Plaza Parking (90 s), South Yard Parking (60 s). Gates: drive within 4.5 m. Zones: within 3.2 m, under 0.6 m/s, for 1 s.
Fail: time runs out. Restart from pause or result screen. Reward: best time per job and vehicle. No unlocks, currency or achievements.
Parking does not check the vehicle's heading.

## Environment, cameras, audio
Sunrise, Day, Sunset, Night (sun, sky, fog, ambience; headlights and 10 lamps on at Sunset and Night).
Exterior chase (lifts when a wall is behind), interior, top-down. Engine pitch follows speed; horn; impacts; vibration.

## Not in 1.0.0
Traffic, pedestrians, damage, weather, music, hooking new cars, extra vehicles or maps, localisation.
