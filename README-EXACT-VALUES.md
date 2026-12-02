# Texture Flow 0.5.1 ? type exact slider values

Every slider now has a number box beside it, including scrolling/selection controls, brush settings in the painting windows, skybox/void settings and look-around sliders, and GIF playback/placement controls.

- Click the number box, type a value, then press **Enter** or click another control to apply it.
- Press **Escape** to cancel an unfinished edit and show the current value.
- The slider still works. Dragging it updates the number box; typing updates the same slider and existing effect settings.
- Hover over a number box to see its allowed range. Negative numbers and decimals work where the original slider allows them. Locale-specific decimal separators and a decimal point are accepted.
- Depth layer counts use whole tick values. Out-of-range values, non-numbers, NaN and infinity are rejected. Invalid input never changes the setting; clicking away restores the last valid number.
- Disabled or hidden sliders keep their number boxes disabled or hidden too.

This adds a UI adapter without changing any of the previous 100 tracked files, existing slider handlers, save formats, Unity companion or shader code. Original numeric storage precision and ranges still apply. Earlier manuals remain included unchanged; this note supplements their slider instructions.

Developer build: `./Build-ExactValues.ps1 -InnoCompiler 'A:/VRChat Texture Flow/tools/InnoSetup/ISCC.exe'`.

Validation: `dotnet run --project tests-numbers -c Release`. This checks all original hashes, sliders across all workflows and painting tools, exact-value propagation, range/tick checks, localized input, Enter/Escape/focus behavior and disabled controls. The original desktop and GIF suites also run unchanged. No Unity integration changes were made.
