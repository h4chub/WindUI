window.DOC_PAGES = [
  {
    "id": "introduction",
    "title": "Build with Huss WindUI.",
    "group": "Start here",
    "lead": "The WindUI you know. Maintained for Huss Hub, with its original design intact and room for your own projects.",
    "sections": [
      {
        "title": "A familiar foundation",
        "text": "Our source-level fork preserves WindUI’s controls, typography and default motion. Add the optional image banner when you need it. Keep your application logic separate from the framework.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Start with a window",
        "text": "Load the library, create a window, then add your tabs and controls. The loader returns the library; it does not automatically create a demo.",
        "code": "local WindUI = loadstring(game:HttpGet(\"{{URL}}\"))()\n\nlocal Window = WindUI:CreateWindow({\n    Title = \"Huss Hub\",\n    Author = \"Your project\",\n    Size = UDim2.fromOffset(720, 520),\n    Theme = \"Dark\",\n    Banner = false,\n})\n\nlocal Home = Window:Tab({Title = \"Home\", Icon = \"house\"})\nHome:Button({Title = \"Hello\", Callback = function()\n    print(\"Hello from Huss WindUI\")\nend})\nWindow:SelectTab(1)",
        "rows": null,
        "note": null
      },
      {
        "title": "Choose how you update",
        "text": "Use a numbered snapshot to stay on one build. Choose latest review to adopt new bundled updates the next time your script loads.",
        "code": null,
        "rows": [
          [
            "1.0.0",
            "Frozen download snapshot; current review status"
          ],
          [
            "Latest review",
            "Follows the review branch’s bundled build"
          ],
          [
            "Commit SHA",
            "Git-level pin for exact historical source and bytes"
          ]
        ],
        "note": null
      },
      {
        "title": "Know the environment",
        "text": "Remote loadstring examples require a compatible Luau host with HTTP retrieval and compilation. Ordinary Roblox LocalScripts do not provide this loading pattern. For owned Studio review, use the repository’s ModuleScript fixture.",
        "code": null,
        "rows": null,
        "note": "Review status: touch and native Tab remain unverified. Earlier search-Esc, normal-playback motion and cross-session state gaps remain open. No claim of production stability is implied by the download number."
      }
    ]
  },
  {
    "id": "installation",
    "title": "Load the library",
    "group": "Start here",
    "lead": "One library. A changing latest build, or a version that stays put.",
    "sections": [
      {
        "title": "Load your selected build",
        "text": "The build selector in the sidebar updates download examples throughout this site.",
        "code": "local WindUI = loadstring(game:HttpGet(\"{{URL}}\"))()",
        "rows": null,
        "note": null
      },
      {
        "title": "Pin a simple version",
        "text": "Numbered files are preserved as snapshots. New numbered versions use new paths; the automatic build job does not overwrite the versions directory.",
        "code": "local VERSION = \"1.0.0\"\nlocal URL = \"https://raw.githubusercontent.com/h4chub/WindUI/review/huss-theme/versions/\" .. VERSION .. \".lua\"\nlocal WindUI = assert(loadstring(game:HttpGet(URL)))()",
        "rows": null,
        "note": null
      },
      {
        "title": "Follow latest review",
        "text": "Latest is fetched when the loader runs again. There is no background polling or hot replacement of an existing window.",
        "code": "local URL = \"https://raw.githubusercontent.com/h4chub/WindUI/review/huss-theme/dist/main.lua\"\nlocal WindUI = assert(loadstring(game:HttpGet(URL)))()",
        "rows": null,
        "note": null
      },
      {
        "title": "Owned Studio setup",
        "text": "Clone the fork with submodules and use the isolated fixtures under tests/studio. The regular build stays on upstream’s pinned DarkLua toolchain.",
        "code": "git clone --recurse-submodules https://github.com/h4chub/WindUI.git\ncd WindUI\ngit checkout review/huss-theme\naftman install\nnpm ci\nnpm run build",
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "versions",
    "title": "Versions & updates",
    "group": "Start here",
    "lead": "Stay current when you choose. Stay pinned when you need to.",
    "sections": [
      {
        "title": "Available downloads",
        "text": "1.0.0 points to the standard CI-built bundle from commit 3dcd1bde4f9c8893d06a3ddb86fb653a12891a67. It is a review snapshot, not a new stability certification.",
        "code": null,
        "rows": [
          [
            "1.0.0",
            "Frozen snapshot",
            "7cc2a046c2a0a7838208dc55abad99216ce082da0a20287749ac9fa0254f89a8"
          ],
          [
            "Latest review",
            "Changing branch",
            "review/huss-theme"
          ]
        ],
        "note": null
      },
      {
        "title": "Pin an exact commit",
        "text": "Full commit URLs remain supported alongside the simpler download numbers.",
        "code": "local COMMIT = \"3dcd1bde4f9c8893d06a3ddb86fb653a12891a67\"\nlocal WindUI = loadstring(game:HttpGet(\"https://raw.githubusercontent.com/h4chub/WindUI/\" .. COMMIT .. \"/dist/main.lua\"))()",
        "rows": null,
        "note": null
      },
      {
        "title": "Update delivery",
        "text": "Source pushes on the review branch trigger the existing DarkLua build workflow. It runs boundary, visual-lock and license checks, then commits the generated dist bundle and checksum to that same branch. A failed build does not publish partially generated output. Numbered snapshots stay outside the generated dist path.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Rollback checkpoints",
        "text": "19f9d88a65d431d36993e5584cd16705fefc532e preserves the usability fallback. 10c364daf7477395f28e65e3d2e2f00ac23d589d preserves the optional-theme before checkpoint. The package’s inherited internal development label is separate from the numbered download snapshot.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "window",
    "title": "Window & tabs",
    "group": "Framework",
    "lead": "Create the original WindUI window, then organize your own controls.",
    "sections": [
      {
        "title": "Create a window",
        "text": "Original Dark styling remains available without the optional banner or HUSS preset.",
        "code": "local Window = WindUI:CreateWindow({\n    Title = \"My project\",\n    Author = \"Your team\",\n    Theme = \"Dark\",\n    Size = UDim2.fromOffset(720, 520),\n    Banner = false,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Add tabs",
        "text": "Create controls on the tab returned by Window:Tab.",
        "code": "local Tab = Window:Tab({Title = \"Home\", Icon = \"house\"})\nWindow:SelectTab(1)",
        "rows": null,
        "note": null
      },
      {
        "title": "Clean up",
        "text": "Destroy your window when the consuming application unloads.",
        "code": "Window:Destroy()",
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "banner",
    "title": "Sidebar banner",
    "group": "Framework",
    "lead": "Your artwork, in the existing sidebar. Rounded to the panel, with no forced branding.",
    "sections": [
      {
        "title": "Image-only content",
        "text": "Use a supported Roblox image source or numeric asset ID. The number below is a placeholder for your own accessible asset.",
        "code": "local ok, reason = Window:SetBanner({\n    Enabled = true,\n    ImageOnly = true,\n    Image = 1234567890,\n    Height = 80,\n    ScaleType = \"Fit\",\n})\nassert(ok, reason)",
        "rows": null,
        "note": null
      },
      {
        "title": "Fit, Crop & loading",
        "text": "Fit preserves the whole source image. Crop fills the row while preserving aspect ratio, so unmatched source edges may be cropped. Stretch is never used. The reviewed wide art matches the row; its height and spacing remain unchanged. Native image loading and optional ResolveImage resolution happen asynchronously with space reserved.",
        "code": null,
        "rows": [
          [
            "Enabled",
            "boolean",
            "Enable or disable the banner"
          ],
          [
            "Image",
            "number or string",
            "Supported Roblox content source"
          ],
          [
            "ImageOnly",
            "boolean",
            "Hide the optional title"
          ],
          [
            "Height",
            "24–240",
            "Banner row height in pixels"
          ],
          [
            "ScaleType",
            "Fit or Crop",
            "Aspect-preserving image layout"
          ],
          [
            "ResolveImage",
            "function or false",
            "Optional project-provided source resolver"
          ]
        ],
        "note": null
      },
      {
        "title": "Optional destinations",
        "text": "Zero links keeps the banner passive. One opens confirmation directly. Multiple links show a small in-window list before confirmation. See the Banner links page for the full flow.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Disable the banner",
        "text": "Disabling returns the sidebar space to the original tab list.",
        "code": "Window:SetBanner(false)",
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "links",
    "title": "Banner links",
    "group": "Framework",
    "lead": "Explicit destinations. Clear confirmation. No automatic navigation.",
    "sections": [
      {
        "title": "Trusted project configuration",
        "text": "Use only project-owned configuration. These URLs are placeholders, not real project destinations.",
        "code": "Window:SetBanner({\n    Links = {\n        {Label = \"Discord community\", Url = \"https://discord.gg/PROJECT_PLACEHOLDER\"},\n        {Label = \"Documentation\", Url = \"https://docs.example.com/huss\"},\n        {Label = \"Storefront\", Url = \"https://store.example.com/products/PROJECT_PLACEHOLDER\"},\n    },\n    OnLinkConfirmed = function(destination)\n        print(\"Confirmed locally:\", destination.Host)\n    end,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Confirmation behavior",
        "text": "The existing WindUI modal shows the actual validated destination host with Cancel and Continue. Cancel is selected initially. Cancel/Esc do not emit the confirmation callback. Roblox may also open its own Esc menu; focus returns to the banner after that menu closes.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "HTTPS validation",
        "text": "Up to eight labeled destinations are accepted. Validation uses a conservative HTTPS subset: ASCII DNS names or canonical IPv4, optional valid port and well-formed URL escapes. Credentials, whitespace, backslashes, malformed hosts, non-HTTPS schemes and invalid escapes are rejected. Invalid updates return nil and a reason, preserving the previous configuration.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "External actions",
        "text": "Continue currently invokes only a trusted local observer. External opening is unavailable in the owned Studio review. No browser, purchase, clipboard or executor workaround is implemented. A future host integration must use an officially supported host action.",
        "code": null,
        "rows": null,
        "note": "The review tests recorded only inert local callbacks. No destination or purchase was opened."
      },
      {
        "title": "Restore passive behavior",
        "text": "An empty link array removes banner interaction.",
        "code": "Window:SetBanner({Links = {}})",
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "themes",
    "title": "Themes & appearance",
    "group": "Framework",
    "lead": "Original WindUI defaults, with opt-in customization through the existing theme API.",
    "sections": [
      {
        "title": "Choose an existing theme",
        "text": "Do not alter Dark to customize one project. Use the existing theme selection API.",
        "code": "WindUI:SetTheme(\"Dark\")",
        "rows": null,
        "note": null
      },
      {
        "title": "Add a project theme",
        "text": "Clone an existing theme, give it a distinct name and register it. This example changes one project accent without replacing stock Dark.",
        "code": "local ProjectTheme = table.clone(WindUI:GetThemes().Dark)\nProjectTheme.Name = \"MyProject\"\nProjectTheme.Primary = Color3.fromHex(\"5D88DD\")\nWindUI:AddTheme(ProjectTheme)\nWindUI:SetTheme(\"MyProject\")",
        "rows": null,
        "note": null
      },
      {
        "title": "Optional HUSS preset",
        "text": "The reviewed HUSS theme and static diagonal background gradient live under tests/studio/huss and use existing WindUI APIs. They remain owned-Studio presets and are not forced by a library load. The square icon and wide artwork are not embedded in the bundle.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "button",
    "title": "Button",
    "group": "Components",
    "lead": "Run an action on activation.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Button({Title = \"Save\", Callback = function()\n    print(\"Save requested\")\nend})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Button.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "toggle",
    "title": "Toggle",
    "group": "Components",
    "lead": "A boolean setting using the original WindUI control.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "local Toggle = Tab:Toggle({\n    Title = \"Notifications\",\n    Desc = \"Show project notifications.\",\n    Value = true,\n    Callback = function(value) print(value) end,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Toggle.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "slider",
    "title": "Slider",
    "group": "Components",
    "lead": "Select a value within a configured range.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Slider({\n    Title = \"Volume\",\n    Step = 1,\n    Value = {Min = 0, Max = 100, Default = 65},\n    Callback = function(value) print(value) end,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Slider.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "dropdown",
    "title": "Dropdown",
    "group": "Components",
    "lead": "Choose one value, or enable multiple selection.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Dropdown({\n    Title = \"Mode\",\n    Values = {\"Frames\", \"Memory\", \"Connections\"},\n    Value = \"Frames\",\n    Callback = function(value) print(value) end,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Dropdown.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Multiple selection",
        "text": "Use Multi and an array value to select several options.",
        "code": "Tab:Dropdown({\n    Title = \"Diagnostics\",\n    Values = {\"Frames\", \"Memory\", \"Connections\"},\n    Value = {\"Frames\"},\n    Multi = true,\n    AllowNone = true,\n    Callback = function(values) print(values) end,\n})",
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "input",
    "title": "Input",
    "group": "Components",
    "lead": "Collect text using WindUI’s existing input component.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Input({\n    Title = \"Profile name\",\n    Placeholder = \"Default\",\n    Callback = function(value) print(value) end,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Input.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "colorpicker",
    "title": "Color picker",
    "group": "Components",
    "lead": "Choose a color with the original picker.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Colorpicker({\n    Title = \"Accent\",\n    Default = Color3.fromRGB(93, 136, 221),\n    Callback = function(color) print(color) end,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Colorpicker.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "keybind",
    "title": "Keybind",
    "group": "Components",
    "lead": "Let the consuming project configure a key.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Keybind({\n    Title = \"Visibility key\",\n    Value = \"K\",\n    Callback = function(value) print(value) end,\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Keybind.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "section",
    "title": "Section",
    "group": "Components",
    "lead": "Separate related controls with an original section heading.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Section({Title = \"Preferences\", Desc = \"Options for this project.\"})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Section.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "paragraph",
    "title": "Paragraph",
    "group": "Components",
    "lead": "Display a title and descriptive content.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Paragraph({Title = \"About\", Desc = \"Your project information.\"})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Paragraph.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "code",
    "title": "Code",
    "group": "Components",
    "lead": "Present a Luau code sample in the window.",
    "sections": [
      {
        "title": "Example",
        "text": "This snippet assumes you already created WindUI, Window and Tab. It documents the Luau component; the website does not simulate a running Roblox UI.",
        "code": "Tab:Code({Title = \"Example\", Code = 'print(\"Hello\")'})",
        "rows": null,
        "note": null
      },
      {
        "title": "Source & upstream reference",
        "text": "The underlying implementation remains in src/elements/Code.lua. Use the source and upstream docs for the complete option and method reference.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "dialogs",
    "title": "Dialogs & notifications",
    "group": "Components",
    "lead": "Use WindUI’s existing overlays for concise feedback and explicit decisions.",
    "sections": [
      {
        "title": "Confirmation dialog",
        "text": "Callbacks below are local examples. The banner link flow adds its own destination validation and safe cancellation.",
        "code": "Window:Dialog({\n    Title = \"Continue?\",\n    Content = \"Review the action before continuing.\",\n    Buttons = {\n        {Title = \"Cancel\", Variant = \"Secondary\", Callback = function() end},\n        {Title = \"Continue\", Variant = \"Primary\", Callback = function()\n            print(\"Confirmed\")\n        end},\n    },\n})",
        "rows": null,
        "note": null
      },
      {
        "title": "Notification",
        "text": "Keep messages short and useful.",
        "code": "WindUI:Notify({Title = \"Saved\", Content = \"Your preferences are ready.\", Duration = 3})",
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "validation",
    "title": "Testing & review status",
    "group": "Project",
    "lead": "What has been checked, and what still needs human review.",
    "sections": [
      {
        "title": "Checked in owned Studio",
        "text": "31 assertions passed through HussWideReview.Show: pointer and arrows/Enter, passive/one/multiple links, invalid URL cases, actual host display, harmless Cancel, callback counts and minimum-size containment. Native banner Esc canceled without a callback, with focus restored after Roblox’s menu closed. Real normal and minimum banner-on captures are preserved in the local checkpoint.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Build checks",
        "text": "The standard GitHub build succeeded with pinned DarkLua 0.17.1. The visual lock matched 58 upstream modules; the original license and library boundaries passed. Main, the prior rollback commits and the original square artwork were preserved.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Still unverified",
        "text": "Official VirtualInput cannot deliver touch in this fixture and reserves Tab for CoreGui. Genuine touch and native Tab remain unverified. Earlier search-Esc, normal-playback motion and cross-session state gaps remain open. The remote HTTP/loadstring pattern was not executed in Roblox Player. No new startup speed claim is made.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Source of truth",
        "text": "The maintained GitHub fork is the source of truth. Framework code lives in src; application consumers and owned-Studio fixtures remain separate. Existing MIT license and upstream history are retained.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  },
  {
    "id": "credits",
    "title": "Credits & license",
    "group": "Project",
    "lead": "Built with WindUI. Maintained with its original identity in mind.",
    "sections": [
      {
        "title": "WindUI by Footagesus",
        "text": "Huss WindUI is a maintained source-level fork of Footagesus/WindUI. The upstream architecture, original component designs and MIT license are retained. The original source and documentation are linked from this site.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "MIT license",
        "text": "The original LICENSE and third-party notices remain in the repository. Keep the original copyright and permission notice when distributing copies or substantial portions.",
        "code": null,
        "rows": null,
        "note": null
      },
      {
        "title": "Huss Hub",
        "text": "Our additions are scoped to the approved layout, optional sidebar banner and documented opt-in review features. This website is documentation for the fork; it is not an affiliation claim or a redesign of the WindUI library.",
        "code": null,
        "rows": null,
        "note": null
      }
    ]
  }
];
