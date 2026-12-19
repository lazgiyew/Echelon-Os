--[[
    ECHELON UI LIBRARY
    Echelon OS visual language: dark surfaces, compact typography, rounded cards,
    left navigation, accent-driven controls.

    Install:
      local Echelon = loadstring(game:HttpGet("RAW_URL/source.lua"))()
      local Window = Echelon.new({...})

    Upload this file and the modules/ directory to the same GitHub branch.
]]
local Echelon = {}
Echelon.__index = Echelon

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local DEFAULTS = {
    Name = "EchelonLibrary",
    Title = "Echelon OS",
    Subtitle = "UI Library",
    Logo = "rbxassetid://99767531103139",
    Icon = "",
    Size = UDim2.fromOffset(844, 600),
    MinSize = Vector2.new(560, 390),
    Theme = "Dark",
    Accent = Color3.fromRGB(51, 95, 255),
    BackgroundTransparency = 0.08,
    Scale = 1,
    ToggleKey = Enum.KeyCode.RightAlt,
    MobileButton = true,
    MobileButtonText = "E",
    MobileButtonPosition = UDim2.new(1, -74, 1, -90),
    Resizable = true,
    Draggable = true,
    ShowCloseButton = true,
    ShowMinimizeButton = true,
    SidebarWidth = 178,
    HeaderHeight = 66,
    ModuleBaseURL = "https://raw.githubusercontent.com/lazgiyew/Echelon-Os/refs/heads/main/Echelon_UI_Library_v1/modules/",
    LoadModules = true,
    Config = { Enabled = false, Folder = "EchelonUI", AutoSave = false },
    Localization = {
        Enabled = true,
        DefaultLanguage = "en",
        Language = "en",
        Translations = {}
    }
}

local THEMES = {
    Dark = {
        Background=Color3.fromRGB(18,18,21), Surface=Color3.fromRGB(25,25,29),
        Card=Color3.fromRGB(31,31,36), Element=Color3.fromRGB(38,38,44),
        Text=Color3.fromRGB(247,247,249), Muted=Color3.fromRGB(163,163,172),
        Stroke=Color3.fromRGB(57,57,65), Sidebar=Color3.fromRGB(21,21,25)
    },
    Black = {
        Background=Color3.fromRGB(10,10,12), Surface=Color3.fromRGB(16,16,19),
        Card=Color3.fromRGB(23,23,27), Element=Color3.fromRGB(30,30,35),
        Text=Color3.fromRGB(248,248,250), Muted=Color3.fromRGB(150,150,160),
        Stroke=Color3.fromRGB(46,46,54), Sidebar=Color3.fromRGB(13,13,16)
    },
    Light = {
        Background=Color3.fromRGB(238,239,243), Surface=Color3.fromRGB(249,249,251),
        Card=Color3.fromRGB(255,255,255), Element=Color3.fromRGB(231,232,237),
        Text=Color3.fromRGB(32,32,38), Muted=Color3.fromRGB(110,111,121),
        Stroke=Color3.fromRGB(211,212,220), Sidebar=Color3.fromRGB(245,245,248)
    }
}

local function clone(value)
    if type(value) ~= "table" then return value end
    local result = {}
    for k,v in pairs(value) do result[k] = clone(v) end
    return result
end

local function merge(base, extra)
    local out = clone(base)
    for k,v in pairs(extra or {}) do
        if type(v) == "table" and type(out[k]) == "table" then
            out[k] = merge(out[k], v)
        else
            out[k] = v
        end
    end
    return out
end

local function create(class, props, parent)
    local object = Instance.new(class)
    for key,value in pairs(props or {}) do
        local ok,err = pcall(function() object[key] = value end)
        if not ok then warn("[Echelon] Property "..tostring(key)..": "..tostring(err)) end
    end
    object.Parent = parent
    return object
end

local function round(object, radius)
    create("UICorner",{CornerRadius=UDim.new(0,radius or 8)},object)
end

local function outline(object, color, transparency)
    return create("UIStroke",{Color=color,Transparency=transparency or 0.2,Thickness=1},object)
end

function Echelon.new(options)
    local self = setmetatable({},Echelon)
    self.Options = merge(DEFAULTS,options or {})
    self.Theme = THEMES[self.Options.Theme] or THEMES.Dark
    self.Modules, self.Tabs, self.Connections, self.Components = {},{},{},{}
    self.Flags = {}
    self.Language = self.Options.Localization.Language or self.Options.Localization.DefaultLanguage
    self.Destroyed = false
    self:_loadModules()
    self:_build()
    self:_bindKeys()
    return self
end

function Echelon:_loadModules()
    if self.Options.LoadModules == false then return end
    local names = {"button","toggle","slider","dropdown","multidropdown","input","textbox","keybind","paragraph","section","divider","colorpicker","label","progress","image"}
    for _,name in ipairs(names) do
        local ok,module = pcall(function()
            return loadstring(game:HttpGet(self.Options.ModuleBaseURL..name..".lua"))()
        end)
        if ok and type(module)=="table" and type(module.Create)=="function" then
            self.Modules[name] = module
        else
            warn("[Echelon] Could not load module "..name..": "..tostring(module))
        end
    end
end

function Echelon:Translate(key)
    local loc = self.Options.Localization
    if not loc.Enabled then return tostring(key) end
    local lang = loc.Translations[self.Language] or {}
    local default = loc.Translations[loc.DefaultLanguage] or {}
    return lang[key] or default[key] or tostring(key)
end

function Echelon:SetLanguage(language)
    self.Language = language
    self.Options.Localization.Language = language
    for _,tab in ipairs(self.Tabs) do
        if tab.Button then tab.Button.Text = self:Translate(tab.LocalizationKey or tab.Name) end
    end
end

function Echelon:_build()
    local parent
    pcall(function() parent = game:GetService("CoreGui") end)
    if not parent then parent = LocalPlayer:WaitForChild("PlayerGui") end
    local previous = parent:FindFirstChild(self.Options.Name)
    if previous then previous:Destroy() end

    self.Gui = create("ScreenGui",{
        Name=self.Options.Name,ResetOnSpawn=false,IgnoreGuiInset=true,
        ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=100
    },parent)

    self.Main = create("Frame",{
        Name="Window",Size=self.Options.Size,Position=UDim2.fromScale(0.5,0.5),
        AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=self.Theme.Background,
        BackgroundTransparency=self.Options.BackgroundTransparency,BorderSizePixel=0,
        ClipsDescendants=true
    },self.Gui)
    round(self.Main,9)
    self.MainStroke = outline(self.Main,self.Theme.Stroke,0.15)
    self.ScaleObject = create("UIScale",{Scale=self.Options.Scale},self.Main)

    self.Sidebar = create("Frame",{
        Name="Sidebar",Size=UDim2.new(0,self.Options.SidebarWidth,1,0),
        BackgroundColor3=self.Theme.Sidebar,BorderSizePixel=0
    },self.Main)
    self.Header = create("Frame",{
        Name="Header",Position=UDim2.fromOffset(self.Options.SidebarWidth,0),
        Size=UDim2.new(1,-self.Options.SidebarWidth,0,self.Options.HeaderHeight),
        BackgroundColor3=self.Theme.Surface,BorderSizePixel=0
    },self.Main)
    self.PageHolder = create("Frame",{
        Name="PageHolder",Position=UDim2.fromOffset(self.Options.SidebarWidth,self.Options.HeaderHeight),
        Size=UDim2.new(1,-self.Options.SidebarWidth,1,-self.Options.HeaderHeight),
        BackgroundTransparency=1,ClipsDescendants=true
    },self.Main)

    self.Logo = create("ImageLabel",{
        Name="Logo",Position=UDim2.fromOffset(15,13),Size=UDim2.fromOffset(38,38),
        BackgroundTransparency=1,Image=self.Options.Logo,ScaleType=Enum.ScaleType.Fit
    },self.Sidebar)
    self.Brand = create("TextLabel",{
        Position=UDim2.fromOffset(61,12),Size=UDim2.new(1,-70,0,22),
        BackgroundTransparency=1,Text=self.Options.Title,TextColor3=self.Theme.Text,
        Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left
    },self.Sidebar)
    self.BrandSub = create("TextLabel",{
        Position=UDim2.fromOffset(61,34),Size=UDim2.new(1,-70,0,17),
        BackgroundTransparency=1,Text=self.Options.Subtitle,TextColor3=self.Theme.Muted,
        Font=Enum.Font.Gotham,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left
    },self.Sidebar)

    self.TabList = create("ScrollingFrame",{
        Name="TabList",Position=UDim2.fromOffset(10,70),
        Size=UDim2.new(1,-20,1,-82),BackgroundTransparency=1,BorderSizePixel=0,
        ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()
    },self.Sidebar)
    create("UIListLayout",{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder},self.TabList)

    self.HeaderTitle = create("TextLabel",{
        Position=UDim2.fromOffset(20,0),Size=UDim2.new(1,-100,1,0),
        BackgroundTransparency=1,Text=self.Options.Title,TextColor3=self.Theme.Text,
        Font=Enum.Font.GothamBold,TextSize=17,TextXAlignment=Enum.TextXAlignment.Left
    },self.Header)

    if self.Options.ShowCloseButton then
        self.CloseButton = create("TextButton",{
            Name="Close",AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-15,0.5,0),
            Size=UDim2.fromOffset(28,28),BackgroundColor3=self.Theme.Element,
            Text="×",TextColor3=self.Theme.Text,TextSize=22,Font=Enum.Font.Gotham
        },self.Header)
        round(self.CloseButton,6)
        self.CloseButton.Activated:Connect(function() self:Destroy() end)
    end
    if self.Options.ShowMinimizeButton then
        self.MinimizeButton = create("TextButton",{
            Name="Minimize",AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-50,0.5,0),
            Size=UDim2.fromOffset(28,28),BackgroundColor3=self.Theme.Element,
            Text="—",TextColor3=self.Theme.Text,TextSize=16,Font=Enum.Font.Gotham
        },self.Header)
        round(self.MinimizeButton,6)
        self.MinimizeButton.Activated:Connect(function()
            self.PageHolder.Visible = not self.PageHolder.Visible
            self.Sidebar.Visible = not self.Sidebar.Visible
            self.Main.Size = self.PageHolder.Visible and self.Options.Size or UDim2.fromOffset(260,66)
            self.Header.Position = self.PageHolder.Visible and UDim2.fromOffset(self.Options.SidebarWidth,0) or UDim2.fromOffset(0,0)
            self.Header.Size = self.PageHolder.Visible and UDim2.new(1,-self.Options.SidebarWidth,0,self.Options.HeaderHeight) or UDim2.fromScale(1,1)
        end)
    end

    if self.Options.Draggable then
        local dragging,dragStart,startPos
        self.Header.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                dragging=true;dragStart=input.Position;startPos=self.Main.Position
            end
        end)
        self.Header.InputEnded:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end
        end)
        UIS.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
                local delta=input.Position-dragStart
                self.Main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
            end
        end)
    end

    if self.Options.MobileButton and UIS.TouchEnabled then
        local floating=create("TextButton",{
            Name="MobileToggle",Size=UDim2.fromOffset(48,48),Position=self.Options.MobileButtonPosition,
            BackgroundColor3=self.Options.Accent,Text=self.Options.MobileButtonText,
            TextColor3=Color3.new(1,1,1),TextSize=17,Font=Enum.Font.GothamBold,ZIndex=50
        },self.Gui)
        round(floating,24)
        floating.Activated:Connect(function() self.Main.Visible=not self.Main.Visible end)
        self.MobileButton=floating
    end
end

function Echelon:_bindKeys()
    table.insert(self.Connections,UIS.InputBegan:Connect(function(input,processed)
        if processed then return end
        if input.KeyCode==self.Options.ToggleKey then self.Main.Visible=not self.Main.Visible end
    end))
end

function Echelon:_styleTab(tab,active)
    tab.Button.BackgroundColor3=self.Options.Accent
    tab.Button.BackgroundTransparency=active and 0.12 or 1
    tab.Button.TextColor3=active and Color3.new(1,1,1) or self.Theme.Muted
    if tab.IconLabel then tab.IconLabel.TextColor3=active and Color3.new(1,1,1) or self.Theme.Muted end
end

function Echelon:CreateTab(data)
    data=data or {}
    local index=#self.Tabs+1
    local tab={Library=self,Name=data.Name or ("Tab "..index),LocalizationKey=data.LocalizationKey,
        Icon=data.Icon or "",SubTabs={},Components={}}
    tab.Button=create("TextButton",{
        Name="Tab_"..index,Size=UDim2.new(1,0,0,38),BackgroundColor3=self.Options.Accent,
        BackgroundTransparency=1,Text=self:Translate(data.LocalizationKey or data.Name or ("Tab "..index)),
        TextColor3=self.Theme.Muted,TextSize=12,Font=Enum.Font.GothamSemibold,
        TextXAlignment=Enum.TextXAlignment.Left,AutoButtonColor=false
    },self.TabList)
    round(tab.Button,6)
    tab.IconLabel=create("ImageLabel",{
        Name="Icon",Position=UDim2.fromOffset(10,10),Size=UDim2.fromOffset(18,18),
        BackgroundTransparency=1,Image=tab.Icon,ScaleType=Enum.ScaleType.Fit
    },tab.Button)
    tab.Button.TextXAlignment=Enum.TextXAlignment.Left
    tab.Button.Text="      "..self:Translate(data.LocalizationKey or tab.Name)
    tab.Page=create("Frame",{
        Name="Page_"..index,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false
    },self.PageHolder)
    tab.SubNav=create("ScrollingFrame",{
        Name="SubTabs",Position=UDim2.fromOffset(18,12),Size=UDim2.new(1,-36,0,35),
        BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,
        AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new()
    },tab.Page)
    create("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,7)},tab.SubNav)
    tab.Content=create("Frame",{
        Name="Content",Position=UDim2.fromOffset(18,57),Size=UDim2.new(1,-36,1,-69),
        BackgroundTransparency=1,ClipsDescendants=true
    },tab.Page)
    tab.Button.Activated:Connect(function() self:SelectTab(tab) end)
    tab.SetIcon=function(_,icon)
        tab.Icon=tostring(icon or "")
        tab.IconLabel.Image=tab.Icon
    end
    tab.SetName=function(_,name)
        tab.Name=tostring(name or tab.Name)
        tab.Button.Text="      "..self:Translate(tab.LocalizationKey or tab.Name)
        if self.SelectedTab==tab then self.HeaderTitle.Text=tab.Name end
    end
    tab.Remove=function()
        local wasSelected=self.SelectedTab==tab
        for i,v in ipairs(self.Tabs) do if v==tab then table.remove(self.Tabs,i);break end end
        if tab.Page then tab.Page:Destroy() end
        if tab.Button then tab.Button:Destroy() end
        if wasSelected then
            self.SelectedTab=nil
            if self.Tabs[1] then self:SelectTab(self.Tabs[1]) end
        end
    end
    table.insert(self.Tabs,tab)

    local function add(kind,opts) return self:_add(kind,tab,opts) end
    tab.AddButton=function(_,o) return add("button",o) end
    tab.AddToggle=function(_,o) return add("toggle",o) end
    tab.AddSlider=function(_,o) return add("slider",o) end
    tab.AddDropdown=function(_,o) return add("dropdown",o) end
    tab.AddMultiDropdown=function(_,o) return add("multidropdown",o) end
    tab.AddInput=function(_,o) return add("input",o) end
    tab.AddTextbox=function(_,o) return add("textbox",o) end
    tab.AddKeybind=function(_,o) return add("keybind",o) end
    tab.AddParagraph=function(_,o) return add("paragraph",o) end
    tab.AddSection=function(_,o) return add("section",o) end
    tab.AddDivider=function(_,o) return add("divider",o) end
    tab.AddColorPicker=function(_,o) return add("colorpicker",o) end
    tab.AddLabel=function(_,o) return add("label",o) end
    tab.AddProgress=function(_,o) return add("progress",o) end
    tab.AddImage=function(_,o) return add("image",o) end
    tab.CreateSubTab=function(_,o) return self:CreateSubTab(tab,o) end

    if index==1 then self:SelectTab(tab) end
    return tab
end

function Echelon:SelectTab(selected)
    for _,tab in ipairs(self.Tabs) do
        local active=tab==selected
        tab.Page.Visible=active
        self:_styleTab(tab,active)
    end
    self.SelectedTab=selected
    self.HeaderTitle.Text=selected.Name
    if #selected.SubTabs>0 then self:SelectSubTab(selected,selected.SubTabs[1]) end
end

function Echelon:CreateSubTab(tab,data)
    data=data or {}
    local index=#tab.SubTabs+1
    local sub={Library=self,ParentTab=tab,Name=data.Name or ("Subtab "..index),
        Icon=data.Icon or "",Components={}}
    sub.Button=create("TextButton",{
        Name="SubTab_"..index,Size=UDim2.fromOffset(data.Width or 112,30),
        BackgroundColor3=self.Options.Accent,BackgroundTransparency=1,
        Text=sub.Name,
        TextColor3=self.Theme.Muted,TextSize=11,Font=Enum.Font.GothamSemibold,
        TextXAlignment=Enum.TextXAlignment.Left,
        AutoButtonColor=false
    },tab.SubNav)
    round(sub.Button,6)
    sub.IconLabel=create("ImageLabel",{
        Name="Icon",Position=UDim2.fromOffset(9,7),Size=UDim2.fromOffset(16,16),
        BackgroundTransparency=1,Image=sub.Icon,ScaleType=Enum.ScaleType.Fit
    },sub.Button)
    sub.Button.Text="   "..sub.Name
    sub.Page=create("ScrollingFrame",{
        Name="SubPage_"..index,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
        BorderSizePixel=0,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,
        CanvasSize=UDim2.new(),Visible=false
    },tab.Content)
    create("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},sub.Page)
    create("UIPadding",{PaddingTop=UDim.new(0,3),PaddingBottom=UDim.new(0,10)},sub.Page)
    sub.Button.Activated:Connect(function() self:SelectSubTab(tab,sub) end)
    sub.SetIcon=function(_,icon)
        sub.Icon=tostring(icon or "")
        sub.IconLabel.Image=sub.Icon
    end
    sub.SetName=function(_,name)
        sub.Name=tostring(name or sub.Name)
        sub.Button.Text="   "..sub.Name
    end
    sub.Remove=function()
        local wasSelected=tab.SelectedSubTab==sub
        for i,v in ipairs(tab.SubTabs) do if v==sub then table.remove(tab.SubTabs,i);break end end
        if sub.Page then sub.Page:Destroy() end
        if sub.Button then sub.Button:Destroy() end
        if wasSelected and tab.SubTabs[1] then self:SelectSubTab(tab,tab.SubTabs[1]) end
    end
    table.insert(tab.SubTabs,sub)
    local methods={"Button","Toggle","Slider","Dropdown","MultiDropdown","Input","Textbox","Keybind","Paragraph","Section","Divider","ColorPicker","Label","Progress","Image"}
    for _,method in ipairs(methods) do
        local kind=method:lower()
        if method=="MultiDropdown" then kind="multidropdown" end
        if method=="ColorPicker" then kind="colorpicker" end
        sub["Add"..method]=function(_,opts) return self:_add(kind,sub,opts) end
    end
    if index==1 then self:SelectSubTab(tab,sub) end
    return sub
end

function Echelon:SelectSubTab(tab,selected)
    for _,sub in ipairs(tab.SubTabs) do
        local active=sub==selected
        sub.Page.Visible=active
        sub.Button.BackgroundTransparency=active and 0.12 or 1
        sub.Button.TextColor3=active and Color3.new(1,1,1) or self.Theme.Muted
    end
    tab.SelectedSubTab=selected
end

function Echelon:_add(kind,container,options)
    options=options or {}
    local module=self.Modules[kind]
    if not module then
        warn("[Echelon] Module unavailable: "..kind)
        return nil
    end
    local page=container.Page
    local component=module.Create(self,container,options,page)
    if component then
        table.insert(container.Components,component)
        table.insert(self.Components,component)
        component.Options=options
        if options.Flag and component.Set then
            if self.Flags[options.Flag]==nil and component.Get then
                local ok,initial=pcall(component.Get,component)
                if ok then self.Flags[options.Flag]=initial end
            end
            local originalSet=component.Set
            component.Set=function(obj,value)
                originalSet(obj,value)
                self.Flags[options.Flag]=value
                if self.Options.Config.AutoSave then self:SaveConfig() end
            end
            if self.Flags[options.Flag]~=nil then
                pcall(originalSet,component,self.Flags[options.Flag])
            end
        end
    end
    return component
end

function Echelon:SetAccent(color)
    if typeof(color)~="Color3" then return false end
    local previous=self.Options.Accent
    self.Options.Accent=color
    if self.Gui then
        for _,obj in ipairs(self.Gui:GetDescendants()) do
            pcall(function()
                if obj:IsA("GuiObject") and obj.BackgroundColor3==previous then
                    obj.BackgroundColor3=color
                end
            end)
        end
    end
    for _,tab in ipairs(self.Tabs) do
        tab.Button.BackgroundColor3=color
        for _,sub in ipairs(tab.SubTabs) do sub.Button.BackgroundColor3=color end
    end
    for _,component in ipairs(self.Components) do
        if component.SetAccent then pcall(component.SetAccent,component,color) end
    end
    if self.MobileButton then self.MobileButton.BackgroundColor3=color end
    return true
end

function Echelon:SetLogo(image)
    self.Options.Logo=image or ""
    if self.Logo then self.Logo.Image=self.Options.Logo end
end

function Echelon:SetTitle(title,subtitle)
    self.Options.Title=title or self.Options.Title
    self.Brand.Text=self.Options.Title
    if subtitle then self.Options.Subtitle=subtitle;self.BrandSub.Text=subtitle end
end

function Echelon:SetTheme(name)
    if not THEMES[name] then return false end
    local old=self.Theme
    self.Options.Theme=name
    self.Theme=THEMES[name]
    local t=self.Theme
    if self.Gui then
        for _,obj in ipairs(self.Gui:GetDescendants()) do
            pcall(function()
                if obj:IsA("GuiObject") then
                    if obj.BackgroundColor3==old.Card then obj.BackgroundColor3=t.Card
                    elseif obj.BackgroundColor3==old.Element then obj.BackgroundColor3=t.Element
                    elseif obj.BackgroundColor3==old.Surface then obj.BackgroundColor3=t.Surface
                    elseif obj.BackgroundColor3==old.Stroke then obj.BackgroundColor3=t.Stroke
                    elseif obj.BackgroundColor3==old.Sidebar then obj.BackgroundColor3=t.Sidebar
                    elseif obj.BackgroundColor3==old.Background then obj.BackgroundColor3=t.Background end
                    if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                        if obj.TextColor3==old.Text then obj.TextColor3=t.Text
                        elseif obj.TextColor3==old.Muted then obj.TextColor3=t.Muted end
                    end
                end
            end)
        end
    end
    self.Main.BackgroundColor3=t.Background
    self.Sidebar.BackgroundColor3=t.Sidebar
    self.Header.BackgroundColor3=t.Surface
    self.Brand.TextColor3=t.Text
    self.BrandSub.TextColor3=t.Muted
    self.HeaderTitle.TextColor3=t.Text
    for _,component in ipairs(self.Components) do
        if component.SetTheme then pcall(component.SetTheme,component,t) end
    end
    for _,tab in ipairs(self.Tabs) do
        tab.Button.TextColor3=t.Muted
        for _,sub in ipairs(tab.SubTabs) do sub.Button.TextColor3=t.Muted end
    end
    return true
end

function Echelon:SetScale(scale)
    self.Options.Scale=math.clamp(tonumber(scale) or 1,0.5,1.5)
    self.ScaleObject.Scale=self.Options.Scale
end

function Echelon:SetVisible(value)
    self.Main.Visible=value==true
end

function Echelon:Notify(options)
    options=options or {}
    local toast=create("Frame",{
        AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-18,0,18),
        Size=UDim2.fromOffset(285,68),BackgroundColor3=self.Theme.Card,
        BorderSizePixel=0,ZIndex=100
    },self.Gui)
    round(toast,8)
    outline(toast,self.Theme.Stroke,0.1)
    create("TextLabel",{
        Position=UDim2.fromOffset(13,8),Size=UDim2.new(1,-26,0,20),
        BackgroundTransparency=1,Text=options.Title or "Echelon OS",
        TextColor3=self.Theme.Text,TextSize=13,Font=Enum.Font.GothamBold,
        TextXAlignment=Enum.TextXAlignment.Left,ZIndex=101
    },toast)
    create("TextLabel",{
        Position=UDim2.fromOffset(13,30),Size=UDim2.new(1,-26,0,29),
        BackgroundTransparency=1,Text=tostring(options.Content or options.Description or ""),
        TextColor3=self.Theme.Muted,TextSize=11,Font=Enum.Font.Gotham,
        TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=101
    },toast)
    task.delay(options.Duration or 3,function() if toast.Parent then toast:Destroy() end end)
    return toast
end


function Echelon:SetWindowSize(size)
    if typeof(size)~="UDim2" then return false end
    self.Options.Size=size
    self.Main.Size=size
    return true
end

function Echelon:SetTransparency(value)
    self.Options.BackgroundTransparency=math.clamp(tonumber(value) or 0,0,1)
    self.Main.BackgroundTransparency=self.Options.BackgroundTransparency
end

function Echelon:SetToggleKey(key)
    if typeof(key)~="EnumItem" then return false end
    self.Options.ToggleKey=key
    return true
end

function Echelon:SetMobileButton(visible,text)
    if self.MobileButton then
        self.MobileButton.Visible=visible~=false
        if text then self.MobileButton.Text=tostring(text) end
    end
end

function Echelon:SaveConfig(name)
    local env=(getgenv and getgenv()) or _G
    if type(env.writefile)~="function" then return false,"writefile unavailable" end
    local folder=self.Options.Config.Folder or "EchelonUI"
    local file=folder.."/"..tostring(name or "default")..".json"
    if type(env.isfolder)=="function" and type(env.makefolder)=="function" then
        local exists=false
        pcall(function() exists=env.isfolder(folder) end)
        if not exists then pcall(env.makefolder,folder) end
    elseif type(env.makefolder)=="function" then
        pcall(env.makefolder,folder)
    end
    local ok,data=pcall(function() return HttpService:JSONEncode(self.Flags) end)
    if not ok then return false,data end
    local saved,err=pcall(env.writefile,file,data)
    return saved,err
end

function Echelon:LoadConfig(name)
    local env=(getgenv and getgenv()) or _G
    if type(env.readfile)~="function" or type(env.isfile)~="function" then return false,"filesystem unavailable" end
    local file=(self.Options.Config.Folder or "EchelonUI").."/"..tostring(name or "default")..".json"
    if not env.isfile(file) then return false,"config not found" end
    local ok,data=pcall(function() return HttpService:JSONDecode(env.readfile(file)) end)
    if not ok or type(data)~="table" then return false,"invalid config" end
    for flag,value in pairs(data) do
        self.Flags[flag]=value
        for _,component in ipairs(self.Components) do
            if component.Options and component.Options.Flag==flag and component.Set then
                pcall(component.Set,component,value)
            end
        end
    end
    return true
end

function Echelon:Destroy()
    if self.Destroyed then return end
    self.Destroyed=true
    for _,connection in ipairs(self.Connections) do pcall(function() connection:Disconnect() end) end
    for _,component in ipairs(self.Components) do
        if component.Disconnect then pcall(component.Disconnect,component) end
    end
    if self.Gui then self.Gui:Destroy() end
end

Echelon.Themes=THEMES
return Echelon
