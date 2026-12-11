-- Huss source-level replacement of WindUI's sprite-based glass toggle.
-- Same element API, native rounded geometry, no animated sprite dependency.
local Creator=require('../../modules/Creator')
local Toggle={}
function Toggle.New(value,icon,iconSize,parent,callback,newElement,config)
 local state={Value=value==true}
 local container=Creator.New('Frame',{Size=UDim2.fromOffset(42,24),BackgroundTransparency=1,Parent=parent})
 local track=Creator.New('Frame',{Name='ToggleFrame',Parent=container,Size=UDim2.fromScale(1,1),
  ThemeTag={BackgroundColor3=state.Value and 'Toggle' or 'ToggleOff'}},
  {Creator.New('UICorner',{CornerRadius=UDim.new(1,0)})})
 local thumb=Creator.New('Frame',{Name='Thumb',Parent=track,Size=UDim2.fromOffset(18,18),
  Position=UDim2.fromOffset(state.Value and 21 or 3,3),BackgroundColor3=Color3.fromRGB(245,247,250)},
  {Creator.New('UICorner',{CornerRadius=UDim.new(1,0)})})
 function state:Set(v,isCallback,instant)
  self.Value=v==true
  Creator.Tween(thumb,0.14,{BackgroundColor3=self.Value and Color3.fromRGB(20,29,18) or Color3.fromRGB(225,230,238)}):Play()
  Creator.SetThemeTag(track,{BackgroundColor3=self.Value and 'Toggle' or 'ToggleOff'},0.14)
  if instant then thumb.Position=UDim2.fromOffset(self.Value and 21 or 3,3)
  else Creator.Tween(thumb,0.18,{Position=UDim2.fromOffset(self.Value and 21 or 3,3)}):Play() end
  if isCallback then Creator.SafeCallback(callback,self.Value) end
 end
 Creator.New('TextButton',{Name='Hitbox',Parent=track,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=''})
 return container,state
end
return Toggle
