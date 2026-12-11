-- Optional content above the existing WindUI tab list. No surrounding styles change.
local Creator=require('../modules/Creator')
local Banner={}
function Banner.Mount(window,config)
 local options={Enabled=false,Title='Huss Hub',Image='',Height=80}
 local list=window.UIElements.SideBar
 local content=window.UIElements.SideBarContainer.Content
 local originalListSize,originalContentSize=list.Size,content.Size
 local frame,image,label
 local function ensureFrame()
  if frame then return end
  local padding=window.UIPadding/2
  frame=Creator.NewRoundFrame(window.UICorner-padding,'Squircle',{
   Name='HussHubBanner',Parent=window.UIElements.SideBarContainer,
   Position=UDim2.fromOffset(padding,-originalListSize.Y.Offset),
   Size=UDim2.new(1,-padding,0,options.Height),ClipsDescendants=true,
   ThemeTag={ImageColor3='WindowSearchBarBackground'},ImageTransparency=0,
  })
  image=Creator.New('ImageLabel',{Name='BannerImage',Parent=frame,
   Size=UDim2.fromScale(1,1),ScaleType=Enum.ScaleType.Crop,BackgroundTransparency=1,Visible=false})
  label=Creator.New('TextLabel',{Name='BannerTitle',Parent=frame,
   Position=UDim2.fromOffset(padding,0),Size=UDim2.new(1,-padding*2,1,0),
   BackgroundTransparency=1,Text='Huss Hub',TextSize=18,
   TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
   FontFace=Font.new(Creator.Font,Enum.FontWeight.SemiBold),ThemeTag={TextColor3='Text'}})
  window.UIElements.Banner=frame
 end
 function window:SetBanner(changes)
  local nextOptions=table.clone(options)
  if type(changes)=='boolean' then nextOptions.Enabled=changes
  else
   assert(type(changes)=='table','Banner expects a table or boolean')
   for key,value in pairs(changes) do nextOptions[key]=value end
  end
  assert(type(nextOptions.Enabled)=='boolean','Banner.Enabled must be boolean')
  assert(type(nextOptions.Title)=='string','Banner.Title must be a string')
  assert(type(nextOptions.Height)=='number' and nextOptions.Height==nextOptions.Height and nextOptions.Height>=24 and nextOptions.Height<=240,'Banner.Height must be 24 to 240 pixels')
  local id=nextOptions.Image
  if type(id)=='number' then id='rbxassetid://'..tostring(id) end
  assert(type(id)=='string' and (id=='' or id:match('^rbxassetid://%d+$') or id:match('^rbxasset://')),'Banner.Image expects a Roblox content ID')
  nextOptions.Image=id;options=nextOptions;self.BannerConfig=options
  if options.Enabled then
   ensureFrame();frame.Visible=true;frame.Size=UDim2.new(1,-window.UIPadding/2,0,options.Height)
   label.Text=options.Title;image.Image=id;image.Visible=id~=''
   local reserved=options.Height+6
   list.Size=originalListSize-UDim2.fromOffset(0,reserved)
   content.Size=originalContentSize-UDim2.fromOffset(0,reserved)
  else
   if frame then frame.Visible=false end
   list.Size=originalListSize;content.Size=originalContentSize
  end
  return self
 end
 if config==true then window:SetBanner(true)
 elseif type(config)=='table' then
  local initial=table.clone(config);if initial.Enabled==nil then initial.Enabled=true end
  window:SetBanner(initial)
 else window.BannerConfig=options end
end
return Banner
