# Sidebar extensions

The banner is a source-level extension mounted into WindUI's existing sidebar. Search stays at the top; the banner sits immediately above the scrolling tab list. The original component and tab APIs remain available.

```lua
local Window = WindUI:CreateWindow({
    Title = 'Huss Hub',
    Theme = 'HussGraphite',
    SideBarWidth = 212,
    Banner = {
        Enabled = true,
        Title = 'Huss Hub',
        Subtitle = 'AUTHORIZED UTILITIES',
        Height = 96,
        Image = '', -- rbxassetid://123456 or a built-in rbxasset:// texture
        AnimatedAccent = false,
    },
})

Window:SetBanner({Height = 120, Image = 'rbxassetid://123456'})
Window:SetBanner(false)
Window:SetSidebarWidth(240)
Window:CollapseSidebar(true)
Window:CollapseSidebar(false)
Window:SetAccentAnimation(true)
```

Banner height is clamped to 64–200 px. Expanded sidebar width is 168–320 px; the compact width defaults to 72 px. Title and image crop respond to the sidebar width through scale-based sizing. Disabling the banner reclaims its space. Invalid image updates leave the last valid configuration intact. Images must be accessible to the experience; no remote code is fetched.

The provisional theme uses lime `#84FF4D` and purple `#8B5CF6`. New tokens are `Secondary`, `BannerBackground`, `BannerMuted`, `ToggleOff`, `StatusBackground`, `StatusText` and `Divider`. Existing themes receive fallbacks.

The optional accent pulse uses one owned tween, starts off, pauses while hidden and respects reduced motion. All transitions use the existing shared Creator tween owner. No sidebar frame loop is added.
