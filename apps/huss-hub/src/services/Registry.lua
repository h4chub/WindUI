-- Factories are not called until their explicit place AND universe IDs match.
local Registry={};Registry.__index=Registry
function Registry.new() return setmetatable({entries={}},Registry) end
function Registry:Register(entry)
 assert(type(entry.id)=='string' and type(entry.create)=='function','Invalid module')
 assert(type(entry.placeIds)=='table' and type(entry.universeIds)=='table','Explicit environment IDs required')
 assert(not self.entries[entry.id],'Duplicate module ID')
 self.entries[entry.id]=entry
end
function Registry:Resolve(placeId,universeId)
 for _,entry in pairs(self.entries) do
  if table.find(entry.placeIds,placeId) and table.find(entry.universeIds,universeId) then return entry end
 end
 return nil
end
return Registry
