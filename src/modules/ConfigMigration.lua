-- Pure copy/transform/validate. No file writes, callbacks or profile activation.
local Migration={}
local function copy(value,seen,budget,depth)
 local kind=type(value)
 budget.n=budget.n+1
 assert(budget.n<=2048 and depth<=16,'Configuration exceeds migration limits')
 if kind=='nil'or kind=='boolean'then return value end
 if kind=='string'then assert(#value<=8192,'String too long');return value end
 if kind=='number'then assert(value==value and math.abs(value)<math.huge,'Invalid number');return value end
 assert(kind=='table'and getmetatable(value)==nil,'Plain data only')
 assert(not seen[value],'Cyclic configuration');seen[value]=true
 local result={}
 for key,item in pairs(value)do
  assert(type(key)=='string'or(type(key)=='number'and key%1==0),'Invalid key')
  result[key]=copy(item,seen,budget,depth+1)
 end
 seen[value]=nil;return result
end
function Migration.Apply(data,from,to,steps,validate)
 local ok,result=pcall(function()
  assert(type(from)=='number'and type(to)=='number'and from%1==0 and to%1==0 and from>=1 and to>=from and to<=32,'Unsupported schema version')
  assert(type(steps)=='table'and type(validate)=='function','Trusted migration steps and validator required')
  local value=copy(data,{},{n=0},0)
  for version=from,to-1 do
   assert(type(steps[version])=='function','Missing migration step '..version)
   value=copy(steps[version](value),{},{n=0},0)
  end
  assert(validate(value)==true,'Migrated configuration did not validate')
  return value
 end)
 if ok then return result end
 return nil,tostring(result)
end
return Migration
