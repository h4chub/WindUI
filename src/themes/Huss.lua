return function()
 local function theme(name,bg)
  return {Name=name,Accent=bg,Dialog='#1B1E24',Background=bg,Text='#E8EBEF',Icon='#B9C1CB',
   Primary='#B9C1CB',Button='#B9C1CB',WindowBackground=bg,PanelBackground='#1B1E24',
   PanelBackgroundTransparency=0.3,ElementBackground='#252830',ElementBackgroundTransparency=0.28,
   ElementBackgroundHover='#2C3039',ElementDesc='#A4ACB8',TabBackgroundActive='#2A2F38',
   TabBackgroundActiveTransparency=0,TabBorderTransparencyActive=1,TabTextTransparency=0.28,
   TabIconTransparency=0.32,TabTextTransparencyActive=0,TabIconTransparencyActive=0,
   ToggleBar='#F2F4F7',Toggle='#B9C1CB',Slider='#B9C1CB',Notification='#1B1E24',
   Tooltip='#272B33',DropdownBackground='#1B1E24'}
 end
 return {HussGraphite=theme('HussGraphite','#131519'),HussMidnight=theme('HussMidnight','#10131A')}
end
