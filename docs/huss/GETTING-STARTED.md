# Huss WindUI · Developer guide

Our maintained WindUI fork keeps upstream's API and original default appearance. The optional sidebar banner is part of the library; game logic and the optional owned-Studio HUSS art/theme preset remain separate. Original MIT license and Footagesus credits are retained.

## Load the latest review build

```lua
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/h4chub/WindUI/review/huss-theme/dist/main.lua"))()
```

This returns the library. It does not create a window, add game logic or run a demo. This pattern needs a compatible host that supplies HTTP retrieval and `loadstring`; ordinary Roblox LocalScripts do not supply it. For owned Studio testing, use the saved fixture and ModuleScript entry point. No executor integration or game execution was added or tested.

## Simple version numbers

Use a frozen numbered download instead of a commit ID:

```lua
local VERSION = "1.0.0"
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/h4chub/WindUI/review/huss-theme/versions/" .. VERSION .. ".lua"))()
```

`1.0.0` is the numbered snapshot of the standard CI-built bundle from `3dcd1bde4f9c8893d06a3ddb86fb653a12891a67`. It retains the current review status and testing limits; the number is not a new stability certification, Git tag, or release. The inherited internal package label remains unchanged. Existing numbered snapshots are write-once: future updates use a new number, while the latest URL keeps advancing. The version directory is never overwritten by the automatic build job.

## Pin by commit instead

```lua
local VERSION = "review/huss-theme"
-- To freeze a version, replace VERSION with its full 40-character Git commit SHA.
local URL = "https://raw.githubusercontent.com/h4chub/WindUI/" .. VERSION .. "/dist/main.lua"
local WindUI = assert(loadstring(game:HttpGet(URL), "@huss-windui/" .. VERSION))()
```

| Selection | Behavior |
| --- | --- |
| `review/huss-theme` | Loads this branch's current bundled build on each new invocation |
| Full commit SHA | Loads those exact historical bytes, even after later updates |
| `19f9d88a65d431d36993e5584cd16705fefc532e` | Preserved usability fallback, before the new rounded-banner links |
| `10c364daf7477395f28e65e3d2e2f00ac23d589d` | Preserved optional-theme before checkpoint |

Find a version by opening the repository's commit history and copying the full SHA of a commit containing the desired `dist/main.lua`. No new semantic-version tags or releases were created. Do not use the inherited package version alone to identify this review candidate; use its commit. Pin production consumers instead of silently adopting review changes.

Latest means the next execution fetches the latest published bundle, subject to the host's HTTP cache. Already running windows are never hot-patched. There is no polling, remote update checker or background execution. An unavailable fetch raises an error rather than secretly falling back to another version. Loading the library twice creates independent runtime state; owners should unload the prior window before intentionally replacing it.

## First window

```lua
local Window = WindUI:CreateWindow({
    Title = "Huss Hub",
    Author = "Your project",
    Size = UDim2.fromOffset(720, 520),
    Theme = "Dark",
    Banner = false,
})
local Home = Window:Tab({Title = "Home", Icon = "house"})
Home:Button({Title = "Test button", Callback = function()
    print("Clicked")
end})
Window:SelectTab(1)
```

The original Dark theme remains the default. Loading this bundle does not force the HUSS gradient or an artwork asset.

## Optional image-only banner

```lua
local ok, reason = Window:SetBanner({
    Enabled = true,
    ImageOnly = true,
    Image = 1234567890, -- Replace with your own accessible Roblox image asset ID.
    Height = 80,
    ScaleType = "Fit",
    Links = {
        {Label = "Discord community", Url = "https://discord.gg/PROJECT_PLACEHOLDER"},
        {Label = "Documentation", Url = "https://docs.example.com/huss"},
        {Label = "Product storefront", Url = "https://store.example.com/products/PROJECT_PLACEHOLDER"},
    },
    OnLinkConfirmed = function(destination)
        print("Confirmed locally:", destination.Host) -- Inert observer only.
    end,
})
assert(ok, reason)
```

Use your own valid image ID. The example number is a placeholder, not a bundled HUSS image. Numeric IDs, `rbxassetid://`, supported Roblox content sources and a configured `ResolveImage` function are supported. Fit preserves the entire picture; Crop fills a matched wide row without stretching. The reviewed wide art matches the existing row. Custom aspect ratios can be cropped by Crop, so choose Fit when the whole source must remain visible. Art loads asynchronously into reserved space.

No links leaves a passive banner. One destination opens confirmation directly. Multiple destinations show a small in-window list, then confirmation with the actual host, Cancel and Continue. URLs come only from trusted project configuration and must pass conservative HTTPS validation. Invalid updates return `nil, reason` while preserving the previous configuration. `Links={}` restores passive behavior; `Window:SetBanner(false)` disables the banner.

Continue currently calls only the configured local observer. External opening is unavailable in this owned Studio review; no browser/purchase/clipboard workaround is implemented. Any future host action must be officially supported there. Never populate these records from untrusted remote or player input.

## Existing controls and optional review features

Original WindUI component APIs remain in place. See the [upstream component documentation](https://footagesus.github.io/WindUI-Docs/) for buttons, toggles, sliders, dropdowns, inputs and dialogs. Our approved search placement and banner are documented in [SIDEBAR.md](SIDEBAR.md). The optional Studio-only usability hooks are described in [STUDIO-USABILITY.md](STUDIO-USABILITY.md). The HUSS theme/gradient modules live under `tests/studio/huss`, use existing WindUI APIs and are opt-in owned-Studio presets. They are not hardcoded into the core bundle.

## How updates reach scripts

Maintainers push source changes to this review branch, run the existing visual/boundary checks and test in the owned fixture. The existing GitHub build workflow now includes this branch, uses upstream's pinned DarkLua build, and commits the resulting bundle/checksum back to the same branch if changed. The latest URL keeps its path; pinned commit URLs stay fixed. No automatic release, merge, or tag is part of this flow. A failed build does not publish partially generated output. The first upload includes the exact Studio-tested local review bundle, explicitly marked as a module-table splice until standard CI rebuild succeeds.

This establishes the delivery path; it is not an unattended promise that changes made outside this workflow will be published. Future development sessions should commit tested source and verify the corresponding bundled update. Do not move an owner's pinned ref for them.

## Current validation limits

The local review passed 31 Studio assertions through `HussWideReview.Show`. Native banner Esc canceled without confirmation callbacks and restored focus after Roblox's own menu closed. Touch remains unverified because official VirtualInput reports `SendTouch: not supported yet`; native Tab is also unverified. Older search-Esc, full-rate motion and cross-session config gaps remain open. The remote HTTP/loadstring path has not been executed in a game or Player. See the [detailed local-review report](LOADER-VALIDATION.md).
