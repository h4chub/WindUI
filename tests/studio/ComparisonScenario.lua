-- One scenario used for both libraries. Only the Banner option differs.
local Scenario={}
function Scenario.Create(ui,banner)
 local window=ui:CreateWindow({Title='WindUI',Author='Comparison',
  Size=UDim2.fromOffset(720,520),Theme='Dark',HideSearchBar=false,
  User={Enabled=false},OpenButton={Enabled=false},AutoScale=false,
  Banner=banner and {Enabled=true,ImageOnly=true,Height=80,ScaleType='Crop',
   Image='rbxasset://textures/sky/sky512_ft.tex'} or false})
 local controls=window:Tab({Title='Controls',Icon='sliders-horizontal'})
 controls:Section({Title='Controls',Desc='Original WindUI components and defaults.'})
 controls:Toggle({Title='Notifications',Desc='Show a confirmation after saving.',Value=true,Callback=function() end})
 controls:Toggle({Title='Optional setting',Value=false,Callback=function() end})
 controls:Slider({Title='Volume',Step=1,Value={Min=0,Max=100,Default=65},Callback=function() end})
 controls:Dropdown({Title='Theme',Values={'Dark','Light','Rose'},Value='Dark',Callback=function() end})
 controls:Input({Title='Profile name',Placeholder='Default',Callback=function() end})
 local selection=window:Tab({Title='Selection',Icon='list'})
 selection:Dropdown({Title='Multiple selection',Values={'Frames','Memory','Connections'},Value={'Frames'},Multi=true,AllowNone=true,Callback=function() end})
 selection:Colorpicker({Title='Color picker',Default=Color3.fromRGB(0,145,255),Callback=function() end})
 local overlays=window:Tab({Title='Overlays',Icon='bell'})
 overlays:Button({Title='Show notification',Callback=function() ui:Notify({Title='Saved',Content='Your preferences are ready.',Duration=3}) end})
 local settings=window:Tab({Title='Settings',Icon='settings'})
 settings:Keybind({Title='Visibility key',Value='K',Callback=function() end})
 window:SelectTab(1)
 return window
end
return Scenario
