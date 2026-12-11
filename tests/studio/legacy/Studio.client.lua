-- Runs only inside the isolated HussHub-Test place. Never attached to a live game.
task.spawn(function()
 local failures=0;local checks=0
 local function test(name,fn)
  checks+=1;local ok,err=pcall(fn)
  if not ok then failures+=1;warn('[HUSS_TEST] FAIL '..name..' '..tostring(err)) else print('[HUSS_TEST] PASS '..name) end
 end
 task.wait(2)
 for i=1,5 do test('page '..i,function() app.Window:SelectTab(i) end);task.wait(0.25) end
 test('invalid JSON rejected',function() assert(not app.Config:Decode('{bad')) end)
 test('unknown schema rejected',function() assert(not app.Config:Decode('{"schema":999,"values":{}}')) end)
 test('unknown setting rejected',function() assert(not app.Config:Decode('{"schema":1,"values":{"unknown":true}}')) end)
 test('invalid numeric preference rejected',function() assert(not app.Config:Set('scale',0/0));assert(not app.Config:Set('scale',0)) end)
 test('round trip preferences',function() local c=assert(app.Config:Decode(app.Config:Export()));assert(c.scale==app.Config.values.scale) end)
 test('named profile prevents overwrite',function() assert(app.Config:SaveProfile('StudioCheck'));assert(not app.Config:SaveProfile('StudioCheck'));assert(app.Config:LoadProfile('StudioCheck')) end)
 test('settings controls exist',function() assert(app.Controls.scale and app.Controls.accent and app.Controls.hideKey) end)
 test('rapid hide/open last input wins',function() for i=1,10 do app.Window:Close();app.Window:Open() end end)
 task.wait(0.5)
 test('window remains open',function() assert(not app.Window.Closed);assert(app.UI.ScreenGui.Enabled) end)
 test('registry empty',function() assert(not app.Registry:Resolve(game.PlaceId,game.GameId)) end)
 test('FPS listener opt in',function() assert(not app.Performance.connection);app.Config:Set('fps',true);assert(app.Performance.connection);app.Config:Set('fps',false);assert(not app.Performance.connection) end)
 local live=0;for _,c in ipairs(app.UI.Creator.Signals) do if c.Connected then live+=1 end end
 print('[HUSS_TEST] METRICS',app.Metrics.initializationMs,app.Metrics.luaHeapDeltaKiB,live,#app.UI.ScreenGui:GetDescendants())
 local gui=app.UI.ScreenGui
 test('unload idempotent',function() app:Destroy();app:Destroy() end)
 test('all framework connections disconnected',function() assert(#app.UI.Creator.Signals==0) end)
 test('GUI removed',function() assert(gui.Parent==nil) end)
 print('[HUSS_TEST] COMPLETE',checks,failures)
end)
