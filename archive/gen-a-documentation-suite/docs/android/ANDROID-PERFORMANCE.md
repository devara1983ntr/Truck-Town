# Android Performance
No Android measurement exists. Targets are goals to validate.
| Tier (assigned after testing) | Goal | Frame time p95 |
|---|---|---|
| Entry | stable 30 fps, Low | ≤ 36 ms |
| Mid | 30 or 60 selectable, Balanced | ≤ 36 / 19 ms |
| High | 60 fps, High | ≤ 19 ms |

Provisional budgets: physics ≤4 ms per frame; draw calls ≤300; visible triangles ≤150k; process memory ≤600 MB; package ≤100 MB. Record CPU, GPU, draw calls, memory, load time, temperature and battery drop over 20 minutes.

Investigate in order: lamp and headlight shadows, directional shadow size, 3D scale, decals, particles, 120 Hz physics, town collision meshes. Thermal: default 30 fps cap on entry devices; low-power mode in menus; nothing runs when backgrounded.
