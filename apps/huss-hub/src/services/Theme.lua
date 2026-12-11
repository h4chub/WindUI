-- Only original WindUI themes are applied. Legacy visual preferences are retained as data.
local Theme={}
function Theme.Apply(ui,s,key)
 if key==nil or key=='theme' then ui:SetTheme(ui:GetThemes()[s.theme] and s.theme or 'Dark') end
 if ui.Window then ui.Window:SetToggleKey(Enum.KeyCode[s.hideKey]) end
end
return Theme
