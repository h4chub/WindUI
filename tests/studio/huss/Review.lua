-- Consumer/test harness. Does not modify the library or import any artwork.
local Review={}
local Run=game:GetService('RunService')
local Input=game:GetService('UserInputService')
local function ensureStudio() assert(Run:IsStudio(),'Owned Studio review only') end
function Review.Show(theme,banner,width,height,states,art)
 ensureStudio()
 assert(theme=='Dark' or theme=='HUSS','Review theme must be Dark or HUSS')
 assert(type(banner)=='boolean','Banner must be boolean')
 if Review.Entry then
  if Review.Entry.Window.CurrentSearch then Review.Entry.Window.CurrentSearch:Close(true) end
  Review.Entry.Window:Destroy();task.wait(0.5);Review.Entry.Root:Destroy()
 end
 local parent=script.Parent
 local root=parent.Candidate.Bundle:Clone();root.Parent=parent
 local ui=require(root)
 local dark=table.clone(ui:GetThemes().Dark)
 require(parent.HussTheme).Register(ui)
 for key,value in pairs(dark) do assert(ui:GetThemes().Dark[key]==value,'Dark changed: '..key) end
 local window,handles=require(parent.ReviewScenario).Create(ui,false,nil,nil)
 window:SetSize(UDim2.fromOffset(width or 720,height or 520))
 if banner then
  window:SetBanner({Enabled=true,ImageOnly=true,Height=80,ScaleType='Fit',Image=''})
  assert(type(art)=='string' and art:match('^rbxtemp://'),'Import the original art locally into Studio first')
  -- File:GetTemporaryId is Studio-only, not a production Roblox image source.
  -- Bind it to the existing ImageLabel here, without expanding core URI policy.
  local image=window.UIElements.Banner.BannerImage
  image.Image=art;image.Visible=true;image.ScaleType=Enum.ScaleType.Fit
  assert(not window.UIElements.Banner.BannerTitle.Visible,'No banner text')
 end
 ui:SetTheme(theme)
 window:SelectTab(1)
 local text=handles.Input.InputFrame.UIElements.Main:FindFirstChildWhichIsA('TextBox',true)
 if states then
  for _,element in ipairs(window.TabModule.Tabs[1].Elements) do
   if element.__type=='Dropdown' then element:Lock() end
  end
 end
 Review.Entry={UI=ui,Window=window,Handles=handles,Root=root,TextBox=text,Theme=theme,Banner=banner,States=states}
 task.wait(1)
 if states then
  local frame=window.TabModule.Tabs[1].UIElements.ContainerFrame
  frame.CanvasPosition=Vector2.new(0,math.max(0,frame.AbsoluteCanvasSize.Y-frame.AbsoluteWindowSize.Y))
  text:CaptureFocus()
 end
 for key,value in pairs(dark) do assert(ui:GetThemes().Dark[key]==value,'Dark changed after apply: '..key) end
 print('[HUSS_REVIEW_READY]',theme,banner,width,height,states,ui:GetCurrentTheme(),window.UIElements.Main.AbsoluteSize,Input:GetFocusedTextBox()==text)
 return Review.Entry
end
function Review.Check()
 ensureStudio();local e=assert(Review.Entry,'Show a case first')
 local w=e.Window
 local result={Theme=e.UI:GetCurrentTheme(),Banner=e.Banner,Focus=e.States and Input:GetFocusedTextBox()==e.TextBox or false,
  Size={X=w.UIElements.Main.AbsoluteSize.X,Y=w.UIElements.Main.AbsoluteSize.Y},Locked=false}
 for _,element in ipairs(w.TabModule.Tabs[1].Elements) do if element.__type=='Dropdown' then result.Locked=element.Locked end end
 if e.Banner then
  local frame=w.UIElements.Banner;local image=frame.BannerImage
  result.ArtLoaded=image.IsLoaded;result.Fit=image.ScaleType==Enum.ScaleType.Fit
  result.ImageOnly=not frame.BannerTitle.Visible and frame.ImageTransparency==1
  result.BannerHeight=frame.Size.Y.Offset
 end
 local s=w.UIElements.Search;local right=w.UIElements.Main.Main.Topbar.Right
 result.SearchButtonGap=right.AbsolutePosition.X-(s.AbsolutePosition.X+s.AbsoluteSize.X)
 print('[HUSS_REVIEW_CHECK] '..game:GetService('HttpService'):JSONEncode(result))
 return result
end
return Review
