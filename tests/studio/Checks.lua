-- Banner-only regression checks for the restored library, in an isolated Studio client.
local Checks={}
function Checks.Run(window)
 assert(game:GetService('RunService'):IsStudio(),'Studio only')
 local passed=0
 local saved=table.clone(window.BannerConfig)
 local function check(ok,label) assert(ok,label);passed+=1;print('[BANNER_CHECK] PASS '..label) end
 window:SetBanner(false)
 local list=window.UIElements.SideBar;local content=window.UIElements.SideBarContainer.Content
 local listSize,contentSize=list.Size,content.Size
 local sidebarSize=window.UIElements.SideBarContainer.Size
 window:SetBanner({Enabled=true,Height=80,Title='Huss Hub',Image=''})
 local banner=window.UIElements.Banner
 check(banner.Parent==window.UIElements.SideBarContainer,'Banner stays inside original sidebar')
 check(banner.Position.Y.Offset==0,'Banner starts in the former search slot')
 check(banner.BannerTitle.Text=='Huss Hub','Banner title')
 check(window.UIElements.SideBarContainer.Size==sidebarSize,'Original sidebar dimensions unchanged')
 check(list.Size==listSize-UDim2.fromOffset(0,86),'Only banner height and six-pixel gap reserved')
 window:SetBanner({Height=120});check(banner.Size.Y.Offset==120,'Configurable height')
 window:SetBanner({Image='rbxasset://textures/ui/GuiImagePlaceholder.png'})
 task.wait()
 check(banner.BannerImage.Visible,'Custom image enabled')
 window:SetBanner({Image=123456,ImageOnly=true,ScaleType='Fit'})
 task.wait()
 check(banner.BannerImage.Image=='rbxassetid://123456','Numeric Roblox asset ID')
 check(not banner.BannerTitle.Visible and banner.ImageTransparency==1,'Image only without text or background overlay')
 check(banner.BannerImage.ScaleType==Enum.ScaleType.Fit,'Aspect-preserving Fit')
 window:SetBanner({Image='sample',ResolveImage=function(source) assert(source=='sample');return 'rbxasset://textures/sky/sky512_ft.tex' end})
 task.wait()
 check(banner.BannerImage.Image=='rbxasset://textures/sky/sky512_ft.tex','Configurable image source resolver')
 window:SetBanner({ResolveImage=false,Image='rbxasset://textures/ui/GuiImagePlaceholder.png'})
 local previous=window.BannerConfig.Image
 local ok=pcall(function() window:SetBanner({Image='https://invalid.example/image.png'}) end)
 check(not ok and window.BannerConfig.Image==previous,'Invalid image leaves previous value intact')
 local stretch=pcall(function() window:SetBanner({ScaleType='Stretch'}) end)
 check(not stretch and banner.BannerImage.ScaleType==Enum.ScaleType.Fit,'Stretch is rejected without changing state')
 local search=window.UIElements.Search;local right=window.UIElements.Main.Main.Topbar.Right
 check(search.Parent==right.Parent and search.AbsolutePosition.X+search.AbsoluteSize.X<right.AbsolutePosition.X,'Original search control immediately before window buttons')
 check(list.Size.Y.Offset==-126 and content.Size.Y.Offset==-133,'Sidebar reserves only current banner and original scrollbar inset')
 window:SetBanner(false)
 check(not banner.Visible and list.Size==listSize and content.Size==contentSize,'Disabling restores exact original geometry')
 saved.ResolveImage=saved.ResolveImage or false;window:SetBanner(saved)
 print('[BANNER_CHECK] COMPLETE '..passed)
 return passed
end
return Checks
