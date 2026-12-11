# Huss WindUI v0.2.0-dev

Huss Hub's maintained fork of [Footagesus/WindUI](https://github.com/Footagesus/WindUI). The original MIT license, credits and upstream Git history are retained. The lime/purple accents and wordmark are provisional. This is a development preview, not an approved release candidate.

## Repository boundaries

| Path | Contents |
|---|---|
| `src/` | The modded WindUI library and generic components |
| `src/modules/Creator.lua` | Creation, theme binding, connection/task/tween ownership |
| `src/modules/IconProvider.lua`, `src/assets/Lucide.lua` | Packaged icon data; no runtime code download |
| `src/themes/Huss.lua` | Graphite and Midnight theme tokens |
| `src/components/huss/Extras.lua` | Cards, status labels, tooltips and component search |
| `build/` | Original build.sh + DarkLua configuration/header/package generation |
| `dist/main.lua` | Standalone bundled library, produced by npm run build |
| `apps/huss-hub/` | Separate application consumer, config, registry and diagnostics |
| `examples/` | Library-only showcase entry point |
| `tests/studio/` | Studio harnesses, excluded from production bundling |
| `docs/huss/` | Migration, source changes, validation and observed previews |

Only `src/Init.lua` and its dependencies enter the library bundle. No Studio bootstrap, game registry or application logic is imported by the library.

## Build

Use the existing upstream toolchain:

```sh
git clone --recurse-submodules https://github.com/h4chub/WindUI.git
cd WindUI
aftman install
npm ci
npm run build
```

The chain remains `npm run build` → `build/build.sh` → DarkLua → `dist/main.lua`. The shell script has portable timing for macOS. `npm run build:app` creates `dist/huss-hub.lua` separately. No Studio-specific bundler is used by production.

The published prerelease attaches `main.lua`, checksums and the original license. Use a fixed release tag; avoid a moving branch URL in a maintained installation.

## API

The library retains WindUI's normal object-returning entry point and `CreateWindow`, `Tab`, `Toggle`, `Slider`, `Dropdown`, `Colorpicker`, `Keybind`, `Input`, `Notify` and theme APIs. New generic helpers are `Card`, `Tooltip`, `ComponentSearch` and `Destroy`.

```lua
local Window = WindUI:CreateWindow({Title="Huss Hub", Theme="HussGraphite"})
local Home = Window:Tab({Title="Home", Icon="house"})
Home:Toggle({Title="Example", Value=false, Callback=function(value) print(value) end})
```

`examples/Showcase.lua` demonstrates real components without the Huss Hub application. The app accepts an explicit `Library` dependency. No logo or final accent has been approved.

See [source changes](docs/huss/SOURCE_CHANGES.md), [review status](docs/huss/REVIEW.md), [app boundaries](apps/huss-hub/README.md) and [third-party notices](THIRD_PARTY_NOTICES.md).

Sidebar/banner API: [docs/huss/SIDEBAR.md](docs/huss/SIDEBAR.md). Current source changes: [docs/huss/SOURCE_CHANGES.md](docs/huss/SOURCE_CHANGES.md). Validation and limits: [docs/huss/VALIDATION-0.2.md](docs/huss/VALIDATION-0.2.md).
