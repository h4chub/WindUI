# Current source changes: original appearance restored

Reference: Footagesus/WindUI d2c9bac5f96f997418d680d19cb759892542e492, version 1.6.66.

All original typography, themes, colors, radii, spacing, shadows, tabs, controls, notifications, icons and animation code have been restored directly. 60 unaffected upstream modules match the official Git blob hashes exactly.

| Remaining difference | Purpose |
|---|---|
| src/Init.lua | Keeps keyless initialization and normal PlayerGui parenting. No style overrides. |
| src/modules/Creator.lua | Uses the same upstream icon resolver with locally loaded original packs; disconnects all signals without skipping array entries. Original font, rendering and Tween implementation restored. |
| src/components/window/Init.lua | Moves the original CreateLabel search instance into the top bar, keeps its callback unchanged, removes its former sidebar reservation, and mounts the optional banner. Window button construction is unchanged. |
| src/components/SidebarBanner.lua | Optional banner in the vacated search slot. Configurable content sources, image-only display, height and aspect-preserving Fit/Crop. No default image or forced text. Disabled removes only the banner reservation. |
| src/modules/IconProvider.lua | Upstream resolver and six original pinned icon packs, without runtime code fetching. |

The custom Huss themes, status cards, redesigned toggles/sliders/dropdowns, selection rails, compact sidebar, accent pulse and Builder Sans substitution are removed from the current library. They remain archived in v0.2.0-dev.

The original MIT license and upstream history remain intact. Production still uses the upstream DarkLua build path. The app and Studio comparison remain separate from library source. Existing stored preferences are retained; legacy appearance overrides are no longer applied to the locked renderer.

See [actual matched comparison](restoration/README.md), [banner API](SIDEBAR.md) and build/visual-lock.json. No correction release has been published.
