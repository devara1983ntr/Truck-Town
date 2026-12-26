# Third-Party Licences and Attribution

**Checked:** 2026-12-26. This is an engineering record, not legal advice.

## Required in the shipped app

### 1. Truck Town demo (code, scenes, vehicle art and sounds)

Source: `godotengine/godot-demo-projects`, `3d/truck_town`, commit `64e8cd6` used for comparison. MIT requires this text in all copies or substantial portions:

```
Copyright (c) 2014-present Godot Engine contributors.
Copyright (c) 2007-2014 Juan Linietsky, Ariel Manzur.

Permission is hereby granted, free of charge, to any person obtaining
a copy of this software and associated documentation files (the
"Software"), to deal in the Software without restriction, including
without limitation the rights to use, copy, modify, merge, publish,
distribute, sublicense, and/or sell copies of the Software, and to
permit persons to whom the Software is furnished to do so, subject to
the following conditions:

The above copyright notice and this permission notice shall be
included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
```

### 2. Godot Engine and its components

The engine binary inside the APK is MIT licensed and includes third-party libraries. The Credits screen should print `Engine.get_license_text()` and the entries from `Engine.get_copyright_info()` and `Engine.get_license_info()`, so the text matches the exact build.

### 3. CC-BY 4.0 models (credit is mandatory)

- This work is based on "Lowpoly lamp" (https://sketchfab.com/3d-models/lowpoly-lamp-c020f6af78f7482f8cf2ac84d05c08a5) by RitiWox (https://sketchfab.com/RitiWox) licensed under CC-BY-4.0 (http://creativecommons.org/licenses/by/4.0/).
- This work is based on "tree low-poly" (https://sketchfab.com/3d-models/tree-low-poly-4cd243eb74c74b3ea2190ebcec0439fb) by Ricardo Sanchez (https://sketchfab.com/380660711785) licensed under CC-BY-4.0 (http://creativecommons.org/licenses/by/4.0/).

State any modifications next to the credit (current change: scaled and placed in the town).

## Credit appreciated, not required (CC0)

| Asset | Author | Source checked |
|---|---|---|
| Sunrise ambience | nyoz | freesound.org sound 614202 |
| Day ambience | pawsound | freesound.org sound 154880 |
| Sunset ambience | roisin.gleeson | freesound.org sound 699131 |
| Night ambience | DidntGoToFilmSchool | freesound.org sound 248103 |
| Mute button icons | Kenney | `car_select/icon_license.txt` |

Each Freesound page showed the CC0 dedication or its wording on the check date.

## Open point

Vehicle meshes, engine, horn and impact sounds, UI art and the logo have no per-file statement. Coverage by the repository's MIT licence is an inference. It is reasonable for an official demo, but confirm it with the upstream project before commercial release if you need certainty.

## Name

"Truck Town" is the upstream demo's name. No trademark or store-name search has been done. Do one before publishing.
