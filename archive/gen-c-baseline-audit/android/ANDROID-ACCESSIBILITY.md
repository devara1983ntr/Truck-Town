# Android Accessibility

All items are requirements; none is implemented.

| Area | Requirement | Test |
|---|---|---|
| Text | Body at least 14 sp equivalent, speed readout at least 24 sp | Small phone at arm's length |
| Contrast | 4.5:1 text, 3:1 icons and control edges, in all four moods | Screenshot contrast check |
| Targets | At least 48 dp, driving at least 96 dp | Layout measurement |
| Handedness | Mirrored layout | Full drive mirrored |
| Control tuning | Size and opacity sliders; optional auto-accelerate for one-thumb play | Settings persist and apply |
| Colour | Medals and gates use shape and text as well as colour | Greyscale review |
| Sound | No information by sound alone | Play muted |
| Motion | Option to disable speed FOV change | Toggle test |
| Time pressure | Free Drive has none; parking limit is generous | Design review |
| Guidance | Replayable tutorial and How to Play | Reachable from menu and pause |

**Screen readers:** not supported for in-game canvas UI in this scope; state this in the store listing rather than implying support.

**Localisation readiness:** all strings through `tr()` with a CSV source. V1.0.0 ships English only. Add another language only with human-reviewed text and a font that renders it.
