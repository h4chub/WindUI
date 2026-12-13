# Avatar preview, Studio checkpoint 1.0.2

An opt-in companion for the pinned local WindUI 1.0.0. This is a review prototype, not a public release or a change to the default library.

- Real local 3D yellow/blue/green mannequin with no face.
- Preview stays to the right of the main window. The circular arrow sits between them.
- Arrow keyframes rotate flat through 720 degrees with deceleration. Preview slides left and fades with a left-to-right wipe.
- Drag the dummy to rotate it. Box, name and health are cosmetic overlays on this dummy only.
- Cancel/reverse reveal transitions; short-lived drag listeners; explicit cleanup. Runtime responsiveness and cleanup still need Studio verification.

## Open the checkpoint

Download [Huss-Avatar-Preview-1.0.2-local.zip](Huss-Avatar-Preview-1.0.2-local.zip) from this directory and extract it. It includes the exact pinned ModuleScript, add-on model, complete blank-place fixture, sources, license, checksums and installation notes.

1. Open `HussAvatarPreview-1.0.2-Owned-Local.rbxlx` in Roblox Studio.
2. Before Test, confirm that exact title, ReplicatedStorage > FixtureIdentity = `HussAvatarPreview-1.0.2-Owned-Local`, and the matching AvatarReviewBootstrap under StarterPlayerScripts.
3. Leave script HTTP disabled. Use Test/client, never Run or an old review window. Check client Output for `[HUSS_AVATAR_READY]` with the matching identity.
4. Check circle hide/reopen, two flat spins, rapid reversal, dummy rotation, overlays, main hide/reopen, resize and reduced motion. Stop Test and close only the test fixture.

The source files alongside the ZIP mirror the archived prototype. To rebuild with `python3 build_local.py`, use the fully extracted ZIP directory, which supplies the pinned `HussWindUI-1.0.0-local.rbxmx`. No downloads are performed by the builder.

Local version selection: `require(game.ReplicatedStorage.HussWindUI)("1.0.0")`. The package retains its `"Rollback"` version. Omit the avatar add-on to use standard WindUI.

## Actual checks and limits

Passed: six Lua files parsed, 34 pure motion/geometry checks, package XML/source roundtrip, pinned library and rollback hashes, four previous fallback ZIP hashes and ZIP integrity. Pure tests can be rerun with `lua test_motion.lua .`.

These are code/package checks, not Roblox execution. The latest Studio attempt found the exact new fixture in the file picker but continued to expose the pre-existing WindUI-HUSS-Wide-Review window after Open and window switching. The new document identity/bootstrap could not be verified, so Test was not started. Stop and End Session were disabled before leaving the old window idle.

Rendering, input, animation quality, minimum-screen readability, runtime cleanup and frame times remain unverified. No FPS or offline-rendering claim is made. ViewportFrame does not cast shadows; this prototype approximates contact shading using static geometry. Stock font/icon assets can depend on Roblox cache/network availability even though script HTTP and remote code loading are disabled.

The owner waived the clip requirement and authorized this branch push. No merge, release, tag, live docs deployment or production loader update is included. Original source and default appearance are unchanged.

ZIP SHA-256: `759b040105a401ed7f97d6407c3cad9badc567e36c90212458dcdebe52004126`.
