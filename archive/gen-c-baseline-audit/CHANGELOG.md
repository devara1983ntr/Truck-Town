# Changelog

Follows the Keep a Changelog layout and semantic versioning.

## [Unreleased]

### Added
- Documentation suite: audit, gap analysis, design, requirements, architecture, plans, test report and Android set.
- Organised package layout: `docs/`, `game/`, `archive/`.

### Changed
- Nothing in the game. `game/` is byte-identical to `TruckTown_FullProject.zip`.

## Baseline (delivered in `TruckTown_FullProject.zip`, earlier session)

### Changed
- Engine feature tag moved from 4.7 to 4.8; assets re-imported.

### Fixed
- Headlight fade tween bound to the light node, preventing a freed-instance error on leaving the town.

## Upstream

Godot Engine demo `3d/truck_town`, © Godot Engine contributors, MIT.
