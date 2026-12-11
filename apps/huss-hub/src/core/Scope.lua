-- Own all non-UI resources in one idempotent lifetime.
local Scope = {}; Scope.__index = Scope
function Scope.new() return setmetatable({items={},destroyed=false},Scope) end
function Scope:Give(item)
 assert(not self.destroyed,'Scope is destroyed')
 table.insert(self.items,item);return item
end
function Scope:Destroy()
 if self.destroyed then return end
 self.destroyed=true
 for i=#self.items,1,-1 do
  local item=self.items[i]
  local ok,err=pcall(function()
   if type(item)=='function' then item()
   elseif typeof(item)=='RBXScriptConnection' then item:Disconnect()
   elseif type(item)=='thread' then pcall(task.cancel,item)
   else item:Destroy() end
  end)
  if not ok then warn('[Huss Hub cleanup] '..tostring(err)) end
  self.items[i]=nil
 end
end
return Scope
