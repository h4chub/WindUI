-- Exact owned local fixture: HussAvatarPreview-1.0.3-Owned-Local
-- Verify this filename, FixtureIdentity and this bootstrap BEFORE Test/client.
local Run=game:GetService('RunService')
assert(Run:IsStudio() and Run:IsClient(),'Owned Studio client only; never Run')
local storage=game:GetService('ReplicatedStorage')
assert(storage:WaitForChild('FixtureIdentity').Value=='HussAvatarPreview-1.0.3-Owned-Local','Wrong fixture')
require(storage:WaitForChild('HussAvatarPrototype'):WaitForChild('Scenario')).Start('HussAvatarPreview-1.0.3-Owned-Local')
