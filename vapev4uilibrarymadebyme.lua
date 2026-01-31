-- ██╗   ██╗ █████╗ ██████╗ ███████╗    ██╗   ██╗██╗  ██╗
-- ██║   ██║██╔══██╗██╔══██╗██╔════╝    ██║   ██║██║  ██║
-- ██║   ██║███████║██████╔╝█████╗      ██║   ██║███████║
-- ╚██╗ ██╔╝██╔══██║██╔═══╝ ██╔══╝      ██║   ██║╚════██║
--  ╚████╔╝ ██║  ██║██║     ███████╗    ╚██████╔╝     ██║
--   ╚═══╝  ╚═╝  ╚═╝╚═╝     ╚══════╝     ╚═════╝      ╚═╝
--                 ELITE UI SYSTEM v4.0

local VapeUI = {}
VapeUI.__index = VapeUI

-- Services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

-- ═══════════════════════════════════════════════════════════
-- THEME CONFIGURATION
-- ═══════════════════════════════════════════════════════════

local Theme = {
    -- Primary Colors
    Background = Color3.fromRGB(12, 12, 16),
    BackgroundDark = Color3.fromRGB(8, 8, 11),
    BackgroundLight = Color3.fromRGB(18, 18, 24),
    
    -- Accent Colors
    Primary = Color3.fromRGB(100, 255, 180),  -- Neon green
    Secondary = Color3.fromRGB(70, 220, 150),
    Accent = Color3.fromRGB(120, 255, 200),
    
    -- UI Elements
    Panel = Color3.fromRGB(15, 15, 20),
    PanelHover = Color3.fromRGB(20, 20, 27),
    Border = Color3.fromRGB(35, 35, 45),
    
    -- Text
    Text = Color3.fromRGB(240, 240, 245),
    TextDim = Color3.fromRGB(160, 160, 170),
    TextDisabled = Color3.fromRGB(100, 100, 110),
    
    -- Status
    Success = Color3.fromRGB(100, 255, 180),
    Warning = Color3.fromRGB(255, 200, 100),
    Error = Color3.fromRGB(255, 100, 120),
    
    -- Transparency
    BackdropBlur = 0.3,
    PanelTransparency = 0.1,
}

-- ═══════════════════════════════════════════════════════════
-- UTILITY FUNCTIONS
-- ═══════════════════════════════════════════════════════════

local function CreateInstance(class, properties)
    local instance = Instance.new(class)
    for prop, value in pairs(properties or {}) do
        if prop ~= "Parent" then
            instance[prop] = value
        end
    end
    if properties.Parent then
        instance.Parent = properties.Parent
    end
    return instance
end

local function Tween(object, info, properties)
    local tween = TweenService:Create(object, info, properties)
    tween:Play()
    return tween
end

local function AddCorner(parent, radius)
    return CreateInstance("UICorner", {
        CornerRadius = UDim.new(0, radius or 6),
        Parent = parent
    })
end

local function AddStroke(parent, color, thickness)
    return CreateInstance("UIStroke", {
        Color = color or Theme.Border,
        Thickness = thickness or 1,
        Transparency = 0.5,
        Parent = parent
    })
end

local function AddBlur(parent, size)
    CreateInstance("ImageLabel", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/GuiImagePlaceholder.png",
        ImageTransparency = 0.8,
        ImageColor3 = Theme.Background,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.new(0, size or 20, 0, size or 20),
        Parent = parent,
        ZIndex = parent.ZIndex - 1
    })
end

-- ═══════════════════════════════════════════════════════════
-- MAIN WINDOW
-- ═══════════════════════════════════════════════════════════

function VapeUI.new(config)
    local self = setmetatable({}, VapeUI)
    
    config = config or {}
    self.Name = config.Name or "VapeUI"
    self.LoadingTitle = config.LoadingTitle or "VAPEWARE"
    self.LoadingSubtitle = config.LoadingSubtitle or "Elite Edition"
    
    self.Tabs = {}
    self.CurrentTab = nil
    self.Visible = true
    
    -- Create ScreenGui
    self.ScreenGui = CreateInstance("ScreenGui", {
        Name = "VapeUI_" .. self.Name,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = CoreGui
    })
    
    -- Main Container
    self.MainFrame = CreateInstance("Frame", {
        Name = "MainContainer",
        Size = UDim2.new(0, 900, 0, 550),
        Position = UDim2.new(0.5, -450, 0.5, -275),
        BackgroundColor3 = Theme.BackgroundDark,
        BackgroundTransparency = Theme.PanelTransparency,
        BorderSizePixel = 0,
        Parent = self.ScreenGui
    })
    
    AddCorner(self.MainFrame, 8)
    AddStroke(self.MainFrame, Theme.Border, 1)
    
    -- Top Bar
    self.TopBar = CreateInstance("Frame", {
        Name = "TopBar",
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    
    AddCorner(self.TopBar, 8)
    
    -- Title
    self.TitleLabel = CreateInstance("TextLabel", {
        Name = "Title",
        Size = UDim2.new(0, 200, 1, 0),
        Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1,
        Text = self.Name,
        TextColor3 = Theme.Primary,
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBold,
        Parent = self.TopBar
    })
    
    -- Close Button
    local closeBtn = CreateInstance("TextButton", {
        Name = "CloseButton",
        Size = UDim2.new(0, 35, 0, 35),
        Position = UDim2.new(1, -40, 0.5, -17.5),
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        Text = "×",
        TextColor3 = Theme.Text,
        TextSize = 24,
        Font = Enum.Font.GothamBold,
        Parent = self.TopBar
    })
    
    AddCorner(closeBtn, 6)
    
    closeBtn.MouseButton1Click:Connect(function()
        self:Toggle()
    end)
    
    -- Tab Container (Left Side)
    self.TabContainer = CreateInstance("Frame", {
        Name = "TabContainer",
        Size = UDim2.new(0, 140, 1, -50),
        Position = UDim2.new(0, 10, 0, 45),
        BackgroundTransparency = 1,
        Parent = self.MainFrame
    })
    
    CreateInstance("UIListLayout", {
        Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = self.TabContainer
    })
    
    -- Content Container (Right Side)
    self.ContentContainer = CreateInstance("Frame", {
        Name = "ContentContainer",
        Size = UDim2.new(1, -165, 1, -50),
        Position = UDim2.new(0, 155, 0, 45),
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    
    AddCorner(self.ContentContainer, 8)
    AddStroke(self.ContentContainer, Theme.Border, 1)
    
    -- Make draggable
    self:MakeDraggable(self.MainFrame, self.TopBar)
    
    return self
end

-- ═══════════════════════════════════════════════════════════
-- DRAGGING SYSTEM
-- ═══════════════════════════════════════════════════════════

function VapeUI:MakeDraggable(frame, dragHandle)
    local dragging = false
    local dragInput, mousePos, framePos
    
    dragHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            mousePos = input.Position
            framePos = frame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    dragHandle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - mousePos
            Tween(frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(
                    framePos.X.Scale,
                    framePos.X.Offset + delta.X,
                    framePos.Y.Scale,
                    framePos.Y.Offset + delta.Y
                )
            })
        end
    end)
end

-- ═══════════════════════════════════════════════════════════
-- TAB SYSTEM
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateTab(name)
    local tab = {
        Name = name,
        Button = nil,
        Content = nil,
        Sections = {},
        Active = false
    }
    
    -- Tab Button
    tab.Button = CreateInstance("TextButton", {
        Name = name .. "Tab",
        Size = UDim2.new(1, 0, 0, 35),
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        Text = name,
        TextColor3 = Theme.TextDim,
        TextSize = 14,
        Font = Enum.Font.GothamMedium,
        Parent = self.TabContainer
    })
    
    AddCorner(tab.Button, 6)
    
    -- Tab Content
    tab.Content = CreateInstance("ScrollingFrame", {
        Name = name .. "Content",
        Size = UDim2.new(1, -20, 1, -20),
        Position = UDim2.new(0, 10, 0, 10),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Primary,
        ScrollBarImageTransparency = 0.5,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false,
        Parent = self.ContentContainer
    })
    
    CreateInstance("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = tab.Content
    })
    
    -- Auto resize canvas
    tab.Content:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
        tab.Content.CanvasSize = UDim2.new(0, 0, 0, tab.Content.AbsoluteCanvasSize.Y + 10)
    end)
    
    -- Tab click handler
    tab.Button.MouseButton1Click:Connect(function()
        self:SwitchTab(tab)
    end)
    
    -- Hover effect
    tab.Button.MouseEnter:Connect(function()
        if not tab.Active then
            Tween(tab.Button, TweenInfo.new(0.2), {
                BackgroundColor3 = Theme.PanelHover
            })
        end
    end)
    
    tab.Button.MouseLeave:Connect(function()
        if not tab.Active then
            Tween(tab.Button, TweenInfo.new(0.2), {
                BackgroundColor3 = Theme.Panel
            })
        end
    end)
    
    table.insert(self.Tabs, tab)
    
    -- Activate first tab
    if #self.Tabs == 1 then
        self:SwitchTab(tab)
    end
    
    -- Return tab API
    return {
        CreateSection = function(_, sectionName)
            return self:CreateSection(tab, sectionName)
        end
    }
end

function VapeUI:SwitchTab(tab)
    for _, t in ipairs(self.Tabs) do
        t.Active = false
        t.Content.Visible = false
        Tween(t.Button, TweenInfo.new(0.2), {
            BackgroundColor3 = Theme.Panel,
            TextColor3 = Theme.TextDim
        })
    end
    
    tab.Active = true
    tab.Content.Visible = true
    self.CurrentTab = tab
    
    Tween(tab.Button, TweenInfo.new(0.2), {
        BackgroundColor3 = Theme.Primary,
        TextColor3 = Theme.Background
    })
end

-- ═══════════════════════════════════════════════════════════
-- SECTION SYSTEM
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateSection(tab, name)
    local section = {
        Name = name,
        Container = nil,
        Elements = {}
    }
    
    -- Section Container
    section.Container = CreateInstance("Frame", {
        Name = name .. "Section",
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Parent = tab.Content
    })
    
    AddCorner(section.Container, 6)
    
    -- Section Header
    local header = CreateInstance("TextLabel", {
        Name = "Header",
        Size = UDim2.new(1, -20, 0, 30),
        Position = UDim2.new(0, 10, 0, 5),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Theme.Primary,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBold,
        Parent = section.Container
    })
    
    -- Elements Container
    local elementsContainer = CreateInstance("Frame", {
        Name = "Elements",
        Size = UDim2.new(1, -20, 1, -40),
        Position = UDim2.new(0, 10, 0, 35),
        BackgroundTransparency = 1,
        Parent = section.Container
    })
    
    CreateInstance("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = elementsContainer
    })
    
    -- Auto resize section
    elementsContainer:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        section.Container.Size = UDim2.new(1, 0, 0, elementsContainer.AbsoluteContentSize.Y + 45)
    end)
    
    table.insert(tab.Sections, section)
    
    -- Return section API
    return {
        CreateToggle = function(_, config)
            return self:CreateToggle(elementsContainer, config)
        end,
        CreateButton = function(_, config)
            return self:CreateButton(elementsContainer, config)
        end,
        CreateSlider = function(_, config)
            return self:CreateSlider(elementsContainer, config)
        end,
        CreateTextBox = function(_, config)
            return self:CreateTextBox(elementsContainer, config)
        end,
        CreateDropdown = function(_, config)
            return self:CreateDropdown(elementsContainer, config)
        end,
        CreateLabel = function(_, text)
            return self:CreateLabel(elementsContainer, text)
        end
    }
end

-- ═══════════════════════════════════════════════════════════
-- TOGGLE ELEMENT
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateToggle(parent, config)
    config = config or {}
    local toggle = {
        Name = config.Name or "Toggle",
        Value = config.CurrentValue or false,
        Callback = config.Callback or function() end
    }
    
    -- Toggle Container
    local container = CreateInstance("Frame", {
        Name = "ToggleContainer",
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = Theme.BackgroundLight,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Parent = parent
    })
    
    AddCorner(container, 6)
    
    -- Toggle Button
    local button = CreateInstance("TextButton", {
        Name = "ToggleButton",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        Parent = container
    })
    
    -- Toggle Label
    local label = CreateInstance("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -50, 1, 0),
        Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1,
        Text = toggle.Name,
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Gotham,
        Parent = container
    })
    
    -- Toggle Switch
    local switchFrame = CreateInstance("Frame", {
        Name = "Switch",
        Size = UDim2.new(0, 40, 0, 20),
        Position = UDim2.new(1, -45, 0.5, -10),
        BackgroundColor3 = Theme.Border,
        BorderSizePixel = 0,
        Parent = container
    })
    
    AddCorner(switchFrame, 10)
    
    local switchCircle = CreateInstance("Frame", {
        Name = "Circle",
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = Theme.Text,
        BorderSizePixel = 0,
        Parent = switchFrame
    })
    
    AddCorner(switchCircle, 8)
    
    -- Toggle function
    local function SetValue(value)
        toggle.Value = value
        
        if value then
            Tween(switchFrame, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Primary})
            Tween(switchCircle, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8)})
        else
            Tween(switchFrame, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Border})
            Tween(switchCircle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8)})
        end
        
        task.spawn(function()
            pcall(toggle.Callback, value)
        end)
    end
    
    button.MouseButton1Click:Connect(function()
        SetValue(not toggle.Value)
    end)
    
    -- Hover effect
    button.MouseEnter:Connect(function()
        Tween(container, TweenInfo.new(0.2), {BackgroundTransparency = 0.3})
    end)
    
    button.MouseLeave:Connect(function()
        Tween(container, TweenInfo.new(0.2), {BackgroundTransparency = 0.5})
    end)
    
    -- Initialize
    SetValue(toggle.Value)
    
    return toggle
end

-- ═══════════════════════════════════════════════════════════
-- BUTTON ELEMENT
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateButton(parent, config)
    config = config or {}
    local button = {
        Name = config.Name or "Button",
        Callback = config.Callback or function() end
    }
    
    -- Button Container
    local container = CreateInstance("TextButton", {
        Name = "ButtonContainer",
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundColor3 = Theme.Primary,
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        Text = button.Name,
        TextColor3 = Theme.Background,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        Parent = parent
    })
    
    AddCorner(container, 6)
    
    container.MouseButton1Click:Connect(function()
        -- Click animation
        Tween(container, TweenInfo.new(0.1), {BackgroundTransparency = 0.3})
        task.wait(0.1)
        Tween(container, TweenInfo.new(0.1), {BackgroundTransparency = 0.1})
        
        task.spawn(function()
            pcall(button.Callback)
        end)
    end)
    
    -- Hover effect
    container.MouseEnter:Connect(function()
        Tween(container, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Secondary})
    end)
    
    container.MouseLeave:Connect(function()
        Tween(container, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Primary})
    end)
    
    return button
end

-- ═══════════════════════════════════════════════════════════
-- SLIDER ELEMENT
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateSlider(parent, config)
    config = config or {}
    local slider = {
        Name = config.Name or "Slider",
        Min = config.Min or 0,
        Max = config.Max or 100,
        Value = config.Default or config.Min or 0,
        Callback = config.Callback or function() end
    }
    
    -- Container
    local container = CreateInstance("Frame", {
        Name = "SliderContainer",
        Size = UDim2.new(1, 0, 0, 45),
        BackgroundColor3 = Theme.BackgroundLight,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Parent = parent
    })
    
    AddCorner(container, 6)
    
    -- Label
    local label = CreateInstance("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -60, 0, 20),
        Position = UDim2.new(0, 10, 0, 5),
        BackgroundTransparency = 1,
        Text = slider.Name,
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Gotham,
        Parent = container
    })
    
    -- Value Display
    local valueLabel = CreateInstance("TextLabel", {
        Name = "Value",
        Size = UDim2.new(0, 50, 0, 20),
        Position = UDim2.new(1, -55, 0, 5),
        BackgroundTransparency = 1,
        Text = tostring(slider.Value),
        TextColor3 = Theme.Primary,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Right,
        Font = Enum.Font.GothamBold,
        Parent = container
    })
    
    -- Slider Track
    local track = CreateInstance("Frame", {
        Name = "Track",
        Size = UDim2.new(1, -20, 0, 4),
        Position = UDim2.new(0, 10, 1, -15),
        BackgroundColor3 = Theme.Border,
        BorderSizePixel = 0,
        Parent = container
    })
    
    AddCorner(track, 2)
    
    -- Slider Fill
    local fill = CreateInstance("Frame", {
        Name = "Fill",
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = Theme.Primary,
        BorderSizePixel = 0,
        Parent = track
    })
    
    AddCorner(fill, 2)
    
    -- Slider Handle
    local handle = CreateInstance("Frame", {
        Name = "Handle",
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(0, -6, 0.5, -6),
        BackgroundColor3 = Theme.Primary,
        BorderSizePixel = 0,
        Parent = fill
    })
    
    AddCorner(handle, 6)
    
    -- Dragging logic
    local dragging = false
    
    local function UpdateSlider(input)
        local relativeX = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local value = math.floor(slider.Min + (slider.Max - slider.Min) * relativeX)
        
        slider.Value = value
        valueLabel.Text = tostring(value)
        
        Tween(fill, TweenInfo.new(0.1), {Size = UDim2.new(relativeX, 0, 1, 0)})
        
        task.spawn(function()
            pcall(slider.Callback, value)
        end)
    end
    
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            UpdateSlider(input)
        end
    end)
    
    track.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            UpdateSlider(input)
        end
    end)
    
    -- Initialize
    local initialPercent = (slider.Value - slider.Min) / (slider.Max - slider.Min)
    fill.Size = UDim2.new(initialPercent, 0, 1, 0)
    
    return slider
end

-- ═══════════════════════════════════════════════════════════
-- TEXTBOX ELEMENT
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateTextBox(parent, config)
    config = config or {}
    local textbox = {
        Name = config.Name or "TextBox",
        PlaceholderText = config.PlaceholderText or "Enter text...",
        Callback = config.Callback or function() end
    }
    
    -- Container
    local container = CreateInstance("Frame", {
        Name = "TextBoxContainer",
        Size = UDim2.new(1, 0, 0, 35),
        BackgroundColor3 = Theme.BackgroundLight,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Parent = parent
    })
    
    AddCorner(container, 6)
    
    -- TextBox
    local box = CreateInstance("TextBox", {
        Name = "TextBox",
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1,
        PlaceholderText = textbox.PlaceholderText,
        PlaceholderColor3 = Theme.TextDim,
        Text = "",
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false,
        Parent = container
    })
    
    box.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            task.spawn(function()
                pcall(textbox.Callback, box.Text)
            end)
        end
    end)
    
    -- Focus effects
    box.Focused:Connect(function()
        Tween(container, TweenInfo.new(0.2), {BackgroundTransparency = 0.2})
        AddStroke(container, Theme.Primary, 1.5)
    end)
    
    box.FocusLost:Connect(function()
        Tween(container, TweenInfo.new(0.2), {BackgroundTransparency = 0.5})
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("UIStroke") then
                child:Destroy()
            end
        end
    end)
    
    return textbox
end

-- ═══════════════════════════════════════════════════════════
-- DROPDOWN ELEMENT
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateDropdown(parent, config)
    config = config or {}
    local dropdown = {
        Name = config.Name or "Dropdown",
        Options = config.Options or {"Option 1"},
        CurrentOption = config.CurrentOption or config.Options[1],
        Callback = config.Callback or function() end,
        Open = false
    }
    
    -- Container
    local container = CreateInstance("Frame", {
        Name = "DropdownContainer",
        Size = UDim2.new(1, 0, 0, 35),
        BackgroundColor3 = Theme.BackgroundLight,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Parent = parent
    })
    
    AddCorner(container, 6)
    
    -- Display Button
    local button = CreateInstance("TextButton", {
        Name = "DropdownButton",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = dropdown.CurrentOption,
        TextColor3 = Theme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Gotham,
        Parent = container
    })
    
    CreateInstance("UIPadding", {
        PaddingLeft = UDim.new(0, 10),
        Parent = button
    })
    
    -- Arrow Icon
    local arrow = CreateInstance("TextLabel", {
        Name = "Arrow",
        Size = UDim2.new(0, 20, 1, 0),
        Position = UDim2.new(1, -25, 0, 0),
        BackgroundTransparency = 1,
        Text = "▼",
        TextColor3 = Theme.Primary,
        TextSize = 10,
        Font = Enum.Font.GothamBold,
        Parent = container
    })
    
    -- Options Container
    local optionsContainer = CreateInstance("Frame", {
        Name = "Options",
        Size = UDim2.new(1, 0, 0, 0),
        Position = UDim2.new(0, 0, 1, 5),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 10,
        Parent = container
    })
    
    AddCorner(optionsContainer, 6)
    AddStroke(optionsContainer, Theme.Border, 1)
    
    CreateInstance("UIListLayout", {
        Padding = UDim.new(0, 2),
        Parent = optionsContainer
    })
    
    -- Toggle dropdown
    button.MouseButton1Click:Connect(function()
        dropdown.Open = not dropdown.Open
        
        if dropdown.Open then
            optionsContainer.Visible = true
            Tween(arrow, TweenInfo.new(0.2), {Rotation = 180})
            Tween(optionsContainer, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, #dropdown.Options * 30 + 5)})
        else
            Tween(arrow, TweenInfo.new(0.2), {Rotation = 0})
            Tween(optionsContainer, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)})
            task.wait(0.2)
            optionsContainer.Visible = false
        end
    end)
    
    -- Create options
    for _, option in ipairs(dropdown.Options) do
        local optionButton = CreateInstance("TextButton", {
            Name = option,
            Size = UDim2.new(1, 0, 0, 28),
            BackgroundColor3 = Theme.Panel,
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            Text = option,
            TextColor3 = Theme.Text,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.Gotham,
            Parent = optionsContainer
        })
        
        CreateInstance("UIPadding", {
            PaddingLeft = UDim.new(0, 10),
            Parent = optionButton
        })
        
        AddCorner(optionButton, 4)
        
        optionButton.MouseButton1Click:Connect(function()
            dropdown.CurrentOption = option
            button.Text = option
            dropdown.Open = false
            
            Tween(arrow, TweenInfo.new(0.2), {Rotation = 0})
            Tween(optionsContainer, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)})
            task.wait(0.2)
            optionsContainer.Visible = false
            
            task.spawn(function()
                pcall(dropdown.Callback, option)
            end)
        end)
        
        optionButton.MouseEnter:Connect(function()
            Tween(optionButton, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Primary})
            Tween(optionButton, TweenInfo.new(0.2), {TextColor3 = Theme.Background})
        end)
        
        optionButton.MouseLeave:Connect(function()
            Tween(optionButton, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Panel})
            Tween(optionButton, TweenInfo.new(0.2), {TextColor3 = Theme.Text})
        end)
    end
    
    -- Update method
    function dropdown:UpdateDropdown(newOptions)
        dropdown.Options = newOptions
        
        -- Clear existing options
        for _, child in ipairs(optionsContainer:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        
        -- Recreate options (same code as above)
        for _, option in ipairs(newOptions) do
            local optionButton = CreateInstance("TextButton", {
                Name = option,
                Size = UDim2.new(1, 0, 0, 28),
                BackgroundColor3 = Theme.Panel,
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
                Text = option,
                TextColor3 = Theme.Text,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Gotham,
                Parent = optionsContainer
            })
            
            CreateInstance("UIPadding", {
                PaddingLeft = UDim.new(0, 10),
                Parent = optionButton
            })
            
            AddCorner(optionButton, 4)
            
            optionButton.MouseButton1Click:Connect(function()
                dropdown.CurrentOption = option
                button.Text = option
                dropdown.Open = false
                
                Tween(arrow, TweenInfo.new(0.2), {Rotation = 0})
                Tween(optionsContainer, TweenInfo.new(0.2), {Size = UDim2.new(1, 0, 0, 0)})
                task.wait(0.2)
                optionsContainer.Visible = false
                
                task.spawn(function()
                    pcall(dropdown.Callback, option)
                end)
            end)
            
            optionButton.MouseEnter:Connect(function()
                Tween(optionButton, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Primary})
                Tween(optionButton, TweenInfo.new(0.2), {TextColor3 = Theme.Background})
            end)
            
            optionButton.MouseLeave:Connect(function()
                Tween(optionButton, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Panel})
                Tween(optionButton, TweenInfo.new(0.2), {TextColor3 = Theme.Text})
            end)
        end
    end
    
    return dropdown
end

-- ═══════════════════════════════════════════════════════════
-- LABEL ELEMENT
-- ═══════════════════════════════════════════════════════════

function VapeUI:CreateLabel(parent, text)
    local label = {
        Text = text or "Label"
    }
    
    -- Label Container
    local container = CreateInstance("Frame", {
        Name = "LabelContainer",
        Size = UDim2.new(1, 0, 0, 25),
        BackgroundTransparency = 1,
        Parent = parent
    })
    
    -- Label Text
    local textLabel = CreateInstance("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = label.Text,
        TextColor3 = Theme.TextDim,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Gotham,
        Parent = container
    })
    
    -- Update method
    function label:UpdateLabel(newText)
        label.Text = newText
        textLabel.Text = newText
    end
    
    return label
end

-- ═══════════════════════════════════════════════════════════
-- NOTIFICATION SYSTEM
-- ═══════════════════════════════════════════════════════════

function VapeUI:Notification(title, text, duration)
    duration = duration or 3
    
    -- Notification Container
    local notif = CreateInstance("Frame", {
        Name = "Notification",
        Size = UDim2.new(0, 300, 0, 80),
        Position = UDim2.new(1, -320, 1, 100),
        BackgroundColor3 = Theme.Panel,
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        Parent = self.ScreenGui
    })
    
    AddCorner(notif, 8)
    AddStroke(notif, Theme.Primary, 2)
    
    -- Title
    CreateInstance("TextLabel", {
        Name = "Title",
        Size = UDim2.new(1, -20, 0, 25),
        Position = UDim2.new(0, 10, 0, 10),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.Primary,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBold,
        Parent = notif
    })
    
    -- Text
    CreateInstance("TextLabel", {
        Name = "Text",
        Size = UDim2.new(1, -20, 0, 35),
        Position = UDim2.new(0, 10, 0, 35),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Theme.Text,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Font = Enum.Font.Gotham,
        TextWrapped = true,
        Parent = notif
    })
    
    -- Animate in
    Tween(notif, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(1, -320, 1, -100)
    })
    
    -- Auto close
    task.delay(duration, function()
        Tween(notif, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Position = UDim2.new(1, -320, 1, 100)
        })
        task.wait(0.3)
        notif:Destroy()
    end)
end

-- ═══════════════════════════════════════════════════════════
-- UTILITY METHODS
-- ═══════════════════════════════════════════════════════════

function VapeUI:Toggle()
    self.Visible = not self.Visible
    self.MainFrame.Visible = self.Visible
end

function VapeUI:Destroy()
    self.ScreenGui:Destroy()
end

-- ═══════════════════════════════════════════════════════════
-- CREATE WINDOW WRAPPER
-- ═══════════════════════════════════════════════════════════

local VapeUILibrary = {}

function VapeUILibrary:CreateWindow(config)
    return VapeUI.new(config)
end

return VapeUILibrary
