# Licences and credits

## Audio

The in-game Credits screen (`car_select/car_select.gd`) states:

> Ambience (CC0, freesound.org): nyoz, pawsound, roisin.gleeson, DidntGoToFilmSchool.

These correspond to the four mood tracks: `town/sound/mood_sunrise.ogg`,
`mood_day.ogg`, `mood_sunset.ogg`, `mood_night.ogg`.

**Not verified.** The repository records author names only - no URL, no download
date, and no licence text per clip. The CC0 claim could not be checked against the
freesound.org pages, so it should be treated as unconfirmed until the four source
pages are recorded here with URL and access date. Do not publish on the strength of
the current record alone.

`vehicles/engine.wav`, `honk_1..3.wav` and `impact_1..4.wav` carry no credit at all.
Their origin is not recorded in the repository.

## Engine

The game is built with **Godot Engine 4.8-stable**, MIT licensed. The full MIT text
ships in `game/LICENSE.md`.

Godot vendors a large number of third-party components. `Engine.get_copyright_info()`
reports the following components in this build:

AMD FidelityFX Super Resolution, AMD FidelityFX Super Resolution 2, ANGLE, AccessKit,
Arm ASTC Encoder, Basis Universal, Betsy, Brotli, Bullet Continuous Collision
Detection and Physics Library, CA certificates, Chipmunk2D Joint Constraints,
Clipper2, Convection Texture Tools Stand-Alone Kernels, CozyCubeGames' trail and
lines plugin, D3D12 Memory Allocator, DirectX Headers, DroidSans font, ENet, Embree,
Fast Filtering of Reflection Probes, FastLZ, FastNoise Lite, GamepadMotionHelpers,
Godot Engine, Godot Engine logo, Graphite engine, Grisu2 float serialization
algorithm, HarfBuzz text shaping library, Intel ASSAO and related files, Inter font,
International Components for Unicode, JetBrains Mono font, Joint Non-Local Means
(JNLM) denoiser, Jolt Physics, KTX, Linux AppStream Metadata File, Manifold,
Mbed TLS, Mesa Wayland protocols, MiniUPnP Project, and further components listed by
the engine at runtime.

Include Godot's full third-party notices when you publish. `Engine.get_license_info()`
returns the licence text per component at runtime, and the authoritative list ships
with the engine source.

## Artwork

The trailer livery in `vehicles/truck_trailer.png` is original artwork created for
this project. It replaced an earlier texture that reproduced the Godot Engine logo,
which is a trademark of the Godot Foundation and must not be used as product branding.

## Project licence

The repository contains no licence that covers the game itself. `game/LICENSE.md` is
Godot's, not the project's. Choosing a project licence is the owner's decision.
