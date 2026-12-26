# Vehicle Physics
## Existing model
`VehicleBody3D` + 4 `VehicleWheel3D`; Jolt; 120 Hz; interpolation on. Centre of mass mode is custom at the node origin (no offset set). Trailer: `Generic6DOFJoint3D` (x ±45°, y ±70°). Tow: capsule links with pin joints. Custom physics material friction 0.5 on the van and towed car.

Per tick: steering moves toward ±0.4 at 1.5 rad/s; engine force = value, or value×5/speed clamped to 100 below 5 m/s; turbo adds 400 N along body +Z.

## V1.0.0 changes
1. Real braking via `brake` (D-03).
2. Soft speed cap: fade engine force over the last 10 % of the cap.
3. Speed-sensitive steering: `limit × lerp(1.0, 0.55, clamp(speed/cap,0,1))`.
4. Boost only with at least 2 wheels in contact.
5. Ground check uses `VehicleWheel3D.is_in_contact()`.
6. Parking brake when the vehicle is stationary with no throttle, so it does not roll on slopes.

Keep existing suspension, grip and joint values until a measured test justifies a change. No tyre, gearbox or drivetrain simulation.

## Stability and recovery
Rollover: up-vector dot world up <0.3 for 2 s offers Reset. Reset restores the last checkpoint transform with every body of the rig at its original relative transform, zero velocities, then `reset_physics_interpolation()`. Jointed rigs are respawned by re-instancing the vehicle scene, which avoids joint explosions.

## Performance
Keep 120 Hz until profiled. Trial 60 Hz only if physics exceeds budget; chain and joints must pass stability tests at the new rate.
