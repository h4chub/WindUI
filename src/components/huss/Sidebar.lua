-- A sidebar extension, mounted into WindUI's existing window and tab container.
local Creator=require('../../modules/Creator')
local New,Tween=Creator.New,Creator.Tween
local Sidebar={}
function Sidebar.Mount(window,ui,config)
 local supplied=config.Banner
 local options=type(supplied)=='table' and table.clone(supplied) or {}
 if supplied==false then options.Enabled=false end
 if options.Enabled==nil then options.Enabled=true end
 options.Title=options.Title or 'Huss Hub'
 options.Subtitle=options.Subtitle or 'FRAMEWORK PREVIEW'
 options.Height=math.clamp(tonumber(options.Height) or 96,64,200)
 options.Image=options.Image or ''
 options.AnimatedAccent=options.AnimatedAccent==true
 window.BannerConfig=options
 window.ExpandedSideBarWidth=math.clamp(tonumber(config.SideBarWidth or config.SidebarWidth) or 212,168,320)
 window.CollapsedSideBarWidth=math.clamp(tonumber(config.CollapsedSideBarWidth) or 72,64,112)
 window.SidebarCollapsed=false
 local frame=New('Frame',{Name='HussBanner',Parent=window.UIElements.SideBarContainer,
  Size=UDim2.new(1,-16,0,options.Height),Position=UDim2.fromOffset(8,0),ClipsDescendants=true,
  ThemeTag={BackgroundColor3='BannerBackground'}}, {New('UICorner',{CornerRadius=UDim.new(0,10)})})
 local image=New('ImageLabel',{Name='BannerImage',Parent=frame,Size=UDim2.fromScale(1,1),
  BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop,Image='',ImageTransparency=0.25})
 local scrim=New('Frame',{Name='ImageScrim',Parent=frame,Size=UDim2.fromScale(1,1),
  BackgroundColor3=Color3.fromRGB(13,15,19),BackgroundTransparency=0.25,Visible=false})
 local decor=New('Frame',{Name='PurpleInset',Parent=frame,Position=UDim2.new(1,-51,0,0),
  Size=UDim2.new(0,51,1,0),BackgroundTransparency=0.86,ThemeTag={BackgroundColor3='Secondary'}})
 New('Frame',{Name='InsetLine',Parent=decor,Size=UDim2.new(0,1,1,0),BackgroundTransparency=0.55,
  ThemeTag={BackgroundColor3='Secondary'}})
 local subtitle=New('TextLabel',{Name='BannerSubtitle',Parent=frame,Text=options.Subtitle,
  Position=UDim2.fromOffset(14,14),Size=UDim2.new(1,-28,0,12),BackgroundTransparency=1,
  FontFace=Font.new(Creator.Font,Enum.FontWeight.Medium),TextSize=9,TextXAlignment=Enum.TextXAlignment.Left,
  TextTruncate=Enum.TextTruncate.AtEnd,ThemeTag={TextColor3='BannerMuted'}})
 local title=New('TextLabel',{Name='BannerTitle',Parent=frame,Text=options.Title,
  Position=UDim2.fromOffset(14,32),Size=UDim2.new(1,-28,0,27),BackgroundTransparency=1,
  FontFace=Font.new(Creator.Font,Enum.FontWeight.Bold),TextSize=23,TextXAlignment=Enum.TextXAlignment.Left,
  TextTruncate=Enum.TextTruncate.AtEnd,ThemeTag={TextColor3='Text'}})
 local status=New('TextLabel',{Name='BannerVersion',Parent=frame,Text='v'..ui.Version,
  Position=UDim2.new(0,24,1,-23),Size=UDim2.new(1,-38,0,12),BackgroundTransparency=1,
  FontFace=Font.new(Creator.Font),TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,
  ThemeTag={TextColor3='BannerMuted'}})
 local dot=New('Frame',{Name='BannerStatusDot',Parent=frame,Position=UDim2.new(0,14,1,-19),
  Size=UDim2.fromOffset(4,4),ThemeTag={BackgroundColor3='Primary'}},
  {New('UICorner',{CornerRadius=UDim.new(1,0)})})
 local accent=New('Frame',{Name='BannerAccent',Parent=frame,Position=UDim2.new(0,0,1,-2),
  Size=UDim2.new(0.62,0,0,2),BackgroundTransparency=0.15,ThemeTag={BackgroundColor3='Primary'}})
 New('Frame',{Name='BannerSecondary',Parent=frame,Position=UDim2.new(0.62,0,1,-2),
  Size=UDim2.new(0.38,0,0,2),BackgroundTransparency=0.35,ThemeTag={BackgroundColor3='Secondary'}})
 window.UIElements.Banner=frame
 local pulse
 local function animateAccent()
  if pulse then pulse:Cancel();pulse=nil end
  accent.BackgroundTransparency=0.15
  if options.AnimatedAccent and not Creator.ReducedMotion and options.Enabled and not window.Closed then
   pulse=Tween(accent,1.8,{BackgroundTransparency=0.55},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true)
   pulse:Play()
  end
 end
 local function compact()
  local collapsed=window.SidebarCollapsed
  subtitle.Visible=not collapsed;status.Visible=not collapsed and options.Height>=84;dot.Visible=status.Visible;decor.Visible=not collapsed
  title.Text=collapsed and 'Huss' or options.Title
  title.TextSize=collapsed and 13 or 23
  title.Position=collapsed and UDim2.fromOffset(4,0) or UDim2.fromOffset(14,32)
  title.Size=collapsed and UDim2.fromScale(1,1) or UDim2.new(1,-28,0,27)
  title.TextXAlignment=collapsed and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
  if window.UIElements.SearchButton then
   local content=window.UIElements.SearchButton.Frame.Frame
   content.TextLabel.Visible=not collapsed
   content.UIPadding.PaddingLeft=UDim.new(0,collapsed and 17 or 12)
   content.TextLabel.TextSize=13
  end
  if window.TabModule then
   for _,tab in ipairs(window.TabModule.Tabs) do
    tab.UIElements.Main.Frame.TextLabel.Visible=not collapsed
    tab.UIElements.Main.Frame.UIPadding.PaddingLeft=UDim.new(0,collapsed and 15 or tab.TabPaddingX)
   end
  end
 end
 local function layout(animated)
  local width=window.SidebarCollapsed and window.CollapsedSideBarWidth or window.ExpandedSideBarWidth
  window.SideBarWidth=width
  local searchHeight=window.HideSearchBar and 0 or 42
  local bannerHeight=options.Enabled and (window.SidebarCollapsed and 48 or options.Height) or 0
  local top=searchHeight+bannerHeight+(options.Enabled and 10 or 0)
  frame.Visible=options.Enabled
  frame.Position=UDim2.fromOffset(8,searchHeight)
  frame.Size=UDim2.new(1,-16,0,bannerHeight)
  local sidebarSize=UDim2.new(0,width,1,-window.Topbar.Height-(window.User.Enabled and 74 or 0))
  local contentSize=UDim2.new(1,-width,1,-window.Topbar.Height)
  if animated then
   Tween(window.UIElements.SideBarContainer,0.22,{Size=sidebarSize}):Play()
   Tween(window.UIElements.MainBar,0.22,{Size=contentSize}):Play()
  else window.UIElements.SideBarContainer.Size=sidebarSize;window.UIElements.MainBar.Size=contentSize end
  local list=window.UIElements.SideBar
  list.AnchorPoint=Vector2.zero;list.Position=UDim2.fromOffset(0,top)
  list.Size=UDim2.new(1,window.ScrollBarEnabled and -3 or 0,1,-top)
  window.UIElements.SideBarContainer.Content.Size=UDim2.new(1,0,1,-top)
  if window.UIElements.SearchButton then
   window.UIElements.SearchButton.Position=UDim2.fromOffset(8,0)
   window.UIElements.SearchButton.Size=UDim2.new(1,-16,0,32)
   window.UIElements.SearchButton:SetAttribute('Compact',window.SidebarCollapsed)
  end
  compact();animateAccent()
 end
 function window:SetBanner(changes)
  local candidate=table.clone(options)
  if type(changes)=='boolean' then candidate.Enabled=changes
  else
   assert(type(changes)=='table','Banner expects a table or boolean')
   for key,value in pairs(changes) do candidate[key]=value end
  end
  candidate.Height=math.clamp(tonumber(candidate.Height) or 96,64,200)
  assert(type(candidate.Title)=='string' and type(candidate.Subtitle)=='string','Banner text must be a string')
  assert(type(candidate.Enabled)=='boolean','Banner.Enabled must be boolean')
  local id=candidate.Image or ''
  if type(id)=='number' then id='rbxassetid://'..tostring(id) end
  assert(type(id)=='string' and (id=='' or id:match('^rbxassetid://%d+$') or id:match('^rbxasset://')),
   'Banner.Image expects a Roblox content ID')
  for key,value in pairs(candidate) do options[key]=value end
  image.Image=id;image.Visible=id~='';scrim.Visible=id~=''
  title.Text=options.Title;subtitle.Text=options.Subtitle
  layout(false)
  return self
 end
 function window:SetSideBarWidth(width)
  assert(type(width)=='number' and width==width,'Sidebar width must be a number')
  self.ExpandedSideBarWidth=math.clamp(width,168,320);layout(true);return self
 end
 window.SetSidebarWidth=window.SetSideBarWidth
 function window:CollapseSidebar(collapsed)
  self.SidebarCollapsed=collapsed==true;layout(true);return self
 end
 function window:RefreshSidebarLayout(animated) layout(animated==true) end
 function window:SetAccentAnimation(enabled) options.AnimatedAccent=enabled==true;animateAccent();return self end
 window:SetBanner(options)
 return {Frame=frame,Refresh=layout,Pause=function() if pulse then pulse:Cancel();pulse=nil end end,
  Resume=animateAccent}
end
return Sidebar
