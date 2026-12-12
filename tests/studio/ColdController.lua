-- Run only from the command bar in this owned fixture's Edit data model.
assert(game:GetService('RunService'):IsStudio(),'Owned Studio fixture only')
local test=game:GetService('StudioTestService')
assert(test.EditModeActive,'Start from Edit mode')
local Http=game:GetService('HttpService')
local simulator=game:GetService('StudioDeviceSimulatorService')
simulator:SetDeviceAsync('hd_720')
simulator:SetResolutionAsync(1280,720)
simulator:SetScalingModeAsync(Enum.DeviceSimulatorScalingMode.ActualResolution)
local expectedViewport
local results={} 
local output=game:GetService('ReplicatedStorage'):FindFirstChild('WindUIReviewTimings') or Instance.new('StringValue')
output.Name='WindUIReviewTimings';output.Parent=game:GetService('ReplicatedStorage')
for run=1,5 do
 local cases=run%2==1 and {{'Baseline',false},{'Candidate',false},{'Baseline',true},{'Candidate',true}}
  or {{'Candidate',true},{'Baseline',true},{'Candidate',false},{'Baseline',false}}
 for _,case in ipairs(cases)do
  local record=test:ExecutePlayModeAsync({Variant=case[1],Banner=case[2],Run=run})
  assert(type(record)=='table' and not record.Error,record and record.Error or 'Test ended without a result')
  assert(record.Viewport and record.Viewport.X>0 and record.Viewport.Y>0,'Missing measured viewport')
  expectedViewport=expectedViewport or record.Viewport
  assert(record.Viewport.X==expectedViewport.X and record.Viewport.Y==expectedViewport.Y,'Viewport changed; reject this unmatched series')
  table.insert(results,record);output.Value=Http:JSONEncode(results)
  print('[WINDUI_COLD_FINAL] '..Http:JSONEncode(record))
 end
end
print('[WINDUI_COLD_FINAL] COMPLETE '..#results)
return results
