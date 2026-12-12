-- Owned review only. Passed to WindUI's existing CreateWindow.Background hook.
-- One static native gradient; no assets, connections, timers or control gradients.
local Gradient={}
function Gradient.Properties()
 assert(game:GetService('RunService'):IsStudio(),'Owned Studio review only')
 return {
  Rotation=35,
  Color=ColorSequence.new({
   ColorSequenceKeypoint.new(0,Color3.fromHex('18345C')),
   ColorSequenceKeypoint.new(0.45,Color3.fromHex('0B1528')),
   ColorSequenceKeypoint.new(0.78,Color3.fromHex('06090F')),
   ColorSequenceKeypoint.new(1,Color3.fromHex('040609')),
  }),
 }
end
return Gradient
