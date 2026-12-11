# Current source modifications

Base: Footagesus/WindUI d2c9bac5f96f997418d680d19cb759892542e492, WindUI 1.6.66.

| Files | Existing improvement transferred |
|---|---|
| src/Init.lua | Keyless startup, PlayerGui parenting, exposed generic helpers, complete unload; normal WindUI return value restored |
| src/modules/Creator.lua | Cancel conflicting property tweens, reverse connection cleanup, owned jobs, built-in Builder Sans and direct new-font assignment |
| src/components/window/Init.lua | Immediate visibility state, generation guards, compact radii, sidebar width animation, disabled remote media |
| src/components/window/Tab.lua | Shared transition owner, synchronous selection, compact spacing |
| src/components/ui/Toggle.lua | Native rounded track/thumb with original element hitbox contract |
| src/elements/Init.lua | Lazy component factories |
| src/elements/Keybind.lua | Selection change callback, Escape cancellation and capture suppression |
| src/components/window/Element.lua | Smaller typography and restrained surfaces |
| src/components/Notification.lua | Reduced corner radius and owned scheduled work |
| src/themes/Huss.lua | Provisional Graphite/Midnight theme data |
| src/modules/IconProvider.lua, src/assets/Lucide.lua | Packaged Lucide source without runtime code fetching |
| src/components/huss/Extras.lua | Generic cards, status, tooltips and search |
| build/build.sh | Original DarkLua build retained; portable timing, explicit output and build failures |

Original MIT LICENSE is byte-for-byte unchanged. The Icons submodule link and upstream metadata remain in Git history; production uses the packaged provider. Unused key-service/server-fetch code is removed from the maintained runtime source.

The first prototype is retained locally at commit 42cbea95f783dd36a312133fad4371da95dc6907. No completed application work was discarded. Studio XML packaging is retained in that checkpoint, not treated as production architecture.

## 0.2.0-dev source changes

| Source | Change |
|---|---|
| `components/huss/Sidebar.lua` | Banner geometry, content-ID validation, configurable height/width, compact navigation and optional owned pulse |
| `components/window/Init.lua` | Mounts the sidebar extension; topbar collapse control; hide/reopen pauses pulse and restores overlay visibility |
| `components/window/Tab.lua` | Animated primary selection rails, selected icon colour and deferred empty-state correction |
| `components/ui/Toggle.lua`, `elements/Toggle.lua` | 42×24 native track, 18 px thumb, off-state token and callback propagation fix |
| `elements/Slider.lua`, `modules/Creator.lua` | InputChanged drag updates, relative step rounding and release of transient drag connections |
| `components/ui/Dropdown.lua`, `Init.lua` | Immediate open state, guarded delayed closes, viewport placement and overlay stacking |
| `components/Notification.lua`, `components/ui/Tooltip.lua` | Compact typography, notification accent rail and shorter corner radii |
| `elements/Colorpicker.lua` | Rejects invalid hex and restores the current valid colour |
| `components/huss/Extras.lua`, `elements/Divider.lua` | Status badges and themed dividers |
| `themes/Huss.lua`, `themes/Fallbacks.lua` | Provisional lime/purple identity with fallbacks for existing themes |
| `examples/Showcase.lua` | Interactive banner, sidebar, controls, selection and overlay examples |

Application preferences only change the default accent for new configurations. Existing saved values are retained. The framework remains `src/`; the consumer remains `apps/huss-hub/`; Studio conversion is isolated under `tests/studio/`. No game-specific code has been added.
