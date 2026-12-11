--[[
    🎨 MacUI Library - FULL VERSION
    ✅ รวมทั้งหมดในไฟล์เดียว
    📅 Version: 2.0.0
    💡 API แบบ WindUI พร้อมทุกฟีเจอร์
]]

-- =============================================
-- 📌 บริการพื้นฐาน
-- =============================================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

-- =============================================
-- 📌 ธีมสี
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
        Shadow = Color3.fromRGB(20, 20, 22),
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
    }
}

-- =============================================
-- 📌 ฟังก์ชันช่วยสร้าง
-- =============================================
local function New(Class, Properties, Parent)
    local Obj = Instance.new(Class)
    for k, v in pairs(Properties) do Obj[k] = v end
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

local function Drag(Frame)
    local DragToggle, DragInput, DragStart, StartPos
    Frame.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 then
            DragToggle = true
            DragStart = Input.Position
            StartPos = Frame.Position
        end
    end)
    Frame.InputChanged:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            DragInput = Input
        end
    end)
    UIS.InputChanged:Connect(function(Input)
        if DragToggle and Input == DragInput then
            local Delta = Input.Position - DragStart
            Frame.Position = UDim2.new(StartPos.X.Scale, StartPos.X.Offset + Delta.X, StartPos.Y.Scale, StartPos.Y.Offset + Delta.Y)
        end
    end)
    Frame.InputEnded:Connect(function() DragToggle = false end)
end

-- =============================================
-- 📌 MacUI หลัก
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
    self.Size = Config.Size or {Width = 620, Height = 380}
    self.MinSize = Config.MinSize or {W = 400, H = 300}
    self.Tabs = {}
    self.SelectedTab = nil
    self.Visible = true
    self.Locked = false
    
    -- หน้าจอหลัก
    self.Gui = New("ScreenGui", {
        Name = "MacUI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, PlayerGui)
    
    -- ปุ่มเปิด/ปิด (มินิมอล)
    self.ToggleButton = New("TextButton", {
        Name = "ToggleButton",
        Text = self.Icon ~= "" and self.Icon or "☰",
        TextSize = 20,
        TextColor3 = self.Colors.Text,
        BackgroundColor3 = self.Colors.Main,
        Size = UDim2.fromOffset(52, 52),
        Position = UDim2.new(0, 16, 0.5, -26),
        AutoButtonColor = false,
        ZIndex = 1000
    }, self.Gui)
    Round(self.ToggleButton, 26)
    self.ToggleButton.Font = Enum.Font.GothamBold
    
    -- หน้าต่างหลัก
    self.WindowFrame = New("Frame", {
        Name = "WindowFrame",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(self.Size.Width, self.Size.Height),
        BackgroundTransparency = 1,
        Visible = true,
        ClipsDescendants = false
    }, self.Gui)
    
    -- เงา
    self.Shadow = New("Frame", {
        Name = "Shadow",
        BackgroundColor3 = self.Colors.Shadow,
        BackgroundTransparency = 0.5,
        Size = UDim2.new(1, 16, 1, 16),
        Position = UDim2.new(0.5, -8, 0.5, 4),
        ZIndex = -1
    }, self.WindowFrame)
    Round(self.Shadow, 16)
    
    -- แผงด้านซ้าย
    self.SidePanel = New("CanvasGroup", {
        Name = "SidePanel",
        Size = UDim2.new(0, 180, 1, 0),
        BackgroundColor3 = self.Colors.Side
    }, self.WindowFrame)
    Round(self.SidePanel, 14)
    Stroke(self.SidePanel)
    
    -- หัวเรื่องแผงซ้าย
    self.SideHeader = New("Frame", {
        Name = "SideHeader",
        Size = UDim2.new(1, 0, 0, 52),
        BackgroundTransparency = 1
    }, self.SidePanel)
    
    self.TitleLabel = New("TextLabel", {
        Name = "Title",
        Text = "  " .. self.Icon .. "  " .. self.Title,
        TextColor3 = self.Colors.Text,
        TextSize = 15,
        Font = Enum.Font.GothamBold,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(1, -24, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left
    }, self.SideHeader)
    
    -- รายการแท็บ
    self.TabList = New("ScrollingFrame", {
        Name = "TabList",
        Position = UDim2.fromOffset(8, 60),
        Size = UDim2.new(1, -16, 1, -120),
        BackgroundTransparency = 1,
        ScrollBarThickness = 3,
        ScrollBarColor3 = self.Colors.Line,
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    }, self.SidePanel)
    New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, self.TabList)
    
    -- ปุ่มด้านล่างซ้าย
    self.BottomPanel = New("Frame", {
        Name = "BottomPanel",
        Size = UDim2.new(1, 0, 0, 44),
        Position = UDim2.new(0, 0, 1, -44),
        BackgroundTransparency = 1
    }, self.SidePanel)
    
    -- แผงเนื้อหา
    self.ContentPanel = New("CanvasGroup", {
        Name = "ContentPanel",
        Position = UDim2.fromOffset(190, 0),
        Size = UDim2.new(0, self.Size.Width - 200, 1, 0),
        BackgroundColor3 = self.Colors.Main
    }, self.WindowFrame)
    Round(self.ContentPanel, 14)
    Stroke(self.ContentPanel)
    
    -- แถบด้านบนของเนื้อหา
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
    
    -- ปุ่มเปิด/ปิด การทำงาน
    self.ToggleButton.Activated:Connect(function()
        if self.Locked then return end
        self.Visible = not self.Visible
        self.WindowFrame.Visible = self.Visible
        self.ToggleButton.Text = self.Visible and (self.Icon ~= "" and self.Icon or "✕") or (self.Icon ~= "" and self.Icon or "☰")
    end)
    
    -- ทำให้ลากหน้าต่างได้
    Drag(self.WindowFrame)
    
    return self
end

-- =============================================
-- 📌 ฟังก์ชันจัดการหน้าต่าง
-- =============================================
function MacUI:Show()
    self.Visible = true
    self.WindowFrame.Visible = true
end

function MacUI:Hide()
    self.Visible = false
    self.WindowFrame.Visible = false
end

function MacUI:Lock()
    self.Locked = true
    self.WindowFrame.Active = false
end

function MacUI:Unlock()
    self.Locked = false
    self.WindowFrame.Active = true
end

function MacUI:Destroy()
    self.Gui:Destroy()
end

function MacUI:SetTheme(Name)
    self.ThemeName = Name
    self.Colors = Themes[Name]
    -- อัปเดตสีทุกอย่าง (ตัวอย่างบางส่วน)
    self.SidePanel.BackgroundColor3 = self.Colors.Side
    self.ContentPanel.BackgroundColor3 = self.Colors.Main
    self.TitleLabel.TextColor3 = self.Colors.Text
end

-- =============================================
-- 📌 สร้างแท็บ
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
    
    -- ปุ่มแท็บ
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
    
    -- พื้นที่เนื้อหาแท็บ
    Tab.Content = New("ScrollingFrame", {
        Name = "TabContent",
        Position = UDim2.fromOffset(12, 44),
        Size = UDim2.new(1, -24, 1, -54),
        BackgroundTransparency = 1,
        ScrollBarThickness = 3,
        ScrollBarColor3 = self.Colors.Line,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    }, self.ContentPanel)
    New("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}, Tab.Content)
    
    -- เลือกแท็บ
    function Tab:Select()
        if Tab.Locked then
            warn("Tab locked: " .. Tab.LockReason)
            return
        end
        for _, t in ipairs(self.Tabs) do
            t.Content.Visible = false
            Tween(t.Button, {BackgroundTransparency = 1, BackgroundColor3 = self.Colors.Side}):Play()
        end
        Tab.Content.Visible = true
        Tween(Tab.Button, {BackgroundTransparency = 0, BackgroundColor3 = self.Colors.Accent}):Play()
        self.SelectedTab = Tab
        self.TabTitle.Text = Tab.Icon ~= "" and Tab.Icon .. "  " .. Tab.Name or Tab.Name
    end
    
    Tab.Button.Activated:Connect(function() Tab:Select() end)
    
    -- ล็อก/ปลดล็อกแท็บ
    function Tab:SetLocked(State, Reason)
        Tab.Locked = State
        Tab.LockReason = Reason or ""
        Tab.Button.TextColor3 = State and self.Colors.Sub or self.Colors.Text
    end
    
    -- =============================================
    -- 📌 สร้างหมวดหมู่ (พับได้)
    -- =============================================
    function Tab:Section(Config)
        local Section = {}
        Section.Parent = Tab
        Section.Name = Config.Name or "Section"
        Section.Opened = Config.Opened ~= nil and Config.Opened or true
        Section.Elements = {}
        
        -- หัวหมวดหมู่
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
            Text = "▼",
            TextColor3 = self.Colors.Sub,
            TextSize = 10,
            Font = Enum.Font.GothamBold,
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -24, 0.5, -6),
            Size = UDim2.fromOffset(16, 12)
        }, Section.Header)
        
        -- กล่องเก็บองค์ประกอบ
        Section.Body = New("Frame", {
            Name = "SectionBody",
            BackgroundColor3 = self.Colors.Card,
            Visible = Section.Opened,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }, Tab.Content)
        Round(Section.Body, 10)
        New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, Section.Body)
        New("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, Section.Body)
        
        -- พับ/ขยาย
        function Section:Toggle()
            Section.Opened = not Section.Opened
            Section.Body.Visible = Section.Opened
            Section.Arrow.Text = Section.Opened and "▼" or "▶"
        end
        
        Section.Header.Activated:Connect(function() Section:Toggle() end)
        Section.Arrow.Text = Section.Opened and "▼" or "▶"
        
        -- =============================================
        -- 📌 1. Toggle (สวิตช์เปิดปิด)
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
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y
            }, Section.Body)
            
            Element.Label = New("TextLabel", {
                Name = "Label",
                Text = Element.Name,
                TextColor3 = self.Colors.Text,
                TextSize = 13,
                BackgroundTransparency = 1,
                Position = UDim2.new(0
