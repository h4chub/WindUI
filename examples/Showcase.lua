-- Library-only component showcase. No game module or Studio-only code.
local WindUI=require('../src/Init')
local Window=WindUI:CreateWindow({Title='Huss Hub',Author=WindUI.Version,Theme='HussGraphite',
 Size=UDim2.fromOffset(850,640),MinSize=Vector2.new(640,450),MaxSize=Vector2.new(1200,850),
 SideBarWidth=212,ElementsRadius=9,Radius=12,Topbar={Height=50,ButtonsType="Default"},
 Banner={Title='Huss Hub',Subtitle='COMPONENT LABORATORY',Height=96},
 HideSearchBar=false,Acrylic=false,NewElements=false,User={Enabled=false},
 OpenButton={Enabled=false},ToggleKey=Enum.KeyCode.RightShift})
local state={toggles=0,slider=0.65,selection='Graphite'}
local Overview=Window:Tab({Title='Overview',Icon='house'})
Overview:Section({Title='Built for your workspace.',Desc='A familiar foundation. A Huss Hub identity.',TextSize=24})
WindUI:Card(Overview,'WindUI, refined.','The original components, with a compact sidebar banner, calmer surfaces and responsive controls.','PREVIEW')
Overview:Section({Title='This development build'})
WindUI:Card(Overview,'A place for your tools','Lime selection rails and purple details bring our Discord identity into the interface.')
Overview:Divider()
Overview:Toggle({Title='Reduced motion',Desc='Keep state changes immediate.',Value=false,Callback=function(v) WindUI.Creator.ReducedMotion=v;Window:SetAccentAnimation(Window.BannerConfig.AnimatedAccent) end})
Overview:Button({Title='Explore the components',Icon='arrow-right',Callback=function() Window:SelectTab(2) end})
local Inputs=Window:Tab({Title='Controls',Icon='sliders-horizontal'})
Inputs:Section({Title='Small details. Better feel.',Desc='Toggles, sliders and inputs share the same visual rhythm.',TextSize=22})
local toggle=Inputs:Toggle({Title='Notifications',Desc='A quiet confirmation when an action completes.',Value=true,Callback=function() state.toggles+=1 end})
Inputs:Toggle({Title='Animated banner accent',Desc='Optional. Off by default.',Value=false,Callback=function(v) Window:SetAccentAnimation(v) end})
local slider=Inputs:Slider({Title='Animation speed',Step=0.05,Value={Min=0.5,Max=2,Default=1},Callback=function(v) state.slider=v;WindUI.Creator.AnimationSpeed=v end})
Inputs:Slider({Title='Interface transparency',Step=0.01,Value={Min=0,Max=0.3,Default=0.04},Callback=function(v) WindUI.TransparencyValue=v;Window:ToggleTransparency(v>0) end})
Inputs:Input({Title='Profile name',Placeholder='Give this workspace a name',Callback=function() end})
Inputs:Keybind({Title='Visibility key',Value='RightShift',OnChanged=function(v) Window:SetToggleKey(Enum.KeyCode[v]) end})
local Selection=Window:Tab({Title='Selection',Icon='list'})
Selection:Section({Title='Choose your own setup.',Desc='Original WindUI selection APIs, with refined presentation.',TextSize=22})
local dropdown=Selection:Dropdown({Title='Theme',Values={'Graphite','Midnight','Custom'},Value='Graphite',Callback=function(v) state.selection=v end})
local multi=Selection:Dropdown({Title='Diagnostics',Values={'Frames','Memory','Connections'},Value={'Frames'},Multi=true,AllowNone=true,Callback=function() end})
local color=Selection:Colorpicker({Title='Accent color',Desc='Lime and purple are provisional.',Default=Color3.fromHex('84FF4D'),Callback=function() end})
WindUI:Card(Selection,'Your preferences stay yours.','Banner images use Roblox content IDs. Colours and theme tokens remain customizable.')
local Layout=Window:Tab({Title='Sidebar',Icon='panel-left'})
Layout:Section({Title='Branding, in the right place.',Desc='The banner lives inside the sidebar, directly above the tabs.',TextSize=22})
Layout:Toggle({Title='Show banner',Value=true,Callback=function(v) Window:SetBanner(v) end})
Layout:Slider({Title='Banner height',Step=1,Value={Min=64,Max=200,Default=96},Callback=function(v) Window:SetBanner({Height=v}) end})
Layout:Slider({Title='Sidebar width',Step=1,Value={Min=168,Max=320,Default=212},Callback=function(v) Window:SetSidebarWidth(v) end})
Layout:Input({Title='Banner image',Placeholder='rbxassetid://...',Callback=function(v)
 local ok,err=pcall(function() Window:SetBanner({Image=v}) end)
 if not ok then WindUI:Notify({Title='Image unchanged',Content=tostring(err),Duration=3}) end
end})
Layout:Button({Title='Collapse or expand sidebar',Icon='panel-left',Callback=function() Window:CollapseSidebar(not Window.SidebarCollapsed) end})
local Overlays=Window:Tab({Title='Overlays',Icon='bell'})
Overlays:Section({Title='Clear feedback.',Desc='Notifications, tooltips and confirmation dialogs.',TextSize=22})
Overlays:Button({Title='Show notification',Icon='bell',Callback=function() WindUI:Notify({Title='Workspace saved',Content='Your preferences are ready.',Icon='check',Duration=4}) end})
Overlays:Button({Title='Confirmation dialog',Callback=function() Window:Dialog({Title='Restore defaults?',Content='An example confirmation. Nothing is changed.',Buttons={{Title='Cancel',Variant='Tertiary',Callback=function() end},{Title='Restore',Callback=function() end}}}) end})
local button=Overlays:Button({Title='Hover for a tooltip',Callback=function() end})
WindUI:Tooltip(button.ElementFrame,'A small hint, when you need it.')
Overlays:Button({Title='Hide and reopen',Icon='eye-off',Callback=function() Window:Close();WindUI.Creator.Delay(1,function() Window:Open() end) end})
WindUI.Showcase={Window=Window,State=state,Toggle=toggle,Slider=slider,Dropdown=dropdown,Multi=multi,Color=color}
Window:SelectTab(1)
return WindUI
