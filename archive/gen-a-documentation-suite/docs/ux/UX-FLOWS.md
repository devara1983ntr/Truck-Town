# UX Flows
## Application
```mermaid
flowchart LR
  Splash --> Load --> Recovery{save valid?}
  Recovery -- no --> S25[Save Recovery] --> Menu
  Recovery -- yes --> Menu
  Menu --> Mode --> Jobs --> Vehicle --> Brief --> Loading --> Play --> Results
  Results --> Jobs
```
## Main menu
```mermaid
flowchart TD
  Menu --> Play & Garage & Records & Settings & About
  Menu -->|Back| Exit{Exit?}
```
## Vehicle and job selection
```mermaid
flowchart TD
  Garage --> V[Vehicle list] --> D[Details] --> Paint
  Career --> C[Chapter] --> J{unlocked?}
  J -- yes --> Brief
  J -- no --> Hint[Show prerequisite]
```
## Level progression
```mermaid
flowchart LR
  M01-->M06-->T[Trailer unlocked]-->M12-->W[Tow unlocked]-->M18
  M06-->TT[Time Trial]
```
## Gameplay, pause, end
```mermaid
sequenceDiagram
  Player->>HUD: pause
  HUD->>Game: release inputs, pause tree
  Player->>Pause: resume
  Pause->>Game: countdown, unpause
  Game->>Results: completed or failed
  Results->>SaveService: write once
```
## Save and load
```mermaid
flowchart TD
  L[load save.json] -->|valid| Use
  L -->|missing| New[defaults]
  L -->|invalid| B[try save.bak] -->|valid| Use
  B -->|invalid| S25
  Change --> Tmp[write tmp] --> Check[re-read] --> Bak[current to bak] --> Ren[tmp to save]
```
