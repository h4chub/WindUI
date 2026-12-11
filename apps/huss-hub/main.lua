-- Application entry point, bundled independently of the library release.
local WindUI=require('../../src/Init')
local Hub=require('./src/init')
return Hub.Start({Library=WindUI})
