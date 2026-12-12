-- Optional owned-Studio preset only. No imports, images, timers or new theme system.
-- Blue sampled from the owner-selected original PNG at pixel (20, 320).
-- Source SHA-256: 63b75e332e06853f544e738d632baf1893c4b56fa9f16628eae0338ba4bb6689
local Theme={}
function Theme.Register(ui)
 assert(game:GetService('RunService'):IsStudio(),'Owned Studio review only')
 local dark=assert(ui:GetThemes().Dark,'Original Dark theme required')
 local huss=table.clone(dark)
 huss.Name='HUSS'
 local colors={
  Background='0B1220',Accent='121D30',Dialog='111B2B',
  ElementBackground='162236',Button='283950',
  Text='F5F6F8',Placeholder='B4BECC',PlaceholderText='B4BECC',Icon='C2CBD8',
  Primary='5D88DD',Toggle='5D88DD',Slider='5D88DD',Checkbox='5D88DD',
  TabBackgroundActive='5D88DD',TabBorder='5D88DD',SearchBarBorder='5D88DD',
 }
 for key,hex in pairs(colors) do huss[key]=Color3.fromHex(hex) end
 -- Existing selected-tab surface and search border, not additional UI objects.
 huss.TabBackgroundActiveTransparency=0.88
 huss.SearchBarBorderTransparency=0.25
 ui:AddTheme(huss)
 assert(ui:GetThemes().Dark==dark,'Dark theme must retain its identity')
 return huss
end
return Theme
