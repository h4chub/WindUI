-- Run only in an isolated Studio client. Never included in the library bundle.
local Checks={}
function Checks.Run(ui)
 assert(game:GetService('RunService'):IsStudio(),'Studio only')
 local c=ui.Showcase;local w=c.Window;local passed=0
 local function check(ok,label) assert(ok,label);passed+=1;print('[HUSS_CHECK] PASS '..label) end
 local banner=w.UIElements.Banner;local list=w.UIElements.SideBar
 check(ui.DropdownGui.DisplayOrder>ui.ScreenGui.DisplayOrder and ui.TooltipGui.DisplayOrder>ui.ScreenGui.DisplayOrder,'Overlays render above the window')
 check(banner.Parent==w.UIElements.SideBarContainer,'Banner is inside sidebar')
 check(banner.BannerTitle.Text=='Huss Hub','Banner branding')
 check(list.Position.Y.Offset==banner.Position.Y.Offset+banner.Size.Y.Offset+10,'Tabs directly below banner')
 w:SetBanner({Height=120});check(banner.Size.Y.Offset==120,'Configurable banner height')
 w:SetBanner(false);check(not banner.Visible and list.Position.Y.Offset==42,'Banner disabled reclaims space')
 w:SetBanner(true);w:SetBanner({Height=96,Image='rbxasset://textures/ui/GuiImagePlaceholder.png'})
 check(banner.BannerImage.Visible,'Custom banner image')
 local ok=pcall(function() w:SetBanner({Image='https://invalid.example/banner.png'}) end)
 check(not ok and w.BannerConfig.Image=='rbxasset://textures/ui/GuiImagePlaceholder.png','Invalid image retains previous configuration')
 w:SetBanner({Image=''});w:CollapseSidebar(true);task.wait(0.3)
 check(w.SideBarWidth==72 and not w.TabModule.Tabs[1].UIElements.Main.Frame.TextLabel.Visible,'Compact icon navigation')
 w:CollapseSidebar(false);w:SetSidebarWidth(244);task.wait(0.3)
 check(w.UIElements.SideBarContainer.Size.X.Offset==244,'Configurable sidebar width')
 w:SetSidebarWidth(212)
 local before=c.State.toggles;c.Toggle:Set(false);task.wait()
 check(c.State.toggles==before+1,'Toggle Set fires callback')
 c.Toggle:Set(true,false);task.wait();check(c.State.toggles==before+1,'Toggle Set suppresses callback explicitly')
 c.Slider:Set(1.13);task.wait();check(math.abs(c.State.slider-1.15)<0.001,'Slider snaps relative to its minimum')
 ui.Creator.AnimationSpeed=1
 w:SelectTab(3);task.wait(0.3);c.Dropdown:Open();c.Dropdown:Close();c.Dropdown:Open();task.wait(0.3)
 check(c.Dropdown.Opened and c.Dropdown.UIElements.MenuCanvas.Visible,'Dropdown reopen survives previous close')
 c.Dropdown:Close();w:Close();w:Open();task.wait(0.3)
 check(not w.Closed and ui.ScreenGui.Enabled and w.UIElements.Main.Visible,'Hide and reopen survives interruption')
 w:SetBanner({Height=64});check(not banner.BannerVersion.Visible,'Minimum banner height avoids overlap')
 w:SetBanner({Height=96});w:SelectTab(1)
 print('[HUSS_CHECK] COMPLETE '..passed)
 return passed
end
return Checks
