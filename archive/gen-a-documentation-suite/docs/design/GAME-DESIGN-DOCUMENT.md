# Game Design Document
## Core loop
Pick a job → pick an allowed vehicle → drive to markers → finish → score and stars → unlock the next job or a paint colour.

## Player and session
Casual mobile player; one job takes 1–4 minutes.

## Components
[GAME-MODES](GAME-MODES.md), [MISSIONS](MISSIONS.md), [LEVEL-DESIGN](LEVEL-DESIGN.md), [VEHICLES](VEHICLES.md), [PROGRESSION](PROGRESSION.md), [REWARDS-AND-ACHIEVEMENTS](REWARDS-AND-ACHIEVEMENTS.md), [GAME-BALANCING](GAME-BALANCING.md), [GAMEPLAY](GAMEPLAY.md).

## System decisions
| System | V1.0.0 | Reason |
|---|---|---|
| Checkpoints, scoring, missions | Yes | core loop |
| Pause, settings, save, tutorial | Yes | required product behaviour |
| Vehicle reset and rollover recovery | Yes | prevents soft lock |
| Day/night selection | Yes (selection), no time-of-day progression | exists |
| Static road signs and cones | Yes | mission readability |
| Haptics, gamepad | Yes | exists partly |
| Cargo condition (impact count) | Yes | gives collisions meaning |
| Visual damage, weather | Later | no assets; mobile cost |
| Traffic AI and signals | Later | no road graph or car AI |
| Pedestrians | No | safety of content and cost |
| Fuel | No | adds waiting, not play |
