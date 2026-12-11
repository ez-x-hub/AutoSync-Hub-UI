--[[
    MacUI
    Creator: คุณ
    GitHub: https://github.com/ชื่อโปรเจกต์ของคุณ
]]

local MacUI = {}
MacUI.__index = MacUI

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Colors = {
    Side = Color3.fromRGB(38, 38, 42),
    Main = Color3.fromRGB(28, 28, 30),
    Card = Color3.fromRGB(44, 44, 46),
    Text = Color3.fromRGB(240, 240, 245),
    Sub = Color3.fromRGB(150, 150, 158),
    Line = Color3.fromRGB(72, 72, 80),
    Accent = Color3.fromRGB(10, 132, 255),
    Off = Color3.fromRGB(80, 80, 85),
    Green = Color3.fromRGB(48, 209, 88),
    Red = Color3.fromRGB(255, 69, 58),
    Amber = Color3.fromRGB(255, 159, 10),
}

local function New(Class, Properties, Parent)
    local Object = Instance.new(Class)
    for Index, Value in pairs(Properties) do
        Object[Index] = Value
    end
    Object.Parent = Parent
    return Object
end

local function Round(Object, Radius)
    New("UICorner", {CornerRadius = UDim.new(0, Radius or 10)}, Object)
end

local function Tween(Object, Properties, Time, Style, Direction)
    local Tween = TweenService:Create(Object, TweenInfo.new(Time or 0.2, Style or Enum.EasingStyle.Quad, Direction or Enum.EasingDirection.Out), Properties)
    Tween:Play()
    return Tween
end

-- =============================================
-- 📌 สร้างหน้าต่างหลัก
-- =============================================
function MacUI.new()
    local self = setmetatable({}, MacUI)
    
    self.Gui = New("ScreenGui", {
        Name = "MacUI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, playerGui)

    self.Window = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(620, 380),
        BackgroundTransparency = 1,
        ClipsDescendants = false
    }, self.Gui)

    self.Scale = New("UIScale", {}, self.Window)
    
    self.SidePanel = New("CanvasGroup", {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 180, 1, 0),
        BackgroundColor3 = Colors.Side,
        BorderSizePixel = 0,
        Active = true
    }, self.Window)
    Round(self.SidePanel, 14)
    New("UIStroke", {Color = Color3.fromRGB(70, 70, 76), Thickness = 1}, self.SidePanel)

    self.MainPanel = New("CanvasGroup", {
        Position = UDim2.fromOffset(190, 0),
        Size = UDim2.new(0, 430, 1, 0),
        BackgroundColor3 = Colors.Main,
        BorderSizePixel = 0,
        Active = true
    }, self.Window)
    Round(self.MainPanel, 14)
    New("UIStroke", {Color = Color3.fromRGB(70, 70, 76), Thickness = 1}, self.MainPanel)

    self.TabList = New("ScrollingFrame", {
        Position = UDim2.fromOffset(8, 66),
        Size = UDim2.new(1, -16, 1, -168),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    }, self.SidePanel)
    New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, self.TabList)

    self.Tabs = {}
    self.SelectedTab = nil

    return self
end

-- =============================================
-- 📌 สร้าง Tab (แบบ WindUI)
-- =============================================
function MacUI:Tab(Options)
    local TabObject = {}
    TabObject.Title = Options.Title or "Untitled"
    TabObject.Icon = Options.Icon or ""
    TabObject.Locked = Options.Locked or false
    TabObject.Sections = {}

    TabObject.Button = New("TextButton", {
        Parent = self.TabList,
        Text = "  " .. TabObject.Icon .. "   " .. TabObject.Title,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = Colors.Accent,
        BackgroundTransparency = 1,
        TextColor3 = TabObject.Locked and Colors.Sub or Colors.Text,
        LayoutOrder = #self.Tabs + 1
    })
    Round(TabObject.Button, 8)

    TabObject.Page = New("ScrollingFrame", {
        Parent = self.MainPanel,
        Position = UDim2.fromOffset(12, 44),
        Size = UDim2.new(1, -24, 1, -54),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    })
    New("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, TabObject.Page)

    function TabObject:Select()
        if TabObject.Locked then return end
        for _, t in ipairs(self.Tabs) do
            t.Page.Visible = false
            Tween(t.Button, {BackgroundTransparency = 1})
        end
        TabObject.Page.Visible = true
        Tween(TabObject.Button, {BackgroundTransparency = 0})
        self.SelectedTab = TabObject
    end

    TabObject.Button.Activated:Connect(function()
        TabObject:Select()
    end)

    -- =============================================
    -- 📌 สร้าง Section
    -- =============================================
    function TabObject:Section(SectionOptions)
        local Section = {}
        Section.Title = SectionOptions.Title or "Untitled"
        Section.Open = SectionOptions.Open ~= nil and SectionOptions.Open or true

        Section.Frame = New("Frame", {
            Parent = TabObject.Page,
            Size = UDim2.new(1, -8, 0, 26),
            BackgroundTransparency = 1
        })

        Section.Label = New("TextLabel", {
            Parent = Section.Frame,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(100, 20),
            Text = Section.Title,
            TextSize = 12,
            TextColor3 = Section.Open and Colors.Text or Colors.Sub,
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold
        })

        Section.Container = New("Frame", {
            Parent = TabObject.Page,
            Size = UDim2.new(1, -8, 0, 0),
            BackgroundColor3 = Colors.Card,
            Visible = Section.Open
        })
        Round(Section.Container, 10)
        New("UIListLayout", {Padding = UDim.new(0, 4)}, Section.Container)

        -- Toggle
        function Section:Toggle(ToggleOptions)
            local Toggle = {}
            Toggle.Title = ToggleOptions.Title or "Toggle"
            Toggle.Default = ToggleOptions.Default or false
            Toggle.Callback = ToggleOptions.Callback or function() end

            Toggle.Frame = New("Frame", {
                Parent = Section.Container,
                Size = UDim2.new(1, -8, 0, 44),
                BackgroundTransparency = 1
            })

            Toggle.Label = New("TextLabel", {
                Parent = Toggle.Frame,
                Position = UDim2.fromOffset(14, 0),
                Size = UDim2.new(1, -140, 0, 44),
                Text = Toggle.Title,
                TextSize = 13,
                TextColor3 = Colors.Text,
                BackgroundTransparency = 1
            })

            Toggle.Switch = New("TextButton", {
                Parent = Toggle.Frame,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                Size = UDim2.fromOffset(44, 24),
                BackgroundColor3 = Toggle.Default and Colors.Green or Colors.Off
            })
            Round(Toggle.Switch, 12)

            Toggle.Knob = New("Frame", {
                Parent = Toggle.Switch,
                Size = UDim2.fromOffset(20, 20),
                Position = Toggle.Default and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2),
                BackgroundColor3 = Color3.new(1, 1, 1)
            })
            Round(Toggle.Knob, 10)

            Toggle.Value = Toggle.Default

            Toggle.Switch.Activated:Connect(function()
                Toggle.Value = not Toggle.Value
                Tween(Toggle.Switch, {BackgroundColor3 = Toggle.Value and Colors.Green or Colors.Off})
                Tween(Toggle.Knob, {Position = Toggle.Value and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2)})
                Toggle.Callback(Toggle.Value)
            end)

            return Toggle
        end

        -- Button
        function Section:Button(ButtonOptions)
            local Button = {}
            Button.Title = ButtonOptions.Title or "Button"
            Button.Callback = ButtonOptions.Callback or function() end

            Button.Frame = New("Frame", {
                Parent = Section.Container,
                Size = UDim2.new(1, -8, 0, 44),
                BackgroundTransparency = 1
            })

            Button.Label = New("TextLabel", {
                Parent = Button.Frame,
                Position = UDim2.fromOffset(14, 0),
                Size = UDim2.new(1, -140, 0, 44),
                Text = Button.Title,
                TextSize = 13,
                TextColor3 = Colors.Text,
                BackgroundTransparency = 1
            })

            Button.Object = New("TextButton", {
                Parent = Button.Frame,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                Size = UDim2.fromOffset(72, 28),
                BackgroundColor3 = Colors.Accent,
                Text = "กด",
                TextSize = 12,
                TextColor3 = Colors.Text
            })
            Round(Button.Object, 7)

            Button.Object.Activated:Connect(Button.Callback)
            return Button
        end

        table.insert(TabObject.Sections, Section)
        return Section
    end

    table.insert(self.Tabs, TabObject)
    if #self.Tabs == 1 then TabObject:Select() end
    return TabObject
end

getgenv().MacUI = MacUI
