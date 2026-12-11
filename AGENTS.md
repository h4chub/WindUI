# Locked WindUI appearance

The user rejected v0.2.0-dev's visual redesign. WindUI's official appearance and behavior are locked to upstream d2c9bac5f96f997418d680d19cb759892542e492 (1.6.66).

- Preserve the original window, font, tabs, sidebar, controls, notifications, animation code, spacing, radii, icons, themes, colors, transparency and shadows.
- The sidebar banner is the only approved visual addition. Do not redesign any surrounding component to accommodate it.
- With Banner disabled, the library must remain visually identical to upstream.
- Do not introduce the rejected Huss themes, accent rails, custom toggle/slider/dropdown designs, status badges, compact sidebar, accent animation or font replacement.
- Functional changes may remain only when they leave the original appearance and behavior intact.
- Compare actual renders using identical dimensions, theme, tabs, controls and values. Keep original screenshots and provenance.
- Do not create another release without the user's approval of the matched comparison. Existing v0.2.0-dev history and tag must remain intact.
- Do not execute anything in the user's active Roblox Player session. Keep controlled Studio fixtures outside production source.

The user's later explicit instructions can authorize changes. Do not treat earlier creative freedom as authorization to change this locked design.
