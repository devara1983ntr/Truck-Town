# Stability
Check `is_instance_valid` across awaits and callbacks; bind tweens to nodes; disconnect or one-shot external signals; stop audio with its owner; block double taps on Start/Retry while loading; after a kill, the last saved state loads and the interrupted run is discarded. `vehicle.gd` uses `assert` for HUD references, which is stripped from release builds: replace with signals.
