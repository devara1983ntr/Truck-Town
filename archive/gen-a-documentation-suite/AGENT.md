# AGENT.md — Rules for the implementing agent
## Before any change
1. Read [README](README.md), [DOCUMENTATION-INDEX](docs/DOCUMENTATION-INDEX.md), [PRD](PRD.md), [PRD2](PRD2.md), [ARCHITECTURE](docs/tech/ARCHITECTURE.md), [GAME-DESIGN-DOCUMENT](docs/design/GAME-DESIGN-DOCUMENT.md) and the specs for the current task.
2. Inspect the real files; if they differ from the docs, record it in [DECISION-LOG](docs/DECISION-LOG.md) and fix the doc.
3. Confirm prerequisites in [IMPLEMENTATION-TRACKER](docs/IMPLEMENTATION-TRACKER.md).

## Preserve
Vehicle physics, vehicle scenes, input mappings, cameras, audio, moods, models, textures, materials and references. Change only with a documented reason and a regression run.

## Never
- mock, dummy, fake or placeholder data, gameplay, physics, progression, achievements, vehicles, missions, loading or saving
- dead or decorative controls, empty screens presented as done, fake graphics settings or control options
- TODO, FIXME or TBD markers, or unimplemented critical logic
- premium, paywall, subscription or developer-only features
- backend, unnecessary permissions, paid services
- claims of passing tests, device support or release readiness without evidence

Missing capability is documented as missing or deferred.

## Android
Android decides architecture. Desktop success proves nothing about Android. A touchscreen flag is not touch support. No stuck or stale input. Never discard progress silently. Keep a recoverable baseline tag.

## Discipline
One task at a time; small commits; clean tree; typed GDScript; signals over polling; connect once; guard async continuations; validate resources; run tests; update docs with code. Parsing is not completion.
