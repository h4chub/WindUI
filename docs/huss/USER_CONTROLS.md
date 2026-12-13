# User controls, 1.1.0 review candidate

Scripters build scripts. Users operate them. These additions help both: compact searchable dropdowns, a refresh icon in the same row, sliders with live counters and deferred expensive callbacks, loading buttons, expanded error notifications, optional help, cleanup and safe data migration.

This is opt-in. The original WindUI API, controls, themes and defaults remain unchanged. No release or merge has been made. Studio desktop/phone behavior is unverified. Local logic tests do not establish rendering, input latency, mobile usability or performance.

## Start

```lua
local UX = WindUI:UserControls(Window)
```

This scope belongs to the window and cleans up registered resources when the window is destroyed. Calling UX:Destroy() stops its owned work; it does not delete the original window or restore effects of previously executed application callbacks. The original stock controls remain available through their usual methods.

## Searchable dropdown with a small refresh icon

```lua
local Quality = UX:Dropdown(Tab, {
    Id = 'quality', Title = 'Quality',
    Values = {'Low', 'Medium', 'High'}, Value = 'Medium',
    OptionsProvider = function() return {'Low', 'Medium', 'High', 'Ultra'} end,
    Callback = function(value) print(value) end,
})
```

Search appears inside the original opened dropdown. The refresh icon is in the existing row, beside the selector. The provider runs only after a click/tap; no polling or automatic HTTP fetch is added. Repeated refresh clicks are ignored while the provider runs. Existing valid single/multiple selections are retained. Missing options clear without selecting a replacement or running a feature callback. Refresh also preserves the current search text and reapplies filtering.

Quality:Refresh(values) performs the same quiet refresh. Explicit Select keeps its usual callback behavior. Supported options are unique strings or objects with Title and an optional stable Id. Lists must be dense, with at most 500 entries. A stable Id lets a label change without losing selection. The original stock Tab:Dropdown is untouched.

## Debouncing without delaying the visible number

```lua
local Level = UX:Slider(Tab, {
    Title='Level', Step=1, Value={Min=0, Max=100, Default=50},
    Debounce=0.2,
    Callback=function(value) applyExpensiveSetting(value) end,
})
```

The original slider updates its thumb, textbox and stored value immediately. Only Callback waits until input stops changing for 0.2 seconds. It receives the latest original WindUI value, with its normal type/format. Level:FlushCallback() delivers pending work immediately. Unload or destruction cancels pending callbacks. Debouncing does not guarantee every integer will be drawn between display frames, and does not make an expensive synchronous callback free.

## Loading buttons and callback errors

```lua
UX:Button(Tab, {Id='preview.refresh', Title='Refresh preview',
    Callback=function() refreshPreview() end})
```

The existing row displays Loading… while a callback yields, blocks repeated clicks and restores its title afterward. Failures are caught with a traceback. UX:Wrap(sourceId, callback) provides the same protected error reporting for other trusted callbacks.

One expanded notification-style panel displays the error and source, using existing WindUI colors/font/radius. Repeat errors update the count rather than stacking panels. Console output is an actual error in a separate thread, once per distinct recent error. The recent-error set is bounded at 16. Dismissing a repeated error keeps that same error panel dismissed until a different error occurs. The panel and text are bounded to the viewport, with scrollable details. Long UI/copy text is capped at 32768 bytes; console output receives the original traceback.

Copy error calls only an explicitly supplied trusted host action, if one is available:

```lua
local UX = WindUI:UserControls(Window, {CopyError=supportedHostCopy})
```

The function must return true only after actual success. No clipboard globals, executor APIs, outbound requests or external services are used. Standard Roblox does not expose a clipboard write action here. Without a bridge, the button selects the error text and asks the user to use their device's Copy command. This fallback is implemented but has not been verified on desktop or mobile. No error is sent anywhere automatically.

## Tooltips

```lua
UX:Help(MyButton, 'Extra information, visible on hover or tap.')
```

Help adds a small info icon beside an existing button's content. It uses WindUI's tooltip styling and closes when the window hides. Descriptions remain always-visible text; tooltips are optional temporary help. UX:Tooltip(helpTarget, text) can bind a separate native help button. New tooltips show/hide without lingering decorative tweens. Stock tooltips are unchanged. Physical touch, child-button hitboxes and small viewport positioning require Studio/device review.

## Cleanup Manager

```lua
UX.Cleanup:Add(connection)
UX.Cleanup:Add(instance)
UX.Cleanup:Add(function() stopOwnedWork() end)
UX.Cleanup:Add(tween, 'Cancel')
```

Register only resources this UI owns. Supported resources include connections, Instances, task threads, cleanup functions and objects with Destroy/Disconnect/Cancel. Cleaning is idempotent and continues if one resource fails. Nothing unrelated is discovered or stopped automatically. Active Lua work cannot be undone; cooperative callbacks should check UX.Cleanup.Closed after yielding if they own external effects.

## Reusable components

```lua
UX:RegisterComponent('Appearance', function(ux, tab, options)
    return tab:Dropdown({Title=options.Title or 'Theme', Values={'Dark','Light'}})
end)
local first = UX:AddComponent('Appearance', MainTab, {Title='Theme'})
```

A component is a trusted local function that builds a group of normal controls. Each call creates a separate group; it is not a shared dropdown containing feature code. Factories are scoped to this window and are never included in config data.

## Config migration

```lua
local updated, reason = UX:MigrateConfig(oldAppearance, 1, 2, {
    [1]=function(data)
        data.TextScale=data.TextSize/100
        data.TextSize=nil
        return data
    end,
}, function(data)
    return type(data.TextScale)=='number' and data.TextScale>=0.85 and data.TextScale<=1.2
end)
```

This converts a copy, validates it and returns data. It does not activate settings, call element callbacks, write files, overwrite preferences or add another config system. The application can preview the result before using its existing supported configuration backend. Migration steps are trusted local code, never loaded from imported presets. Unsupported versions, missing steps, nonfinite values, functions, metatables, cycles or excessive data are rejected. Limits: schema 1–32, depth 16, 2048 nodes, strings 8192 bytes. Keep the old profile until the converted one has been reviewed and accepted.

## Verification

- 27 pure helper contracts and 16 facade contracts with explicit UI/notice doubles passed on host Lua.
- Original visual-source checks still pass: all stock visual modules remain unchanged. Init adds only a lazy opt-in method; the guard verifies its removal recovers the exact baseline source.
- Syntax checks cover all new modules. The original DarkLua build is run by GitHub Actions on this review branch; see the linked commit/workflow status rather than treating source tests as a bundled build result.
- No fresh Studio Test/client was run for these additions. The prior check exposed the old review window; no Player execution is authorized or attempted. Desktop/phone UI, error console display, actual copy behavior, dropdown search/refresh hitboxes, responsiveness and teardown remain unverified in Roblox.
- No frame-time or zero-lag claim is made. The standard slider's original rendering/motion path is unchanged, and helper timers are bounded/cancelable, but actual interaction performance still needs measurement.

The neutral Studio example is examples/UserControlsStudio.lua. Pass a locally required candidate bundle from a verified owned fixture, never run it in an older review window or a live Player session. Stop Test and close only your own fixture afterward. Existing local 1.0.0/1.0.1 ZIP fallbacks and immutable version files are preserved. Live docs and the existing loader branch are not changed by this review branch.
