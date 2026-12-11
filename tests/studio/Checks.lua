-- Banner-only regression checks for the restored library, in an isolated Studio client.
local Checks={}
function Checks.Run(window)
 assert(game:GetService('RunService'):IsStudio(),'Studio only')
 local passed=0
 local function check(ok,label) assert(ok,label);passed+=1;print('[BANNER_CHECK] PASS '..label) end
 window:SetBanner(false)
 local list=window.UIElements.SideBar;local content=window.UIElements.SideBarContainer.Content
 local listSize,contentSize=list.Size,content.Size
 local sidebarSize=window.UIElements.SideBarContainer.Size
 window:SetBanner({Enabled=true,Height=80,Title='Huss Hub',Image=''})
 local banner=window.UIElements.Banner
 check(banner.Parent==window.UIElements.SideBarContainer,'Banner stays inside original sidebar')
 check(banner.BannerTitle.Text=='Huss Hub','Banner title')
 check(window.UIElements.SideBarContainer.Size==sidebarSize,'Original sidebar dimensions unchanged')
 check(list.Size==listSize-UDim2.fromOffset(0,86),'Only banner height and six-pixel gap reserved')
 window:SetBanner({Height=120});check(banner.Size.Y.Offset==120,'Configurable height')
 window:SetBanner({Image='rbxasset://textures/ui/GuiImagePlaceholder.png'})
 check(banner.BannerImage.Visible,'Custom image enabled')
 local previous=window.BannerConfig.Image
 local ok=pcall(function() window:SetBanner({Image='https://invalid.example/image.png'}) end)
 check(not ok and window.BannerConfig.Image==previous,'Invalid image leaves previous value intact')
 window:SetBanner(false)
 check(not banner.Visible and list.Size==listSize and content.Size==contentSize,'Disabling restores exact original geometry')
 window:SetBanner({Enabled=true,Height=80,Image=''})
 print('[BANNER_CHECK] COMPLETE '..passed)
 return passed
end
return Checks
