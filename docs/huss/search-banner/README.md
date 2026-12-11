# Search placement and image banner checkpoint

Unreleased 0.2.1-dev revision, tested in an isolated macOS Roblox Studio client on 12 December 2026. No Roblox Player session was modified.

The original search control uses the same CreateLabel renderer, font, icon, dimensions and search callback. Its new parent and position place it immediately left of the default minimize button. The three window buttons retain their original code, dimensions and positions. The sidebar no longer reserves space for search; the banner is its first element, with the tab list directly underneath.

An actual updated screenshot was captured locally at docs/huss/search-banner/updated.webp, with the unmodified upstream capture at original.webp. The Mac disconnected before these image files could be uploaded to GitHub. They must be uploaded from the existing checkpoint when the connection resumes, without recreating or changing the design. This source checkpoint does not claim that the screenshots are present on GitHub.

The sample is Roblox's built-in sky texture (rbxasset://textures/sky/sky512_ft.tex), configured only in tests/studio/ComparisonScenario.lua. It uses Height=80, ImageOnly=true and ScaleType='Crop'. Crop preserves aspect ratio while filling the available width. Fit is the default and shows the complete image without cropping. The library contains no sample image or forced branding.

Both renders use a 720 × 520 logical-pixel window, original Dark theme, original font, four identical tabs, identical controls and values. Crops are the same 1500 × 1110 physical-pixel rectangle, including the surrounding shadow, without resizing or UI retouching. The [approved earlier restoration comparison](../restoration/README.md) remains unchanged.

Validation before the disconnection:

- 16 live Studio banner/search assertions passed, including source resolution, numeric asset ID conversion, no stretching, invalid-state retention, image-only display and removal of reserved space.
- Original minimize, fullscreen and close objects matched upstream absolute position and size.
- Minimum 560 × 350 and normal 720 × 520 layouts passed.
- The captured main-content and window-button regions have zero changed pixels against the new upstream capture.
- All 60 unaffected source modules still match pinned upstream hashes.
- Changed production modules and Studio checks compiled successfully.

The search renderer and click callback are unchanged. Physical click-through was unavailable through the native automation connection; no end-to-end search-input claim is made. This is a layout/content correction, not a component redesign or a performance benchmark. No release or tag has been published.

Local recovery files: work/windui-search-banner/updated-full.png, original-full.png, studio-checks.txt and updates.json. See [API](../SIDEBAR.md).
