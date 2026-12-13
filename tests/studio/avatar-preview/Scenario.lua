-- Owned, blank-place Studio demo. Never automatically executes outside Test/client.
local Scenario={}
function Scenario.Start(identity)
 assert(game:GetService('RunService'):IsStudio()and game:GetService('RunService'):IsClient(),'Owned Studio client only')
 local storage=game:GetService('ReplicatedStorage')
 assert(storage.FixtureIdentity.Value==identity,'Wrong local fixture')
 local ui=require(storage.HussWindUI)('1.0.0')
 local window=ui:CreateWindow({Title='Huss Hub',Author='Avatar preview prototype',Size=UDim2.fromOffset(640,460),
  Theme='Dark',AutoScale=false,User={Enabled=false},OpenButton={Enabled=false},Banner=false})
 local companion=require(script.Parent.AvatarPreview).Mount(ui,window)
 local controls=window:Tab({Title='ESP preview',Icon='scan'})
 controls:Toggle({Title='Bounding box',Value=true,Callback=function(value)companion:SetOverlay({Box=value})end})
 controls:Toggle({Title='Name label',Value=true,Callback=function(value)companion:SetOverlay({Name=value})end})
 controls:Toggle({Title='Health bar',Value=true,Callback=function(value)companion:SetOverlay({Health=value})end})
 controls:Colorpicker({Title='Box color',Default=Color3.fromRGB(132,181,255),Callback=function(value)companion:SetOverlay({Color=value})end})
 local review=window:Tab({Title='Review',Icon='settings'})
 review:Button({Title='Toggle preview',Callback=function()companion:SetOpen(not companion.Open,true,true)end})
 review:Button({Title='Inspect prototype state',Callback=function()
  print('[HUSS_AVATAR_STATE]'..game:GetService('HttpService'):JSONEncode(companion:Inspect()))
 end})
 review:Toggle({Title='Reduced motion (review)',Value=false,Callback=function(value)companion:SetReducedMotion(value)end})
 review:Button({Title='Unload prototype',Callback=function()companion:Destroy();window:Destroy()end})
 window:SelectTab(1)
 print('[HUSS_AVATAR_READY]',identity,'core=1.0.0','checkpoint=1.0.3','side=Right','face=false','arrow=state-aware-flat-spin')
 return {Window=window,Preview=companion,UI=ui}
end
return Scenario
