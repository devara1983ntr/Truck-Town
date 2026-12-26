# Gameplay Logic
One run has a `run_id`, state, elapsed physics time (not wall clock), condition 0–100, reset count and checkpoint index. Timer advances only in `Active`. Out of order gates are ignored. Reset returns to the last passed gate. Scores: [GAME-BALANCING](../design/GAME-BALANCING.md). State chart: [MISSION-LOGIC](../design/MISSION-LOGIC.md).
