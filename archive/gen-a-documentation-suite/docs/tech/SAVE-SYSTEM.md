# Save System
**Format:** JSON parsed with `JSON.parse_string`. Resource files are not used for saves because loading a crafted `.tres` can execute script.

**Write:** serialise → write `save.tmp` → close → re-read and validate → rename current to `save.bak` → rename tmp to `save.json`. Check every `FileAccess`/`DirAccess` error.

**Load:** `save.json`, else `save.bak`, else if only `save.tmp` is valid use it, else defaults for a new install or S25 if files exist but are invalid. Keep the bad file as `save.corrupt`.

**When:** job result, unlock, settings screen close, application pause. Never per frame. Statistics accumulate in memory and flush at those points.

**Migration:** `migrate_n_to_n1()` steps in order; a newer schema than the app is left untouched and reported.

**Reset:** Settings > Data, two-step confirmation, settings optionally kept. **Uninstall** removes app-private data. No external storage, no cloud.
