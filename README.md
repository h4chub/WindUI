# Huss WindUI: original appearance restored

Maintained fork of [Footagesus/WindUI](https://github.com/Footagesus/WindUI), preserving its original MIT license and upstream history.

**WindUI's original design is locked.** The current 0.2.1-dev correction is unreleased. The two authorized layout changes are moving the original search control beside minimize and placing an optional image banner in its former sidebar slot. The rejected v0.2.0-dev design remains archived in Git history and its existing tag.

[Approved restoration comparison](docs/huss/restoration/README.md) · [Source changes](docs/huss/SOURCE_CHANGES.md) · [Banner API](docs/huss/SIDEBAR.md)

![Upstream and the optional banner](docs/huss/restoration/comparison.webp)

The comparison above records the approved restoration before the later search relocation. Its disabled-banner capture matched upstream pixel-for-pixel. The current revision changes only the two authorized placements and banner content options. Original font, controls, themes, icons, animations, transparency and shadows remain locked. 60 unaffected modules match upstream Git blob hashes. See the [current validation checkpoint](docs/huss/search-banner/README.md).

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
    Title = 'Huss Hub', Theme = 'Dark', HideSearchBar = false,
    Banner = {Enabled = true, ImageOnly = true, Height = 80, Image = ''},
})
Window:SetBanner(false) -- removes banner space; search stays in the top bar
```

Do not treat the archived v0.2.0-dev release as an approved visual direction. No new release will be published until the matched comparison is approved.
