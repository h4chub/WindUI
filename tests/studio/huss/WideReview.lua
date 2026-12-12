-- Local owned Studio comparison. Before is the 10c364d flat HUSS/square preset.
-- After adds only the requested background gradient and separate wide banner art.
-- The original fixture, theme, production library and bundle are not modified.
local Review={}
local Run=game:GetService('RunService')
local Input=game:GetService('UserInputService')
local function ensureStudio() assert(Run:IsStudio(),'Owned Studio review only') end
function Review.Show(which,banner,width,height,states,art,linkOptions)
 ensureStudio()
 assert(which=='Before' or which=='After' or which=='Stock','Unknown comparison case')
 assert(type(banner)=='boolean','Banner must be boolean')
 if Review.Entry then
  if Review.Entry.Window.CurrentSearch then Review.Entry.Window.CurrentSearch:Close(true) end
  Review.Entry.Window:Destroy();task.wait(0.5);Review.Entry.Root:Destroy()
 end
 local parent=script.Parent
 local root=parent.Candidate.Bundle:Clone();root.Parent=parent
 local ui=require(root)
 local dark=table.clone(ui:GetThemes().Dark)
 if which~='Stock' then require(parent.HussTheme).Register(ui) end
 -- Inject the existing Background option into this consumer's window config.
 -- The unchanged stock scenario still owns all controls, sizing and spacing.
 local consumer=ui
 if which=='After' then
  consumer=setmetatable({CreateWindow=function(_,config)
   local options=table.clone(config)
   options.Background=require(parent.HussGradient).Properties()
   return ui:CreateWindow(options)
  end},{__index=ui})
 end
 local window,handles=require(parent.ReviewScenario).Create(consumer,false,nil,nil)
 window:SetSize(UDim2.fromOffset(width or 720,height or 520))
 if banner then
  local mode=which=='After' and 'Crop' or 'Fit'
  local options={Enabled=true,ImageOnly=true,Height=80,ScaleType=mode,Image=''}
  if linkOptions then options.Links=linkOptions.Links;options.OnLinkConfirmed=linkOptions.OnLinkConfirmed end
  local ok,reason=window:SetBanner(options);assert(ok,reason)
  assert(type(art)=='string' and art:match('^rbxtemp://'),'Import the correct local review asset first')
  local image=window.UIElements.Banner.BannerImage
  image.Image=art;image.Visible=true;image.ScaleType=Enum.ScaleType[mode]
  assert(not window.UIElements.Banner.BannerTitle.Visible,'No banner text')
 end
 ui:SetTheme(which=='Stock' and 'Dark' or 'HUSS')
 window:SelectTab(1)
 local text=handles.Input.InputFrame.UIElements.Main:FindFirstChildWhichIsA('TextBox',true)
 if states then
  for _,element in ipairs(window.TabModule.Tabs[1].Elements) do
   if element.__type=='Dropdown' then element:Lock() end
  end
 end
 Review.Entry={UI=ui,Window=window,Handles=handles,Root=root,TextBox=text,Which=which,Banner=banner,States=states}
 task.wait(1)
 if states then
  local frame=window.TabModule.Tabs[1].UIElements.ContainerFrame
  frame.CanvasPosition=Vector2.new(0,math.max(0,frame.AbsoluteCanvasSize.Y-frame.AbsoluteWindowSize.Y))
  text:CaptureFocus()
 end
 for key,value in pairs(dark) do assert(ui:GetThemes().Dark[key]==value,'Dark changed: '..key) end
 return Review.Entry
end
function Review.Check()
 ensureStudio();local e=assert(Review.Entry,'Show a case first');local w=e.Window
 local main=w.UIElements.Main
 local result={Which=e.Which,Theme=e.UI:GetCurrentTheme(),Banner=e.Banner,
  Window={main.AbsoluteSize.X,main.AbsoluteSize.Y},WindowPosition={main.AbsolutePosition.X,main.AbsolutePosition.Y},
  Focus=e.States and Input:GetFocusedTextBox()==e.TextBox or false,Locked=false,
  Viewport={e.UI.ScreenGui.AbsoluteSize.X,e.UI.ScreenGui.AbsoluteSize.Y}}
 for _,element in ipairs(w.TabModule.Tabs[1].Elements) do
  if element.__type=='Dropdown' then result.Locked=element.Locked end
 end
 local background=w.UIElements.BackgroundGradient
 local gradient=background and background:FindFirstChildWhichIsA('UIGradient')
 result.GradientCount=0
 if background then
  for _,object in ipairs(background:GetDescendants()) do
   if object:IsA('UIGradient') then result.GradientCount+=1 end
  end
 end
 if gradient then
  result.GradientRotation=gradient.Rotation
  result.GradientColors={}
  for _,key in ipairs(gradient.Color.Keypoints) do
   table.insert(result.GradientColors,{Time=key.Time,Hex=key.Value:ToHex()})
  end
 end
 if e.Banner then
  local frame=w.UIElements.Banner;local image=frame.BannerImage
  result.Row={frame.AbsoluteSize.X,frame.AbsoluteSize.Y}
  result.RowPosition={frame.AbsolutePosition.X,frame.AbsolutePosition.Y}
  result.ImageLabel={image.AbsoluteSize.X,image.AbsoluteSize.Y}
  result.ArtLoaded=image.IsLoaded;result.ScaleType=image.ScaleType.Name
  result.ImageOnly=not frame.BannerTitle.Visible and frame.ImageTransparency==1
 end
 local tabs=w.UIElements.SideBar
 result.TabsPosition={tabs.AbsolutePosition.X,tabs.AbsolutePosition.Y}
 local search=w.UIElements.Search;local right=main.Main.Topbar.Right
 result.SearchButtonGap=right.AbsolutePosition.X-(search.AbsolutePosition.X+search.AbsoluteSize.X)
 print('[HUSS_WIDE_CHECK]'..game:GetService('HttpService'):JSONEncode(result))
 return result
end
return Review
