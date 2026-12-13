## 1.1.0 review candidate

- Opt-in searchable/refreshed dropdowns, live sliders with debounced callbacks, loading buttons and expanded callback errors.
- Add scoped cleanup, reusable control factories, temporary help and pure config migration.
- Stock components/design stay unchanged; desktop/phone Studio checks remain unverified.
- No release or merge. See docs/huss/USER_CONTROLS.md.

# Huss WindUI changelog

## 0.2.1-dev (unreleased)

Review branch only, based on approved source 097f2fa:

- Added Studio-only opt-in keyboard search, window-state hooks through existing profile custom data, and reduced motion. Defaults retain the approved appearance and motion.
- Assigned native banner content IDs without waiting for art, and deferred/cancelled custom image resolvers with banner geometry reserved.
- Deferred allocation of original icon packs until first use; all pinned pack data and icon resolver functions remain unchanged.
- Added separate owned-Studio functional and cold-input benchmark fixtures. No release, tag or merge is authorized.

- Moved the existing search control beside the default minimize button without changing the three window buttons or search callback.
- Moved the optional banner into the former sidebar search slot, directly above tabs.
- Added image-only display, numeric/content asset IDs, configurable image source resolution, and aspect-preserving Fit/Crop modes. No default banner image or forced text.
- Added actual updated Studio preview, 16 banner/search checks, original button geometry checks, and minimum-size layout checks.
- Restored the original WindUI appearance and interaction code from official upstream 1.6.66.
- Removed the rejected v0.2.0-dev visual modifications. Its existing tag and history remain intact.
- Retained an optional title/image sidebar banner with configurable height. The initial restoration's disabled-banner render matched upstream exactly, before the later authorized search relocation.
- Added matched Studio screenshots and upstream source-hash validation.
- Publication held pending user review.

## 0.2.0-dev

- Added a configurable Huss Hub banner inside the sidebar, immediately above the tabs.
- Added compact icon navigation, adjustable sidebar width and an optional owned accent pulse.
- Introduced provisional lime/purple tokens, selection rails, clearer toggle tracks, compact status badges and dividers.
- Made slider movement input-driven, snapped relative to the minimum, and released transient drag connections.
- Made dropdown open/close interruption-safe and corrected viewport placement and overlay display order.
- Refined tooltip and notification presentation, validated color hex input and fixed deferred empty-page placeholders.
- Expanded the standalone showcase; kept native Studio fixtures under tests/studio.
- Preserved upstream API conventions, DarkLua tooling, upstream history and the original MIT license.

## 0.1.0-dev

- Established the official h4chub/WindUI fork, preserving upstream history and MIT license.
- Transferred source-level motion, cleanup, typography, native toggle, lazy components and provisional themes.
- Kept the original DarkLua build path. Production library, application and Studio tests have separate entry points.
- Development preview only; full interaction and comparative performance validation remain pending.

## Upstream changelog

# 1.6.66

## Changelog

- added `CodeSize: number`, `CodeTheme: table`, `CanCopied: boolean` and `Height: UDim` to [Code](https://footagesus.github.io/treehub-web/docs/windui/code) element (#91)
- changed PandaDev API url in [Key System](https://footagesus.github.io/treehub-web/docs/windui/keysystem) (#92)
- fixed [Section](https://footagesus.github.io/treehub-web/docs/windui/sections) bg (in custom themes)
- fixed [Colorpicker](https://footagesus.github.io/treehub-web/docs/windui/colorpicker) issue
- fixed `Viewport` bug when u can pinch it outside
- fixed [Window](https://footagesus.github.io/treehub-web/docs/windui/window) Drag with multiple fingers (#79)
- added `ProgressBar` element (#95 by [BitRevenant](https://github.com/BitRevenant)) [Github PR](https://github.com/Footagesus/WindUI/pull/95)
- fixed `Dropdown.Locked` (#94 by [BitRevenant](https://github.com/BitRevenant)) [Github PR](https://github.com/Footagesus/WindUI/pull/94)
