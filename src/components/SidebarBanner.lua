-- Optional content in the former sidebar search slot. No surrounding styles change.
local Creator=require('../modules/Creator')
local Banner={}

local function contentId(value)
 if type(value)=='number' then
  assert(value>0 and value<math.huge and value%1==0,'Banner.Image ID must be a positive integer')
  return 'rbxassetid://'..string.format('%.0f',value)
 end
 assert(type(value)=='string','Banner.Image must be an image source or numeric asset ID')
 if value:match('^%d+$') then return 'rbxassetid://'..value end
 local asset=value:match('^https?://www%.roblox%.com/asset/%?id=(%d+)$')
  or value:match('^https?://www%.roblox%.com/asset%?id=(%d+)$')
 if asset then return 'rbxassetid://'..asset end
 assert(value=='' or value:match('^rbxassetid://%d+$') or value:match('^rbxasset://.+')
  or value:match('^rbxgameasset://.+') or value:match('^rbxthumb://.+'),
  'Unsupported banner source; use a Roblox content ID or configure ResolveImage')
 return value
end

function Banner.Mount(window,config)
 local options={Enabled=false,Title='',Image='',Height=80,ImageOnly=false,ScaleType='Fit'}
 local list=window.UIElements.SideBar
 local content=window.UIElements.SideBarContainer.Content
 local originalListSize,originalContentSize=list.Size,content.Size
 local frame,image,label
 local revision=0
 local pending
 local linksController
 local function cancelLoad()
  revision+=1
  if pending then pcall(task.cancel,pending);pending=nil end
 end
 local function ensureFrame()
  if frame then return end
  local padding=window.UIPadding/2
  frame=Creator.NewRoundFrame(window.UICorner-padding,'Squircle',{
   Name='SidebarBanner',Parent=window.UIElements.SideBarContainer,
   Position=UDim2.fromOffset(padding,0),
   Size=UDim2.new(1,-padding,0,options.Height),ClipsDescendants=true,
   ThemeTag={ImageColor3='WindowSearchBarBackground'},ImageTransparency=0,
  })
  image=Creator.New('ImageLabel',{Name='BannerImage',Parent=frame,
   Size=UDim2.fromScale(1,1),ScaleType=Enum.ScaleType.Fit,BackgroundTransparency=1,Visible=false},
   {Creator.New('UICorner',{CornerRadius=UDim.new(0,window.UICorner-padding)})})
  label=Creator.New('TextLabel',{Name='BannerTitle',Parent=frame,
   Position=UDim2.fromOffset(padding,0),Size=UDim2.new(1,-padding*2,1,0),
   BackgroundTransparency=1,Text='',TextSize=18,
   TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
   FontFace=Font.new(Creator.Font,Enum.FontWeight.SemiBold),ThemeTag={TextColor3='Text'}})
  window.UIElements.Banner=frame
  frame.Destroying:Connect(cancelLoad)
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
  assert(type(nextOptions.ImageOnly)=='boolean','Banner.ImageOnly must be boolean')
  assert(nextOptions.ScaleType=='Fit' or nextOptions.ScaleType=='Crop','Banner.ScaleType must be Fit or Crop (never Stretch)')
  assert(type(nextOptions.Height)=='number' and nextOptions.Height==nextOptions.Height and nextOptions.Height>=24 and nextOptions.Height<=240,'Banner.Height must be 24 to 240 pixels')
  if nextOptions.ResolveImage==false then nextOptions.ResolveImage=nil end
  assert(nextOptions.ResolveImage==nil or type(nextOptions.ResolveImage)=='function','Banner.ResolveImage must be a function or false')
  if nextOptions.OnLinkConfirmed~=nil and type(nextOptions.OnLinkConfirmed)~='function' then return nil,'Banner.OnLinkConfirmed must be a trusted host callback' end
  if nextOptions.Links~=nil then
   local validated,reason=require('./BannerLinks').Validate(nextOptions.Links)
   if not validated then window.BannerLinkError=reason;return nil,reason end
   nextOptions.Links=validated
  end
  local source=nextOptions.Image
  assert(type(source)=='string' or type(source)=='number','Banner.Image must be a string or number')
  -- Native IDs validate synchronously; caller-supplied resolvers may yield off the startup path.
  local id=not nextOptions.ResolveImage and contentId(source) or nil
  cancelLoad()
  options=nextOptions;self.BannerConfig=table.clone(options)
  if options.Enabled then
   ensureFrame();frame.Visible=true;frame.Size=UDim2.new(1,-window.UIPadding/2,0,options.Height)
   if options.Links and #options.Links>0 then
    linksController=linksController or require('./BannerLinks').Mount(window,frame)
    linksController:Set(options.Links,options.OnLinkConfirmed)
   elseif linksController then linksController:Set({},nil) end
   frame.ImageTransparency=options.ImageOnly and 1 or 0
   label.Text=options.Title;label.Visible=not options.ImageOnly and options.Title~=''
   image.Image='';image.Visible=false;image.ScaleType=Enum.ScaleType[options.ScaleType]
   local reserved=options.Height+6
   list.Size=originalListSize-UDim2.fromOffset(0,reserved)
   content.Size=originalContentSize-UDim2.fromOffset(0,reserved)
   window.BannerLoadStatus=source=='' and 'Idle' or 'Loading'
   if source~='' then
    if id then
     -- Assigning a native content ID starts Roblox's asynchronous image fetch.
     -- No preload/yield is needed, and no deferred layout work is added.
     image.Image=id;image.Visible=id~='';window.BannerLoadStatus='Assigned'
    else
    local token=revision
    local resolver=options.ResolveImage
    pending=task.defer(function()
     local ok,value=pcall(function() return id or contentId(resolver(source)) end)
     if token~=revision or not frame.Parent or window.Destroyed then return end
     pending=nil
     if ok then image.Image=value;image.Visible=value~='';window.BannerLoadStatus='Assigned'
     else window.BannerLoadStatus='Failed' end
    end)
    end
   end
  else
   if linksController then linksController:Set({},nil) end
   window.BannerLoadStatus='Idle'
   if frame then frame.Visible=false end
   list.Size=originalListSize;content.Size=originalContentSize
  end
  return self
 end
 if config==true then window:SetBanner(true)
 elseif type(config)=='table' then
  local initial=table.clone(config);if initial.Enabled==nil then initial.Enabled=true end
  window:SetBanner(initial)
 else window.BannerConfig=table.clone(options) end
end
return Banner
