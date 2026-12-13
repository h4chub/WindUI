-- Own only resources explicitly registered with this scope.
local Scope={}
function Scope.new()
 local self={Closed=false,Items={}}
 local function dispose(item,method)
  local engineType=typeof and typeof(item)or type(item)
  if method then item[method](item)
  elseif type(item)=='function'then item()
  elseif type(item)=='thread'then task.cancel(item)
  elseif engineType=='Instance'then item:Destroy()
  elseif engineType=='RBXScriptConnection'then item:Disconnect()
  elseif type(item)=='table'and item.Disconnect then item:Disconnect()
  elseif item.Destroy then item:Destroy()
  elseif item.Cancel then item:Cancel()
  else error('Unsupported cleanup resource')end
 end
 function self:Add(item,method)
  assert(item~=nil,'Register an actual resource')
  if self.Closed then pcall(dispose,item,method)else self.Items[item]=method or false end
  return item
 end
 function self:Remove(item)self.Items[item]=nil end
 function self:Clean()
  if self.Closed then return end
  self.Closed=true
  local items=self.Items;self.Items={}
  for item,method in pairs(items)do
   local ok,err=pcall(dispose,item,method or nil)
   if not ok then warn('[WindUI cleanup] '..tostring(err))end
  end
 end
 self.Destroy=self.Clean
 return self
end
return Scope
