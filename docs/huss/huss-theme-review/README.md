# Optional HUSS owned Studio review

12 December 2026. Review only. The production library and bundle remain the
`19f9d88a65d431d36993e5584cd16705fefc532e` fallback. No release, tag or merge.

## Actual matched Studio captures

Left is the original Dark theme on the approved layout; right is optional HUSS.
Both use the same bundled library, fixture, controls, values and window dimensions.
These are cropped native Roblox Studio screenshots, with comparison labels outside
the UI. No UI was recreated, recoloured, stretched or generated for these images.

| State | Actual comparison |
| --- | --- |
| 720 × 520, banner on | [normal-on.png](normal-on.png) |
| 720 × 520, banner off | [normal-off.png](normal-off.png) |
| 560 × 350 minimum, focused input and locked dropdown, banner on | [minimum-on.png](minimum-on.png) |
| 560 × 350 minimum, focused input and locked dropdown, banner off | [minimum-off.png](minimum-off.png) |
| 720 × 520, focused existing search with Volume match | [focused-search.png](focused-search.png) |

## Preset and artwork

`tests/studio/huss/Theme.lua` shallow-clones Dark, registers HUSS with existing
`AddTheme`, and requires explicit `SetTheme('HUSS')`. It does not change Dark,
the initial theme, controls, geometry, fonts, motion or production source. It has
no imports, asset fetch, timer, polling or new theme system. Gold remains in the art.

The exact owner-selected PNG was read in place and SHA-256 verified:
`63b75e332e06853f544e738d632baf1893c4b56fa9f16628eae0338ba4bb6689`.
It is 183,505 bytes, 447 × 447. Pixel (20, 320), RGB (93, 136, 221), supplies
the one blue `#5D88DD`. Navy surfaces and neutral whites are in [palette.json](palette.json).
The checked solid palette pairs meet 4.5:1; blue on ElementBackground is 4.582:1.
These calculations do not certify every alpha-composited, disabled or transient
state. The disabled overlay remains WindUI's original design.

The existing optional banner uses height 80, image only and `ScaleType.Fit`.
The full square artwork and HUSS wordmark stay visible, without stretching,
additional text or overlays. The file is not included in the repository, core
bundle or generated fixture, and no Roblox asset was uploaded. Studio's native
`StudioService:PromptImportFileAsync({'png'})` supplied a temporary image ID.
The test consumer binds that ID to the existing banner ImageLabel. This is a
Studio-only preview bridge, not an expansion of production image-source policy.
The file object must stay alive and must be imported again in a fresh session.

## Repeat the owned review

Generate the standard fixture using the existing builder, then add the preset:

```sh
WINDUI_REVIEW_BASELINE=/path/to/approved-baseline python3 tests/studio/build_review.py
python3 tests/studio/huss/build_review.py
```

Open `tests/studio/generated/WindUI-HUSS-Review.rbxlx` in your owned Studio fixture.
Cold automation stays disabled. Use the HD 720 simulator, 1280 × 720,
Fit to Window. Start the owned Play client and wait for `[WINDUI_REVIEW] Ready`.
Import the verified original file from the client command bar:

```lua
task.spawn(function()
    local f = game:GetService('StudioService'):PromptImportFileAsync({'png'})
    if not f then return end
    _G.HussStudioArtFile = f -- retain the File while the preview is open
    _G.HussArt = f:GetTemporaryId()
end)
```

Select the original local PNG in the native file chooser. After import completes:

```lua
task.spawn(function()
    local r = require(game.Players.LocalPlayer.PlayerScripts.HussReview)
    r.Show('HUSS', true, 720, 520, false, _G.HussArt)
    r.Check()
end)
```

Use `'Dark'` for the stock theme, `false` for banner off, or `560, 350, true`
for the minimum window with the existing input focused and dropdown locked.
The Theme dropdown retains the stock demo's inert sample value `Dark`; it is not
a new HUSS selector. Apply the review theme through the API as shown.

## Checks actually run

- Native Studio 0.750.0.7502041 on the same Mac, owned local fixture, bundled
  candidate from 19f9d88. HD 720, 1280 × 720; ScreenGui measured 1278 × 720.
- Ten matched captures: both themes, banner on/off, normal/minimum sizes, plus
  focused existing search. [studio-checks.json](data/studio-checks.json) records
  actual sizes, focus, lock, image loading, Fit and image-only state.
- All four banner-on normal/minimum theme cases reported image loaded, Fit,
  image-only and reserved height 80. Both search cases had focus and a top match.
  The search/window-button horizontal gap remained 9 logical pixels in every case.
  This is geometry evidence, not a fresh physical button-hit test.
- Original Dark table values were asserted unchanged before and after each theme
  application. A fresh Dark window was captured before and after registering HUSS:
  **0 changed pixels out of 980,088**. See [default-parity.json](data/default-parity.json),
  [stock-control.png](stock-control.png) and [default-registered.png](default-registered.png).
- Visual-lock guard: 58 upstream modules match and reviewed boundaries pass.
  Library/license check passes. All 66 runtime Lua files plus bundle and license
  matched the 19f9d88 Git blobs (68 matches, zero differences). Production bundle remains 1,331,277 bytes,
  SHA-256 `7223d31df9b688455b87ae3f1f1fd2fb3500140686bfa68644be8edd6e1b53da`.
  Startup and response benchmarks were not repeated or reinterpreted.
- The owned client was stopped and simulator restored. Studio confirmed Edit
  mode. No Roblox Player session was executed.

Setup errors are retained in the local raw log: an initial synchronous import was
cancelled, a check was called before a case existed, and one fresh-client command
arrived before LocalPlayer was ready. These were corrected before capture.
Empty/unfinished reference screenshots were rejected and recaptured. They are
not presented as UI evidence.

## Still requiring human review

The visual theme and banner are a review candidate, not an approval or release.
Physical Escape restoration remains unverified because native viewport focus was
unavailable in the prior review and Studio VirtualInput reserves Escape for CoreGui.
Full-frame-rate normal/reduced-motion proof remains unavailable through approved
capture tooling. The existing actual sampled clip remains unchanged at
`docs/huss/studio-review/studio-review.mp4`; it is not full-motion proof.
Cross-session persistence remains unverified: upstream config does not initialize
in Studio and no authorized persistent backend is connected. Existing optional
profile Get/Set/Save/Load and window-state hooks are unchanged. No backend or
executor integration was added. This theme task does not close any of those gaps.
