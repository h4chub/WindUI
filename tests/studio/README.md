# Controlled Studio comparison

The production library is built with upstream DarkLua tooling. This directory is separate from production.

From a normal fork clone with its upstream Git history and initialized icon submodule, run:

```sh
python3 tests/studio/build_comparison.py
```

This extracts the pinned upstream commit from Git into a temporary directory, creates two native ModuleScript trees and applies one shared scenario. Alternatively set WINDUI_UPSTREAM_DIR to an exact local upstream checkout. Only native require paths are adapted in the generated fixtures.

Open tests/studio/generated/WindUI-Locked-Comparison.rbxlx in an isolated Studio window and start a client. Use the client command bar:

```lua
local comparison=require(game.Players.LocalPlayer.PlayerScripts.Comparison)
comparison.Show('Original',false)
-- Capture the settled original window.
comparison.Show('Modified',true)
-- Capture the settled banner window at the same dimensions.
comparison.Show('Modified',false)
-- Capture relocated top-bar search with no reserved banner space.
```

ComparisonScenario.lua supplies identical dimensions, theme, tabs, components and values. The baseline uses upstream's SetParent API; its UI components, original font and original icon data are unmodified. Generated XML is ignored by Git. It is not a production bundle.

Checks.lua contains banner/search geometry, aspect-ratio and source validation assertions. legacy/ and the old build_preview.py are retained only as historical harnesses; their v0.2 custom-component assertions are obsolete.

Never run the fixtures in an active Roblox Player session. Actual screenshots and provenance are under docs/huss/restoration/.
