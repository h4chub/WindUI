> **Current review build:** [Developer guide](docs/huss/GETTING-STARTED.md) · [Validation limits](docs/huss/LOADER-VALIDATION.md) · [Standalone bundle](dist/main.lua)
>
> Use the review branch for latest updates or a full commit SHA to pin exact bytes. This is a review checkpoint, not a new tagged release. The original default appearance remains locked; HUSS artwork/theme are optional owned-Studio presets.

# Huss WindUI: original appearance restored

Maintained fork of [Footagesus/WindUI](https://github.com/Footagesus/WindUI), preserving its original MIT license and upstream history.

**WindUI's original design is locked.** The current 0.2.1-dev correction is unreleased. The two approved layout changes are moving the original search control beside minimize and placing an optional image banner in its former sidebar slot. The rejected v0.2.0-dev design remains archived in Git history and its existing tag.

[Current actual Studio preview](docs/huss/search-banner/README.md) · [Approved restoration comparison](docs/huss/restoration/README.md) · [Source changes](docs/huss/SOURCE_CHANGES.md) · [Banner API](docs/huss/SIDEBAR.md)

![Original WindUI with relocated search and an image-only banner](docs/huss/search-banner/updated.webp)

The earlier restoration without a banner matched upstream pixel-for-pixel; that comparison remains archived. The current revision changes only the two requested placements and banner content options. Original font, controls, themes, icons, animations, transparency and shadows remain locked. 60 unaffected modules match upstream Git blob hashes.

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
