# Controlled Studio previews

Production remains built by the upstream DarkLua workflow. This folder contains only test fixtures and legacy harnesses.

1. Run `python3 tests/studio/build_preview.py` from the repository root.
2. Open `tests/studio/generated/Huss-WindUI-Showcase.rbxlx` in a separate Studio window and press Play.
3. In the **client** command bar, run:

```lua
local root=game.Players.LocalPlayer.PlayerScripts.WindUI
require(root.tests.studio.Checks).Run(require(root))
```

The generated Hub place uses the separate `apps/huss-hub/` consumer. Generated fixtures are ignored by Git and never enter `dist/main.lua`. Run tests only in this isolated place, never a live game session. Screenshots in `docs/huss/previews/` are actual macOS Studio renders.
