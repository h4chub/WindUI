local Theme={}
function Theme.Apply(ui,s,key)
 if key==nil or key=='theme' or key=='accent' or key=='highContrast' then
  local name=s.theme=='Midnight' and 'HussMidnight' or 'HussGraphite'
  local theme=table.clone(ui:GetThemes()[name]);theme.Name='HussUser'
  theme.Primary='#'..s.accent;theme.Button='#'..s.accent;theme.Toggle='#'..s.accent;theme.Slider='#'..s.accent
  if s.highContrast then theme.Text='#FFFFFF';theme.ElementDesc='#E0E4EB' end
  ui:AddTheme(theme);ui:SetTheme('HussUser')
 end
 ui.Creator.AnimationSpeed=s.speed;ui.Creator.ReducedMotion=s.reducedMotion;ui.TransparencyValue=s.transparency
 if ui.Window then
  if ui.Window.Sidebar and (key==nil or key=="reducedMotion" or key=="speed") then ui.Window.Sidebar.Resume() end
  if key==nil or key=='scale' then ui.Window:SetUIScale(s.scale) end
  if key==nil or key=='transparency' then ui.Window:ToggleTransparency(s.transparency>0) end
  ui.Window:SetToggleKey(Enum.KeyCode[s.hideKey])
  if key==nil or key=='sidebar' then ui.Window:CollapseSidebar(s.sidebar) end
 end
end
return Theme
