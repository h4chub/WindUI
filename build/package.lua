-- Generated from package.json | build/build.sh
return [=[
{
  "name": "huss-windui",
  "version": "0.2.0-dev",
  "main": "./dist/main.lua",
  "repository": "https://github.com/h4chub/WindUI",
  "author": "Huss Hub contributors; original WindUI by Footagesus",
  "description": "Huss Hub maintained WindUI fork",
  "license": "MIT",
  "scripts": {
    "dev": "bash build/build.sh dev $INPUT_FILE",
    "build": "bash build/build.sh build $INPUT_FILE",
    "live": "python3 -m http.server 8642",
    "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
    "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
    "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
    "updater": "python3 updater/main.py",
    "build:app": "OUTPUT_FILE=dist/huss-hub.lua bash build/build.sh dev apps/huss-hub/main.lua",
    "showcase": "OUTPUT_FILE=dist/showcase.lua bash build/build.sh dev examples/Showcase.lua"
  },
  "keywords": [
    "ui-library",
    "ui-design",
    "script",
    "script-hub",
    "exploiting"
  ],
  "devDependencies": {
    "chokidar-cli": "^3.0.0",
    "concurrently": "^9.2.0"
  }
}
]=]
