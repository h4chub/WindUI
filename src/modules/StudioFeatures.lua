-- Opt-in usability review. No UI, storage backend, input synthesis or polling.
local Creator = require('./Creator')
local RunService = game:GetService('RunService')
local Input = game:GetService('UserInputService')
local GuiService = game:GetService('GuiService')
local Features = {}
local STATE_KEY = '__winduiWindowState'
local function finite(n) return type(n)=='number' and n==n and math.abs(n)<math.huge end
local function key(k) return typeof(k)=='EnumItem' and k.EnumType==Enum.KeyCode and k~=Enum.KeyCode.Unknown end

function Features.Mount(window, options, ui)
 assert(RunService:IsStudio(), 'StudioFeatures is restricted to owned Studio testing places')
 assert(type(options)=='table', 'StudioFeatures expects a table')
 assert(options.RememberWindow==nil or type(options.RememberWindow)=='boolean','RememberWindow must be boolean')
 assert(options.ReducedMotion==nil or type(options.ReducedMotion)=='boolean','ReducedMotion must be boolean')
 local shortcut=options.SearchShortcut
 if shortcut==true then shortcut={KeyCode=Enum.KeyCode.F,Modifier=Enum.KeyCode.LeftControl} end
 if shortcut then
  assert(type(shortcut)=='table' and key(shortcut.KeyCode),'SearchShortcut.KeyCode must be a KeyCode')
  assert(shortcut.Modifier==nil or key(shortcut.Modifier),'SearchShortcut.Modifier must be a KeyCode')
 end
 local remember=options.RememberWindow==true
 local main=window.UIElements.Main
 local alive=true
 local generation=0
 local connections={}
 local bound=setmetatable({},{__mode='k'})
 local baseScale=window:GetUIScale()
 local function connect(signal,callback)
  local c=signal:Connect(callback);table.insert(connections,c);return c
 end
 local function scroll(tab,y)
  local frame=tab.UIElements.ContainerFrame
  frame.CanvasPosition=Vector2.new(0,math.clamp(y,0,math.max(0,frame.AbsoluteCanvasSize.Y-frame.AbsoluteWindowSize.Y)))
 end
 function window:SetReducedMotion(enabled)
  assert(type(enabled)=='boolean','ReducedMotion must be boolean')
  Creator.ReducedMotion=enabled
  self.ReducedMotion=enabled
 end
 window:SetReducedMotion(options.ReducedMotion==true)

 function window:CaptureWindowState()
  local viewport=ui.ScreenGui.AbsoluteSize
  if viewport.X<=0 or viewport.Y<=0 then return nil end
  local position=self.Position
  local state={Version=1,Position={X=position.X.Scale+position.X.Offset/viewport.X,Y=position.Y.Scale+position.Y.Offset/viewport.Y},
   Size={X=self.Size.X.Scale*viewport.X+self.Size.X.Offset,Y=self.Size.Y.Scale*viewport.Y+self.Size.Y.Offset},Tabs={}}
  for index,tab in ipairs(self.TabModule.Tabs) do
   state.Tabs[tostring(index)]={Title=tab.Title,Y=tab.UIElements.ContainerFrame.CanvasPosition.Y}
   if index==self.CurrentTab then state.ActiveTab={Index=index,Title=tab.Title} end
  end
  return state
 end

 function window:ClampWindowGeometry(state)
  if self.IsFullscreen or not alive then return end
  local viewport=ui.ScreenGui.AbsoluteSize
  if viewport.X<=0 or viewport.Y<=0 then return end
  local dimensions=type(state)=='table' and type(state.Size)=='table' and state.Size or {}
  local width=finite(dimensions.X) and dimensions.X or self.Size.X.Offset
  local height=finite(dimensions.Y) and dimensions.Y or self.Size.Y.Offset
  width=math.clamp(width,self.MinSize.X,self.MaxSize.X)
  height=math.clamp(height,self.MinSize.Y,self.MaxSize.Y)
  -- Reuse the existing UI scale and resize APIs if the viewport is smaller than MinSize.
  local scale=math.min(baseScale,(viewport.X-16)/width,(viewport.Y-16)/height)
  scale=math.max(0.1,scale)
  if math.abs(self:GetUIScale()-scale)>0.001 then self:SetUIScale(scale) end
  local position=type(state)=='table' and type(state.Position)=='table' and state.Position or {}
  local x=finite(position.X) and position.X or self.Position.X.Scale+self.Position.X.Offset/viewport.X
  local y=finite(position.Y) and position.Y or self.Position.Y.Scale+self.Position.Y.Offset/viewport.Y
  local halfX=math.min(0.5,width*scale/viewport.X/2)
  local halfY=math.min(0.5,height*scale/viewport.Y/2)
  self.Position=UDim2.fromScale(math.clamp(x,halfX,1-halfX),math.clamp(y,halfY,1-halfY))
  main.Position=self.Position
  local size=UDim2.fromOffset(width,height)
  if self.Size~=size then
   if self.Closed then self.Size=size else self:SetSize(size) end
  end
 end

 function window:RestoreWindowState(state)
  if not remember or type(state)~='table' or state.Version~=1 then return false end
  self:ClampWindowGeometry(state)
  generation+=1;local token=generation
  local active=type(state.ActiveTab)=='table' and state.ActiveTab
  local selected
  if active and finite(active.Index) and active.Index%1==0 then
   local tab=self.TabModule.Tabs[active.Index]
   if tab and not tab.Locked and tab.Title==active.Title then selected=active.Index end
  end
  if not selected and active and type(active.Title)=='string' then
   for index,tab in ipairs(self.TabModule.Tabs) do
    if tab.Title==active.Title and not tab.Locked then
     if selected then selected=nil;break end -- Ambiguous titles use the current/default tab.
     selected=index
    end
   end
  end
  if selected then self:SelectTab(selected) end
  task.defer(function()
   RunService.Heartbeat:Wait()
   if not alive or token~=generation then return end
   if type(state.Tabs)=='table' then
    for index,tab in ipairs(self.TabModule.Tabs) do
     local value=state.Tabs[tostring(index)]
     if type(value)=='table' and value.Title==tab.Title and finite(value.Y) then scroll(tab,value.Y) end
    end
   end
  end)
  return true
 end

 local function capture(config)
  if not remember or not config or type(config.Get)~='function' or type(config.Set)~='function' or window.IsFullscreen then return false end
  local previous=config:Get(STATE_KEY)
  if previous~=nil and (type(previous)~='table' or previous.Version~=1) then return false end
  config:Set(STATE_KEY,window:CaptureWindowState())
  return true
 end
 local function bind(config)
  if not remember or not config or bound[config] then return end
  if type(config.Get)~='function' or type(config.Set)~='function' then return end
  local originals={Save=config.Save,Load=config.Load}
  bound[config]=originals
  if type(config.Save)=='function' then
   local save=config.Save
   config.Save=function(profile,...) capture(profile);return save(profile,...) end
  end
  if type(config.Load)=='function' then
   local load=config.Load
   config.Load=function(profile,...)
    local result=table.pack(load(profile,...))
    if result[1]~=false then window:RestoreWindowState(profile:Get(STATE_KEY)) end
    return table.unpack(result,1,result.n)
   end
  end
 end
 function window:SaveWindowState()
  local profile=self.CurrentConfig
  if not capture(profile) then return false,'No supported profile, or incompatible stored state retained' end
  if type(profile.Save)=='function' then return pcall(profile.Save,profile) end
  return true
 end
 local setConfig=window.SetCurrentConfig
 function window:SetCurrentConfig(config) setConfig(self,config);bind(config) end
 bind(window.CurrentConfig)

 local open,close=window.Open,window.Close
 function window:Open()
  if remember then self:ClampWindowGeometry() end
  return open(self)
 end
 function window:Close()
  generation+=1
  if self.CurrentSearch and self.CurrentSearch.Keyboard and not self.CurrentSearch.Closing then self.CurrentSearch:Close(true) end
  if remember then self:SaveWindowState() end
  return close(self)
 end
 if remember then connect(ui.ScreenGui:GetPropertyChangedSignal('AbsoluteSize'),function() window:ClampWindowGeometry() end) end

 if shortcut and window.OpenSearch then
  connect(Input.InputBegan,function(input,processed)
   if processed or not alive or window.Closed or window.Destroyed or Input:GetFocusedTextBox() or GuiService.MenuIsOpen then return end
   if input.KeyCode~=shortcut.KeyCode or (shortcut.Modifier and not Input:IsKeyDown(shortcut.Modifier)) then return end
   local original={Tab=window.CurrentTab,Scroll={},Focus=GuiService.SelectedObject}
   for index,tab in ipairs(window.TabModule.Tabs) do original.Scroll[index]=tab.UIElements.ContainerFrame.CanvasPosition.Y end
   local search=window:OpenSearch()
   search:EnableKeyboard({
    Select=function(match)
     local tab=window.TabModule.Tabs[match.Tab]
     if not tab or tab.Locked then return end
     window:SelectTab(match.Tab)
     local element=match.Element and tab.Elements[match.Element]
     if element and element.ElementFrame then
      task.defer(function()
       RunService.Heartbeat:Wait()
       if not alive or search.Closing or not element.ElementFrame.Parent then return end
       local frame=tab.UIElements.ContainerFrame
       local scale=window:GetUIScale()
       scroll(tab,frame.CanvasPosition.Y+(element.ElementFrame.AbsolutePosition.Y-frame.AbsolutePosition.Y)/scale-frame.UIPadding.PaddingTop.Offset)
      end)
     end
    end,
    Cancel=function()
     if not alive then return end
     local tab=original.Tab and window.TabModule.Tabs[original.Tab]
     if tab and not tab.Locked then window:SelectTab(original.Tab) end
     for index,y in pairs(original.Scroll) do local entry=window.TabModule.Tabs[index];if entry then scroll(entry,y) end end
     if original.Focus and original.Focus.Parent then GuiService.SelectedObject=original.Focus else GuiService.SelectedObject=nil end
    end,
   })
  end)
 end
 connect(main.Destroying,function()
  alive=false;generation+=1
  for _,c in ipairs(connections) do c:Disconnect() end
  for profile,originals in pairs(bound) do profile.Save=originals.Save;profile.Load=originals.Load end
  if window.CurrentSearch and window.CurrentSearch.Keyboard and not window.CurrentSearch.Closing then window.CurrentSearch:Close(true) end
  Creator.ReducedMotion=false
 end)
end
return Features
