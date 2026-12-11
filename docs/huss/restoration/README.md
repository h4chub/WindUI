# Original WindUI restoration comparison

Status: unreleased correction awaiting review. v0.2.0-dev was rejected and remains unchanged in Git history.

![Original WindUI beside the fork with its optional sidebar banner](comparison.webp)

Both panels are actual macOS Roblox Studio renders from one isolated client on 12 December 2026:

| Setting | Both renders |
|---|---|
| Window | 720 × 520 logical pixels |
| Theme | Original Dark |
| Font | Original rbxassetid://12187365364 |
| Tabs | Controls, Selection, Overlays, Settings |
| Controls and values | Same shared scenario |
| Library reference | Footagesus/WindUI d2c9bac5f96f997418d680d19cb759892542e492 |
| Icon data | Original submodule 46d30c19ba7bc601d6ec794a48dc3a89568b1eec |

The right panel adds only an 80-pixel banner and moves the original tab list down by the banner height plus a six-pixel gap. Main content geometry and the surrounding sidebar remain unchanged. The banner uses WindUI's own round-frame renderer, theme token and font. No accent colour, decoration, pulse or redesigned control is added.

An additional capture with the banner disabled is pixel-for-pixel identical to the upstream capture across the entire 1500 × 1110 screenshot crop: **zero changed pixels**. The crops include the complete window and surrounding shadow, use the same coordinates, and have not been resized. The comparison sheet only adds labels outside the captures. Original individual images: [upstream](original.webp), [banner enabled](banner.webp), [banner disabled](disabled.webp).

The baseline's UI modules are unmodified upstream source. The isolated fixture converts relative require paths into native ModuleScript paths and uses upstream's SetParent API to mount the baseline in PlayerGui. These test adaptations are outside production source. No source font or asset is substituted.

All 60 unaffected upstream Luau modules match their official Git blob hashes. Only Init.lua, modules/Creator.lua and components/window/Init.lua have the documented limited changes. The six icon packs also match the original pinned submodule. See build/visual-lock.json.

Eight banner assertions passed in the live Studio client: parenting/title, unchanged sidebar size, reserved space, custom height/image, invalid input retention and exact geometry restoration on disable. Eighty-five source/example/check modules compiled successfully.

The locked visual behavior is restored, including upstream's existing interaction behavior. Pointer interaction across every component and repeated performance comparisons are not implied by this visual check.
