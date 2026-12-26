# Scene Architecture
## Current
```mermaid
flowchart TD
  root --> CarSelect
  root --> TownScene
  TownScene --> WorldEnvironment & Light & Lamps & InstancePos & TownModel & GameUI & CarUI & Touch
  InstancePos --> car --> Body
  Body --> Wheels & CameraBase & Sounds & Headlights & Markers
```
## Target
```mermaid
flowchart TD
  Main --> ScreenLayer & ModalLayer & World
  World --> GameSession
  GameSession --> Level & Vehicle & HUD & MissionController
```
`vehicle.gd` looks up `headlight` and `car` groups globally; keep exactly one player vehicle alive. The towed car must not join `car`.
