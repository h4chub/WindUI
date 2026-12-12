if not game:GetService('RunService'):IsStudio() then return end
local test=game:GetService('StudioTestService')
local args=test:GetTestArgs()
if type(args)~='table' then return end
local remote=Instance.new('RemoteEvent')
remote.Name='WindUIReviewResult'
remote:SetAttribute('Case',game:GetService('HttpService'):JSONEncode(args))
local finished=false
remote.OnServerEvent:Connect(function(_,record)
 if finished then return end
 finished=true
 test:EndTest(record)
end)
remote.Parent=game:GetService('ReplicatedStorage')
task.delay(20,function()if not finished then finished=true;test:EndTest({Error='Cold input probe timed out'})end end)
