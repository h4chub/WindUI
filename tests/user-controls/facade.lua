-- Behavioral tests with explicit UI/notice doubles. Not an engine/rendering test.
local root=assert(arg[1]);local passed=0
local function check(ok,label)assert(ok,label);passed=passed+1 end
local queue={};local errors={}
task={cancel=function(thread)if type(thread)=='thread'then coroutine.close(thread)else thread.Canceled=true end end,
 delay=function(_,fn)local job={Fn=fn};table.insert(queue,job);return job end}
local function drain()
 local pending=queue;queue={}
 for _,job in ipairs(pending)do if not job.Canceled then local co=coroutine.create(job.Fn);assert(coroutine.resume(co))end end
end
local function signal()
 local functions={};local result={}
 function result:Connect(fn)
  local conn={Disconnect=function()functions[fn]=nil end};functions[fn]=true;return conn
 end
 function result:Fire()for fn in pairs(functions)do fn()end end
 return result
end
local Scope=dofile(root..'/src/modules/CleanupScope.lua')
local map={['./Creator']={},['./CleanupScope']=Scope,['./Debounce']=dofile(root..'/src/modules/Debounce.lua'),
 ['./ConfigMigration']=dofile(root..'/src/modules/ConfigMigration.lua'),['./DropdownState']=dofile(root..'/src/modules/DropdownState.lua'),
 ['./OwnedGui']={},['../components/ui/Tooltip']={},['./ErrorNotice']={new=function()
  return {Report=function(_,source,detail)table.insert(errors,{source=source,detail=detail})end,Destroy=function()end}
 end}}
local env=setmetatable({require=function(name)return assert(map[name],name)end},{__index=_G})
local Controls=assert(loadfile(root..'/src/modules/UserControls.lua','t',env))()
local owner={Destroying=signal()};local ux=Controls.new({}, {UIElements={Main=owner}}, {})
local tab={}
function tab:Button(config)
 local button={Title=config.Title,Callback=config.Callback}
 function button:SetTitle(text)self.Title=text end
 function button:Click()return self.Callback()end
 return button
end
local calls=0
local button=ux:Button(tab,{Title='Refresh',Callback=function()calls=calls+1;coroutine.yield()end})
local first=coroutine.create(function()button:Click()end)
check(coroutine.resume(first)and calls==1 and button.Title=='Loading…','Loading state appears during yielding work')
local second=coroutine.create(function()button:Click()end)
check(coroutine.resume(second)and calls==1,'Repeated click blocked while busy')
check(coroutine.resume(first)and button.Title=='Refresh','Title restored after completion')
local broken=ux:Button(tab,{Title='Broken',Id='settings.broken',Callback=function()error('expected test failure')end})
local co=coroutine.create(function()broken:Click()end);check(coroutine.resume(co),'Callback failure does not crash input')
check(#errors==1 and errors[1].source=='settings.broken'and errors[1].detail:find('expected test failure',1,true),'Error includes source and traceback')
check(broken.Title=='Broken','Loading state recovers after error')
function tab:Dropdown(config)
 local d={Value=config.Value,Multi=config.Multi,Callback=config.Callback,Values=config.Values,
  ElementFrame={Destroying=signal()},UIElements={Menu={FindFirstChild=function()return nil end}}}
 function d:Refresh(values)self.Values=values;if self.Callback then self.Callback(self.Value)end end
 function d:Select(value)self.Value=value;if self.Callback then self.Callback(value)end end
 d.SearchEnabled=config.SearchBarEnabled
 return d
end
local selectedCalls=0
local d=ux:Dropdown(tab,{Title='Quality',Values={'A','B'},Value='B',Callback=function()selectedCalls=selectedCalls+1 end})
check(d.SearchEnabled,'Dropdown opts into native search')
d:Refresh({'A','B','C'});check(d.Value=='B'and selectedCalls==0,'Refresh preserves selection without callback')
d:Refresh({'A'});check(d.Value==nil and selectedCalls==0,'Missing option clears without activating replacement')
local choose=coroutine.create(function()d:Select('A')end);check(coroutine.resume(choose)and selectedCalls==1,'Explicit selection still invokes callback')
local built=0
ux:RegisterComponent('Group',function(_,target,config)built=built+1;return config.Title end)
check(ux:AddComponent('Group',tab,{Title='First'})=='First'and ux:AddComponent('Group',tab,{Title='Second'})=='Second'and built==2,'Reusable component builds separate instances')
check(not pcall(function()ux:RegisterComponent('Group',function()end)end),'Duplicate component registration rejected')
local callbacks=0
function tab:Slider(config)
 local s={ElementFrame={Destroying=signal()}}
 function s:Move(value)self.Counter=value;config.Callback(value)end
 return s
end
local slider=ux:Slider(tab,{Title='Level',Debounce=0.1,Callback=function()callbacks=callbacks+1 end})
slider:Move(1);slider:Move(2);slider:Move(3)
check(slider.Counter==3 and callbacks==0,'Live counter independent of delayed callback')
drain();check(callbacks==1,'Final slider callback delivered once')
slider:Move(4);owner.Destroying:Fire();drain()
check(callbacks==1 and ux.Cleanup.Closed,'Owner teardown cancels pending callback')
local after=coroutine.create(function()button:Click()end);check(coroutine.resume(after)and calls==1,'Unloaded callbacks cannot start again')
print('PASS '..passed..' facade contracts with UI/notice doubles; Studio visuals and clipboard are unverified')
