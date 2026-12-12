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
-- Capture the relocated top-bar search with no reserved banner space.
```

ComparisonScenario.lua supplies identical dimensions, theme, tabs, components and values. The baseline uses upstream's SetParent API; its UI components, original font and original icon data are unmodified. Generated XML is ignored by Git. It is not a production bundle.

Checks.lua contains banner geometry and validation assertions. legacy/ and the old build_preview.py are retained only as historical harnesses; their v0.2 custom-component assertions are obsolete.

Never run the fixtures in an active Roblox Player session. Actual screenshots and provenance are under docs/huss/restoration/.


## Approved-checkpoint usability review

`python3 tests/studio/build_review.py` builds a separate owned fixture using approved source 097f2fa and exact approved bundle 6cf1d0 against the current candidate. It uses Git history rather than a new upstream analysis; an exact extracted baseline can be supplied through WINDUI_REVIEW_BASELINE.

For functional checks, start a client and run:

```lua
local checks=require(game.Players.LocalPlayer.PlayerScripts.ReviewChecks)
checks.Run('native')
-- Destroy the returned entry before another run, or restart the client.
checks.RunIconPacks()
-- A fresh client can also run checks.Run('bundle').
```

For five cold matched runs with each banner state, use a fresh owned Edit fixture. The disabled test scripts are enabled only for this test:

```lua
game.StarterPlayer.StarterPlayerScripts.ColdClient.Disabled=false
game.ServerScriptService.ColdServer.Disabled=false
task.spawn(function()require(game.ReplicatedStorage.ColdController)end)
```

Wait for COMPLETE 20. The controller fixes HD 720 at ActualResolution 1280x720 and rejects a series if any measured viewport changes. Each case starts a fresh Play client and ends through StudioTestService. Raw results are checkpointed after every case at ReplicatedStorage.WindUIReviewTimings in Edit. The clock starts before the bundle clone/require and ends in the callback of an actual VirtualInput toggle click. The five-second Studio settling wait is outside the clock. Candidate keyboard search and window-state hooks are enabled; reduced motion is false. No profile backend or visible controls are added. Asset/disk caches are not purged. Do not interact with Studio during the timed series.

`ReviewRunner.Responsiveness('Baseline'/'Candidate')` measures actual minimize input, close completion, reopen readiness/geometry and a 40-pixel input drag. `ReviewClip.Run()` runs the owned UI capture sequence. These are isolated test modules, excluded from the standalone library. Physical Escape cannot be synthesized by Studio VirtualInput; the shared cancellation handler is tested and physical delivery remains a human check.
