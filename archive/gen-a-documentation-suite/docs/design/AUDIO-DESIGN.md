# Audio Design
Existing buses: Master, Ambient, Vehicle. Add only **UI** and **Music** if they gain real content (music: FUTURE).

| Sound | Source | Notes |
|---|---|---|
| Engine | engine.wav, pitch = 0.05 + v/20 | add per-vehicle pitch base; clamp 0.05–3 |
| Horn | per vehicle | 0.25 s cooldown |
| Impact | 4-sample randomizer, polyphony 3 | include trailer and towed car |
| Ambience | 4 mood loops | fix D-02 |
| UI click, success, fail | Kenney Interface Sounds (CC0), to acquire | UI bus |

Settings: Master, Vehicle, Ambient, UI sliders and Mute; saved. Silence is never the only signal.
