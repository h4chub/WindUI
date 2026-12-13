local State={}
local function key(value)
 if type(value)=='string'then return value end
 if type(value)=='table'then return value.Id or value.Title end
end
function State.Refresh(values,selected,multi)
 assert(type(values)=='table'and getmetatable(values)==nil,'Options must be a plain list')
 local byKey={};local count=0
 for index,value in pairs(values)do
  assert(type(index)=='number'and index%1==0 and index>=1,'Options must be a dense list')
  count=count+1;assert(count<=500,'Use at most 500 options')
  if type(value)=='table'then assert(type(value.Title)=='string'and #value.Title>0 and #value.Title<=256,'Option objects require Title')end
  local id=key(value)
  assert(type(id)=='string'and #id>0 and #id<=256,'Each option needs a unique string or Id/Title')
  assert(not byKey[id],'Duplicate option '..id)
  byKey[id]=value
 end
 assert(count==#values,'Options must be dense')
 for i=1,count do assert(values[i]~=nil,'Options must be dense')end
 if multi then
  local result={}
  if type(selected)=='table'then for _,old in ipairs(selected)do
   local id=key(old);if id and byKey[id]then table.insert(result,byKey[id])end
  end end
  return result
 end
 local id=key(selected)
 return id and byKey[id]or nil
end
return State
