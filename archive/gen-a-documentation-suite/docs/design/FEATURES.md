# Feature Inventory
58 features; 30 marked advanced; 24 gesture behaviours in [GESTURES](../ux/GESTURES.md); 12 player-facing tools. P0 = required, P1 = in 1.0.0 if its tests pass, P2 = optional, FUTURE = not in 1.0.0. Performance budgets: [ANDROID-PERFORMANCE](../android/ANDROID-PERFORMANCE.md).

## Player-facing tools
| Tool | Screen |
|---|---|
| input test screen | S15 |
| layout editor | S15 |
| FPS and frame-time readout | S14 |
| graphics preset selector | S14 |
| frame cap selector | S14 |
| control size/opacity tuner | S15 |
| haptic test button | S16 |
| audio mixer with preview | S13 |
| save data reset and recovery | S12 |
| version and device info with copy | S26 |
| speed unit selector | S12 |
| tutorial replay | S15 |

## F-01 Braking (advanced)
- **Purpose / benefit:** stop safely
- **Functional requirement:** brake input applies brake force
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `vehicles/vehicle.gd` · **Resources:** VehicleData
- **Depends on:** T-05 · **Condition / errors:** overrides throttle; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-VEH-2 · **Priority:** P0
- **Accept when:** brake input applies brake force, overrides throttle, and TC-VEH-2 passes on an Android device

## F-02 Direction selector D/R (advanced)
- **Purpose / benefit:** predictable reversing
- **Functional requirement:** change only below 0.5 m/s
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `input/drive_input.gd` · **Resources:** VehicleData
- **Depends on:** T-05 · **Condition / errors:** reject while moving; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-VEH-2 · **Priority:** P0
- **Accept when:** change only below 0.5 m/s, reject while moving, and TC-VEH-2 passes on an Android device

## F-03 Speed-sensitive steering (advanced)
- **Purpose / benefit:** control at speed
- **Functional requirement:** limit falls with speed
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `vehicles/vehicle.gd` · **Resources:** VehicleData
- **Depends on:** T-05 · **Condition / errors:** clamped factor; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-VEH-3 · **Priority:** P0
- **Accept when:** limit falls with speed, clamped factor, and TC-VEH-3 passes on an Android device

## F-04 Per-vehicle tuning data (advanced)
- **Purpose / benefit:** distinct handling
- **Functional requirement:** VehicleData resource per rig
- **Scenes:** ui/screens (see SCREENS); screen S05 · **Script:** `data/vehicle_data.gd` · **Resources:** VehicleData
- **Depends on:** T-06 · **Condition / errors:** reject missing fields; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S05 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-VEH-2 · **Priority:** P0
- **Accept when:** VehicleData resource per rig, reject missing fields, and TC-VEH-2 passes on an Android device

## F-05 Vehicle speed cap
- **Purpose / benefit:** fairness and control
- **Functional requirement:** fade force near cap
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `vehicles/vehicle.gd` · **Resources:** VehicleData
- **Depends on:** T-06 · **Condition / errors:** cap > 0; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-VEH-2 · **Priority:** P0
- **Accept when:** fade force near cap, cap > 0, and TC-VEH-2 passes on an Android device

## F-06 Boost rules (advanced)
- **Purpose / benefit:** readable resource
- **Functional requirement:** drain, refill, contact check
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `vehicles/vehicle.gd` · **Resources:** VehicleData
- **Depends on:** T-05 · **Condition / errors:** never below 0; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-VEH-4 · **Priority:** P0
- **Accept when:** drain, refill, contact check, never below 0, and TC-VEH-4 passes on an Android device

## F-07 Vehicle reset (advanced)
- **Purpose / benefit:** no soft lock
- **Functional requirement:** restore rig at checkpoint
- **Scenes:** ui/screens (see SCREENS); screen S11 · **Script:** `game/game_session.gd` · **Resources:** Theme, project settings
- **Depends on:** T-07 · **Condition / errors:** re-instance jointed rigs; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S11 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-VEH-5 · **Priority:** P0
- **Accept when:** restore rig at checkpoint, re-instance jointed rigs, and TC-VEH-5 passes on an Android device

## F-08 Rollover detection (advanced)
- **Purpose / benefit:** offer help
- **Functional requirement:** tilt for 2 s shows prompt
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `game/game_session.gd` · **Resources:** Theme, project settings
- **Depends on:** T-07 · **Condition / errors:** ignore brief jumps; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-VEH-5 · **Priority:** P0
- **Accept when:** tilt for 2 s shows prompt, ignore brief jumps, and TC-VEH-5 passes on an Android device

## F-09 Out-of-bounds recovery
- **Purpose / benefit:** no falling forever
- **Functional requirement:** kill volume resets
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `game/game_session.gd` · **Resources:** Theme, project settings
- **Depends on:** T-07 · **Condition / errors:** once per entry; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-VEH-5 · **Priority:** P0
- **Accept when:** kill volume resets, once per entry, and TC-VEH-5 passes on an Android device

## F-10 Street lamp fix
- **Purpose / benefit:** night visibility
- **Functional requirement:** lamps follow mood
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `town/town_scene.gd` · **Resources:** Theme, project settings
- **Depends on:** T-03 · **Condition / errors:** all moods; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-ENV-1 · **Priority:** P0
- **Accept when:** lamps follow mood, all moods, and TC-ENV-1 passes on an Android device

## F-11 Ambience fix
- **Purpose / benefit:** atmosphere
- **Functional requirement:** ambience plays on load
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `town/town_scene.gd` · **Resources:** Theme, project settings
- **Depends on:** T-03 · **Condition / errors:** replay after stream change; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-AUD-1 · **Priority:** P0
- **Accept when:** ambience plays on load, replay after stream change, and TC-AUD-1 passes on an Android device

## F-12 Multi-touch driving HUD (advanced)
- **Purpose / benefit:** full phone control
- **Functional requirement:** gas, brake, steer, D/R, boost, horn
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `input/touch_drive_source.gd` · **Resources:** Theme, project settings
- **Depends on:** T-12 · **Condition / errors:** release on cancel; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-CTL-1 · **Priority:** P0
- **Accept when:** gas, brake, steer, D/R, boost, horn, release on cancel, and TC-CTL-1 passes on an Android device

## F-13 Stale-input guard (advanced)
- **Purpose / benefit:** safety
- **Functional requirement:** release_all on interruptions
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `input/drive_input.gd` · **Resources:** Theme, project settings
- **Depends on:** T-04 · **Condition / errors:** all interruption events; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-CTL-2 · **Priority:** P0
- **Accept when:** release_all on interruptions, all interruption events, and TC-CTL-2 passes on an Android device

## F-14 Steering slider (advanced)
- **Purpose / benefit:** analog steering
- **Functional requirement:** horizontal drag
- **Scenes:** ui/screens (see SCREENS); screen S15 · **Script:** `input/touch_drive_source.gd` · **Resources:** Theme, project settings
- **Depends on:** T-13 · **Condition / errors:** hide until passing; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S15 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-CTL-3 · **Priority:** P1
- **Accept when:** horizontal drag, hide until passing, and TC-CTL-3 passes on an Android device

## F-15 Steering wheel (advanced)
- **Purpose / benefit:** familiar analog
- **Functional requirement:** circular drag
- **Scenes:** ui/screens (see SCREENS); screen S15 · **Script:** `input/touch_drive_source.gd` · **Resources:** Theme, project settings
- **Depends on:** T-13 · **Condition / errors:** hide until passing; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S15 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-CTL-3 · **Priority:** P1
- **Accept when:** circular drag, hide until passing, and TC-CTL-3 passes on an Android device

## F-16 Mirrored layout
- **Purpose / benefit:** left-handed use
- **Functional requirement:** swap sides
- **Scenes:** ui/screens (see SCREENS); screen S15 · **Script:** `ui/hud/hud.gd` · **Resources:** Theme, project settings
- **Depends on:** T-13 · **Condition / errors:** persisted; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S15 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-2 · **Priority:** P0
- **Accept when:** swap sides, persisted, and TC-UI-2 passes on an Android device

## F-17 Control size and opacity
- **Purpose / benefit:** comfort
- **Functional requirement:** sliders apply live
- **Scenes:** ui/screens (see SCREENS); screen S15 · **Script:** `ui/hud/hud.gd` · **Resources:** Theme, project settings
- **Depends on:** T-13 · **Condition / errors:** clamped; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S15 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-2 · **Priority:** P0
- **Accept when:** sliders apply live, clamped, and TC-UI-2 passes on an Android device

## F-18 Movable controls editor (advanced)
- **Purpose / benefit:** personal reach
- **Functional requirement:** drag, save, reset
- **Scenes:** ui/screens (see SCREENS); screen S15 · **Script:** `ui/hud/layout_editor.gd` · **Resources:** Theme, project settings
- **Depends on:** T-13 · **Condition / errors:** no overlap, keep inside safe area; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S15 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-CTL-3 · **Priority:** P1
- **Accept when:** drag, save, reset, no overlap, keep inside safe area, and TC-CTL-3 passes on an Android device

## F-19 Camera orbit, zoom, recentre (advanced)
- **Purpose / benefit:** look around
- **Functional requirement:** gestures G16-G18
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `vehicles/follow_camera.gd` · **Resources:** Theme, project settings
- **Depends on:** T-14 · **Condition / errors:** ignore control fingers; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-CTL-3 · **Priority:** P1
- **Accept when:** gestures G16-G18, ignore control fingers, and TC-CTL-3 passes on an Android device

## F-20 Camera FOV fix
- **Purpose / benefit:** consistent feel
- **Functional requirement:** FOV from real speed
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `vehicles/follow_camera.gd` · **Resources:** Theme, project settings
- **Depends on:** T-03 · **Condition / errors:** reduced motion off; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-CAM-1 · **Priority:** P0
- **Accept when:** FOV from real speed, reduced motion off, and TC-CAM-1 passes on an Android device

## F-21 Camera obstacle avoidance (advanced)
- **Purpose / benefit:** see the rig
- **Functional requirement:** ray shortens distance
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `vehicles/follow_camera.gd` · **Resources:** Theme, project settings
- **Depends on:** T-14 · **Condition / errors:** min distance; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-CAM-1 · **Priority:** P1
- **Accept when:** ray shortens distance, min distance, and TC-CAM-1 passes on an Android device

## F-22 Safe-area layout (advanced)
- **Purpose / benefit:** nothing under cutouts
- **Functional requirement:** margin from safe area
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-15 · **Condition / errors:** recompute on resize; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-UI-2 · **Priority:** P0
- **Accept when:** margin from safe area, recompute on resize, and TC-UI-2 passes on an Android device

## F-23 Android Back handling (advanced)
- **Purpose / benefit:** predictable exit
- **Functional requirement:** hierarchy
- **Scenes:** ui/screens (see SCREENS); screen S23 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-16 · **Condition / errors:** consume while loading; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S23 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-1 · **Priority:** P0
- **Accept when:** hierarchy, consume while loading, and TC-UI-1 passes on an Android device

## F-24 Pause and countdown resume
- **Purpose / benefit:** interrupt safely
- **Functional requirement:** pause tree
- **Scenes:** ui/screens (see SCREENS); screen S11 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-16 · **Condition / errors:** no timer advance; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S11 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-1 · **Priority:** P0
- **Accept when:** pause tree, no timer advance, and TC-UI-1 passes on an Android device

## F-25 Lifecycle auto-pause (advanced)
- **Purpose / benefit:** no unwanted motion
- **Functional requirement:** on app pause or focus loss
- **Scenes:** ui/screens (see SCREENS); screen S11 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-16 · **Condition / errors:** idempotent; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S11 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-CTL-2 · **Priority:** P0
- **Accept when:** on app pause or focus loss, idempotent, and TC-CTL-2 passes on an Android device

## F-26 Versioned local save (advanced)
- **Purpose / benefit:** keep progress
- **Functional requirement:** JSON schema 1
- **Scenes:** ui/screens (see SCREENS); screen S21 · **Script:** `app/save_service.gd` · **Resources:** save.json
- **Depends on:** T-08 · **Condition / errors:** validate fields; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S21 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-SAV-1 · **Priority:** P0
- **Accept when:** JSON schema 1, validate fields, and TC-SAV-1 passes on an Android device

## F-27 Backup and recovery (advanced)
- **Purpose / benefit:** survive corruption
- **Functional requirement:** tmp, bak, S25
- **Scenes:** ui/screens (see SCREENS); screen S25 · **Script:** `app/save_service.gd` · **Resources:** save.json
- **Depends on:** T-08 · **Condition / errors:** keep corrupt copy; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S25 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-SAV-2 · **Priority:** P0
- **Accept when:** tmp, bak, S25, keep corrupt copy, and TC-SAV-2 passes on an Android device

## F-28 Settings persistence
- **Purpose / benefit:** no repeat setup
- **Functional requirement:** all settings saved
- **Scenes:** ui/screens (see SCREENS); screen S12 · **Script:** `app/save_service.gd` · **Resources:** save.json
- **Depends on:** T-08 · **Condition / errors:** defaults; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S12 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-SAV-1 · **Priority:** P0
- **Accept when:** all settings saved, defaults, and TC-SAV-1 passes on an Android device

## F-29 Data reset
- **Purpose / benefit:** fresh start
- **Functional requirement:** double confirm
- **Scenes:** ui/screens (see SCREENS); screen S12 · **Script:** `app/save_service.gd` · **Resources:** save.json
- **Depends on:** T-08 · **Condition / errors:** cancel default; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S12 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-SAV-1 · **Priority:** P1
- **Accept when:** double confirm, cancel default, and TC-SAV-1 passes on an Android device

## F-30 Mission controller (advanced)
- **Purpose / benefit:** goals
- **Functional requirement:** state machine
- **Scenes:** ui/screens (see SCREENS); screen S09 · **Script:** `game/mission_controller.gd` · **Resources:** MissionData
- **Depends on:** T-09 · **Condition / errors:** single completion; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S09 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-MIS-1 · **Priority:** P0
- **Accept when:** state machine, single completion, and TC-MIS-1 passes on an Android device

## F-31 Checkpoints and arrow (advanced)
- **Purpose / benefit:** navigation
- **Functional requirement:** ordered gates
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `game/checkpoint.gd` · **Resources:** MissionData
- **Depends on:** T-09 · **Condition / errors:** player body only; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-MIS-1 · **Priority:** P0
- **Accept when:** ordered gates, player body only, and TC-MIS-1 passes on an Android device

## F-32 Parking bays (advanced)
- **Purpose / benefit:** precision goal
- **Functional requirement:** inside and stopped 2 s
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `game/parking_bay.gd` · **Resources:** MissionData
- **Depends on:** T-09 · **Condition / errors:** all rig bodies; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-MIS-1 · **Priority:** P0
- **Accept when:** inside and stopped 2 s, all rig bodies, and TC-MIS-1 passes on an Android device

## F-33 Cargo condition (advanced)
- **Purpose / benefit:** impacts matter
- **Functional requirement:** impact lowers %
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `game/mission_controller.gd` · **Resources:** MissionData
- **Depends on:** T-09 · **Condition / errors:** cooldown; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-MIS-2 · **Priority:** P0
- **Accept when:** impact lowers %, cooldown, and TC-MIS-2 passes on an Android device

## F-34 18 career jobs
- **Purpose / benefit:** content
- **Functional requirement:** MissionData set
- **Scenes:** ui/screens (see SCREENS); screen S08 · **Script:** `data/missions` · **Resources:** MissionData
- **Depends on:** T-10 · **Condition / errors:** validator; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S08 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-MIS-1 · **Priority:** P0
- **Accept when:** MissionData set, validator, and TC-MIS-1 passes on an Android device

## F-35 Star scoring
- **Purpose / benefit:** mastery
- **Functional requirement:** formula
- **Scenes:** ui/screens (see SCREENS); screen S17 · **Script:** `game/mission_controller.gd` · **Resources:** MissionData
- **Depends on:** T-09 · **Condition / errors:** floor 0; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S17 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-MIS-3 · **Priority:** P0
- **Accept when:** formula, floor 0, and TC-MIS-3 passes on an Android device

## F-36 Unlock progression
- **Purpose / benefit:** goals to reach
- **Functional requirement:** linear chain
- **Scenes:** ui/screens (see SCREENS); screen S08 · **Script:** `app/save_service.gd` · **Resources:** save.json
- **Depends on:** T-20 · **Condition / errors:** re-check at launch; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S08 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-MIS-1 · **Priority:** P0
- **Accept when:** linear chain, re-check at launch, and TC-MIS-1 passes on an Android device

## F-37 Free Drive
- **Purpose / benefit:** relaxed play
- **Functional requirement:** no timer
- **Scenes:** ui/screens (see SCREENS); screen S07 · **Script:** `game/game_session.gd` · **Resources:** MissionData
- **Depends on:** T-10 · **Condition / errors:** unlocked rigs; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S07 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-VEH-1 · **Priority:** P0
- **Accept when:** no timer, unlocked rigs, and TC-VEH-1 passes on an Android device

## F-38 Time Trial (advanced)
- **Purpose / benefit:** replay
- **Functional requirement:** 2 routes, medals
- **Scenes:** ui/screens (see SCREENS); screen S19 · **Script:** `game/mission_controller.gd` · **Resources:** MissionData
- **Depends on:** T-11 · **Condition / errors:** per vehicle record; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S19 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-MIS-3 · **Priority:** P1
- **Accept when:** 2 routes, medals, per vehicle record, and TC-MIS-3 passes on an Android device

## F-39 Tutorial (advanced)
- **Purpose / benefit:** learn controls
- **Functional requirement:** step overlay, replayable
- **Scenes:** ui/screens (see SCREENS); screen S22 · **Script:** `ui/hud/tutorial.gd` · **Resources:** Theme, project settings
- **Depends on:** T-19 · **Condition / errors:** skippable; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S22 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-MIS-1 · **Priority:** P0
- **Accept when:** step overlay, replayable, skippable, and TC-MIS-1 passes on an Android device

## F-40 Main menu and navigator
- **Purpose / benefit:** clear entry
- **Functional requirement:** screen stack
- **Scenes:** ui/screens (see SCREENS); screen S03 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-17 · **Condition / errors:** focus restore; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S03 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-1 · **Priority:** P0
- **Accept when:** screen stack, focus restore, and TC-UI-1 passes on an Android device

## F-41 Theme and components
- **Purpose / benefit:** consistency
- **Functional requirement:** one Theme
- **Scenes:** ui/screens (see SCREENS); screen S03 · **Script:** `ui/theme` · **Resources:** Theme, project settings
- **Depends on:** T-17 · **Condition / errors:** contrast; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S03 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-2 · **Priority:** P0
- **Accept when:** one Theme, contrast, and TC-UI-2 passes on an Android device

## F-42 Threaded loading with progress (advanced)
- **Purpose / benefit:** honest wait
- **Functional requirement:** real progress
- **Scenes:** ui/screens (see SCREENS); screen S02 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-17 · **Condition / errors:** E-01; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S02 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-ERR-1 · **Priority:** P0
- **Accept when:** real progress, E-01, and TC-ERR-1 passes on an Android device

## F-43 Error dialogs
- **Purpose / benefit:** no dead ends
- **Functional requirement:** E-01..E-14
- **Scenes:** ui/screens (see SCREENS); screen S23 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-17 · **Condition / errors:** log; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S23 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-ERR-1 · **Priority:** P0
- **Accept when:** E-01..E-14, log, and TC-ERR-1 passes on an Android device

## F-44 Achievements
- **Purpose / benefit:** long goals
- **Functional requirement:** 12 rules
- **Scenes:** ui/screens (see SCREENS); screen S20 · **Script:** `app/save_service.gd` · **Resources:** save.json
- **Depends on:** T-21 · **Condition / errors:** once; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S20 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-MIS-1 · **Priority:** P1
- **Accept when:** 12 rules, once, and TC-MIS-1 passes on an Android device

## F-45 Statistics and records
- **Purpose / benefit:** reflection
- **Functional requirement:** distance, jobs, times
- **Scenes:** ui/screens (see SCREENS); screen S21 · **Script:** `app/save_service.gd` · **Resources:** save.json
- **Depends on:** T-21 · **Condition / errors:** zeros when new; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S21 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-SAV-1 · **Priority:** P1
- **Accept when:** distance, jobs, times, zeros when new, and TC-SAV-1 passes on an Android device

## F-46 Paint colours
- **Purpose / benefit:** personality
- **Functional requirement:** star unlock
- **Scenes:** ui/screens (see SCREENS); screen S06 · **Script:** `vehicles/vehicle.gd` · **Resources:** Theme, project settings
- **Depends on:** T-22 · **Condition / errors:** only supported meshes; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S06 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-SAV-1 · **Priority:** P1
- **Accept when:** star unlock, only supported meshes, and TC-SAV-1 passes on an Android device

## F-47 Separate volume sliders
- **Purpose / benefit:** mix control
- **Functional requirement:** 4 buses
- **Scenes:** ui/screens (see SCREENS); screen S13 · **Script:** `ui/screens/audio_settings.gd` · **Resources:** Theme, project settings
- **Depends on:** T-23 · **Condition / errors:** saved; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S13 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-AUD-1 · **Priority:** P0
- **Accept when:** 4 buses, saved, and TC-AUD-1 passes on an Android device

## F-48 UI and result sounds
- **Purpose / benefit:** feedback
- **Functional requirement:** CC0 sounds
- **Scenes:** ui/screens (see SCREENS); screen S17 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-23 · **Condition / errors:** visual equivalent; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S17 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-AUD-1 · **Priority:** P1
- **Accept when:** CC0 sounds, visual equivalent, and TC-AUD-1 passes on an Android device

## F-49 Optional haptics
- **Purpose / benefit:** touch feedback
- **Functional requirement:** setting
- **Scenes:** ui/screens (see SCREENS); screen S16 · **Script:** `app/app_flow.gd` · **Resources:** Theme, project settings
- **Depends on:** T-23 · **Condition / errors:** rate limit; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S16 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-AUD-1 · **Priority:** P0
- **Accept when:** setting, rate limit, and TC-AUD-1 passes on an Android device

## F-50 Graphics presets (advanced)
- **Purpose / benefit:** fit device
- **Functional requirement:** apply real settings
- **Scenes:** ui/screens (see SCREENS); screen S14 · **Script:** `app/graphics_settings.gd` · **Resources:** Theme, project settings
- **Depends on:** T-24 · **Condition / errors:** unknown preset to Balanced; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S14 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-PERF-1 · **Priority:** P0
- **Accept when:** apply real settings, unknown preset to Balanced, and TC-PERF-1 passes on an Android device

## F-51 30/60 fps cap
- **Purpose / benefit:** heat control
- **Functional requirement:** Engine.max_fps
- **Scenes:** ui/screens (see SCREENS); screen S14 · **Script:** `app/graphics_settings.gd` · **Resources:** Theme, project settings
- **Depends on:** T-24 · **Condition / errors:** default 30 on entry; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S14 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-PERF-2 · **Priority:** P0
- **Accept when:** Engine.max_fps, default 30 on entry, and TC-PERF-2 passes on an Android device

## F-52 Reduced motion
- **Purpose / benefit:** comfort
- **Functional requirement:** disable shake and FOV
- **Scenes:** ui/screens (see SCREENS); screen S16 · **Script:** `app/save_service.gd` · **Resources:** Theme, project settings
- **Depends on:** T-18 · **Condition / errors:** live; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S16 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-2 · **Priority:** P0
- **Accept when:** disable shake and FOV, live, and TC-UI-2 passes on an Android device

## F-53 Large text and high-contrast HUD
- **Purpose / benefit:** readability
- **Functional requirement:** theme variants
- **Scenes:** ui/screens (see SCREENS); screen S16 · **Script:** `ui/theme` · **Resources:** Theme, project settings
- **Depends on:** T-18 · **Condition / errors:** no clipping; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S16 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-2 · **Priority:** P1
- **Accept when:** theme variants, no clipping, and TC-UI-2 passes on an Android device

## F-54 English and Hindi (advanced)
- **Purpose / benefit:** reach
- **Functional requirement:** translation table
- **Scenes:** ui/screens (see SCREENS); screen S16 · **Script:** `ui/translations.csv` · **Resources:** Theme, project settings
- **Depends on:** T-18 · **Condition / errors:** fallback English; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S16 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-2 · **Priority:** P1
- **Accept when:** translation table, fallback English, and TC-UI-2 passes on an Android device

## F-55 About and licences
- **Purpose / benefit:** legal credit
- **Functional requirement:** offline text
- **Scenes:** ui/screens (see SCREENS); screen S26 · **Script:** `ui/screens/about.gd` · **Resources:** Theme, project settings
- **Depends on:** T-25 · **Condition / errors:** release gate; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S26 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-UI-1 · **Priority:** P0
- **Accept when:** offline text, release gate, and TC-UI-1 passes on an Android device

## F-56 Depot Yard level (advanced)
- **Purpose / benefit:** trailer practice
- **Functional requirement:** new level
- **Scenes:** ui/screens (see SCREENS); screen S08 · **Script:** `game/levels` · **Resources:** Theme, project settings
- **Depends on:** T-26 · **Condition / errors:** only if L1 in budget; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S08 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-PERF-1 · **Priority:** P2
- **Accept when:** new level, only if L1 in budget, and TC-PERF-1 passes on an Android device

## F-57 Additional vehicles
- **Purpose / benefit:** variety
- **Functional requirement:** 2 CC0 models
- **Scenes:** ui/screens (see SCREENS); screen S04 · **Script:** `vehicles` · **Resources:** Theme, project settings
- **Depends on:** T-26 · **Condition / errors:** style test; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S04 in [SCREENS](../ux/SCREENS.md) · **Performance:** event driven, negligible
- **Test:** TC-VEH-1 · **Priority:** FUTURE
- **Accept when:** 2 CC0 models, style test, and TC-VEH-1 passes on an Android device

## F-58 Traffic AI (advanced)
- **Purpose / benefit:** living town
- **Functional requirement:** road graph
- **Scenes:** HUD, level, vehicle scenes; screen S10 · **Script:** `game` · **Resources:** Theme, project settings
- **Depends on:** T-26 · **Condition / errors:** not in 1.0.0; failures follow [ERROR-STATES](../tech/ERROR-STATES.md)
- **UI:** as S10 in [SCREENS](../ux/SCREENS.md) · **Performance:** measure per frame cost
- **Test:** TC-PERF-1 · **Priority:** FUTURE
- **Accept when:** road graph, not in 1.0.0, and TC-PERF-1 passes on an Android device
