# Missions
18 jobs in 3 chapters. Coordinates, time limits and star thresholds are authored in the editor during T-09 and tuned from real runs; none are invented here.

| ID | Name | Type | Vehicle | Objective |
|---|---|---|---|---|
| M01 | First Drive | tutorial | Van | complete 6 control steps |
| M02 | Corner Shop Run | delivery | Van | 3 drop-offs |
| M03 | Square Parking | parking | Van | 1 bay, hold 2 s |
| M04 | Cone Lane | precision | Van | 8 gates, ≤3 cone hits |
| M05 | Hill Delivery | delivery | Van | climb, 2 drops |
| M06 | Ramp Road | handling | Van | cross 2 ramps upright |
| M07 | Meet the Trailer | precision | Trailer | 6 wide gates |
| M08 | Long Turn | handling | Trailer | loop without clipping posts |
| M09 | Depot Drop | transport | Trailer | cargo ≥60 % |
| M10 | Reverse Bay | parking | Trailer | reverse into bay |
| M11 | Across Town | transport | Trailer | 3 stops |
| M12 | Night Freight | transport | Trailer | Night mood, cargo ≥70 % |
| M13 | Meet the Tow | tow | Tow | move towed car 100 m |
| M14 | Gentle Tow | tow | Tow | deliver, ≤2 impacts |
| M15 | Tight Recovery | tow | Tow | narrow route |
| M16 | Hill Recovery | tow | Tow | downhill control |
| M17 | Track Recovery | tow | Tow | racetrack route |
| M18 | Final Shift | mixed | Tow | park then deliver |

Each job is a `MissionData` resource: id, title key, briefing key, level, spawn marker, vehicle, mood, objective list, time limit (0 = none), star thresholds, prerequisite, reward.

**Tow note:** the towed car is permanently chained in the existing scene. Jobs move an already-hitched car; hooking and unhooking are FUTURE.
