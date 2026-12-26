# Requirements Traceability
Requirement → Screen → Script → Task → Test. Scene, resource, logic and acceptance criteria are in the matching [FEATURES](design/FEATURES.md) entry.

| Req | Feature | Screen | Script | Component | Task | Test | Risk | Priority |
|---|---|---|---|---|---|---|---|---|
| F-01 | Braking | S10 | `vehicles/vehicle.gd` | modify existing | T-05 | TC-VEH-2 | high | P0 |
| F-02 | Direction selector D/R | S10 | `input/drive_input.gd` | new | T-05 | TC-VEH-2 | high | P0 |
| F-03 | Speed-sensitive steering | S10 | `vehicles/vehicle.gd` | modify existing | T-05 | TC-VEH-3 | high | P0 |
| F-04 | Per-vehicle tuning data | S05 | `data/vehicle_data.gd` | new | T-06 | TC-VEH-2 | normal | P0 |
| F-05 | Vehicle speed cap | S10 | `vehicles/vehicle.gd` | modify existing | T-06 | TC-VEH-2 | normal | P0 |
| F-06 | Boost rules | S10 | `vehicles/vehicle.gd` | modify existing | T-05 | TC-VEH-4 | high | P0 |
| F-07 | Vehicle reset | S11 | `game/game_session.gd` | new | T-07 | TC-VEH-5 | high | P0 |
| F-08 | Rollover detection | S10 | `game/game_session.gd` | new | T-07 | TC-VEH-5 | high | P0 |
| F-09 | Out-of-bounds recovery | S10 | `game/game_session.gd` | new | T-07 | TC-VEH-5 | high | P0 |
| F-10 | Street lamp fix | S10 | `town/town_scene.gd` | modify existing | T-03 | TC-ENV-1 | normal | P0 |
| F-11 | Ambience fix | S10 | `town/town_scene.gd` | modify existing | T-03 | TC-AUD-1 | normal | P0 |
| F-12 | Multi-touch driving HUD | S10 | `input/touch_drive_source.gd` | new | T-12 | TC-CTL-1 | high | P0 |
| F-13 | Stale-input guard | S10 | `input/drive_input.gd` | new | T-04 | TC-CTL-2 | normal | P0 |
| F-14 | Steering slider | S15 | `input/touch_drive_source.gd` | new | T-13 | TC-CTL-3 | normal | P1 |
| F-15 | Steering wheel | S15 | `input/touch_drive_source.gd` | new | T-13 | TC-CTL-3 | normal | P1 |
| F-16 | Mirrored layout | S15 | `ui/hud/hud.gd` | new | T-13 | TC-UI-2 | normal | P0 |
| F-17 | Control size and opacity | S15 | `ui/hud/hud.gd` | new | T-13 | TC-UI-2 | normal | P0 |
| F-18 | Movable controls editor | S15 | `ui/hud/layout_editor.gd` | new | T-13 | TC-CTL-3 | normal | P1 |
| F-19 | Camera orbit, zoom, recentre | S10 | `vehicles/follow_camera.gd` | modify existing | T-14 | TC-CTL-3 | normal | P1 |
| F-20 | Camera FOV fix | S10 | `vehicles/follow_camera.gd` | modify existing | T-03 | TC-CAM-1 | normal | P0 |
| F-21 | Camera obstacle avoidance | S10 | `vehicles/follow_camera.gd` | modify existing | T-14 | TC-CAM-1 | normal | P1 |
| F-22 | Safe-area layout | S10 | `app/app_flow.gd` | new | T-15 | TC-UI-2 | normal | P0 |
| F-23 | Android Back handling | S23 | `app/app_flow.gd` | new | T-16 | TC-UI-1 | normal | P0 |
| F-24 | Pause and countdown resume | S11 | `app/app_flow.gd` | new | T-16 | TC-UI-1 | normal | P0 |
| F-25 | Lifecycle auto-pause | S11 | `app/app_flow.gd` | new | T-16 | TC-CTL-2 | normal | P0 |
| F-26 | Versioned local save | S21 | `app/save_service.gd` | new | T-08 | TC-SAV-1 | normal | P0 |
| F-27 | Backup and recovery | S25 | `app/save_service.gd` | new | T-08 | TC-SAV-2 | normal | P0 |
| F-28 | Settings persistence | S12 | `app/save_service.gd` | new | T-08 | TC-SAV-1 | normal | P0 |
| F-29 | Data reset | S12 | `app/save_service.gd` | new | T-08 | TC-SAV-1 | normal | P1 |
| F-30 | Mission controller | S09 | `game/mission_controller.gd` | new | T-09 | TC-MIS-1 | normal | P0 |
| F-31 | Checkpoints and arrow | S10 | `game/checkpoint.gd` | new | T-09 | TC-MIS-1 | normal | P0 |
| F-32 | Parking bays | S10 | `game/parking_bay.gd` | new | T-09 | TC-MIS-1 | normal | P0 |
| F-33 | Cargo condition | S10 | `game/mission_controller.gd` | new | T-09 | TC-MIS-2 | normal | P0 |
| F-34 | 18 career jobs | S08 | `data/missions` | new | T-10 | TC-MIS-1 | normal | P0 |
| F-35 | Star scoring | S17 | `game/mission_controller.gd` | new | T-09 | TC-MIS-3 | normal | P0 |
| F-36 | Unlock progression | S08 | `app/save_service.gd` | new | T-20 | TC-MIS-1 | normal | P0 |
| F-37 | Free Drive | S07 | `game/game_session.gd` | new | T-10 | TC-VEH-1 | normal | P0 |
| F-38 | Time Trial | S19 | `game/mission_controller.gd` | new | T-11 | TC-MIS-3 | normal | P1 |
| F-39 | Tutorial | S22 | `ui/hud/tutorial.gd` | new | T-19 | TC-MIS-1 | normal | P0 |
| F-40 | Main menu and navigator | S03 | `app/app_flow.gd` | new | T-17 | TC-UI-1 | normal | P0 |
| F-41 | Theme and components | S03 | `ui/theme` | new | T-17 | TC-UI-2 | normal | P0 |
| F-42 | Threaded loading with progress | S02 | `app/app_flow.gd` | new | T-17 | TC-ERR-1 | normal | P0 |
| F-43 | Error dialogs | S23 | `app/app_flow.gd` | new | T-17 | TC-ERR-1 | normal | P0 |
| F-44 | Achievements | S20 | `app/save_service.gd` | new | T-21 | TC-MIS-1 | normal | P1 |
| F-45 | Statistics and records | S21 | `app/save_service.gd` | new | T-21 | TC-SAV-1 | normal | P1 |
| F-46 | Paint colours | S06 | `vehicles/vehicle.gd` | modify existing | T-22 | TC-SAV-1 | normal | P1 |
| F-47 | Separate volume sliders | S13 | `ui/screens/audio_settings.gd` | new | T-23 | TC-AUD-1 | normal | P0 |
| F-48 | UI and result sounds | S17 | `app/app_flow.gd` | new | T-23 | TC-AUD-1 | normal | P1 |
| F-49 | Optional haptics | S16 | `app/app_flow.gd` | new | T-23 | TC-AUD-1 | normal | P0 |
| F-50 | Graphics presets | S14 | `app/graphics_settings.gd` | new | T-24 | TC-PERF-1 | high | P0 |
| F-51 | 30/60 fps cap | S14 | `app/graphics_settings.gd` | new | T-24 | TC-PERF-2 | high | P0 |
| F-52 | Reduced motion | S16 | `app/save_service.gd` | new | T-18 | TC-UI-2 | normal | P0 |
| F-53 | Large text and high-contrast HUD | S16 | `ui/theme` | new | T-18 | TC-UI-2 | normal | P1 |
| F-54 | English and Hindi | S16 | `ui/translations.csv` | new | T-18 | TC-UI-2 | normal | P1 |
| F-55 | About and licences | S26 | `ui/screens/about.gd` | new | T-25 | TC-UI-1 | normal | P0 |
| F-56 | Depot Yard level | S08 | `game/levels` | new | T-26 | TC-PERF-1 | normal | P2 |
| F-57 | Additional vehicles | S04 | `vehicles` | modify existing | T-26 | TC-VEH-1 | normal | FUTURE |
| F-58 | Traffic AI | S10 | `game` | new | T-26 | TC-PERF-1 | normal | FUTURE |
