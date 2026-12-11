-- Library-only component showcase. No game module or Studio-only code.
local WindUI=require('../src/Init')
local Window=WindUI:CreateWindow({Title='Huss WindUI',Author=WindUI.Version,Theme='HussGraphite',
 Size=UDim2.fromOffset(820,610),SideBarWidth=196,ElementsRadius=9,Radius=12,
 HideSearchBar=false,Acrylic=false,NewElements=false,User={Enabled=false},ToggleKey=Enum.KeyCode.RightShift})
local Inputs=Window:Tab({Title='Inputs',Icon='sliders-horizontal'})
Inputs:Section({Title='Component laboratory',Desc='The maintained WindUI fork, in isolation.'})
WindUI:ComponentSearch(Inputs)
Inputs:Toggle({Title='Toggle',Value=true,Callback=function() end})
Inputs:Slider({Title='Slider',Step=0.05,Value={Min=0,Max=1,Default=0.65},Callback=function() end})
Inputs:Input({Title='Text input',Placeholder='Type something',Callback=function() end})
Inputs:Keybind({Title='Keybind',Value='K',OnChanged=function() end})
local Selection=Window:Tab({Title='Selection',Icon='list'})
Selection:Dropdown({Title='Single selection',Values={'Graphite','Midnight'},Value='Graphite',Callback=function() end})
Selection:Dropdown({Title='Multiple selection',Values={'Frames','Memory','Connections'},Value={'Frames'},Multi=true,AllowNone=true,Callback=function() end})
Selection:Colorpicker({Title='Color picker',Default=Color3.fromHex('B9C1CB'),Callback=function() end})
local Overlays=Window:Tab({Title='Overlays',Icon='bell'})
Overlays:Button({Title='Show notification',Callback=function() WindUI:Notify({Title='Saved',Content='Example notification',Duration=3}) end})
Overlays:Button({Title='Confirmation dialog',Callback=function() Window:Dialog({Title='Continue?',Content='An example confirmation.',Buttons={{Title='Cancel',Variant='Tertiary',Callback=function() end},{Title='Confirm',Callback=function() end}}}) end})
local button=Overlays:Button({Title='Hover for a tooltip',Callback=function() end})
WindUI:Tooltip(button.ElementFrame,'A delayed tooltip owned by the UI lifetime.')
Window:SelectTab(1)
return WindUI
