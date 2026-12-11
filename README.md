# Huss WindUI: original appearance restored

Maintained fork of [Footagesus/WindUI](https://github.com/Footagesus/WindUI), preserving its original MIT license and upstream history.

**WindUI's original design is locked.** The current 0.2.1-dev correction is unreleased. The only visual addition is an optional Huss Hub banner above the original sidebar tabs. The rejected v0.2.0-dev design remains archived in Git history and its existing tag.

[Actual side-by-side Studio comparison](docs/huss/restoration/README.md) · [Source changes](docs/huss/SOURCE_CHANGES.md) · [Banner API](docs/huss/SIDEBAR.md)

![Upstream and the optional banner](docs/huss/restoration/comparison.webp)

With Banner disabled, the captured window is pixel-for-pixel identical to upstream. Original font, controls, themes, icons, spacing, animations, transparency and shadows are restored. 60 unaffected modules match upstream Git blob hashes.

| Path | Purpose |
|---|---|
| src/ | Original WindUI source with the minimal optional banner extension |
| build/ | Original DarkLua build path plus source/license validation |
| dist/main.lua | Generated standalone library, separate from the application |
| apps/huss-hub/ | Hub consumer and configuration logic |
| examples/Showcase.lua | Original components with banner configuration |
| tests/studio/ | Isolated matched comparison; never bundled in production |

```sh
git clone --recurse-submodules https://github.com/h4chub/WindUI.git
cd WindUI
aftman install
npm ci
npm run build
```

The production chain remains npm → build/build.sh → DarkLua → dist/main.lua. The original component APIs remain available. No game-specific modules, key system, advertisements or telemetry are added.

```lua
local Window = WindUI:CreateWindow({
    Title = 'Huss Hub', Theme = 'Dark',
    Banner = {Enabled = true, Title = 'Huss Hub', Height = 80, Image = ''},
})
Window:SetBanner(false) -- restores the exact original sidebar layout
```

Do not treat the archived v0.2.0-dev release as an approved visual direction. No new release will be published until the matched comparison is approved.
