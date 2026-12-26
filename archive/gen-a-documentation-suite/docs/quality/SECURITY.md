# Security
Standalone offline game: no accounts, server or network.
| Risk | Control |
|---|---|
| Edited or corrupt save | type and range validation; no code execution |
| Unsafe deserialisation | JSON only; never `load()` from `user://`; no `bytes_to_var` with objects |
| Malicious asset or addon | official sources, hashes, review; no addons planned |
| Signing key leak or loss | keep outside repository, two encrypted backups |
| Excess permissions | [ANDROID-PRIVACY](../android/ANDROID-PRIVACY.md) |
Save tampering only affects the player's own progress; no anti-cheat.
