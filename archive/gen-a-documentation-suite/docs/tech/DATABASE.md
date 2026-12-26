# Data Model
No database server. Read-only game data are `.tres` resources in the package; player data is one JSON file.

| File | Content |
|---|---|
| `user://save.json` | progress, settings, statistics |
| `user://save.bak` | previous valid save |
| `user://save.tmp` | in-progress write |
| `user://logs/` | engine log |

```json
{"schema":1,
 "settings":{"audio":{},"graphics":{},"controls":{},"accessibility":{},"speed_unit":"kmh","language":"en"},
 "progress":{"jobs":{},"vehicles":["van"],"paint":{},"achievements":[]},
 "stats":{"distance_m":0,"jobs_completed":0,"resets":0},
 "records":{}}
```
This shows the new-install state, not sample progress. `jobs[id] = {stars, score, time_ms}`; `records[route:vehicle] = time_ms`.
