# Huss WindUI changelog

## 0.2.1-dev (unreleased)

- Restored the original WindUI appearance and interaction code from official upstream 1.6.66.
- Removed the rejected v0.2.0-dev visual modifications. Its existing tag and history remain intact.
- Retained only an optional title/image sidebar banner with configurable height. Disabled matches the upstream layout exactly.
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
