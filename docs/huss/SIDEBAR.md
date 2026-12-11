# Optional sidebar banner

WindUI's original design is locked. The banner is the only visual addition. It is disabled by default, adds no controls or decoration, and does not change the original sidebar width, search, tabs, styling or motion code.

```lua
local Window = WindUI:CreateWindow({
    Title = 'Huss Hub',
    Theme = 'Dark',
    Banner = {
        Enabled = true,
        Title = 'Huss Hub',
        Height = 80,
        Image = '', -- rbxassetid://123456 or a built-in rbxasset:// texture
    },
})

Window:SetBanner({Height = 120, Image = 'rbxassetid://123456'})
Window:SetBanner(false)
Window:SetBanner(true)
```

Height accepts 24–240 pixels. Image input is validated before applying an update. The banner follows the existing sidebar width through scale-based sizing. Disabling it restores the original scrolling-list and scrollbar-container sizes exactly. Omit Banner, use Banner=false, or set Enabled=false for the unchanged upstream appearance.

No custom theme, accent, status badge, compact sidebar, gradient or animated effect is installed. Banner text uses the original WindUI font and theme. Images must be accessible to the experience.
