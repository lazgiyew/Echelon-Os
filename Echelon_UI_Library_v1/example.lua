--[[
    ECHELON UI LIBRARY - FULL EXAMPLE
    Source and component modules are loaded from the Echelon-Os repository.
]]

local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/lazgiyew/Echelon-Os/refs/heads/main/Echelon_UI_Library_v1/source.lua"
))()

local Window = Library.new({
    Name = "EchelonDemo",
    Title = "Echelon OS",
    Subtitle = "Universal UI Library",
    Logo = "rbxassetid://99767531103139",

    Theme = "Dark", -- Dark, Black, Light
    Accent = Color3.fromRGB(51, 95, 255),
    Size = UDim2.fromOffset(844, 600),
    Scale = 1,
    BackgroundTransparency = 0.08,

    ToggleKey = Enum.KeyCode.RightAlt,
    MobileButton = true,
    MobileButtonText = "E",

    Draggable = true,
    ShowCloseButton = true,
    ShowMinimizeButton = true,

    ModuleBaseURL = "https://raw.githubusercontent.com/lazgiyew/Echelon-Os/refs/heads/main/Echelon_UI_Library_v1/modules/",

    Config = {
        Enabled = true,
        Folder = "EchelonUI",
        AutoSave = false,
    },

    Localization = {
        Enabled = true,
        DefaultLanguage = "en",
        Language = "en",
        Translations = {
            en = {
                HOME = "Home",
                SETTINGS = "Settings",
                ABOUT = "About",
            },
            az = {
                HOME = "Ana səhifə",
                SETTINGS = "Ayarlar",
                ABOUT = "Haqqında",
            },
        },
    },
})

-- MAIN TAB
local Home = Window:CreateTab({
    Name = "Home",
    LocalizationKey = "HOME",
    Icon = "rbxassetid://1234567890", -- Roblox image asset ID
})

Home:AddSection({Title = "General"})
Home:AddParagraph({
    Title = "Welcome to Echelon",
    Content = "This example demonstrates the library controls and customization options.",
})

Home:AddButton({
    Title = "Notify",
    Icon = "rbxassetid://1234567891",
    Callback = function()
        Window:Notify({
            Title = "Echelon OS",
            Content = "The button callback is working.",
            Duration = 3,
        })
    end,
})

Home:AddToggle({
    Title = "Example Toggle",
    Description = "Toggle with a custom icon and saved flag.",
    Icon = "rbxassetid://1234567892",
    Default = false,
    Flag = "ExampleToggle",
    Callback = function(value)
        print("Toggle:", value)
    end,
})

Home:AddSlider({
    Title = "Walk Speed",
    Min = 0,
    Max = 100,
    Step = 1,
    Default = 16,
    Suffix = " studs",
    Flag = "WalkSpeed",
    Callback = function(value)
        print("Slider:", value)
    end,
})

Home:AddDropdown({
    Title = "Select Mode",
    Options = {"Normal", "Fast", "Smooth"},
    Default = "Normal",
    Flag = "Mode",
    Callback = function(value)
        print("Dropdown:", value)
    end,
})

Home:AddMultiDropdown({
    Title = "Select Features",
    Options = {"One", "Two", "Three", "Four"},
    Default = {"One"},
    Callback = function(values)
        print("Multi dropdown:", table.concat(values, ", "))
    end,
})

Home:AddInput({
    Title = "Username",
    Placeholder = "Enter a username...",
    Default = "",
    Callback = function(text, enterPressed)
        print("Input:", text, enterPressed)
    end,
})

Home:AddTextbox({
    Title = "Notes",
    Placeholder = "Write your notes...",
    Height = 100,
    Callback = function(text)
        print("Textbox:", text)
    end,
})

Home:AddKeybind({
    Title = "Action Key",
    Default = Enum.KeyCode.Q,
    Callback = function(key)
        print("Key pressed:", key.Name)
    end,
})

Home:AddColorPicker({
    Title = "Accent Palette",
    Default = Color3.fromRGB(51, 95, 255),
    Callback = function(color)
        Window:SetAccent(color)
    end,
})

Home:AddProgress({
    Title = "Loading progress",
    Value = 65,
})

Home:AddLabel({
    Text = "A simple helper label.",
})

Home:AddDivider()

Home:AddImage({
    Image = "rbxassetid://99767531103139",
    Height = 100,
})

-- SUBTABS: created under a parent tab, independently selected and managed.
local Visuals = Home:CreateSubTab({
    Name = "Visuals",
    Icon = "rbxassetid://1234567893",
    Width = 105,
})

Visuals:AddSection({Title = "Visual settings"})
Visuals:AddToggle({
    Title = "Highlight",
    Icon = "rbxassetid://1234567894",
    Default = true,
    Callback = function(value)
        print("Highlight:", value)
    end,
})

Visuals:AddSlider({
    Title = "Opacity",
    Min = 0,
    Max = 100,
    Default = 50,
    Suffix = "%",
    Callback = function(value)
        print("Opacity:", value)
    end,
})

local Movement = Home:CreateSubTab({
    Name = "Movement",
    Icon = "rbxassetid://1234567895",
})

Movement:AddParagraph({
    Title = "Movement",
    Content = "A second subtab with its own controls and scroll area.",
})
Movement:AddButton({
    Title = "Test movement action",
    Icon = "➜",
    Callback = function()
        Window:Notify({Content = "Movement action clicked"})
    end,
})

-- SECOND TOP-LEVEL TAB
local Settings = Window:CreateTab({
    Name = "Settings",
    LocalizationKey = "SETTINGS",
    Icon = "rbxassetid://1234567896",
})

Settings:AddSection({Title = "Appearance"})
Settings:AddDropdown({
    Title = "Theme",
    Options = {"Dark", "Black", "Light"},
    Default = "Dark",
    Callback = function(theme)
        Window:SetTheme(theme)
    end,
})

Settings:AddColorPicker({
    Title = "Accent color",
    Default = Color3.fromRGB(51, 95, 255),
    Callback = function(color)
        Window:SetAccent(color)
    end,
})

Settings:AddSlider({
    Title = "UI Scale",
    Min = 50,
    Max = 150,
    Default = 100,
    Suffix = "%",
    Callback = function(value)
        Window:SetScale(value / 100)
    end,
})

Settings:AddButton({
    Title = "Save config",
    Icon = "rbxassetid://1234567898",
    Callback = function()
        local ok, err = Window:SaveConfig("my-config")
        Window:Notify({
            Title = ok and "Config saved" or "Config not saved",
            Content = tostring(err or "Saved"),
        })
    end,
})

Settings:AddButton({
    Title = "Load config",
    Icon = "rbxassetid://1234567899",
    Callback = function()
        local ok, err = Window:LoadConfig("my-config")
        Window:Notify({
            Title = ok and "Config loaded" or "Config not loaded",
            Content = tostring(err or "Loaded"),
        })
    end,
})

local About = Window:CreateTab({
    Name = "About",
    LocalizationKey = "ABOUT",
    Icon = "rbxassetid://1234567897",
})

About:AddParagraph({
    Title = "Echelon UI Library",
    Content = "Modular UI library using the Echelon OS visual style.",
})

-- Runtime API examples:
-- Window:SetLogo("rbxassetid://123456")
-- Window:SetTitle("My Hub", "My subtitle")
-- Window:SetTheme("Black")
-- Window:SetAccent(Color3.fromRGB(140, 82, 255))
-- Window:SetLanguage("az")
-- Window:SetScale(0.9)
-- Window:SetTransparency(0.1)
-- Window:SetToggleKey(Enum.KeyCode.RightControl)
-- Window:SetMobileButton(true, "E")
-- Window:SetWindowSize(UDim2.fromOffset(900, 620))
-- Window:SetVisible(false)
-- Home:SetIcon("rbxassetid://1234567890")
-- Home:SetName("Main")
-- Visuals:AddToggle({Title="Example", Icon="rbxassetid://1234567894", Default=true})
-- Window:Destroy()
