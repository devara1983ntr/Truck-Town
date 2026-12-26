# Conditional Logic
| IF | THEN |
|---|---|
| vehicle locked | card disabled, show unlocking job; launch refused |
| job locked | launch refused |
| job completed again | keep best stars, score, time; no duplicate unlock or achievement |
| boost meter ≤0 | boost off; never negative |
| reset requested | restore rig at last checkpoint, zero velocity, +5 s |
| app paused or focus lost | release inputs, pause run, mute, save settings |
| returning to menu | free GameSession; no gameplay node remains |
| save write fails | keep previous file, keep state in memory, show banner, retry at next save point |
| setting out of range | clamp to default range |
| mood Sunset/Night | lamps and headlights on |
| renderer not Forward+ | hide SDFGI |
| no vibrator or haptics off | skip vibration |
| controller disconnected in play | release inputs and pause |
