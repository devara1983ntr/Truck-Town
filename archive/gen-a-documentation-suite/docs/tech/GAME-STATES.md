# Game States
```mermaid
stateDiagram-v2
  [*] --> Boot
  Boot --> Menu
  Menu --> Loading
  Loading --> Playing
  Loading --> Menu: load error
  Playing --> Paused
  Paused --> Playing
  Playing --> Results
  Results --> Loading: retry or next
  Results --> Menu
  Paused --> Menu: quit
```
Only AppFlow changes state. Illegal transitions are logged and ignored. `Paused` sets `get_tree().paused`; UI uses `PROCESS_MODE_WHEN_PAUSED`.
