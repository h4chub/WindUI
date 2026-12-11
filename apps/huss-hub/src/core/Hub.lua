local Config=require('../services/Config')
local Registry=require('../services/Registry')
local Performance=require('../services/Performance')
local Theme=require('../services/Theme')
local Scope=require('./Scope')
local Version=require('./Version')
local Hub={}
function Hub.Start(options)
 options=options or {}
 if Hub.Current and not Hub.Current.Destroyed then return Hub.Current end
 local scope=Scope.new()
 local settings=scope:Give(Config.new(options.Storage))
 local perf=scope:Give(Performance.new())
 local registry=Registry.new()
 local ui=assert(options.Library,'Provide the pinned h4chub/WindUI library as options.Library')
 local startTime=os.clock();local heapBefore=gcinfo()
 local window=ui:CreateWindow({Title='Huss Hub',Author=Version.version,Size=UDim2.fromOffset(820,610),
  MinSize=Vector2.new(640,450),MaxSize=Vector2.new(1200,850),SideBarWidth=212,
  Banner={Title="Huss Hub",Subtitle="AUTHORIZED UTILITIES",Height=96},Radius=12,ElementsRadius=9,
  Topbar={Height=54,ButtonsType='Default'},HideSearchBar=false,NewElements=false,AutoScale=true,
  Transparent=true,Acrylic=false,User={Enabled=false},ToggleKey=Enum.KeyCode.RightShift,
  OpenButton={Enabled=false,OnlyMobile=false},IgnoreAlerts=true,HidePanelBackground=false})
 local app={UI=ui,Window=window,Config=settings,Registry=registry,Performance=perf,Scope=scope,
  Version=Version,Controls={},Bindings={},Tabs={},Destroyed=false,Showcase=options.Showcase==true}
 function app:Notify(title,content)
  if not self.Destroyed and settings.values.notifications then return ui:Notify({Title=title,Content=content,Duration=3}) end
 end
 function app:Confirm(title,body,action)
  return window:Dialog({Title=title,Content=body,Buttons={
   {Title='Cancel',Variant='Tertiary',Callback=function() end},
   {Title='Confirm',Variant='Primary',Callback=action}}})
 end
 local fpsLabel,crosshair
 local function apply(key)
  if app.Destroyed then return end
  if key and app.Bindings[key] then
   for _,control in ipairs(app.Bindings[key]) do if control.Set then control:Set(settings.values[key],false) end end
  end
  Theme.Apply(ui,settings.values,key)
  if settings.values.fps then
   if not fpsLabel then fpsLabel=ui.Creator.New('TextLabel',{Parent=ui.ScreenGui,Name='HussFPS',Text='Sampling FPS',
    Position=UDim2.fromOffset(20,65),Size=UDim2.fromOffset(130,30),BackgroundColor3=Color3.fromRGB(25,28,34),
    BackgroundTransparency=0.15,TextColor3=Color3.fromRGB(228,232,238),FontFace=Font.new(ui.Creator.Font),TextSize=12},
    {ui.Creator.New('UICorner',{CornerRadius=UDim.new(0,7)})}) end
   fpsLabel.Visible=true;perf:Start(function(fps) if fpsLabel.Parent then fpsLabel.Text=string.format('%.0f FPS',fps) end end)
  else perf:Stop();if fpsLabel then fpsLabel.Visible=false end end
  if settings.values.crosshair and not crosshair then
   crosshair=ui.Creator.New('Frame',{Parent=ui.ScreenGui,Name='HussHUDCenter',AnchorPoint=Vector2.new(0.5,0.5),
    Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(4,4),BackgroundColor3=Color3.fromHex(settings.values.accent)},
    {ui.Creator.New('UICorner',{CornerRadius=UDim.new(1,0)})})
  end
  if crosshair then crosshair.Visible=settings.values.crosshair;crosshair.BackgroundColor3=Color3.fromHex(settings.values.accent) end
 end
 settings.changed=apply
 local function bindToggle(tab,title,key,desc)
  local control=tab:Toggle({Title=title,Desc=desc,Value=settings.values[key],Callback=function(v) settings:Set(key,v) end})
  app.Controls[key]=control;app.Bindings[key]=app.Bindings[key] or {};table.insert(app.Bindings[key],control);return control
 end
 local function bindSlider(tab,title,key,min,max,step)
  local control=tab:Slider({Title=title,Step=step,Value={Min=min,Max=max,Default=settings.values[key]},
   Callback=function(v) settings:Set(key,v) end})
  app.Controls[key]=control;app.Bindings[key]=app.Bindings[key] or {};table.insert(app.Bindings[key],control);return control
 end
 local function operation(ok,err) app:Notify(ok and 'Settings saved' or 'Settings status',ok and 'Your preferences are ready.' or tostring(err)) end
 local environment=registry:Resolve(game.PlaceId,game.GameId)
 local builders={}
 builders.Home=function(tab)
  tab:Section({Title='Your workspace, ready.',Desc='A quieter interface for the tools you use.',TextSize=25,DescTextSize=14})
  ui:Card(tab,'Framework preview','Huss Hub '..Version.version..'\nSource-level WindUI fork. Visual direction is awaiting your approval.','DEVELOPMENT')
  tab:Section({Title='Environment'})
  ui:Card(tab,game:GetService('RunService'):IsStudio() and 'Roblox Studio' or 'Current experience',
   'Place '..tostring(game.PlaceId)..'  /  Universe '..tostring(game.GameId)..'\n'..(environment and 'Supported environment' or 'Universal tools available. No game module loaded.'))
  tab:Section({Title='Quick settings'})
  bindToggle(tab,'Reduced motion','reducedMotion','Keep state changes immediate.')
  bindToggle(tab,'FPS monitor','fps')
  tab:Button({Title='Open component showcase',Icon='layout-grid',Callback=function()
   app:Notify('Component showcase','The standalone component laboratory is included in this development repository.') end})
  tab:Section({Title='Latest changes'})
  ui:Card(tab,'Foundation update','Local modules, packaged icons, validated profiles and shared motion ownership.\nNo game-specific modules have been added.')
 end
 builders.Game=function(tab)
  tab:Section({Title='Game utilities',Desc='Only the module for a supported environment initializes.'})
  if not environment then
   ui:Card(tab,'No module loaded','This environment has no approved module. Universal and interface tools remain available.','UNAVAILABLE')
  else
   local ok,module=pcall(environment.create,{scope=scope,notify=function(...) app:Notify(...) end})
   if ok and module then scope:Give(module);module:Mount(tab) else app:Notify('Module failed',tostring(module)) end
  end
 end
 builders.Universal=function(tab)
  tab:Section({Title='Universal',Desc='Small, optional tools. Everything starts off.'})
  bindToggle(tab,'FPS monitor','fps','Samples frames only while enabled.')
  bindToggle(tab,'Center HUD marker','crosshair','A visual alignment aid for your test environment.')
  tab:Button({Title='Performance snapshot',Icon='activity',Callback=function()
   local s=perf:Snapshot();app:Notify('Performance snapshot',string.format('%d samples / mean %.2f ms / p95 %.2f ms / Lua heap %.0f KiB',s.frames,s.meanMs,s.p95Ms,s.luaHeapKiB))
  end})
  local a=tab:Section({Title='Accessibility',Box=true,Opened=true})
  bindToggle(a,'Reduced motion','reducedMotion');bindToggle(a,'High contrast text','highContrast')
 end
 builders.Settings=function(tab)
  tab:Section({Title='Make it yours',Desc='Appearance and interaction preferences.'})
  app.Controls.theme=tab:Dropdown({Title='Theme',Values={'Graphite','Midnight'},Value=settings.values.theme,Callback=function(v) settings:Set('theme',v) end})
  app.Controls.accent=tab:Colorpicker({Title='Accent color',Desc='Provisional. No final brand color has been chosen.',Default=Color3.fromHex(settings.values.accent),Callback=function(v) settings:Set('accent',v:ToHex()) end})
  bindSlider(tab,'Animation speed','speed',0.5,2,0.05)
  bindSlider(tab,'Interface scale','scale',0.65,1.35,0.05)
  bindSlider(tab,'Transparency','transparency',0,0.3,0.01)
  app.Controls.hideKey=tab:Keybind({Title='Visibility key',Value=settings.values.hideKey,OnChanged=function(v) settings:Set('hideKey',v) end})
  bindToggle(tab,'Compact sidebar','sidebar');bindToggle(tab,'Notifications','notifications')
  tab:Section({Title='Configuration'})
  ui:Card(tab,settings.adapter and 'Persistent storage connected' or 'Session storage',settings.issue or (settings.adapter and 'Preferences save automatically after changes.' or 'Preferences persist for this session. Export JSON to keep them across sessions.'))
  local name='Default';local json=''
  tab:Input({Title='Profile name',Value=name,Callback=function(v) name=v end})
  tab:Button({Title='Save new profile',Callback=function() operation(settings:SaveProfile(name,false)) end})
  tab:Button({Title='Replace existing profile',Callback=function() app:Confirm('Replace profile?','Overwrite the named profile '..name..'?',function() operation(settings:SaveProfile(name,true)) end) end})
  tab:Button({Title='Load profile',Callback=function() operation(settings:LoadProfile(name));app:RefreshControls() end})
  local text=tab:Input({Title='Configuration JSON',Type='Textarea',Placeholder='Paste exported JSON',Callback=function(v) json=v end})
  tab:Button({Title='Export preferences',Callback=function() json=settings:Export();text:Set(json) end})
  tab:Button({Title='Import preferences',Callback=function()
   local decoded,err=settings:Decode(json)
   if not decoded then app:Notify('Import rejected',err);return end
   app:Confirm('Import preferences?','Apply the validated settings in the JSON field?',function() operation(settings:Import(json));app:RefreshControls() end)
  end})
  tab:Button({Title='Restore defaults',Callback=function() app:Confirm('Restore defaults?','Reset current interface preferences? Named profiles remain available.',function() operation(settings:Reset());app:RefreshControls() end) end})
  tab:Button({Title='Unload Huss Hub',Icon='power',Callback=function() app:Confirm('Unload Huss Hub?','Close the interface and release its resources.',function() app:Destroy() end) end})
 end
 builders.About=function(tab)
  tab:Section({Title='Huss Hub',Desc=Version.version..' / Development channel',TextSize=25})
  ui:Card(tab,'Built on WindUI','WindUI 1.6.66 by Footagesus. MIT license retained.\nLucide icon data from Footagesus/Icons, with Lucide attribution.\nNo logo or accent has received final approval.')
  tab:Section({Title='Changelog'})
  for _,line in ipairs(Version.changelog) do ui:Card(tab,line,'Framework development') end
  tab:Section({Title='Open source'})
  ui:Card(tab,'MIT License','Copyright (c) 2026 Footages\nPermission is granted to use, copy, modify and distribute the software under the included MIT license. Provided without warranty.\nSee LICENSE and THIRD_PARTY_NOTICES.md for the full text.')
 end
 function app:RefreshControls()
  local changed=settings.changed;settings.changed=nil
  for key,c in pairs(self.Controls) do
   local v=settings.values[key]
   if key=='accent' then c:Update(Color3.fromHex(v))
   elseif c.Set then c:Set(v)
   elseif c.Select then c:Select(v) end
  end
  settings.changed=changed;apply()
 end
 function app:Destroy()
  if self.Destroyed then return end
  self.Destroyed=true;scope:Destroy();ui:Destroy()
 end
 local pages=app.Showcase and {'Inputs','Selection','Overlays','Layout','Lifecycle'} or {'Home','Game','Universal','Settings','About'}
 local icons=app.Showcase and {'sliders-horizontal','list','bell','layout-grid','activity'} or {'house','gamepad-2','layers','settings-2','info'}
 if app.Showcase then builders=require('../examples/Showcase').Builders(app) end
 local loaded={}
 for i,name in ipairs(pages) do app.Tabs[i]=window:Tab({Title=name,Icon=icons[i]}) end
 window.TabModule:OnChange(function(index)
  window.CurrentTab=index
  if not loaded[index] then loaded[index]=true;builders[pages[index]](app.Tabs[index]) end
 end)
 window:SelectTab(1)
 apply()
 app.Metrics={initializationMs=(os.clock()-startTime)*1000,luaHeapDeltaKiB=gcinfo()-heapBefore}
 Hub.Current=app
 return app
end
return Hub
