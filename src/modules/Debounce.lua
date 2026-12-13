-- Delay callbacks, never the caller's visual/value updates. No idle polling.
local Debounce={}
function Debounce.new(delay,callback,scheduler)
 assert(type(delay)=='number'and delay==delay and delay>=0 and delay<=5,'Delay must be 0–5 seconds')
 assert(type(callback)=='function','Callback required')
 scheduler=scheduler or task
 local job,args;local alive=true;local revision=0;local self={}
 local function cancel()
  revision=revision+1
  if job then pcall(scheduler.cancel,job);job=nil end
 end
 local function fire()
  local current=args;args=nil;job=nil
  if alive and current then callback(table.unpack(current,1,current.n))end
 end
 function self:Push(...)
  if not alive then return false end
  cancel();args=table.pack(...)
  if delay==0 then fire()else
   local version=revision
   job=scheduler.delay(delay,function()if version==revision then fire()end end)
  end
  return true
 end
 function self:Flush()if alive then cancel();fire()end end
 function self:Cancel()cancel();args=nil end
 function self:Destroy()self:Cancel();alive=false end
 return self
end
return Debounce
