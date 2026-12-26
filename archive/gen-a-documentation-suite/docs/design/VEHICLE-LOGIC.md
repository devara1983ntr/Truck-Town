# Vehicle Logic
```mermaid
stateDiagram-v2
  [*] --> Parked
  Parked --> Forward: throttle and gear D
  Parked --> Reverse: throttle and gear R
  Forward --> Parked: speed below 0.2 and no input
  Reverse --> Parked: speed below 0.2 and no input
  Forward --> Overturned: tilted 2 s
  Reverse --> Overturned: tilted 2 s
  Overturned --> Parked: reset
```
| Condition | Result |
|---|---|
| brake > 0 | engine force 0, apply brake × strength |
| gear change while speed > 0.5 m/s | rejected with HUD flash |
| keyboard/pad "reverse" while moving forward | brake; below 0.5 m/s engage R |
| boost held, meter > 0, wheels ≥2 | boost; drain 3/s; clamp at 0 |
| boost not held | refill 1/s, clamp at 10 |
| paused or not Active | inputs released; brake held |
