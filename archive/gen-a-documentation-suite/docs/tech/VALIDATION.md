# Validation
At build time a script loads every `MissionData` and `VehicleData`: unique ids, existing spawn marker and vehicle, at least one objective, ascending star thresholds, acyclic prerequisites. At run time SaveService checks types and ranges field by field; unknown keys are ignored; a bad field falls back to its default; a bad file follows [SAVE-SYSTEM](SAVE-SYSTEM.md).
