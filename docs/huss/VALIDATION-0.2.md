# Validation: 0.2.0-dev

Date: 12 December 2026. macOS, Roblox Studio 0.750.0.7502041. Isolated local Studio client, never the active Roblox Player session.

## Completed

- 69 library, consumer, example and check modules compile with the Luau compiler.
- 16 assertions passed in the Studio showcase: overlay stacking, banner parenting and name, tab position, custom height, disable/re-enable, image content ID, invalid image retention, compact navigation, sidebar width, toggle callbacks and explicit suppression, slider step rounding, interrupted dropdown close, interrupted hide/reopen, minimum-height text visibility.
- Rendered the overview, controls, dropdown, compact sidebar and hub consumer in Studio. Previews are real renders cropped from the Studio window, not concept art.
- Original license checksum and production boundary checks are enforced by the GitHub build.

## Scope and limits

The assertions exercise the public API in a live Roblox client. Pointer automation could not target the Studio viewport on this host (`noWindowsAvailable`), so mouse/touch interaction and subjective animation quality still need a manual review. This is a development preview, not framework approval.

One warm modular showcase initialization sampled 36.52 ms, +2189 KiB Lua heap, 822 owned signals and 1089 ScreenGui descendants before deferred work settled. This includes five eagerly constructed showcase tabs and a noisy Studio process with installed plugins. It is not a production benchmark or an upstream comparison. Heap delta includes temporary allocations and is not retained memory. Full frame-time, steady-state memory, repeated-unload and matched upstream comparisons remain pending.

The existing 0.1.0-dev release remains available. No game-specific development or automatic execution in Roblox Player has been performed.
