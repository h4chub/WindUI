local Http = game:GetService('HttpService')
local Config = {}; Config.__index=Config
Config.SchemaVersion=1
Config.Defaults={theme='Dark',accent='0091FF',speed=1,scale=1,transparency=0.04,notifications=true,
 reducedMotion=false,highContrast=false,hideKey='RightShift',fps=false,crosshair=false,sidebar=false}
local function copy(t) local r={} for k,v in pairs(t) do r[k]=v end return r end
local keyNames={}
for _,key in ipairs(Enum.KeyCode:GetEnumItems()) do keyNames[key.Name]=true end
local function valid(k,v)
 if k=='theme' then return type(v)=='string' and ({Dark=true,Light=true,Rose=true,Plant=true,Red=true,Indigo=true,Sky=true,Violet=true,Amber=true,Emerald=true,Midnight=true,Crimson=true,MonokaiPro=true,CottonCandy=true,Graphite=true})[v]==true end
 if k=='accent' then return type(v)=='string' and #v==6 and v:match('^%x+$')~=nil end
 if k=='hideKey' then return type(v)=='string' and v~='Unknown' and keyNames[v]==true end
 if k=='speed' then return type(v)=='number' and v==v and v>=0.5 and v<=2 end
 if k=='scale' then return type(v)=='number' and v==v and v>=0.65 and v<=1.35 end
 if k=='transparency' then return type(v)=='number' and v==v and v>=0 and v<=0.3 end
 return type(Config.Defaults[k])=='boolean' and type(v)=='boolean'
end
function Config.Validate(data)
 if type(data)~='table' or data.schema~=1 or type(data.values)~='table' then return nil,'Unsupported or missing schema; original data retained' end
 local result=copy(Config.Defaults)
 for k,v in pairs(data.values) do
  if Config.Defaults[k]==nil then return nil,'Unknown setting: '..tostring(k) end
  if not valid(k,v) then return nil,'Invalid setting: '..k end
  result[k]=v
 end
 return result
end
function Config.new(adapter)
 local self=setmetatable({values=copy(Config.Defaults),profiles={},adapter=adapter,blocked=false,revision=0},Config)
 if adapter then
  local ok,raw=pcall(adapter.Read,'preferences')
  if not ok then self.blocked=true;self.issue='Preferences could not be read; automatic saves paused'
  elseif raw~=nil then
   local loaded,err=self:Decode(raw)
   if loaded then self.values=loaded else self.blocked=true;self.issue=err end
  end
 end
 return self
end
function Config:Decode(raw)
 if type(raw)~='string' or #raw>65536 then return nil,'Configuration must be JSON under 64 KiB' end
 local ok,data=pcall(Http.JSONDecode,Http,raw)
 if not ok then return nil,'Invalid JSON; original data retained' end
 return Config.Validate(data)
end
function Config:Export() return Http:JSONEncode({schema=1,version='0.1.0-dev',values=self.values}) end
function Config:Set(key,value)
 if not valid(key,value) then return false,'Invalid setting: '..tostring(key) end
 if self.values[key]==value then return true end
 self.values[key]=value;self.revision=self.revision+1
 if self.changed then self.changed(key,value) end
 if self.adapter and not self.blocked then
  local generation=self.revision
  if self.saveTask then pcall(task.cancel,self.saveTask) end
  self.saveTask=task.delay(0.35,function()
   self.saveTask=nil
   if generation==self.revision then self:Flush() end
  end)
 end
 return true
end
function Config:Flush()
 if not self.adapter or self.blocked then return false,self.issue or 'Session storage only' end
 local ok,err=pcall(self.adapter.Write,'preferences',self:Export())
 if not ok then self.issue=tostring(err);self.blocked=true end
 return ok,err
end
function Config:Import(raw)
 local values,err=self:Decode(raw);if not values then return false,err end
 -- Import is explicit, but unreadable stored preferences are never overwritten.
 self.values=values;self.revision=self.revision+1
 if self.changed then self.changed() end
 if self.adapter then return self:Flush() end
 return true
end
local function profileName(name) return type(name)=='string' and #name>=1 and #name<=32 and name:match('^[%w _%-]+$')~=nil end
function Config:SaveProfile(name,replace)
 if not profileName(name) then return false,'Use 1 to 32 letters, numbers, spaces, underscores or hyphens' end
 local existing=self.profiles[name]
 if self.adapter then
  local ok,value=pcall(self.adapter.Read,'profile:'..name)
  if not ok then return false,'Cannot check existing profile' end
  existing=value or existing
 end
 if existing and not replace then return false,'Profile exists; choose Replace explicitly' end
 local raw=self:Export()
 if self.adapter then local ok,err=pcall(self.adapter.Write,'profile:'..name,raw);if not ok then return false,tostring(err) end end
 self.profiles[name]=raw;return true
end
function Config:LoadProfile(name)
 if not profileName(name) then return false,'Invalid profile name' end
 local raw=self.profiles[name]
 if self.adapter then local ok,value=pcall(self.adapter.Read,'profile:'..name);if not ok then return false,'Profile read failed' end;raw=value or raw end
 local values,err=self:Decode(raw);if not values then return false,err end
 self.values=values;if self.changed then self.changed() end
 if self.adapter then return self:Flush() end
 return true
end
function Config:Reset()
 self.values=copy(Config.Defaults);if self.changed then self.changed() end
 if self.adapter then return self:Flush() end
 return true
end
function Config:Destroy()
 if self.saveTask then pcall(task.cancel,self.saveTask);self.saveTask=nil end
 if self.adapter and not self.blocked then self:Flush() end
 self.changed=nil
end
return Config
