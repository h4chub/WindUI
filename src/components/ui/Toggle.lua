-- Huss source-level replacement of WindUI's sprite-based glass toggle.
-- Same element API, native rounded geometry, no animated sprite dependency.
local Creator=require('../../modules/Creator')
local Toggle={}
function Toggle.New(value,icon,iconSize,parent,callback,newElement,config)
 local state={Value=value==true}
 local container=Creator.New('Frame',{Size=UDim2.fromOffset(40,22),BackgroundTransparency=1,Parent=parent})
 local track=Creator.New('Frame',{Name='ToggleFrame',Parent=container,Size=UDim2.fromScale(1,1),
  ThemeTag={BackgroundColor3=state.Value and 'Toggle' or 'ElementBackground'}},
  {Creator.New('UICorner',{CornerRadius=UDim.new(1,0)})})
 local thumb=Creator.New('Frame',{Name='Thumb',Parent=track,Size=UDim2.fromOffset(16,16),
  Position=UDim2.fromOffset(state.Value and 21 or 3,3),BackgroundColor3=Color3.fromRGB(245,247,250)},
  {Creator.New('UICorner',{CornerRadius=UDim.new(1,0)})})
 function state:Set(v,isCallback,instant)
  self.Value=v==true
  Creator.SetThemeTag(track,{BackgroundColor3=self.Value and 'Toggle' or 'ElementBackground'},0.14)
  if instant then thumb.Position=UDim2.fromOffset(self.Value and 21 or 3,3)
  else Creator.Tween(thumb,0.18,{Position=UDim2.fromOffset(self.Value and 21 or 3,3)}):Play() end
  if isCallback then Creator.SafeCallback(callback,self.Value) end
 end
 Creator.New('TextButton',{Name='Hitbox',Parent=track,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=''})
 return container,state
end
return Toggle
