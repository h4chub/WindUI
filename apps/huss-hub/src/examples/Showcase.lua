local Showcase={}
function Showcase.Builders(app)
 local ui,window=app.UI,app.Window
 local function notify(...) app:Notify(...) end
 local b={}
 b.Inputs=function(tab)
  tab:Section({Title='Component laboratory',Desc='Real controls. Shared tokens. One motion system.',TextSize=25})
  ui:ComponentSearch(tab)
  app.Controls.demoToggle=tab:Toggle({Title='Toggle',Desc='Click or drag the thumb.',Value=true,Callback=function(v) notify('Toggle',tostring(v)) end})
  app.Controls.demoSlider=tab:Slider({Title='Slider',Step=0.05,Value={Min=0,Max=1,Default=0.65},Callback=function() end})
  app.Controls.demoInput=tab:Input({Title='Text input',Placeholder='Type something',Callback=function() end})
  app.Controls.demoKeybind=tab:Keybind({Title='Keybind selector',Value='K',OnChanged=function(v) notify('Key selected',v) end,Callback=function() notify('Keybind pressed','K') end})
  local button=tab:Button({Title='Primary button',Icon='arrow-up-right',Callback=function() notify('Button pressed','Immediate response, no queued input.') end})
  ui:Tooltip(button.ElementFrame,'A shared, delayed tooltip. Hover to reveal.')
  tab:Toggle({Title='Disabled control',Desc='Disabled state with a clear label.',Locked=true,LockedTitle='Unavailable in this example'})
 end
 b.Selection=function(tab)
  tab:Section({Title='Selection controls',Desc='Open, choose, dismiss and reopen.'})
  app.Controls.demoDropdown=tab:Dropdown({Title='Single selection',Values={'Graphite','Midnight','Neutral'},Value='Graphite',SearchBarEnabled=true,Callback=function(v) notify('Selected',v) end})
  app.Controls.demoMulti=tab:Dropdown({Title='Multiple selection',Values={'Frame time','Memory','Connections','Instances'},Value={'Frame time','Memory'},Multi=true,AllowNone=true,Callback=function() end})
  app.Controls.demoColor=tab:Colorpicker({Title='Color picker',Default=Color3.fromHex('B9C1CB'),Transparency=0,Callback=function() end})
 end
 b.Overlays=function(tab)
  tab:Section({Title='Overlays',Desc='Notification, tooltip and confirmation states.'})
  tab:Button({Title='Show notification',Icon='bell',Callback=function() notify('Changes saved','Your interface preferences are up to date.') end})
  tab:Button({Title='Show confirmation',Icon='circle-help',Callback=function() app:Confirm('Apply example settings?','This dialog demonstrates confirm and cancel behavior.',function() notify('Confirmed','The example action completed.') end) end})
  local button=tab:Button({Title='Hover for a tooltip',Callback=function() end})
  ui:Tooltip(button.ElementFrame,'Tooltips disappear when the pointer leaves.')
 end
 b.Layout=function(tab)
  tab:Section({Title='Structure and content',Desc='Cards, status, sections and scrolling.'})
  ui:Card(tab,'Information card','Supporting information uses the same spacing and typography.','READY')
  local section=tab:Section({Title='Expandable section',Desc='Click the header to collapse.',Box=true,Opened=true})
  section:Toggle({Title='Nested toggle',Value=false,Callback=function() end})
  section:Input({Title='Nested input',Callback=function() end})
  for i=1,8 do ui:Card(tab,'Scrollable item '..i,'Use the mouse wheel or touch to scroll.') end
 end
 b.Lifecycle=function(tab)
  tab:Section({Title='Motion and lifecycle',Desc='Stress the real framework before approval.'})
  tab:Toggle({Title='Reduced motion',Value=false,Callback=function(v) ui.Creator.ReducedMotion=v end})
  tab:Slider({Title='Animation speed',Step=0.1,Value={Min=0.5,Max=2,Default=1},Callback=function(v) ui.Creator.AnimationSpeed=v end})
  tab:Button({Title='Rapid tab transition test',Callback=function()
   for i=1,12 do ui.Creator.Delay(i*0.04,function() window:SelectTab(i%5+1) end) end
  end})
  tab:Button({Title='Hide and reopen',Callback=function() window:Close();ui.Creator.Delay(0.3,function() window:Open() end) end})
  tab:Button({Title='Show resource counts',Callback=function()
   local connected=0;for _,c in ipairs(ui.Creator.Signals) do if c.Connected then connected+=1 end end
   notify('Owned resources',string.format('%d live connections / %d GUI instances',connected,#ui.ScreenGui:GetDescendants()))
  end})
  tab:Button({Title='Unload showcase',Callback=function() app:Confirm('Unload showcase?','Release all resources?',function() app:Destroy() end) end})
 end
 return b
end
return Showcase
