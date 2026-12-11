local Run=game:GetService('RunService')
local Performance={};Performance.__index=Performance
function Performance.new() return setmetatable({samples={},index=0,elapsed=0,frames=0},Performance) end
function Performance:Start(callback)
 if self.connection then return end
 self.connection=Run.RenderStepped:Connect(function(dt)
  self.index=self.index%600+1;self.samples[self.index]=dt*1000
  self.elapsed=self.elapsed+dt;self.frames=self.frames+1
  if self.elapsed>=0.5 then
   local fps=self.frames/self.elapsed;self.elapsed=0;self.frames=0
   if callback then callback(fps) end
  end
 end)
end
function Performance:Snapshot()
 local values=table.clone(self.samples);table.sort(values)
 local total=0;for _,v in ipairs(values) do total=total+v end
 return {frames=#values,meanMs=#values>0 and total/#values or 0,p95Ms=values[math.max(1,math.ceil(#values*0.95))] or 0,luaHeapKiB=gcinfo()}
end
function Performance:Stop() if self.connection then self.connection:Disconnect();self.connection=nil end end
function Performance:Destroy() self:Stop();table.clear(self.samples) end
return Performance
