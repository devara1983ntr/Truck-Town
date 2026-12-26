# Mission Logic
```mermaid
stateDiagram-v2
  [*] --> Briefing
  Briefing --> Countdown: Start
  Countdown --> Active: 3 s
  Active --> Paused
  Paused --> Active: resume via countdown
  Paused --> [*]: quit (no progress written)
  Active --> Completed: all objectives
  Active --> Failed: condition 0 or time out
  Completed --> Results
  Failed --> Results
  Results --> Briefing: retry
```
- Triggers accept only the tractor body in group `player_vehicle`; trailer and towed car are checked separately where an objective needs them.
- Completion is latched: the first transition out of `Active` wins; progress is written once per run id.
- A parking bay completes when all required bodies are inside, speed <0.2 m/s for 2 s.
- If completion and timeout occur in the same physics tick, completion wins.
