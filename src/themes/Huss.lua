return function()
 local function theme(name,bg)
  return {Name=name,Accent=bg,Dialog='#1B1E24',Background=bg,Text='#E8EBEF',Icon='#B9C1CB',
   Primary='#84FF4D',Secondary='#8B5CF6',Button='#84FF4D',WindowBackground=bg,PanelBackground='#1B1E24',
   PanelBackgroundTransparency=0.3,ElementBackground='#252830',ElementBackgroundTransparency=0.28,
   ElementBackgroundHover='#2C3039',ElementDesc='#A4ACB8',TabBackgroundActive='#242D27',
   TabBackgroundActiveTransparency=0,TabBorderTransparencyActive=1,TabTextTransparency=0.28,
   TabIconTransparency=0.32,TabTextTransparencyActive=0,TabIconTransparencyActive=0,
   ToggleOff='#3D424D',ToggleBar='#F2F4F7',Toggle='#84FF4D',Slider='#84FF4D',Notification='#1B1E24',
   Tooltip='#23262E',DropdownBackground='#1B1E24',BannerBackground='#191C23',BannerMuted='#A6ADBB',
   StatusBackground='#202B22',StatusText='#84FF4D',Divider='#383D48',Notification2Transparency=1,
   NotificationContentTransparency=0.15,DropdownTabBackground='#29332B'}
 end
 return {HussGraphite=theme('HussGraphite','#131519'),HussMidnight=theme('HussMidnight','#10131A')}
end
