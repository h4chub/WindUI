-- Opt-in additions layered onto original WindUI elements. Stock API is untouched.
local Creator=require('./Creator')
local Scope=require('./CleanupScope')
local Debounce=require('./Debounce')
local Migration=require('./ConfigMigration')
local DropdownState=require('./DropdownState')
local ErrorNotice=require('./ErrorNotice')
local Gui=require('./OwnedGui')
local Tooltip=require('../components/ui/Tooltip')
local Controls={}
local function copy(t)local result={};for k,v in pairs(t)do result[k]=v end;return result end
function Controls.new(ui,window,options)
 options=options or{}
 local scope=Scope.new();local notice=ErrorNotice.new(ui,options)
 local self={Cleanup=scope};local components={};local activeThreads={}
 scope:Add(notice)
 scope:Add(window.UIElements.Main.Destroying:Connect(function()scope:Clean()end))
 local function run(source,callback,...)
  if scope.Closed then return false end
  local args=table.pack(...)
  local thread=coroutine.running();activeThreads[thread]=(activeThreads[thread]or 0)+1
  scope:Add(thread)
  local result=table.pack(xpcall(function()return callback(table.unpack(args,1,args.n))end,debug.traceback))
  activeThreads[thread]=activeThreads[thread]-1
  if activeThreads[thread]==0 then activeThreads[thread]=nil;scope:Remove(thread)end
  if not result[1]and not scope.Closed then notice:Report(source,result[2])end
  return table.unpack(result,1,result.n)
 end
 function self:Wrap(source,callback)
  assert(type(callback)=='function','Callback required')
  return function(...)return run(source,callback,...)end
 end
 function self:Button(tab,config)
  assert(not scope.Closed,'User controls unloaded')
  local cfg=copy(config);local callback=cfg.Callback or function()end
  local button;local busy=false
  cfg.Callback=function()
   if busy or scope.Closed then return end
   busy=true
   if button then button:SetTitle(config.LoadingTitle or'Loading…')end
   run(config.Id or config.Title or'Button',callback)
   busy=false
   if button and not scope.Closed then button:SetTitle(config.Title or'Button')end
  end
  button=tab:Button(cfg)
  return button
 end
 function self:Slider(tab,config)
  assert(not scope.Closed,'User controls unloaded')
  local cfg=copy(config);local callback=cfg.Callback or function()end
  local debounced=Debounce.new(config.Debounce or 0.15,function(value)
   run(config.Id or config.Title or'Slider',callback,value)
  end)
  scope:Add(debounced)
  cfg.Callback=function(value)
   if scope.Closed then return end
   -- Native WindUI has already updated its thumb, textbox and value here.
   debounced:Push(value)
  end
  local slider=tab:Slider(cfg)
  function slider:FlushCallback()debounced:Flush()end
  scope:Add(slider.ElementFrame.Destroying:Connect(function()debounced:Destroy()end))
  return slider
 end
 function self:Tooltip(target,text)
  assert(type(text)=='string'and #text<=1024,'Use a short tooltip')
  local localScope=Scope.new();scope:Add(localScope)
  local tooltip;local visible=false
  local function hide()
   visible=false
   if tooltip then tooltip.Container.Visible=false end
  end
  local function show()
   if scope.Closed or localScope.Closed or not window.UIElements.Main.Visible then return end
   if not tooltip then
    tooltip=Tooltip.New(text,ui.TooltipGui,false,nil,'Small',true)
    tooltip.TitleFrame.RichText=false
    localScope:Add(function()Gui.Destroy(Creator,tooltip.Container)end)
   end
   local view=ui.TooltipGui.AbsoluteSize
   local constraint=tooltip.Container:FindFirstChildWhichIsA('UISizeConstraint')
   if constraint then constraint.MaxSize=Vector2.new(math.max(80,math.min(320,view.X-24)),math.huge)end
   tooltip.Container.AnchorPoint=Vector2.zero
   tooltip.Container.Position=UDim2.fromOffset(math.clamp(target.AbsolutePosition.X,12,math.max(12,view.X-332)),
    math.clamp(target.AbsolutePosition.Y+target.AbsoluteSize.Y+6,12,math.max(12,view.Y-100)))
   visible=true;tooltip.Container.Visible=true
   tooltip.Container.Background.ImageTransparency=0
   tooltip.TitleFrame.TextTransparency=0
   tooltip.Container.UIScale.Scale=1 -- No decorative tween continues after hiding.
  end
  localScope:Add(target.MouseEnter:Connect(show));localScope:Add(target.MouseLeave:Connect(hide))
  if target:IsA('GuiButton')then localScope:Add(target.Activated:Connect(function()if visible then hide()else show()end end))end
  localScope:Add(window.UIElements.Main:GetPropertyChangedSignal('Visible'):Connect(hide))
  localScope:Add(ui.TooltipGui:GetPropertyChangedSignal('AbsoluteSize'):Connect(hide))
  localScope:Add(target.Destroying:Connect(function()localScope:Clean();scope:Remove(localScope)end))
  return localScope
 end
 function self:Help(control,text)
  local root=assert(control.ElementFrame,'A WindUI element is required')
  local frame=assert(control.ButtonFrame,'Help attaches to buttons; Tooltip can attach to any separate help target')
  local title=frame.UIElements.Container.TitleFrame
  title.Size=UDim2.new(title.Size.X.Scale,title.Size.X.Offset-40,title.Size.Y.Scale,title.Size.Y.Offset)
  local icon=Creator.Image('circle-help','Help',0,window.Folder,'Tooltip',true)
  icon.Size=UDim2.fromOffset(18,18);icon.AnchorPoint=Vector2.new(0.5,0.5);icon.Position=UDim2.fromScale(0.5,0.5)
  local button=Creator.New('TextButton',{Parent=root,Text='',BackgroundTransparency=1,Selectable=true,
   Size=UDim2.fromOffset(32,36),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-26,0.5,0)},{icon})
  local tip=self:Tooltip(button,text)
  scope:Add(function()tip:Clean();if button.Parent then Gui.Destroy(Creator,button)end end)
  return button
 end
 function self:Dropdown(tab,config)
  assert(not scope.Closed,'User controls unloaded')
  local cfg=copy(config);cfg.SearchBarEnabled=true
  local callback=cfg.Callback
  if callback then cfg.Callback=function(value)run(config.Id or config.Title or'Dropdown',callback,value)end end
  DropdownState.Refresh(cfg.Values or{},cfg.Value,cfg.Multi)
  local dropdown=tab:Dropdown(cfg)
  local localScope=Scope.new();scope:Add(localScope)
  local root=dropdown.ElementFrame
  local originalRefresh=dropdown.Refresh
  function dropdown:Refresh(values)
   if localScope.Closed then return false end
   local selection=DropdownState.Refresh(values,self.Value,self.Multi)
   local oldValues,oldValue=self.Values,self.Value
   local cb=self.Callback;self.Callback=nil
   local ok,err=pcall(function()
    self.Value=selection
    originalRefresh(self,values)
    local search=self.UIElements.Menu:FindFirstChild('SearchBar',true)
    local field=search and search:FindFirstChildWhichIsA('TextBox',true)
    if field and field.Text~=''then local query=field.Text;field.Text='';field.Text=query end
   end)
   if not ok then pcall(function()self.Value=oldValue;originalRefresh(self,oldValues)end)end
   self.Callback=cb
   if not ok then error(err,0)end
   return true
  end
  if config.OptionsProvider then
   assert(type(config.OptionsProvider)=='function','OptionsProvider must be trusted local code')
   local control=dropdown.UIElements.Dropdown
   control.Position=UDim2.new(control.Position.X.Scale,control.Position.X.Offset-40,control.Position.Y.Scale,control.Position.Y.Offset)
   local titleFrame=dropdown.DropdownFrame.UIElements.Container.TitleFrame
   titleFrame.Size=UDim2.new(titleFrame.Size.X.Scale,titleFrame.Size.X.Offset-40,titleFrame.Size.Y.Scale,titleFrame.Size.Y.Offset)
   local icon=Creator.Image('refresh-cw','Refresh options',0,window.Folder,'Dropdown',true)
   icon.Size=UDim2.fromOffset(18,18);icon.AnchorPoint=Vector2.new(0.5,0.5);icon.Position=UDim2.fromScale(0.5,0.5)
   local button=Creator.New('TextButton',{Parent=root,Text='',BackgroundTransparency=1,Selectable=true,
    Size=UDim2.fromOffset(36,36),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.fromScale(1,0.5)},{icon})
   dropdown.RefreshButton=button
   localScope:Add(function()Gui.Destroy(Creator,button)end)
   self:Tooltip(button,'Refresh options. Your available selections will be kept.')
   local busy=false
   localScope:Add(button.Activated:Connect(function()
    if busy or scope.Closed or localScope.Closed then return end
    busy=true;button.Active=false;icon.ImageLabel.ImageTransparency=0.6
    local thread
    thread=task.spawn(function()
     run(config.Id or config.Title or'Dropdown refresh',function()
      local values=config.OptionsProvider()
      if not localScope.Closed then dropdown:Refresh(values)end
     end)
     localScope:Remove(coroutine.running())
     if not localScope.Closed then busy=false;button.Active=true;icon.ImageLabel.ImageTransparency=0 end
    end)
    -- task.spawn may already have completed; only retain a suspended/running job.
    if coroutine.status(thread)~='dead'then localScope:Add(thread)end
   end))
  end
  localScope:Add(root.Destroying:Connect(function()localScope:Clean();scope:Remove(localScope)end))
  return dropdown
 end
 function self:RegisterComponent(name,factory)
  assert(type(name)=='string'and type(factory)=='function'and not components[name],'Use a unique component name')
  components[name]=factory
 end
 function self:AddComponent(name,tab,config)
  assert(not scope.Closed,'User controls unloaded')
  return assert(components[name],'Unknown component')(self,tab,config or{})
 end
 function self:MigrateConfig(data,from,to,steps,validate)return Migration.Apply(data,from,to,steps,validate)end
 function self:Destroy()scope:Clean();components={}end
 return self
end
return Controls
