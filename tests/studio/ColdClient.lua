-- One cold library load per fresh client. All waits below are outside the timed interval.
if not game:GetService('RunService'):IsStudio() then return end
local remote=game:GetService('ReplicatedStorage'):WaitForChild('WindUIReviewResult')
local args=game:GetService('HttpService'):JSONDecode(remote:GetAttribute('Case'))
local parent=script.Parent
parent:WaitForChild('Baseline'):WaitForChild('Bundle')
parent:WaitForChild('Candidate'):WaitForChild('Bundle')
parent:WaitForChild('ReviewScenario')
local runner=require(parent:WaitForChild('ReviewRunner'))
if not game:IsLoaded() then game.Loaded:Wait() end
task.wait(2) -- Let Studio's own startup/plugins settle equally for both variants.
local ok,record=pcall(runner.Benchmark,args.Variant,args.Banner,args.Run)
remote:FireServer(ok and record or {Error=tostring(record)})
