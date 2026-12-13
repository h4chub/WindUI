-- Local ModuleScript demo. Pass a locally required WindUI bundle.
-- No HTTP, storage, gameplay or remote scripts. Studio client only.
return function(WindUI)
 assert(game:GetService('RunService'):IsStudio()and game:GetService('RunService'):IsClient(),'Use the owned Studio client fixture')
 local window=WindUI:CreateWindow({Title='UI controls review',Author='Local 1.1.0 candidate',Theme='Dark',
  Size=UDim2.fromOffset(720,520),AutoScale=false,User={Enabled=false},OpenButton={Enabled=false},Banner=false,
  StudioFeatures={RememberWindow=false}})
 local controls=WindUI:UserControls(window) -- No clipboard bridge: Copy selects text.
 local tab=window:Tab({Title='Settings',Icon='settings'})
 local rounds=0
 local quality=controls:Dropdown(tab,{Id='quality',Title='Quality preset',Values={'Low','Medium','High'},Value='Medium',
  Callback=function(value)print('[UI_REVIEW] quality selection',value)end,
  OptionsProvider=function()
   task.wait(0.2);rounds=rounds+1
   if rounds%2==1 then return {'Low','Medium','High','Ultra'}end
   return {'Low','High','Ultra'}
  end})
 local commits=0;local slider
 slider=controls:Slider(tab,{Id='preview.level',Title='Preview level',Desc='Live counter; delayed apply.',
  Step=1,Value={Min=0,Max=100,Default=50},Debounce=0.2,Callback=function(value)
   commits=commits+1
   if slider then slider:SetDesc('Applied '..tostring(value)..' · callback count '..commits)end
   print('[UI_REVIEW] debounced apply',value,commits)
  end})
 local refresh=controls:Button(tab,{Id='preview.refresh',Title='Refresh preview',Callback=function()
  task.wait(0.4);print('[UI_REVIEW] local preview refreshed')
 end})
 controls:Help(refresh,'Refreshes this local preview. The button ignores repeat clicks while loading.')
 controls:Button(tab,{Id='review.error',Title='Check error notification',Callback=function()
  error('Intentional UI-only review error. No game action was attempted.',0)
 end})
 controls:RegisterComponent('Appearance',function(ux,target)
  return target:Dropdown({Title='Theme',Values={'Dark','Light'},Value='Dark',Callback=function(value)WindUI:SetTheme(value)end})
 end)
 controls:AddComponent('Appearance',tab)
 local migrated,err=controls:MigrateConfig({TextSize=100},1,2,{[1]=function(data)
  data.TextScale=data.TextSize/100;data.TextSize=nil;return data
 end},function(data)return data.TextScale>=0.85 and data.TextScale<=1.2 end)
 assert(migrated,err)
 print('[UI_REVIEW_READY] defaults=Dark; optionsSearch=true; migrationPure=true; no preferences applied')
 window:SelectTab(1)
 return {Window=window,Controls=controls,Dropdown=quality,Slider=slider}
end
