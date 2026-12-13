# Avatar preview, local checkpoint 1.0.3

Owned Studio UI-only prototype on unchanged local WindUI 1.0.0. Not a release or live loader update. Checkpoint 1.0.2 remains the before version.

## Requested correction

- Torso, arms and legs retain their classic block proportions and colors, with a small edge radius: 0.075 studs on limbs, 0.09 on torso. Each rounded cuboid uses native core blocks, edge cylinders and corner spheres. No uploaded mesh, external texture or permission change. The head remains faceless.
- Contact shading has lower contrast and narrower falloff around arms, hips and inner legs, plus a softer elliptical footprint. ViewportFrame cannot cast shadows; this is simulated contact shading. Matching the reference's apparent depth requires visual inspection in Studio.
- Open preview: arrow rests left toward the main window. Closed preview: arrow rests right toward the preview. It keeps two complete flat spins plus the direction change needed to settle correctly. Rapid reversals cancel and retarget from the current angle.
- Closing wipes from the right edge toward the main window on the left. Opening reveals from left to right. There is no uniform whole-panel dimming. Existing slide distance, sizing, panel position and controls are unchanged.

Download and extract [Huss-Avatar-Preview-1.0.3-local.zip](Huss-Avatar-Preview-1.0.3-local.zip) for the complete self-contained fixture and pinned module. The [1.0.2 ZIP](Huss-Avatar-Preview-1.0.2-local.zip) remains unchanged in this directory.

## Exact owned fixture

1. Open `HussAvatarPreview-1.0.3-Owned-Local.rbxlx` in Studio.
2. Before Test, verify the exact document title, ReplicatedStorage > FixtureIdentity = `HussAvatarPreview-1.0.3-Owned-Local`, and matching AvatarReviewBootstrap under StarterPlayerScripts. Never run an old review window.
3. Leave script HTTP disabled. Use Test/client, not Run. Client Output must show `[HUSS_AVATAR_READY]` with that identity and `checkpoint=1.0.3`.
4. Check the noob silhouette and shading from front and oblique views. Close/open slowly and rapidly: arrow endpoints must face the correct destination; closing removes the right side first; opening reveals the left side first. Check reduced motion, main hide/reopen, resize and unload.
5. Stop Test and close only this fixture. Preserve other Studio documents. No new clip is required by the owner.

## Install / local version / rollback

The fixture is self-contained. The add-on model `HussAvatarPrototype-1.0.3-local.rbxmx` is inert until called. The bundled `HussWindUI-1.0.0-local.rbxmx` retains its existing `Versions.V1_0_0` and `Versions.Rollback` unchanged.

`require(game.ReplicatedStorage.HussWindUI)("1.0.0")` selects the local pinned library. Omit the add-on for standard WindUI, or reopen the preserved 1.0.2 ZIP to compare the before checkpoint. This adapter does not target the Rollback version.

Rebuild from the extracted directory with `python3 build_local.py`. No code is downloaded or loaded from HTTP. Stock fonts/icons can still depend on Roblox cache/network; cold-cache offline rendering is unverified.

## What actually passed

Eight Lua files parsed with Lua 5.4. The motion suite passed 79 pure geometry/keyframe/source checks, including arrow endpoints, retargeting and wipe direction. The model suite passed 548 geometry assertions using minimal data doubles, including unchanged outer bounds, rounded topology and passive instances. The builder checked exact pinned library SHA-256 and XML source roundtrip. Package integrity and older checkpoint hashes were also checked.

These are not Roblox engine tests, Luau type checks or proof of rendering. The model is 199 static Parts, up from 87; creation/frame time and memory are not profiled. No FPS claim is made. Actual contour smoothness, shading, transparency behavior, pointer/touch hitboxes, resize and runtime cleanup remain unverified in Studio. The previous native window-selection blocker is recorded in verification.json; no old review window was run.

No production source, stock theme, default layout, remote loader, gameplay behavior, release, tag, merge, upload of Roblox assets or live docs deployment is included.
