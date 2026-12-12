# Owned Studio usability review

Status: review only. Approved rollback source: `097f2faeb0fd8a188a5331b5519bc0934e813bfd`. No release, tag or merge. The approved stock design, top-bar search and optional sidebar image slot remain the visual baseline.

## Opt-in API

```lua
local window = WindUI:CreateWindow({
    -- Existing window options, tabs and controls are unchanged.
    StudioFeatures = {
        SearchShortcut = {KeyCode = Enum.KeyCode.F, Modifier = Enum.KeyCode.LeftControl},
        RememberWindow = true,
        ReducedMotion = false,
    },
})
```

Omit `StudioFeatures` for the default behavior. This extension asserts `RunService:IsStudio()`; it is intended only for owned Studio places. `SearchShortcut = true` means Ctrl+F. A KeyCode without Modifier is also supported. The shortcut ignores processed events, other focused text boxes, Roblox menus and closed/destroyed windows.

The shortcut focuses the original search modal. Enter previews the top matching control by selecting its tab and scrolling it into view; it never invokes that control's callback. Search stays focused so the query can be refined. Esc cancels the preview, restoring the initial tab, each scroll position and prior GUI selection. Mouse/touch search keeps its original path. Studio VirtualInput reserves Escape for CoreGui, so automated tests exercise the common cancellation handler; physical Esc delivery still requires a human check.

`window:SetReducedMotion(true/false)` skips decorative tween durations and their window/search synchronization delays. Default durations and appearance are unchanged. No demo controls are added. This uses the existing Creator tween service rather than a second animation system. Existing non-animation waits, such as notification lifetime and tooltip dwell, remain intact.

## Existing configuration mechanism

The existing ConfigModule persists controls and custom data, but has no saved window geometry. There is no second storage backend or resize feature. When `RememberWindow` is enabled, `SetCurrentConfig(profile)` binds that profile's existing Save/Load methods and stores one versioned custom value, `__winduiWindowState`.

State includes active tab identity, per-tab scroll, normalized position and the existing window Size. Existing SetSize/SetUIScale APIs perform restoration. Missing/non-finite fields use current defaults; removed/ambiguous tabs retain the current tab; scroll is clamped. Unknown state versions are retained and are not overwritten. Fullscreen geometry is not saved. Viewport changes and reopen clamp the normal window into view, using existing UI scale for viewports smaller than minimum size.

Use the normal configuration creation/loading flow, then `window:SetCurrentConfig(profile)`. Normal profile Save/Load captures/restores state; closing also attempts to save. `window:SaveWindowState()` returns failure if a supported profile is unavailable. `CaptureWindowState()` / `RestoreWindowState(state)` are available for inspection. Standard Studio disables the upstream file backend: the automated persistence test uses a contract double for Get/Set/Save/Load and JSON roundtrip, not a claim of disk persistence. A host-provided supported config backend needs its own integration check.

## Banner and startup

Native Roblox image IDs are assigned immediately; the engine loads art asynchronously. Custom ResolveImage functions run in a cancellable deferred task. Banner height is reserved first, so slow/failed art does not move tabs. Disabling, replacing or destroying the banner invalidates older resolver jobs. No image polling or preload dependency is added.

Original icon pack data is allocated on first access instead of loading all six packs for a Lucide-only window. Public Icon/GetIcon/Icon2/AddIcons behavior and named pack access are retained. Pack field access and generalized iteration resolve its data. Direct `pairs(unusedPackProxy)` before first field access does not force resolution; consumers inspecting internals should access `.Icons` first. The pinned data is unchanged.

## Reproduction

Initialize the fork's pinned icon submodule, build through the original GitHub workflow, then run `python3 tests/studio/build_review.py`. The generator extracts the approved source and its exact generated bundle from Git history; `WINDUI_REVIEW_BASELINE` can point at an already extracted identical checkpoint.

Open the generated fixture in a separate owned Studio place. `ReviewChecks.Run()` is a client-only functional harness. `ColdClient.lua`, `ColdServer.lua` and `ColdController.lua` automate one case per fresh Play client, saving every result to an Edit-model StringValue. These test files are never bundled into production. See the accompanying performance report for measured results and evidence limitations.
