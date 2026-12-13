-- Host-Lua contracts for pure helpers. This is not a Roblox rendering test.
local root=assert(arg[1])
local function module(name)return dofile(root..'/src/modules/'..name..'.lua')end
local passed=0
local function check(value,label)assert(value,label);passed=passed+1 end
local queue={};local scheduler={}
function scheduler.delay(seconds,callback)local job={Callback=callback,Seconds=seconds};table.insert(queue,job);return job end
function scheduler.cancel(job)job.Canceled=true end
local function drain()
 local pending=queue;queue={}
 for _,job in ipairs(pending)do if not job.Canceled then job.Callback()end end
end
local callbacks={};local debounce=module('Debounce').new(0.15,function(value)table.insert(callbacks,value)end,scheduler)
local display=0
for i=1,20 do display=i;debounce:Push(i)end
check(display==20 and #callbacks==0,'Visual/counter stays immediate while callback waits')
drain();check(#callbacks==1 and callbacks[1]==20,'Only final value delivered')
debounce:Push(30);debounce:Flush();drain();check(#callbacks==2 and callbacks[2]==30,'Flush delivers once')
debounce:Push(40);debounce:Cancel();drain();check(#callbacks==2,'Cancel drops pending work')
debounce:Push(50);debounce:Destroy();drain();check(#callbacks==2 and not debounce:Push(60),'Unload cancels delayed work')
local zero=module('Debounce').new(0,function(v)table.insert(callbacks,v)end,scheduler)
zero:Push(70);check(callbacks[#callbacks]==70,'Zero delay is immediate');zero:Destroy()
local Scope=module('CleanupScope');local scope=Scope.new();local disposed=0
local fake={Disconnect=function()disposed=disposed+1 end}
scope:Add(fake);scope:Add(function()disposed=disposed+1 end)
scope:Clean();scope:Clean();check(disposed==2,'Cleanup is idempotent')
scope:Add(function()disposed=disposed+1 end);check(disposed==3,'Late registered resource cleans immediately')
local scope2=Scope.new();local removed=function()disposed=disposed+10 end
scope2:Add(removed);scope2:Remove(removed);scope2:Clean();check(disposed==3,'Removed resource not disposed')
local State=module('DropdownState')
check(State.Refresh({'A','B'},'B',false)=='B','Single selection preserved')
check(State.Refresh({'A'},'B',false)==nil,'Unavailable selection clears without activation')
local kept=State.Refresh({'A','C'},{'A','B'},true)
check(#kept==1 and kept[1]=='A','Multi selection retains available values only')
local old={Id='same',Title='Old label'};local new={Id='same',Title='New label'}
check(State.Refresh({new},old,false)==new,'Stable option ID survives label rename')
check(not pcall(State.Refresh,{'A','A'},'A',false),'Duplicate options rejected')
check(not pcall(State.Refresh,{[2]='A'},'A',false),'Sparse list rejected')
check(not pcall(State.Refresh,{{Id='x'}},nil,false),'Missing option title rejected')
local many={};for i=1,501 do many[i]=tostring(i)end
check(not pcall(State.Refresh,many,nil,false),'Bounded refresh list')
local Migration=module('ConfigMigration')
local original={TextSize=100,Theme='Dark'}
local migrated,err=Migration.Apply(original,1,2,{[1]=function(value)
 value.TextScale=value.TextSize/100;value.TextSize=nil;return value
end},function(value)return value.TextScale>=0.85 and value.TextScale<=1.2 end)
check(migrated and not err and migrated.TextScale==1,'Versioned conversion succeeds')
check(original.TextSize==100 and original.TextScale==nil,'Original saved data never mutated')
check(not Migration.Apply(original,2,1,{},function()return true end),'Downgrade rejected')
check(not Migration.Apply(original,1,2,{},function()return true end),'Missing step rejected')
check(not Migration.Apply(original,1,1,{},function()return false end),'Bad resulting data rejected')
check(not Migration.Apply({Code=function()error('must not run')end},1,1,{},function()return true end),'Executable data rejected')
local cycle={};cycle.self=cycle
check(not Migration.Apply(cycle,1,1,{},function()return true end),'Cycles rejected')
check(not Migration.Apply({n=math.huge},1,1,{},function()return true end),'Nonfinite numbers rejected')
check(not Migration.Apply(setmetatable({},{}),1,1,{},function()return true end),'Metatable data rejected')
local stepFailure=Migration.Apply(original,1,2,{[1]=function(v)v.Theme='Light';error('bad migration')end},function()return true end)
check(not stepFailure and original.Theme=='Dark','Failed migration does not damage original')
print('PASS '..passed..' helper contracts; Studio mouse/touch/rendering/clipboard remain unverified')
