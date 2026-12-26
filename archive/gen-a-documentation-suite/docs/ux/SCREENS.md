# Screen Specifications
## Rules for every screen
Landscape; anchored containers inside the safe area; header = title at top left with Back arrow at its left (except S01, S02, S10); 48 dp minimum targets; 150 ms fade (none with reduced motion); focus starts on the primary action; all strings are translation keys; icons always have text or a tooltip label; no hamburger menu.

## S01 Splash
- **Purpose:** identity and credit
- **Layout:** centred logo, credit below
- **Components:** logo, credit text
- **Back / Esc:** ignored
- **States:** error: none; continues to S03 after load
- **Scene:** `ui/screens/splash.tscn`

## S02 Loading
- **Purpose:** threaded load
- **Layout:** logo, progress bar, job name
- **Components:** progress bar, tip
- **Back / Esc:** ignored during load
- **States:** error: E-01 dialog with Retry / Menu
- **Scene:** `ui/screens/loading.tscn`

## S03 Main Menu
- **Purpose:** entry point
- **Layout:** title left, buttons right, 3D or still backdrop
- **Components:** Play, Garage, Records, Settings, About, Exit
- **Back / Esc:** opens S24
- **States:** disabled: Continue hidden with no progress
- **Scene:** `ui/screens/main_menu.tscn`

## S04 Vehicle Selection
- **Purpose:** choose rig
- **Layout:** 3 cards in a row
- **Components:** card, lock badge, Select
- **Back / Esc:** previous screen
- **States:** locked: shows unlocking job
- **Scene:** `ui/screens/vehicle_selection.tscn`

## S05 Vehicle Details
- **Purpose:** compare traits
- **Layout:** preview left, 4 bars right
- **Components:** speed, acceleration, turning, braking bars; Drive
- **Back / Esc:** S04
- **States:** values come from VehicleData
- **Scene:** `ui/screens/vehicle_details.tscn`

## S06 Paint
- **Purpose:** cosmetic colour
- **Layout:** preview left, swatches right
- **Components:** swatches, Apply
- **Back / Esc:** S05
- **States:** locked swatch shows star need; hidden if mesh unsupported
- **Scene:** `ui/screens/paint.tscn`

## S07 Mode Selection
- **Purpose:** choose mode
- **Layout:** 3 large cards
- **Components:** Career, Time Trial, Free Drive
- **Back / Esc:** S03
- **States:** locked: Time Trial needs M06
- **Scene:** `ui/screens/mode_selection.tscn`

## S08 Job Selection
- **Purpose:** choose job
- **Layout:** chapter tabs, 6-tile grid
- **Components:** tile with stars and lock
- **Back / Esc:** S07
- **States:** locked tiles are not focus targets for launch
- **Scene:** `ui/screens/job_selection.tscn`

## S09 Mission Briefing
- **Purpose:** explain job
- **Layout:** objective list, vehicle, mood, stars
- **Components:** Start, Back
- **Back / Esc:** S08
- **States:** error: invalid MissionData shows E-05
- **Scene:** `ui/screens/mission_briefing.tscn`

## S10 Gameplay HUD
- **Purpose:** drive
- **Layout:** pedals right, steering left, objective top centre, pause top right
- **Components:** see MOBILE-CONTROLS
- **Back / Esc:** opens S11
- **States:** empty: Free Drive hides objective
- **Scene:** `ui/screens/gameplay_hud.tscn`

## S11 Pause
- **Purpose:** suspend
- **Layout:** centred panel
- **Components:** Resume, Restart, Reset vehicle, Settings, Quit job
- **Back / Esc:** resumes
- **States:** Restart and Quit confirm
- **Scene:** `ui/screens/pause.tscn`

## S12 Settings hub
- **Purpose:** group options
- **Layout:** tab list
- **Components:** Audio, Graphics, Controls, Accessibility, Data
- **Back / Esc:** caller (menu or pause)
- **States:** values load from SaveService
- **Scene:** `ui/screens/settings_hub.tscn`

## S13 Audio Settings
- **Purpose:** volumes
- **Layout:** sliders
- **Components:** Master, Vehicle, Ambient, UI, Mute
- **Back / Esc:** S12
- **States:** applies live
- **Scene:** `ui/screens/audio_settings.tscn`

## S14 Graphics Settings
- **Purpose:** quality
- **Layout:** preset list, FPS cap
- **Components:** Low, Balanced, High; 30/60; Show FPS
- **Back / Esc:** S12
- **States:** SDFGI row shown only on Forward+
- **Scene:** `ui/screens/graphics_settings.tscn`

## S15 Control Settings
- **Purpose:** touch layout
- **Layout:** preview with options
- **Components:** steer style, mirrored, size, opacity, layout editor, input test
- **Back / Esc:** S12
- **States:** reset to default button
- **Scene:** `ui/screens/control_settings.tscn`

## S16 Accessibility
- **Purpose:** comfort
- **Layout:** toggle list
- **Components:** haptics, reduced motion, large text, high-contrast HUD, language
- **Back / Esc:** S12
- **States:** only working options listed
- **Scene:** `ui/screens/accessibility.tscn`

## S17 Mission Completed
- **Purpose:** reward
- **Layout:** stars, score, time
- **Components:** Next, Retry, Jobs
- **Back / Esc:** S08
- **States:** shows Save failed banner if write fails
- **Scene:** `ui/screens/mission_completed.tscn`

## S18 Mission Failed
- **Purpose:** explain
- **Layout:** reason text
- **Components:** Retry, Jobs
- **Back / Esc:** S08
- **States:** reason: condition, time
- **Scene:** `ui/screens/mission_failed.tscn`

## S19 Time Trial Results
- **Purpose:** compare
- **Layout:** time, best, medal, splits
- **Components:** Retry, Routes
- **Back / Esc:** S07
- **States:** no best: shows first-run text
- **Scene:** `ui/screens/time_trial_results.tscn`

## S20 Achievements
- **Purpose:** goals
- **Layout:** scroll list
- **Components:** 12 rows with progress
- **Back / Esc:** S03
- **States:** empty progress shows 0, never samples
- **Scene:** `ui/screens/achievements.tscn`

## S21 Statistics
- **Purpose:** records
- **Layout:** two columns
- **Components:** distance, jobs, stars, resets, best times
- **Back / Esc:** S03
- **States:** new install shows zeros and dashes
- **Scene:** `ui/screens/statistics.tscn`

## S22 Tutorial overlay
- **Purpose:** teach controls
- **Layout:** highlight one control at a time
- **Components:** prompt, Skip
- **Back / Esc:** opens S11
- **States:** replay from S15
- **Scene:** `ui/screens/tutorial_overlay.tscn`

## S23 Confirmation Dialog
- **Purpose:** prevent loss
- **Layout:** modal panel
- **Components:** message, Cancel (default focus), Confirm
- **Back / Esc:** Cancel
- **States:** blocks input behind
- **Scene:** `ui/screens/confirmation_dialog.tscn`

## S24 Exit Dialog
- **Purpose:** leave app
- **Layout:** modal
- **Components:** Stay, Exit
- **Back / Esc:** Stay
- **States:** —
- **Scene:** `ui/screens/exit_dialog.tscn`

## S25 Save Recovery
- **Purpose:** report corruption
- **Layout:** modal
- **Components:** Use backup, Start new, details
- **Back / Esc:** Stay on screen
- **States:** Use backup disabled if none valid
- **Scene:** `ui/screens/save_recovery.tscn`

## S26 About and Licences
- **Purpose:** credits
- **Layout:** scroll text
- **Components:** credit, asset attributions, MIT and CC-BY texts, version
- **Back / Esc:** S03
- **States:** text bundled offline
- **Scene:** `ui/screens/about_and_licences.tscn`
