# Gestures
Each finger is owned by the control where it began until lifted; view gestures (G16–G18) only accept fingers that began outside every control, so they cannot steal driving input. Camera gestures apply to the exterior camera only. OS edge swipes: keep controls ≥24 dp from left and right edges.

| ID | Gesture | Target | Purpose | Min duration | Movement | Cancel / conflict | Visual | Haptic | Alternative |
|---|---|---|---|---|---|---|---|---|---|
| G01 | tap | menu button | activate | 0 | slop 12 dp | slide off cancels | pressed tint | optional light | focus + accept |
| G02 | press-hold | accelerator | throttle | 0 | none | lift or cancel releases | pedal depresses | none | key/pad |
| G03 | press-hold | brake | brake | 0 | none | same | depresses | none | key/pad |
| G04 | press-hold | steer left | steer | 0 | none | same | highlight | none | stick |
| G05 | press-hold | steer right | steer | 0 | none | same | highlight | none | stick |
| G06 | slide between | steer pair | change side without lifting | 0 | enter other zone | leaving both releases | highlight moves | none | buttons |
| G07 | horizontal drag | steering slider | analog steer | 0 | dead zone 6 % | release centres | thumb follows | none | buttons |
| G08 | circular drag | steering wheel | analog steer | 0 | dead zone 4° | release centres | wheel rotates | none | buttons |
| G09 | tap | D/R | change gear | 0 | slop 12 dp | ignored above 0.5 m/s | label flips or flashes | short | key/pad |
| G10 | press-hold | boost | boost | 0 | none | release or empty | meter drains | short on start | Shift/A |
| G11 | press-hold | horn | sound horn | 0 | none | lift | icon glow | none | H |
| G12 | tap | headlights | toggle | 0 | slop | slide off | state icon | none | L |
| G13 | tap | camera | cycle | 0 | slop | slide off | camera name 1 s | none | C |
| G14 | long press | reset | reset vehicle | 600 ms | slop 12 dp | lift early cancels | radial fill | confirm pulse | Pause > Reset |
| G15 | tap | pause | pause | 0 | slop | slide off | panel | none | Esc/Start |
| G16 | one-finger drag | empty view area | orbit exterior camera | 0 | 12 dp | recentre 2 s after lift | camera moves | none | camera button |
| G17 | double tap | empty view area | recentre camera | ≤300 ms apart | 24 dp | second tap late | camera eases | none | camera button |
| G18 | pinch | empty view area | zoom 0.8–1.3× | 0 | 8 dp | a finger on a control excludes it | zoom changes | none | size setting |
| G19 | swipe | job chapters | change tab | 0 | 80 dp horizontal | vertical scroll wins | page slides | none | tab buttons |
| G20 | drag | achievement/about lists | scroll | 0 | 12 dp | none | scrolls | none | d-pad |
| G21 | drag | layout editor control | move control | 200 ms | 8 dp | Cancel restores | ghost outline | short | preset layouts |
| G22 | drag | settings slider | set value | 0 | horizontal | keeps value | thumb, number | none | d-pad steps |
| G23 | tap | speed readout | cycle unit | 0 | slop | — | unit changes | none | U |
| G24 | tap | results animation | skip reveal | 0 | slop | — | final state | none | accept |
