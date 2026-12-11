# Optional sidebar banner

WindUI's original design is locked. The original search control now sits immediately left of the default minimize button. The optional banner occupies its former sidebar slot, first above the tab list. Neither change restyles controls or changes the sidebar width. HideSearchBar retains its original meaning and default; set it to false to show search.

```lua
local Window = WindUI:CreateWindow({
    Title = 'Huss Hub', Theme = 'Dark', HideSearchBar = false,
    Banner = {
        Enabled = true,
        ImageOnly = true,
        Height = 80,
        Image = '', -- supply your own image content ID
        ScaleType = 'Fit',
    },
})
Window:SetBanner({Height = 120, Image = 'rbxassetid://123456'})
Window:SetBanner(false)
Window:SetBanner(true)
```

Height accepts 24–240 pixels. Fit shows the full image and may leave empty space. Crop fills the banner by cropping edges; both preserve aspect ratio. Stretch is rejected. ImageOnly=true hides the optional Title and the banner's own background. Title defaults to an empty string. No image is supplied by the library.

Image accepts a numeric Roblox image asset ID, a digit string, rbxassetid://, rbxasset://, rbxgameasset://, rbxthumb://, or a Roblox asset URL with an id query. Use an image asset ID rather than its enclosing Decal ID. Assets must be accessible to the experience.

For application-specific sources, supply a synchronous resolver returning one of those supported content IDs. This lets the caller map aliases, configured image URLs or host-provided local assets without introducing a library dependency or an automatic download.

```lua
local sources = {banner = 'rbxassetid://123456'} -- supply your own accessible image
Window:SetBanner({
    Image = 'banner', ImageOnly = true, Height = 96,
    ResolveImage = function(source)
        return sources[source] or source
    end,
})
Window:SetBanner({ResolveImage = false, Image = 'rbxassetid://123456'})
```

Unresolved arbitrary web URLs are rejected rather than appearing to work where Roblox cannot load them. Resolution and validation complete before an update is applied; invalid values retain the previous banner. Disabling removes its reserved height plus the six-pixel gap. Search stays in the top bar. The banner tracks sidebar width through scale-based sizing.

No custom theme, accent, status card, gradient or animation is installed. The sample sky image exists only in the Studio fixture. [Current validation checkpoint](search-banner/README.md).
