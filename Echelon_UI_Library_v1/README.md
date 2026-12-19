# Echelon UI Library — v1.0 foundation

A modular Roblox Lua UI library built around the Echelon OS visual language:
dark compact surfaces, rounded cards, left vertical navigation, muted typography,
and a configurable accent color.

## Package layout

```text
Echelon_UI_Library/
├── source.lua
├── example.lua
├── README.md
└── modules/
    ├── button.lua
    ├── toggle.lua
    ├── slider.lua
    ├── dropdown.lua
    ├── multidropdown.lua
    ├── input.lua
    ├── textbox.lua
    ├── keybind.lua
    ├── paragraph.lua
    ├── section.lua
    ├── divider.lua
    ├── colorpicker.lua
    ├── label.lua
    ├── progress.lua
    └── image.lua
```

## GitHub setup

1. Create a GitHub repository.
2. Upload `source.lua` to the repository root.
3. Upload the complete `modules` folder, preserving every filename.
4. Upload `example.lua` if you want to keep the complete usage example beside the library.
5. In `source.lua` and `example.lua`, replace `USER/REPO` with your GitHub username and repository name.
6. Keep the branch and folder names consistent with the RAW URLs.

Example URLs:

```text
https://raw.githubusercontent.com/lazgiyew/Echelon-Os/refs/heads/main/Echelon_UI_Library_v1/source.lua
https://raw.githubusercontent.com/lazgiyew/Echelon-Os/refs/heads/main/Echelon_UI_Library_v1/modules/button.lua
```

## Minimal loader

```lua
local Echelon = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/lazgiyew/Echelon-Os/refs/heads/main/Echelon_UI_Library_v1/source.lua"
))()

local Window = Echelon.new({
    Title = "Echelon Hub",
    Subtitle = "Powered by Echelon UI",
    Logo = "rbxassetid://99767531103139",
    Theme = "Dark",
    Accent = Color3.fromRGB(51, 95, 255),
    ToggleKey = Enum.KeyCode.RightAlt,
    ModuleBaseURL = "https://raw.githubusercontent.com/lazgiyew/Echelon-Os/refs/heads/main/Echelon_UI_Library_v1/modules/",
})

local Main = Window:CreateTab({
    Name = "Main",
    Icon = "rbxassetid://1234567891",
})

Main:AddToggle({
    Title = "Example",
    Icon = "rbxassetid://1234567890",
    Default = false,
    Callback = function(value)
        print(value)
    end,
})
```

## Components

| Component | API | Important options |
|---|---|---|
| Button | `AddButton` | Title, Icon, Callback |
| Toggle | `AddToggle` | Title, Description, Icon, Default, Flag, Callback |
| Slider | `AddSlider` | Min, Max, Step, Default, Suffix, Callback |
| Dropdown | `AddDropdown` | Options, Default, Callback |
| Multi dropdown | `AddMultiDropdown` | Options, Default, Callback |
| Input | `AddInput` | Placeholder, Default, Callback |
| Multiline input | `AddTextbox` | Placeholder, Height, Default, Callback |
| Keybind | `AddKeybind` | Default, Callback |
| Paragraph | `AddParagraph` | Title, Content |
| Section | `AddSection` | Title |
| Divider | `AddDivider` | no required options |
| Color palette | `AddColorPicker` | Default, Colors, Callback |
| Label | `AddLabel` | Text, Color, TextSize |
| Progress | `AddProgress` | Title, Value |
| Image | `AddImage` | Image, Height, ScaleType |

## Tabs and subtabs

```lua
local Main = Window:CreateTab({
    Name = "Main",
    Icon = "rbxassetid://1234567891",
})

local Visuals = Main:CreateSubTab({
    Name = "Visuals",
    Icon = "◎",
    Width = 110,
})

Visuals:AddToggle({
    Title = "ESP",
    Icon = "◉",
    Default = true,
    Callback = function(value)
        print(value)
    end,
})
```

Each top-level tab owns its own subtab bar. Each subtab has its own scrolling content area.
Top-level tabs can be changed with `Window:SelectTab(tab)`.
Subtabs can be changed with `Window:SelectSubTab(parentTab, subTab)`.

A tab exposes `SetIcon("rbxassetid://...")`, `SetName(name)`, and `Remove()`. A subtab exposes the same icon/name/removal methods.

## Appearance and runtime API

```lua
Window:SetLogo("rbxassetid://123456")
Window:SetTitle("My Hub", "Subtitle")
Window:SetTheme("Dark") -- Dark, Black, Light
Window:SetAccent(Color3.fromRGB(140, 82, 255))
Window:SetLanguage("az")
Window:SetScale(0.9)
Window:SetTransparency(0.1)
Window:SetToggleKey(Enum.KeyCode.RightControl)
Window:SetMobileButton(true, "E")
Window:SetWindowSize(UDim2.fromOffset(900, 620))
Window:SetVisible(false)
Window:Notify({Title="Hello", Content="Welcome", Duration=3})
Window:Destroy()
```

## Config flags

Controls that expose `Get` and `Set` can be assigned a `Flag`:

```lua
Main:AddToggle({
    Title = "Enabled",
    Default = false,
    Flag = "Enabled",
})
```

Then use:

```lua
Window:SaveConfig("default")
Window:LoadConfig("default")
```

Config save/load requires executor filesystem functions (`writefile`, `readfile`,
`isfile`, and `makefolder`). Keep config values JSON-serializable (booleans, numbers,
strings, and simple tables). Complex Roblox datatypes such as Color3 and EnumItem
should be handled by your own config serializer.

## Localization

```lua
Localization = {
    Enabled = true,
    DefaultLanguage = "en",
    Language = "az",
    Translations = {
        en = { HOME = "Home" },
        az = { HOME = "Ana səhifə" },
    },
}
```

Set runtime language with `Window:SetLanguage("az")`.

## Custom icons

Icon fields use Roblox image asset IDs, for example
`Icon = "rbxassetid://1234567890"`. This applies to tabs, subtabs, buttons and toggles.
Use `SetIcon("rbxassetid://...")` to change an icon at runtime. Replace the example
IDs with image assets that you own or have permission to use.

## Important implementation notes

- Modules are separate RAW Lua files and are loaded from `ModuleBaseURL`.
- Do not rename module files unless you also update the loader list in `source.lua`.
- The current color picker is a selectable preset palette, not an RGB wheel.
- The dropdown and multi-dropdown expand inline in the content list.
- This is a library foundation, not an automatic port of every Echelon OS feature.
  Existing OS features need to be migrated to this component API in a separate pass.
- Test the package in your target Roblox executor/environment. Executor APIs and
  CoreGui permissions vary; no source package can guarantee compatibility across
  every executor or game.
