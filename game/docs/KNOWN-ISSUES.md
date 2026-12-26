# Known issues

Everything here was reproduced on this repository. Each entry says how it was
reproduced, and whether a fix is applied or only proposed.

## Open, with a proposed fix awaiting your decision

### K-1  Falls off the unrailed bridges do not self-recover

Reproduced: put the van on the elevated road near `(15, 11.5, 6)` and drive off the
edge. It falls **9.76 m** to `y=1.77` and stays there.

`vehicle.gd::_update_recovery()` only auto-recovers below `y < -15.0`, and the ground
under the bridges is at about `y=+1.7`, so the check can never fire down there. The
player must notice RESET themselves.

Proposed, not applied: recover when the vehicle is more than ~4 m below its
`_safe_transform.origin.y` for more than ~1.5 s, instead of using an absolute
`y < -15` floor. Alternative: add rails, which is a level-design change.

### K-2  Parking ignores heading

A vehicle can be parked sideways or backwards inside the bay and still complete the
job, as long as the whole rig is inside the radius and stopped. The bay does not
check orientation.

Proposed, not applied: require the rig's forward axis to be within ~45 degrees of
the bay's axis. This needs a bay orientation per job point, which the job data does
not currently carry.

### K-3  Top speeds are generous for a map this size

Measured from the code, not tuned: Mini Van `max_speed` 22 m/s, turbo cap 1.25x,
so about 27.5 m/s (99 km/h). The town loop is roughly 47 s at autopilot pace with a
van. At top speed the straights end before the vehicle is near maximum.

Proposed numbers only, not applied (they are vehicle tuning and need approval):
van 16, tow truck 14, trailer truck 12 m/s, turbo multiplier 1.15. That keeps the
turbo feel while making the corners matter. Current `max_speed` values are unchanged.

### K-4  Chase camera can get within 0.53 m of rising ground

Not the reported "camera clipping terrain": 7200 sampled frames across all three
vehicles found **0** frames with the camera inside geometry. What is real is a low
minimum clearance over slopes, which fills the lower corner of the frame with
near-field terrain - visible in `.shots/06_trailer_night.png` as the black wedge.

Proposed, not applied: a minimum-clearance clamp in `follow_camera.gd`.

## Open, no fix proposed

### K-5  A newer save is preserved but the player is not told

A save written by a newer build is now copied to `save.json.v<N>` instead of being
destroyed, but nothing in the UI mentions it. The copy is recoverable, silently.

### K-6  Android has never been tested on a device

There is a working debug APK, but no handset has run it. See the test sheet in
TESTING.md. Until those rows pass, treat Android support as unproven.

### K-7  No performance data exists

No frame rate, heat, battery or memory figure has been measured on any device. The
graphics quality tiers are judgement calls, not measurements.

### K-8  The trailer livery wordmark is a placeholder

`vehicles/truck_trailer.png` no longer uses Godot branding, but it reads "HAULER CO.",
which is a placeholder until the game name is decided.

### K-9  The repository has no project licence

`game/LICENSE.md` is the Godot Engine MIT licence, not a licence for this game. The
audio credits are in the in-game Credits screen. A project-level licence is an owner
decision.

## Fixed in this branch

| Defect | Fix |
|---|---|
| RESET restored a jackknifed or rolled trailer | follower pose only recorded while the rig is tracking |
| HELP and README called Space "turbo" | Space is brake, Shift is turbo |
| P/Start resumed the game behind Settings or Help | pause key swallowed while a menu is open |
| Low and Medium did not disable the 10 lamp shadows | OmniLight3D shadows off below High |
| Settings were lost when leaving a settings screen | written on leaving the screen |
| Parking checked only the cab | whole rig, in a bay sized to the rig |
| A newer save was destroyed | quarantined as `save.json.v<N>` |
| `back()` comment claimed gamepad B | corrected; B stays a brake |
