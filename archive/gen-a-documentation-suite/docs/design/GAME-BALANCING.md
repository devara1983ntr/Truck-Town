# Game Balancing
Starting values, to be tuned on device; they are not measured results.
| Parameter | Start |
|---|---|
| Cargo damage per impact | 10 % (minimum 0.5 s between impacts) |
| Impact threshold | speed change >1 m/s per physics tick (existing) |
| Reset penalty | +5 s |
| Gate missed (Time Trial) | must return; no skip |
| Cone hit | +2 s |
| Target time | 1.25 × developer median of 5 clean runs |
| Gold / silver / bronze | 1.05 / 1.20 / 1.45 × that median |

Score = 1000 + max(0, target − time)×10 + condition×5 − resets×100, floor 0.
