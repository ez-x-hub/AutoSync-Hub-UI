--[[
    🎨 MacUI Library - FULL VERSION v2.0
    ✅ รวมทั้งหมดในไฟล์เดียว
    📋 Features: Window, Tab, Section, Toggle, Button, Slider, Input, Dropdown, Keybind, ColorPicker, Notification, Dialog, Theme System
]]

-- =============================================
-- 📌 Services
-- =============================================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

-- =============================================
-- 📌 Themes
-- =============================================
local Themes = {
    Dark = {
        Side = Color3.fromRGB(38, 38, 42),
        Main = Color3.fromRGB(28, 28, 30),
        Card = Color3.fromRGB(44, 44, 46),
        Text = Color3.fromRGB(240, 240, 245),
        Sub = Color3.fromRGB(150, 150, 158),
        Accent = Color3.fromRGB(10, 132, 255),
        Green = Color3.fromRGB(48, 209, 88),
        Red = Color3.fromRGB(255, 69, 58),
        Orange = Color3.fromRGB(255, 159, 10),
        Off = Color3.fromRGB(80, 80, 85),
        Line = Color3.fromRGB(72, 72, 80),
        Shadow = Color3.fromRGB(16, 16, 18),
    },
    Light = {
        Side = Color3.fromRGB(242, 242, 247),
        Main = Color3.fromRGB(228, 228, 233),
        Card = Color3.fromRGB(255, 255, 255),
        Text = Color3.fromRGB(0, 0, 0),
        Sub = Color3.fromRGB(138, 138, 142),
        Accent = Color3.fromRGB(0, 122, 255),
        Green = Color3.fromRGB(52, 199, 89),
        Red = Color3.fromRGB(255, 59, 48),
        Orange = Color3.fromRGB(255, 149, 0),
        Off = Color3.fromRGB(210, 210, 215),
        Line = Color3.fromRGB(230, 230, 235),
        Shadow = Color3.fromRGB(200, 200, 205),
    },
    Amethyst = {
        Side = Color3.fromRGB(49, 46, 73),
        Main = Color3.fromRGB(30, 28, 50),
        Card = Color3.fromRGB(58, 54, 86),
        Text = Color3.fromRGB(240, 240, 255),
        Sub = Color3.fromRGB(180, 178, 200),
        Accent = Color3.fromRGB(156, 89, 220),
        Green = Color3.fromRGB(100, 220, 150),
        Red = Color3.fromRGB(220, 80, 100),
        Orange = Color3.fromRGB(220, 160, 80),
        Off = Color3.fromRGB(70, 66, 100),
        Line = Color3.fromRGB(90, 86, 120),
        Shadow = Color3.fromRGB(20, 18, 35),
    },
    Emerald = {
        Side = Color3.fromRGB(35, 55, 45),
        Main = Color3.fromRGB(20, 35, 28),
        Card = Color3.fromRGB(45, 70, 58),
        Text = Color3.fromRGB(235, 250, 240),
        Sub = Color3.fromRGB(140, 170, 150),
        Accent = Color3.fromRGB(40, 200, 130),
        Green = Color3.fromRGB(60, 230, 150),
        Red = Color3.fromRGB(230, 80, 80),
        Orange = Color3.fromRGB(230, 160, 50),
        Off = Color3.fromRGB(60, 95, 75),
        Line = Color3.fromRGB(80, 115, 95),
        Shadow = Color3.fromRGB(15, 25, 20),
    },
    Rose = {
        Side = Color3.fromRGB(58, 40, 50),
        Main = Color3.fromRGB(40, 25, 35),
        Card = Color3.fromRGB(75, 50, 65),
        Text = Color3.fromRGB(255, 235, 245),
        Sub = Color3.fromRGB(190, 150, 170),
        Accent = Color3.fromRGB(230, 80, 120),
        Green = Color3.fromRGB(80, 200, 120),
        Red = Color3.fromRGB(255, 65, 95),
        Orange = Color3.fromRGB(240, 140, 90),
        Off = Color3.fromRGB(95, 65, 85),
        Line = Color3.fromRGB(120, 85, 105),
        Shadow = Color3.fromRGB(30, 18, 25),
    }
}

-- =============================================
-- 📌 Helper Functions
-- =============================================
local function New(Class, Properties, Parent)
    local Obj = Instance.new(Class)
    for k, v in pairs(Properties or {}) do Obj[k] = v end
    Obj.Parent = Parent
    return Obj
end

local function Round(Obj, Radius)
    New("UICorner", {CornerRadius = UDim.new(0, Radius or 8)}, Obj)
end

local function Stroke(Obj, Color, Thickness)
    New("UIStroke", {Color = Color or Color3.fromRGB(70,70,76), Thickness = Thickness or 1}, Obj)
end

local function Tween(Obj, Properties, Dur, Style, Dir)
    return TweenService:Create(Obj, TweenInfo.new(Dur or 0.2, Style or Enum.EasingStyle.Quad, Dir or Enum.EasingDirection.Out), Properties)
end

local function Lerp(a, b, t)
    return a + (b - a) * t
end

local function ColorLerp(c1, c2, t)
    return Color3.new(Lerp(c1.R, c2.R, t), Lerp(c1.G, c2.G, t), Lerp(c1.B, c2.B, t))
end

local function Drag(Frame, Handle)
    local Handle = Handle or Frame
    local DragToggle, DragInput, DragStart, StartPos
    Handle.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 then
            DragToggle = true
            DragStart = UIS:GetMouseLocation() - Vector2.new(Frame.AbsolutePosition.X, Frame.AbsolutePosition.Y)
            StartPos = Frame.Position
        end
    end)
    UIS.InputChanged:Connect(function(Input)
        if DragToggle and Input.UserInputType == Enum.UserInputType.MouseMovement then
            local MousePos = UIS:GetMouseLocation()
            Frame.Position = UDim2.new(0, MousePos.X - DragStart.X, 0, MousePos.Y - DragStart.Y)
        end
    end)
    UIS.InputEnded:Connect(function() DragToggle = false end)
end

-- =============================================
-- 📌 Notification System
-- =============================================
local Notification = {}
Notification.__index = Notification

function Notification.new(Parent, Config)
    local self = setmetatable({}, Notification)
    self.Parent = Parent
    self.Colors = Parent.Colors
    self.Title = Config.Title or "Notification"
    self.Message = Config.Message or ""
    self.Duration = Config.Duration or 3
    self.Type = Config.Type or "Info"
    
    local Color = {
        Info = self.Colors.Accent,
        Success = self.Colors.Green,
        Warning = self.Colors.Orange,
        Error = self.Colors.Red
    }
    
    self.Container = New("Frame", {
        Name = "Notification",
        Size = UDim2.new(0, 300, 0, 72),
        Position = UDim2.new(1, 10, 1, -82),
        BackgroundColor3 = self.Colors.Card,
        ZIndex = 9999,
        Visible = false
    }, Parent.Gui)
    Round(self.Container, 10)
    Stroke(self.Container, self.Colors.Line)
    
    self.Icon = New("TextLabel", {
        Text = self.Type == "Info" and "ℹ️" or self.Type == "Success" and "✅" or self.Type == "Warning" and "⚠️" or "❌",
        TextSize = 20,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0.5, -14),
        Size = UDim2.fromOffset(28, 28)
    }, self.Container)
    
    self.TitleLabel = New("TextLabel", {
        Text = self.Title,
        TextColor3 = self.Colors.Text,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 52, 0, 8),
        Size = UDim2.new(1, -60, 0, 18),
        TextXAlignment = Enum.TextXAlignment.Left
    }, self.Container)
    
    self.MessageLabel = New("TextLabel", {
        Text = self.Message,
        TextColor3 = self.Colors.Sub,
        TextSize = 11,
        Font = Enum.Font.Gotham,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 52, 0, 26),
        Size = UDim2.new(1, -60, 0, 36),
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, self.Container)
    
    self.Line = New("Frame", {
        Size = UDim2.new(1, 0, 0, 3),
        Position = UDim2.new(0, 0, 1, -3),
        BackgroundColor3 = Color[self.Type]
    }, self.Container)
    
    self:Show()
    return self
end

function Notification:Show()
    self.Container.Visible = true
    Tween(self.Container, {Position = UDim2.new(1, -310, 1, -82)}, 0.3):Play()
    task.wait(self.Duration)
    self:Hide()
end

function Notification:Hide()
    Tween(self.Container, {Position = UDim2.new(1, 10, 1, -82)}, 0.3):Play()
    task.wait(0.3)
    self.Container:Destroy()
end

-- =============================================
-- 📌 Dialog System
-- =============================================
local Dialog = {}
Dialog.__index = Dialog

function Dialog.new(Parent, Config)
    local self = setmetatable({}, Dialog)
    self.Parent = Parent
    self.Colors = Parent.Colors
    self.Title = Config.Title or "Dialog"
    self.Message = Config.Message or ""
    self.Buttons = Config.Buttons or {{Text = "ตกลง", Callback = function() end}}
    
    self.Overlay = New("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.5,
        ZIndex = 9998
    }, Parent.Gui)
    
    self.Container = New("Frame", {
        Size = UDim2.new(0, 320, 0, 140),
        Position = UDim2.new(0.5, -160, 0.5, -70),
        BackgroundColor3 = self.Colors.Card,
        ZIndex = 9999
    }, self.Overlay)
    Round(self.Container, 12)
    Stroke(self.Container, self.Colors.Line)
    
    self.TitleLabel = New("TextLabel", {
        Text = self.Title,
        TextColor3 = self.Colors.Text,
        TextSize = 15,
        Font = Enum.Font.GothamBold,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 16, 0, 12),
        Size = UDim2.new(1, -32, 0, 22),
        TextXAlignment = Enum.TextXAlignment.Left
    }, self.Container)
    
    self.MessageLabel = New("TextLabel", {
        Text = self.Message,
        TextColor3 = self.Colors.Sub,
        TextSize = 12,
        Font = Enum.Font.Gotham,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 16, 0, 38),
        Size = UDim2.new(1, -32, 0, 40),
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, self.Container)
    
    self.ButtonContainer = New("Frame", {
        Size = UDim2.new(1, 0, 0, 36),
        Position = UDim2.new(0, 0, 1, -44),
        BackgroundTransparency = 1
    }, self.Container)
    
    local BtnCount = #self.Buttons
    for i, BtnConfig in ipairs(self.Buttons) do
        local BtnWidth = 320 / BtnCount - 12
        local Btn = New("TextButton", {
            Text = BtnConfig.Text,
            TextColor3 = self.Colors.Text,
            TextSize = 12,
            BackgroundColor3 = BtnConfig.Accent and self.Colors.Accent or self.Colors.Off,
            Position = UDim2.new(0, 6 + (i-1)*(BtnWidth + 8), 0, 0),
            Size = UDim2.new(0, BtnWidth, 1, 0),
            AutoButtonColor = false
        }, self.ButtonContainer)
        Round(Btn, 8)
        Btn.Activated:Connect(function()
            self:Destroy()
            BtnConfig.Callback()
        end)
    end
    
    return self
end

function Dialog:Destroy()
    self.Overlay:Destroy()
end
-- =============================================
-- 📌 MacUI Main Library
-- =============================================
local MacUI = {}
MacUI.__index = MacUI

function MacUI.new(Config)
    Config = Config or {}
    local self = setmetatable({}, MacUI)
    self.Title = Config.Title or "MacUI"
    self.Icon = Config.Icon or ""
    self.ThemeName = Config.Theme or "Dark"
    self.Colors = Themes[self.ThemeName]
    self.Size = Config.Size or {Width = 640, Height = 400}
    self.Tabs = {}
    self.SelectedTab = nil
    self.Visible = true
    self.Locked = false
    self.Keybind = Config.Keybind or Enum.KeyCode.RightControl
    
    -- Gui Container
    self.Gui = New("ScreenGui", {
        Name = "MacUI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, PlayerGui)
    
    -- Toggle Button
    self.ToggleButton = New("TextButton", {
        Name = "ToggleButton",
        Text = self.Icon ~= "" and self.Icon or "☰",
        TextSize = 22,
        TextColor3 = self.Colors.Text,
        BackgroundColor3 = self.Colors.Card,
        Size = UDim2.fromOffset(56, 56),
        Position = UDim2.new(0, 16, 0.5, -28),
        AutoButtonColor = false,
        ZIndex = 1000,
        Font = Enum.Font.GothamBold
    }, self.Gui)
    Round(self.ToggleButton, 28)
    Stroke(self.ToggleButton, self.Colors.Line)
    
    -- Main Window
    self.Window = New("Frame", {
        Name = "MainWindow",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.fromOffset(self.Size.Width, self.Size.Height),
        BackgroundTransparency = 1,
        Visible = true,
        ClipsDescendants = true
    }, self.Gui)
    
    -- Shadow
    self.Shadow = New("Frame", {
        BackgroundColor3 = self.Colors.Shadow,
        BackgroundTransparency = 0.6,
        Size = UDim2.new(1, 12, 1, 12),
        Position = UDim2.new(0.5, -6, 0.5, 6),
        ZIndex = -1
    }, self.Window)
    Round(self.Shadow, 16)
    
    -- Side Panel
    self.SidePanel = New("CanvasGroup", {
        Name = "SidePanel",
        Size = UDim2.new(0, 190, 1, 0),
        BackgroundColor3 = self.Colors.Side
    }, self.Window)
    Round(self.SidePanel, 14)
    Stroke(self.SidePanel, self.Colors.Line)
    
    -- Side Header
    self.SideHeader = New("Frame", {
        Name = "SideHeader",
        Size = UDim2.new(1, 0, 0, 56),
        BackgroundTransparency = 1
    }, self.SidePanel)
    
    self.TitleLabel = New("TextLabel", {
        Text = "  " .. self.Icon .. "  " .. self.Title,
        TextColor3 = self.Colors.Text,
        TextSize = 15,
        Font = Enum.Font.GothamBold,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 14, 0.5, -11),
        Size = UDim2.new(1, -28, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left
    }, self.SideHeader)
    
    -- Tab List
    self.TabList = New("ScrollingFrame", {
        Name = "TabList",
        Position = UDim2.new(0, 8, 0, 60),
        Size = UDim2.new(1, -16, 1, -120),
        BackgroundTransparency = 1,
        ScrollBarThickness = 3,
        ScrollBarColor3 = self.Colors.Line,
        CanvasSize = UDim2.new(0, 0, 0, 0)
    }, self.SidePanel)
    New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, self.TabList)
    
    -- Bottom Bar
    self.BottomPanel = New("Frame", {
        Name = "BottomPanel",
        Size = UDim2.new(1, 0, 0, 44),
        Position = UDim2.new(0, 0, 1, -44),
        BackgroundTransparency = 1
    }, self.SidePanel)
    
    -- Content Panel
    self.ContentPanel = New("CanvasGroup", {
        Name = "ContentPanel",
        Position = UDim2.new(0, 200, 0, 0),
        Size = UDim2.new(0, self.Size.Width - 210, 1, 0),
        BackgroundColor3 = self.Colors.Main
    }, self.Window)
    Round(self.ContentPanel, 14)
    Stroke(self.ContentPanel, self.Colors.Line)
    
    -- Top Bar
    self.TopBar = New("Frame", {
        Name = "TopBar",
        Size = UDim2.new(1, 0, 0, 36),
        BackgroundTransparency = 1
    }, self.ContentPanel)
    
    self.TabTitle = New("TextLabel", {
        Name = "TabTitle",
        Text = "",
        TextColor3 = self.Colors.Text,
        TextSize = 14,
        Font = Enum.Font.GothamBold,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 16, 0, 0),
        Size = UDim2.new(1, -100, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left
    }, self.TopBar)
    
    -- Toggle Button Click
    self.ToggleButton.Activated:Connect(function()
        if self.Locked then return end
        self.Visible = not self.Visible
        self.Window.Visible = self.Visible
        self.ToggleButton.Text = self.Visible and (self.Icon ~= "" and self.Icon or "✕") or (self.Icon ~= "" and self.Icon or "☰")
    end)
    
    -- Make Window Draggable
    Drag(self.Window)
    
    -- Keybind to Toggle UI
    UIS.InputBegan:Connect(function(Input)
        if Input.KeyCode == self.Keybind and not UIS:GetFocusedTextBox() then
            self.ToggleButton:Activate()
        end
    end)
    
    return self
end

-- =============================================
-- 📌 Window Functions
-- =============================================
function MacUI:Show()
    self.Visible = true
    self.Window.Visible = true
end

function MacUI:Hide()
    self.Visible = false
    self.Window.Visible = false
end

function MacUI:Lock()
    self.Locked = true
end

function MacUI:Unlock()
    self.Locked = false
end

function MacUI:Destroy()
    self.Gui:Destroy()
end

function MacUI:SetTheme(Name)
    self.ThemeName = Name
    self.Colors = Themes[Name]
    self.SidePanel.BackgroundColor3 = self.Colors.Side
    self.ContentPanel.BackgroundColor3 = self.Colors.Main
    self.TitleLabel.TextColor3 = self.Colors.Text
end

-- =============================================
-- 📌 Tab
-- =============================================
function MacUI:Tab(Config)
    local Tab = {}
    Tab.Parent = self
    Tab.Name = Config.Name or "Tab"
    Tab.Icon = Config.Icon or ""
    Tab.Locked = Config.Locked or false
    Tab.LockReason = Config.LockReason or ""
    Tab.Sections = {}
    Tab.Elements = {}
    Tab.Visible = false
    
    Tab.Button = New("TextButton", {
        Name = "TabButton",
        Text = "  " .. Tab.Icon .. "  " .. Tab.Name,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Tab.Locked and self.Colors.Sub or self.Colors.Text,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 36),
        AutoButtonColor = false,
        LayoutOrder = #self.Tabs + 1
    }, self.TabList)
    Round(Tab.Button, 8)
    
    Tab.Content = New("ScrollingFrame", {
        Name = "TabContent",
        Position = UDim2.new(0, 12, 0, 44),
        Size = UDim2.new(1, -24, 1, -54),
        BackgroundTransparency = 1,
        ScrollBarThickness = 3,
        ScrollBarColor3 = self.Colors.Line,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false
    }, self.ContentPanel)
    New("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}, Tab.Content)
    
    function Tab:Select()
        if Tab.Locked then
            warn("Tab locked: " .. Tab.LockReason)
            return
        end
        for _, t in ipairs(self.Tabs) do
            t.Content.Visible = false
            Tween(t.Button, {BackgroundTransparency = 1}):Play()
        end
        Tab.Content.Visible = true
        Tween(Tab.Button, {BackgroundTransparency = 0, BackgroundColor3 = self.Colors.Accent}):Play()
        self.SelectedTab = Tab
        self.TabTitle.Text = Tab.Icon ~= "" and Tab.Icon .. "  " .. Tab.Name or Tab.Name
    end
    
    Tab.Button.Activated:Connect(function() Tab:Select() end)
    
    function Tab:SetLocked(State, Reason)
        Tab.Locked = State
        Tab.LockReason = Reason or ""
        Tab.Button.TextColor3 = State and self.Colors.Sub or self.Colors.Text
    end
    
    table.insert(self.Tabs, Tab)
    if #self.Tabs == 1 then Tab:Select() end
    
    -- =============================================
    -- 📌 Section
    -- =============================================
    function Tab:Section(Config)
        local Section = {}
        Section.Parent = Tab
        Section.Name = Config.Name or "Section"
        Section.Opened = Config.Opened ~= nil and Config.Opened or true
        Section.Elements = {}
        
        Section.Header = New("TextButton", {
            Name = "SectionHeader",
            Size = UDim2.new(1, 0, 0, 30),
            BackgroundTransparency = 1,
            AutoButtonColor = false
        }, Tab.Content)
        
        Section.Title = New("TextLabel", {
            Name = "SectionTitle",
            Text = Section.Name,
            TextColor3 = self.Colors.Text,
            TextSize = 13,
            Font = Enum.Font.GothamBold,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0.5, -10),
            Size = UDim2.new(1, -40, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Left
        }, Section.Header)
        
        Section.Arrow = New("TextLabel", {
            Name = "Arrow",
            Text = Section.Opened and "▼" or "▶",
            TextColor3 = self.Colors.Sub,
            TextSize = 10,
            Font = Enum.Font.GothamBold,
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -24, 0.5, -6),
            Size = UDim2.fromOffset(16, 12)
        }, Section.Header)
        
        Section.Body = New("Frame", {
            Name = "SectionBody",
            BackgroundColor3 = self.Colors.Card,
            Visible = Section.Opened,
            AutomaticSize = Enum.AutomaticSize.Y
        }, Tab.Content)
        Round(Section.Body, 10)
        New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, Section.Body)
        New("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, Section.Body)
        
        function Section:Toggle()
            Section.Opened = not Section.Opened
            Section.Body.Visible = Section.Opened
            Section.Arrow.Text = Section.Opened and "▼" or "▶"
        end
        
        Section.Header.Activated:Connect(function() Section:Toggle() end)
        
        -- =============================================
        -- 📌 Toggle
        -- =============================================
        function Section:Toggle(Config)
            local Element = {}
            Element.Type = "Toggle"
            Element.Name = Config.Name or "Toggle"
            Element.Default = Config.Default or false
            Element.Callback = Config.Callback or function() end
            Element.Value = Element.Default
            
            Element.Container = New("Frame", {
                Name = "ToggleContainer",
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundTransparency = 1
            }, Section.Body)
            
            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -140, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Left
            }, Element.Container)
            
            Element.Switch = New("TextButton", {
                Name = "Switch",
                BackgroundColor3 = Element.Value and self.Colors.Green or self.Colors.Off,
                Size = UDim2.fromOffset(44, 24),
                Position = UDim2.new(1, -52, 0.5, -12),
                AutoButtonColor = false,
                Text = ""
            }, Element.Container)
            Round(Element.Switch, 12)
            
            Element.Knob = New("Frame", {
                Name = "Knob",
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromOffset(20, 20),
                Position = Element.Value and UDim2.new(1, -22, 0.5, -10) or UDim2.new(0, 2, 0.5, -10)
            }, Element.Switch)
            Round(Element.Knob, 10)
            
            Element.Switch.Activated:Connect(function()
                Element.Value = not Element.Value
                Tween(Element.Switch, {BackgroundColor3 = Element.Value and self.Colors.Green or self.Colors.Off}, 0.2):Play()
                Tween(Element.Knob, {Position = Element.Value and UDim2.new(1, -22, 0.5, -10) or UDim2.new(0, 2, 0.5, -10)}, 0.2):Play()
                Element.Callback(Element.Value)
            end)
            
            return Element
        end
        
        -- =============================================
        -- 📌 Button
        -- =============================================
        function Section:Button(Config)
            local Element = {}
            Element.Type = "Button"
            Element.Name = Config.Name or "Button"
            Element.Text = Config.Text or "กด"
            Element.Callback = Config.Callback or function() end
            
            Element.Container = New("Frame", {
                Name = "ButtonContainer",
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundTransparency = 1
            }, Section.Body)
            
            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -140, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Left
            }, Element.Container)
            
            Element.Object = New("TextButton", {
                Name = "Button",
                Text = Element.Text,
                TextColor3 = self.Colors.Text,
                TextSize = 12,
                BackgroundColor3 = self.Colors.Accent,
                Size = UDim2.fromOffset(72, 28),
                Position = UDim2.new(1, -80, 0.5, -14),
                AutoButtonColor = false
            }, Element.Container)
            Round(Element.Object, 7)
            
            Element.Object.Activated:Connect(function()
                Element.Callback()
            end)
            
            return Element
        end
        
        return Section
    end
    
    return Tab
end
        -- =============================================
        -- 📌 Slider
        -- =============================================
        function Section:Slider(Config)
            local Element = {}
            Element.Type = "Slider"
            Element.Name = Config.Name or "Slider"
            Element.Min = Config.Min or 0
            Element.Max = Config.Max or 100
            Element.Default = Config.Default or 50
            Element.Rounding = Config.Rounding or 0
            Element.Callback = Config.Callback or function() end
            Element.Value = math.clamp(Element.Default, Element.Min, Element.Max)

            Element.Container = New("Frame", {
                Name = "SliderContainer",
                Size = UDim2.new(1, 0, 0, 56),
                BackgroundTransparency = 1
            }, Section.Body)

            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -70, 0, 20),
                TextXAlignment = Enum.TextXAlignment.Left
            }, Element.Container)

            Element.ValueLabel = New("TextLabel", {
                Name = "ValueLabel",
                Text = tostring(Element.Value),
                TextColor3 = self.Colors.Sub,
                TextSize = 12,
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -60, 0, 0),
                Size = UDim2.new(0, 56, 0, 20),
                TextXAlignment = Enum.TextXAlignment.Right
            }, Element.Container)

            Element.Track = New("Frame", {
                Name = "Track",
                BackgroundColor3 = self.Colors.Off,
                Size = UDim2.new(1, -8, 0, 6),
                Position = UDim2.new(0, 4, 0, 32)
            }, Element.Container)
            Round(Element.Track, 3)

            Element.Fill = New("Frame", {
                Name = "Fill",
                BackgroundColor3 = self.Colors.Accent,
                Size = UDim2.new((Element.Value - Element.Min) / (Element.Max - Element.Min), 0, 1, 0)
            }, Element.Track)
            Round(Element.Fill, 3)

            Element.Knob = New("TextButton", {
                Name = "Knob",
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromOffset(14, 14),
                Position = UDim2.new((Element.Value - Element.Min) / (Element.Max - Element.Min), -7, 0.5, -7),
                AutoButtonColor = false,
                Text = ""
            }, Element.Track)
            Round(Element.Knob, 7)

            local Dragging = false
            Element.Knob.InputBegan:Connect(function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                    Dragging = true
                end
            end)
            UIS.InputChanged:Connect(function(Input)
                if Dragging and Input.UserInputType == Enum.UserInputType.MouseMovement then
                    local Absolute = Element.Track.AbsolutePosition
                    local Width = Element.Track.AbsoluteSize.X
                    local Percent = math.clamp((UIS:GetMouseLocation().X - Absolute.X) / Width, 0, 1)
                    Element.Value = Element.Min + (Element.Max - Element.Min) * Percent
                    if Element.Rounding > 0 then
                        Element.Value = math.floor(Element.Value / Element.Rounding + 0.5) * Element.Rounding
                    else
                        Element.Value = math.floor(Element.Value + 0.5)
                    end
                    Element.Fill.Size = UDim2.new((Element.Value - Element.Min) / (Element.Max - Element.Min), 0, 1, 0)
                    Element.Knob.Position = UDim2.new((Element.Value - Element.Min) / (Element.Max - Element.Min), -7, 0.5, -7)
                    Element.ValueLabel.Text = tostring(Element.Value)
                    Element.Callback(Element.Value)
                end
            end)
            UIS.InputEnded:Connect(function()
                Dragging = false
            end)

            return Element
        end

        -- =============================================
        -- 📌 Input
        -- =============================================
        function Section:Input(Config)
            local Element = {}
            Element.Type = "Input"
            Element.Name = Config.Name or "Input"
            Element.Placeholder = Config.Placeholder or "พิมพ์..."
            Element.Default = Config.Default or ""
            Element.Callback = Config.Callback or function() end
            Element.Value = Element.Default

            Element.Container = New("Frame", {
                Name = "InputContainer",
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundTransparency = 1
            }, Section.Body)

            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -140, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Left
            }, Element.Container)

            Element.Box = New("TextBox", {
                Name = "Box",
                Text = Element.Value,
                PlaceholderText = Element.Placeholder,
                TextColor3 = self.Colors.Text,
                PlaceholderColor3 = self.Colors.Sub,
                BackgroundColor3 = self.Colors.Off,
                Size = UDim2.fromOffset(120, 26),
                Position = UDim2.new(1, -128, 0.5, -13),
                TextSize = 11,
                Font = Enum.Font.Gotham,
                ClearTextOnFocus = false
            }, Element.Container)
            Round(Element.Box, 6)

            Element.Box.FocusLost:Connect(function()
                Element.Value = Element.Box.Text
                Element.Callback(Element.Value)
            end)

            return Element
        end

        -- =============================================
        -- 📌 Dropdown
        -- =============================================
        function Section:Dropdown(Config)
            local Element = {}
            Element.Type = "Dropdown"
            Element.Name = Config.Name or "Dropdown"
            Element.Options = Config.Options or {}
            Element.Default = Config.Default or nil
            Element.Callback = Config.Callback or function() end
            Element.Value = Element.Default
            Element.Opened = false

            Element.Container = New("Frame", {
                Name = "DropdownContainer",
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y
            }, Section.Body)

            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -140, 0, 44),
                TextXAlignment = Enum.TextXAlignment.Left
            }, Element.Container)

            Element.Main = New("TextButton", {
                Name = "Main",
                Text = Element.Value or "เลือก...",
                TextColor3 = self.Colors.Text,
                BackgroundColor3 = self.Colors.Off,
                Size = UDim2.fromOffset(120, 26),
                Position = UDim2.new(1, -128, 0.5, -13),
                AutoButtonColor = false,
                TextSize = 11,
                Font = Enum.Font.Gotham
            }, Element.Container)
            Round(Element.Main, 6)

            Element.List = New("Frame", {
                Name = "List",
                BackgroundColor3 = self.Colors.Card,
                Size = UDim2.fromOffset(120, 0),
                Position = UDim2.new(1, -128, 0, 50),
                Visible = false,
                ClipsDescendants = true
            }, Element.Container)
            Round(Element.List, 6)
            New("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, Element.List)
            New("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)}, Element.List)

            function Element:Refresh()
                for _, Child in ipairs(Element.List:GetChildren()) do
                    if Child:IsA("TextButton") then Child:Destroy() end
                end
                for _, Option in ipairs(Element.Options) do
                    local Btn = New("TextButton", {
                        Text = Option,
                        TextColor3 = self.Colors.Text,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, -8, 0, 24),
                        AutoButtonColor = false,
                        TextSize = 11,
                        Font = Enum.Font.Gotham
                    }, Element.List)
                    Round(Btn, 4)
                    Btn.Activated:Connect(function()
                        Element.Value = Option
                        Element.Main.Text = Option
                        Element.Opened = false
                        Element.List.Visible = false
                        Element.Callback(Element.Value)
                    end)
                end
            end

            Element.Main.Activated:Connect(function()
                Element.Opened = not Element.Opened
                Element.List.Visible = Element.Opened
                if Element.Opened then
                    Element.List.Size = UDim2.fromOffset(120, math.min(#Element.Options * 28, 140))
                end
            end)

            Element:Refresh()
            return Element
        end

        -- =============================================
        -- 📌 Keybind
        -- =============================================
        function Section:Keybind(Config)
            local Element = {}
            Element.Type = "Keybind"
            Element.Name = Config.Name or "Keybind"
            Element.Default = Config.Default or Enum.KeyCode.F
            Element.Callback = Config.Callback or function() end
            Element.Value = Element.Default
            Element.Capturing = false

            Element.Container = New("Frame", {
                Name = "KeybindContainer",
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundTransparency = 1
            }, Section.Body)

            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -140, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Left
            }, Element.Container)

            Element.Box = New("TextButton", {
                Name = "Box",
                Text = tostring(Element.Value):gsub("Enum.KeyCode.", ""),
                TextColor3 = self.Colors.Text,
                BackgroundColor3 = self.Colors.Off,
                Size = UDim2.fromOffset(120, 26),
                Position = UDim2.new(1, -128, 0.5, -13),
                AutoButtonColor = false,
                TextSize = 11,
                Font = Enum.Font.Gotham
            }, Element.Container)
            Round(Element.Box, 6)

            Element.Box.Activated:Connect(function()
                Element.Capturing = true
                Element.Box.Text = "กดปุ่ม..."
            end)

            UIS.InputBegan:Connect(function(Input)
                if Element.Capturing then
                    if Input.KeyCode ~= Enum.KeyCode.Unknown then
                        Element.Value = Input.KeyCode
                        Element.Box.Text = tostring(Element.Value):gsub("Enum.KeyCode.", "")
                        Element.Capturing = false
                        Element.Callback(Element.Value)
                    end
                end
            end)

            return Element
        end

        -- =============================================
        -- 📌 ColorPicker
        -- =============================================
        function Section:ColorPicker(Config)
            local Element = {}
            Element.Type = "ColorPicker"
            Element.Name = Config.Name or "ColorPicker"
            Element.Default = Config.Default or Color3.fromRGB(255, 255, 255)
            Element.Callback = Config.Callback or function() end
            Element.Value = Element.Default

            Element.Container = New("Frame", {
                Name = "ColorPickerContainer",
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundTransparency = 1
            }, Section.Body)

            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -140, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Left
            }, Element.Container)

            Element.Swatch = New("TextButton", {
                Name = "Swatch",
                BackgroundColor3 = Element.Value,
                Size = UDim2.fromOffset(26, 26),
                Position = UDim2.new(1, -40, 0.5, -13),
                AutoButtonColor = false,
                Text = ""
            }, Element.Container)
            Round(Element.Swatch, 6)

            return Element
        end
-- =============================================
-- 📌 ฟังก์ชันเพิ่มเติมสำหรับหน้าต่าง
-- =============================================
function MacUI:Notify(Config)
    return Notification.new(self, Config)
end

function MacUI:Dialog(Config)
    return Dialog.new(self, Config)
end

-- =============================================
-- 📌 ส่งคืนไลบรารี
-- =============================================
return MacUI
