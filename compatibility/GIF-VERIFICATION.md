# GIF feature verification ? 0.5.0

Recorded on Windows with Unity 2022.3.22f1 and an RTX 4070, using disposable projects only.

- **100 desktop checks:** all 73 pre-existing tracked file hashes unchanged; GIF decoding/color/frame delays/loop speed, background disposal, partial-frame coalescing, proportional detail reduction, overlong/non-GIF rejection, invalid settings, separate third-tab startup and suppressed nested tabs, automatic mask fitting, failed-load preservation, animated/transparent CPU preview, independent clips/speeds, save/open masks/frames/settings, separate request exports, automatic companion setup, path traversal refusal, disabled-area mapping, and accessibility of both older workspaces.
- **22 Unity/GPU checks:** array/timing asset creation and independent settings; stale-session, expiry, path, renderer and material guards; exact-slot apply, other-slot preservation, receipts, idempotent replay and restore; D3D11 frame order, variable delays, looping, fixed masks, GIF alpha, independent speed, prior-shape clearing, full eight-area shader compilation and material-reference reimport.
- **Live GIF integration:** actual desktop export/apply and restore communicated with a running Unity editor and restored the original material GUID.
- **Original regressions:** 71 desktop and 35 Unity checks; original D3D11 eight-area rendering; original live scrolling apply/restore; 65 skybox desktop checks and 17 skybox Unity/GPU checks; original skybox live apply/restore. The existing two-tab skybox desktop assertion runs with TEXTUREFLOW_DISABLE_GIF=1, without changing its source. Normal three-tab startup is covered above.

The .gifflow frame assets, masks and look settings are independently saved/reopened. Shader timings are persistent texture assets rather than material float arrays, so they do not depend on an editor-only in-memory array.

These tests do not certify every GIF codec edge case, every avatar/UV layout, sustained performance at the limits, headset stereo, VRChat upload/build, Android or native third-party shader support. Existing guide limits still apply.

Reproduce with the new tests-gif runners and the unchanged older test suites. Fixture runners must never target a personal avatar project.
