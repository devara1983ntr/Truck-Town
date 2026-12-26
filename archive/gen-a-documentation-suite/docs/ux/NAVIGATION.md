# Navigation
One `Navigator` keeps a screen stack and a modal stack. Android Back, Escape and gamepad B call `Navigator.back()`:
1. close top dialog; 2. leave secondary screen; 3. in gameplay, open Pause; 4. in Pause, resume; 5. on Main Menu, show Exit dialog.

Gamepad Start = Pause. Focus returns to the control that opened a screen. During Loading, Back is consumed. Back on Results goes to Job Selection, never into a finished run.
