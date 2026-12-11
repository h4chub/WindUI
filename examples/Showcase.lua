-- Original WindUI components. Only the optional banner is an addition.
local WindUI=require('../src/Init')
local Window=WindUI:CreateWindow({Title='Huss Hub',Theme='Dark',HideSearchBar=false,
 Banner={Enabled=true,Title='Huss Hub',Height=80},User={Enabled=false},OpenButton={Enabled=false}})
local Controls=Window:Tab({Title='Controls',Icon='sliders-horizontal'})
Controls:Toggle({Title='Toggle',Value=true,Callback=function() end})
Controls:Slider({Title='Slider',Step=1,Value={Min=0,Max=100,Default=65},Callback=function() end})
Controls:Dropdown({Title='Dropdown',Values={'First','Second','Third'},Value='First',Callback=function() end})
Controls:Input({Title='Text input',Placeholder='Type something',Callback=function() end})
local Banner=Window:Tab({Title='Banner',Icon='image'})
Banner:Toggle({Title='Show banner',Value=true,Callback=function(v) Window:SetBanner(v) end})
Banner:Slider({Title='Banner height',Step=1,Value={Min=24,Max=200,Default=80},Callback=function(v) Window:SetBanner({Height=v}) end})
Banner:Input({Title='Image',Placeholder='rbxassetid://...',Callback=function(v) local ok=pcall(function() Window:SetBanner({Image=v}) end);if not ok then WindUI:Notify({Title='Invalid image',Content='Use a Roblox content ID.'}) end end})
Window:SelectTab(1)
return WindUI
