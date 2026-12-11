Current: 0.2.0-dev. See [validation](VALIDATION-0.2.md), [sidebar API](SIDEBAR.md) and [source changes](SOURCE_CHANGES.md). Visual and interaction approval remains pending.

## Archived 0.1.0-dev checkpoint

# Current review status

This is v0.1.0-dev. Additional features are paused for repository/source/visual review.

`home-preview-initial.png` is an actual macOS Roblox Studio capture of the first successfully rendered hub iteration. It is not a fabricated mockup. It predates the native-toggle refinement and the GitHub fork migration, so it is a visual direction reference rather than a screenshot of the exact release bytes. The neutral accent and text-only branding remain provisional.

The initial prototype passed 19 programmatic Studio checks covering five pages, invalid configuration, profiles, visibility races, optional FPS sampling and cleanup. Fourteen separate configuration checks passed in the Luau VM. A later component run identified a missing toggle hitbox contract and an input callback scope error; both source fixes have been transferred. The full post-migration mouse/touch/keyboard interaction suite is still pending. Do not describe every component as fully verified.

The initial Studio run measured about 1.15 seconds for initialization, a 1,262 KiB Lua heap delta, 2,232 live UI-owned connections and 1,612 descendants after mounting all hub pages. Those are prototype measurements, affected by Studio plugins, warm asset state and the previous implementation. They are not measurements of the migrated fork, not a WindUI baseline comparison and not evidence for FPS improvement. Unused avatar lookup, font-list updates and toggle sprite layers were subsequently removed; their measured effect is pending.

Before approval: compare the library-only showcase against upstream at matched dimensions, measure repeated cold/warm runs, check each input device, capture all component states, test hide/unload during active notifications and drag, and record resource counts after repeated mount/unload. No new game modules before framework approval.
