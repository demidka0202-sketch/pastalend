local requiredKey = "123"
local keyValid = false
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local HttpService = game:GetService("HttpService")

-- Цвет интерфейса по умолчанию
local InterfaceColor = Color3.fromRGB(180, 180, 255)
local CurrentTheme = "Default"
local CurrentAnimation = "Fade"

-- Темы для GUI
local Themes = {
    Default = {
        Main = Color3.fromRGB(5, 5, 8),
        Secondary = Color3.fromRGB(8, 8, 12),
        Tertiary = Color3.fromRGB(10, 10, 15),
        Accent = Color3.fromRGB(180, 180, 255),
        Text = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(140, 140, 150),
        Success = Color3.fromRGB(100, 200, 100),
        Error = Color3.fromRGB(200, 100, 100),
        Transparency = 0.1
    },
    Dark = {
        Main = Color3.fromRGB(0, 0, 0),
        Secondary = Color3.fromRGB(10, 10, 10),
        Tertiary = Color3.fromRGB(15, 15, 15),
        Accent = Color3.fromRGB(100, 100, 255),
        Text = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(150, 150, 150),
        Success = Color3.fromRGB(50, 150, 50),
        Error = Color3.fromRGB(150, 50, 50),
        Transparency = 0.15
    },
    Light = {
        Main = Color3.fromRGB(240, 240, 240),
        Secondary = Color3.fromRGB(230, 230, 230),
        Tertiary = Color3.fromRGB(220, 220, 220),
        Accent = Color3.fromRGB(100, 100, 200),
        Text = Color3.fromRGB(0, 0, 0),
        TextSecondary = Color3.fromRGB(80, 80, 80),
        Success = Color3.fromRGB(50, 150, 50),
        Error = Color3.fromRGB(150, 50, 50),
        Transparency = 0.1
    },
    Purple = {
        Main = Color3.fromRGB(20, 10, 30),
        Secondary = Color3.fromRGB(30, 20, 40),
        Tertiary = Color3.fromRGB(40, 30, 50),
        Accent = Color3.fromRGB(200, 100, 255),
        Text = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(180, 150, 200),
        Success = Color3.fromRGB(100, 200, 100),
        Error = Color3.fromRGB(200, 100, 100),
        Transparency = 0.1
    },
    Blue = {
        Main = Color3.fromRGB(0, 20, 40),
        Secondary = Color3.fromRGB(10, 30, 50),
        Tertiary = Color3.fromRGB(20, 40, 60),
        Accent = Color3.fromRGB(100, 200, 255),
        Text = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(150, 180, 200),
        Success = Color3.fromRGB(100, 200, 100),
        Error = Color3.fromRGB(200, 100, 100),
        Transparency = 0.1
    },
    Red = {
        Main = Color3.fromRGB(40, 0, 0),
        Secondary = Color3.fromRGB(50, 10, 10),
        Tertiary = Color3.fromRGB(60, 20, 20),
        Accent = Color3.fromRGB(255, 100, 100),
        Text = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(200, 150, 150),
        Success = Color3.fromRGB(100, 200, 100),
        Error = Color3.fromRGB(200, 100, 100),
        Transparency = 0.1
    },
    Green = {
        Main = Color3.fromRGB(0, 20, 0),
        Secondary = Color3.fromRGB(10, 30, 10),
        Tertiary = Color3.fromRGB(20, 40, 20),
        Accent = Color3.fromRGB(100, 255, 100),
        Text = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(150, 200, 150),
        Success = Color3.fromRGB(100, 200, 100),
        Error = Color3.fromRGB(200, 100, 100),
        Transparency = 0.1
    }
}

-- Типы анимаций
local AnimationTypes = {
    "Fade",
    "Slide",
    "Scale",
    "Bounce",
    "Rotate"
}

-- Функция для получения текущей темы
function GetTheme()
    return Themes[CurrentTheme] or Themes.Default
end

-- Функция для применения темы к элементу
function ApplyTheme(element, themeKey)
    local theme = GetTheme()
    if themeKey == "Main" then
        element.BackgroundColor3 = theme.Main
    elseif themeKey == "Secondary" then
        element.BackgroundColor3 = theme.Secondary
    elseif themeKey == "Tertiary" then
        element.BackgroundColor3 = theme.Tertiary
    elseif themeKey == "Accent" then
        element.BackgroundColor3 = theme.Accent
    end
    element.BackgroundTransparency = theme.Transparency
end

-- Приветственное сообщение с ником игрока
print("========================================")
print("    Crack v1.2.1 - WELCOME!    ")
print("========================================")
print("-> Loading Crack Project...")
print("-> Player: " .. (LocalPlayer and LocalPlayer.Name or "Unknown"))
print("-> User ID: " .. (LocalPlayer and LocalPlayer.UserId or "Unknown"))
print("-> Discord: fluga23")
print("-> Key Required: 123")
print("-> Created by fluga23")
print("========================================")

-- Создаем заставку Crack с ником
local SplashGui = Instance.new("ScreenGui")
SplashGui.Name = "SplashGui"
SplashGui.Parent = CoreGui
SplashGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SplashGui.Enabled = true
SplashGui.ResetOnSpawn = false

local SplashFrame = Instance.new("Frame")
SplashFrame.Name = "SplashFrame"
SplashFrame.Size = UDim2.new(1, 0, 1, 0)
SplashFrame.Position = UDim2.new(0, 0, 0, 0)
SplashFrame.BackgroundColor3 = Themes.Default.Main
SplashFrame.BackgroundTransparency = Themes.Default.Transparency
SplashFrame.BorderSizePixel = 0
SplashFrame.Parent = SplashGui

local SplashText = Instance.new("TextLabel")
SplashText.Name = "SplashText"
SplashText.Size = UDim2.new(1, 0, 0, 100)
SplashText.Position = UDim2.new(0, 0, 0.4, -50)
SplashText.BackgroundTransparency = 1
SplashText.TextColor3 = Themes.Default.Accent
SplashText.Text = "Crack"
SplashText.Font = Enum.Font.SourceSansBold
SplashText.TextSize = 70
SplashText.TextTransparency = 0
SplashText.Parent = SplashFrame

local SplashVersion = Instance.new("TextLabel")
SplashVersion.Name = "SplashVersion"
SplashVersion.Size = UDim2.new(1, 0, 0, 30)
SplashVersion.Position = UDim2.new(0, 0, 0.48, -15)
SplashVersion.BackgroundTransparency = 1
SplashVersion.TextColor3 = Color3.fromRGB(255, 215, 0)
SplashVersion.Text = "v1.2.1 | discord.gg/fluga23"
SplashVersion.Font = Enum.Font.SourceSans
SplashVersion.TextSize = 30
SplashVersion.TextTransparency = 0
SplashVersion.Parent = SplashFrame

local SplashSubText = Instance.new("TextLabel")
SplashSubText.Name = "SplashSubText"
SplashSubText.Size = UDim2.new(1, 0, 0, 40)
SplashSubText.Position = UDim2.new(0, 0, 0.55, -20)
SplashSubText.BackgroundTransparency = 1
SplashSubText.TextColor3 = Themes.Default.Text
SplashSubText.Text = "Welcome, " .. (LocalPlayer and LocalPlayer.Name or "Player")
SplashSubText.Font = Enum.Font.SourceSans
SplashSubText.TextSize = 30
SplashSubText.TextTransparency = 0
SplashSubText.Parent = SplashFrame

-- Анимация заставки
task.spawn(function()
    for i = 0, 1, 0.05 do
        SplashText.TextTransparency = 1 - i
        SplashText.TextSize = 50 + (i * 20)
        SplashVersion.TextTransparency = 1 - i
        SplashSubText.TextTransparency = 1 - i
        task.wait(0.02)
    end
    
    task.wait(1.5)
    
    for i = 0, 1, 0.05 do
        SplashText.TextTransparency = i
        SplashVersion.TextTransparency = i
        SplashSubText.TextTransparency = i
        SplashText.TextSize = 70 - (i * 20)
        task.wait(0.02)
    end
    
    SplashGui:Destroy()
    showKeyGui()
end)

function showKeyGui()
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "KeySystem"
KeyGui.Parent = CoreGui
KeyGui.Enabled = true
KeyGui.ResetOnSpawn = false

local KeyFrame = Instance.new("Frame")
KeyFrame.Name = "KeyFrame"
KeyFrame.Size = UDim2.new(0, 350, 0, 200)
KeyFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
KeyFrame.BackgroundColor3 = Themes.Default.Secondary
KeyFrame.BackgroundTransparency = Themes.Default.Transparency
KeyFrame.BorderSizePixel = 0
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = KeyGui

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 8)
KeyCorner.Parent = KeyFrame

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 50)
KeyTitle.BackgroundColor3 = Themes.Default.Tertiary
KeyTitle.BackgroundTransparency = Themes.Default.Transparency
KeyTitle.TextColor3 = Themes.Default.Accent
KeyTitle.Text = "Crack v1.2.1"
KeyTitle.Font = Enum.Font.SourceSansBold
KeyTitle.TextSize = 24
KeyTitle.Parent = KeyFrame

local KeyTitleCorner = Instance.new("UICorner")
KeyTitleCorner.CornerRadius = UDim.new(0, 8)
KeyTitleCorner.Parent = KeyTitle

local KeySubTitle = Instance.new("TextLabel")
KeySubTitle.Size = UDim2.new(1, 0, 0, 30)
KeySubTitle.Position = UDim2.new(0, 0, 0, 50)
KeySubTitle.BackgroundTransparency = 1
KeySubTitle.TextColor3 = Themes.Default.TextSecondary
KeySubTitle.Text = "Enter License Key"
KeySubTitle.Font = Enum.Font.SourceSans
KeySubTitle.TextSize = 18
KeySubTitle.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.8, 0, 0, 40)
KeyBox.Position = UDim2.new(0.1, 0, 0.5, -10)
KeyBox.BackgroundColor3 = Themes.Default.Tertiary
KeyBox.BackgroundTransparency = Themes.Default.Transparency
KeyBox.TextColor3 = Themes.Default.Text
KeyBox.PlaceholderColor3 = Themes.Default.TextSecondary
KeyBox.PlaceholderText = "Enter Key"
KeyBox.Font = Enum.Font.SourceSans
KeyBox.TextSize = 18
KeyBox.Text = ""
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = KeyFrame

local KeyBoxCorner = Instance.new("UICorner")
KeyBoxCorner.CornerRadius = UDim.new(0, 6)
KeyBoxCorner.Parent = KeyBox

local KeyButton = Instance.new("TextButton")
KeyButton.Size = UDim2.new(0.8, 0, 0, 40)
KeyButton.Position = UDim2.new(0.1, 0, 0.75, -10)
KeyButton.BackgroundColor3 = Themes.Default.Accent
KeyButton.BackgroundTransparency = Themes.Default.Transparency
KeyButton.TextColor3 = Themes.Default.Text
KeyButton.Text = "VERIFY KEY"
KeyButton.Font = Enum.Font.SourceSansBold
KeyButton.TextSize = 18
KeyButton.Parent = KeyFrame

local KeyButtonCorner = Instance.new("UICorner")
KeyButtonCorner.CornerRadius = UDim.new(0, 6)
KeyButtonCorner.Parent = KeyButton

local KeyStatus = Instance.new("TextLabel")
KeyStatus.Size = UDim2.new(1, 0, 0, 25)
KeyStatus.Position = UDim2.new(0, 0, 0.9, 0)
KeyStatus.BackgroundTransparency = 1
KeyStatus.TextColor3 = Themes.Default.Error
KeyStatus.Text = ""
KeyStatus.Font = Enum.Font.SourceSans
KeyStatus.TextSize = 16
KeyStatus.Parent = KeyFrame

KeyButton.MouseButton1Click:Connect(function()
    if KeyBox.Text == requiredKey then
        keyValid = true
        KeyGui:Destroy()
        loadMainGUI()
    else
        KeyStatus.Text = "Invalid Key!"
        KeyBox.Text = ""
    end
end)

KeyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed and KeyBox.Text == requiredKey then
        keyValid = true
        KeyGui:Destroy()
        loadMainGUI()
    elseif enterPressed then
        KeyStatus.Text = "Invalid Key!"
        KeyBox.Text = ""
    end
end)
end

-- ============== NOTIFICATION SYSTEM ==============
local NotificationService = {}
NotificationService.Notifications = {}
NotificationService.MaxNotifications = 5
NotificationService.NotificationHeight = 70
NotificationService.Spacing = 5

function NotificationService:CreateNotification(title, text, duration, color)
    local notifGui = Instance.new("ScreenGui")
    notifGui.Name = "CrackNotifications"
    notifGui.Parent = CoreGui
    notifGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    notifGui.Enabled = true
    notifGui.ResetOnSpawn = false
    
    local theme = GetTheme()
    
    local notifFrame = Instance.new("Frame")
    notifFrame.Name = "Notification"
    notifFrame.Size = UDim2.new(0, 350, 0, 60)
    notifFrame.Position = UDim2.new(1, -370, 1, -70)
    notifFrame.BackgroundColor3 = theme.Tertiary
    notifFrame.BackgroundTransparency = theme.Transparency
    notifFrame.BorderSizePixel = 0
    notifFrame.ClipsDescendants = true
    notifFrame.Parent = notifGui
    
    local notifCorner = Instance.new("UICorner")
    notifCorner.CornerRadius = UDim.new(0, 8)
    notifCorner.Parent = notifFrame
    
    local accentLine = Instance.new("Frame")
    accentLine.Name = "AccentLine"
    accentLine.Size = UDim2.new(1, 0, 0, 2)
    accentLine.BackgroundColor3 = color or theme.Accent
    accentLine.BorderSizePixel = 0
    accentLine.Parent = notifFrame
    
    local iconFrame = Instance.new("Frame")
    iconFrame.Name = "IconFrame"
    iconFrame.Size = UDim2.new(0, 30, 0, 30)
    iconFrame.Position = UDim2.new(0, 10, 0.5, -15)
    iconFrame.BackgroundColor3 = color or theme.Accent
    iconFrame.BackgroundTransparency = 0.3
    iconFrame.BorderSizePixel = 0
    iconFrame.Parent = notifFrame
    
    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(0, 6)
    iconCorner.Parent = iconFrame
    
    local iconLabel = Instance.new("TextLabel")
    iconLabel.Size = UDim2.new(1, 0, 1, 0)
    iconLabel.BackgroundTransparency = 1
    iconLabel.TextColor3 = theme.Text
    iconLabel.Text = "!"
    iconLabel.Font = Enum.Font.SourceSansBold
    iconLabel.TextSize = 20
    iconLabel.Parent = iconFrame
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "Title"
    titleLabel.Size = UDim2.new(1, -60, 0, 22)
    titleLabel.Position = UDim2.new(0, 50, 0, 8)
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextColor3 = theme.Text
    titleLabel.Text = title
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.TextSize = 16
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = notifFrame
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Name = "Text"
    textLabel.Size = UDim2.new(1, -60, 0, 18)
    textLabel.Position = UDim2.new(0, 50, 0, 30)
    textLabel.BackgroundTransparency = 1
    textLabel.TextColor3 = theme.TextSecondary
    textLabel.Text = text
    textLabel.Font = Enum.Font.SourceSans
    textLabel.TextSize = 14
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.Parent = notifFrame
    
    local progressBar = Instance.new("Frame")
    progressBar.Name = "ProgressBar"
    progressBar.Size = UDim2.new(1, 0, 0, 2)
    progressBar.Position = UDim2.new(0, 0, 1, -2)
    progressBar.BackgroundColor3 = color or theme.Accent
    progressBar.BorderSizePixel = 0
    progressBar.Parent = notifFrame
    
    notifFrame.Position = UDim2.new(1, -370, 1, 10)
    notifFrame.BackgroundTransparency = 1
    accentLine.BackgroundTransparency = 1
    iconFrame.BackgroundTransparency = 1
    iconLabel.TextTransparency = 1
    titleLabel.TextTransparency = 1
    textLabel.TextTransparency = 1
    
    TweenService:Create(notifFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(1, -370, 1, -70),
        BackgroundTransparency = theme.Transparency
    }):Play()
    
    TweenService:Create(accentLine, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
    TweenService:Create(iconFrame, TweenInfo.new(0.3), {BackgroundTransparency = 0.3}):Play()
    TweenService:Create(iconLabel, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
    TweenService:Create(titleLabel, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
    TweenService:Create(textLabel, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
    
    progressBar.Size = UDim2.new(1, 0, 0, 2)
    TweenService:Create(progressBar, TweenInfo.new(duration or 3, Enum.EasingStyle.Linear), {
        Size = UDim2.new(0, 0, 0, 2)
    }):Play()
    
    task.wait(duration or 3)
    
    TweenService:Create(notifFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Position = UDim2.new(1, -370, 1, 10),
        BackgroundTransparency = 1
    }):Play()
    
    TweenService:Create(accentLine, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    TweenService:Create(iconFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    TweenService:Create(iconLabel, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TweenService:Create(titleLabel, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    TweenService:Create(textLabel, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
    
    task.wait(0.3)
    notifGui:Destroy()
end

function Notify(title, text, duration, color)
    task.spawn(function()
        NotificationService:CreateNotification(title, text, duration, color)
    end)
end

-- ============== ГЛОБАЛЬНЫЕ ПЕРЕМЕННЫЕ ==============
-- Visuals
FpsBoostEnabled = false
OptimizerEnabled = false
FullBrightEnabled = false
InvisibleEnabled = false
ShinyEnabled = false
OriginalMaterials = {}
OriginalTransparency = {}

-- ESP
ESPEnabled = false
ESPTeamColor = Color3.fromRGB(0, 200, 255)
ESPEnemyColor = Color3.fromRGB(255, 80, 80)
ESPTeamCheck = false
ESPObjects = {}

-- Target HUD
TargetHudEnabled = true
TargetFov = 30
TargetHudColor = InterfaceColor
TargetHudFrame = nil

-- Watermark
WatermarkEnabled = true
WatermarkFrame = nil
WatermarkText = nil

-- Flight System
FlightEnabled = false
FlightSpeed = 50
FlightMode = "Normal"
FlightBodyGyro = nil
FlightBodyVelocity = nil
FlightSmoothness = 0.5
flightModes = {"Normal", "Fast", "Smooth"}
FlightKey = Enum.KeyCode.Space
FlightKeyName = "Space"

-- Infinite Jump
InfiniteJumpEnabled = false
InfiniteJumpPower = 50
InfiniteJumpCooldown = 0
InfiniteJumpLastTime = 0
InfiniteJumpConnection = nil
InfiniteJumpKey = Enum.KeyCode.LeftControl
InfiniteJumpKeyName = "LeftControl"

-- Trails
TrailsEnabled = false
TrailColor = InterfaceColor
TrailLength = 10
TrailWidth = 1
TrailTransparency = 0.3
TrailType = "Line"
TrailAttachment = "HumanoidRootPart"
TrailPoints = {}
trailTypes = {"Line", "Dots", "Wave", "Spiral", "Double", "Glow", "Rainbow", "Fire", "Ice", "Lightning", "Shadow", "Plasma", "Magic", "Crystal"}
trailAttachments = {"HumanoidRootPart", "Head", "Torso"}

-- Rings
RingsEnabled = false
RingsColor = InterfaceColor
RingsCount = 1
RingsRadius = 5
RingsWidth = 0.3
RingsSpeed = 1
RingsHeight = 0
RingsTransparency = 0.3
RingsGlow = 3
RingsType = "Circle"
RingsColorMode = "Single"
RingsRainbowSpeed = 0.1
RingsShape = "Cylinder"
Rings = {}

ringTypes = {
    "Circle", "Spiral", "Double", "Triple", "Quad", "Wave", "Helix", "Cube", "Pyramid", 
    "Star", "Heart", "Infinity", "Torus", "Cone", "Sphere", "Diamond", "Cross", "X", 
    "Plus", "Ring of Fire", "Ice Ring", "Lightning Ring", "Magic Circle", "Portal", 
    "Black Hole", "Galaxy", "Aura", "Halo", "Shield", "Barrier", "Crystal", "Flower", 
    "Butterfly", "Dragon", "Phoenix", "Angel", "Demon", "Skull", "Bat", "Spider", "Web", 
    "Rainbow Ring", "Neon Pulse", "Energy Field", "Plasma", "Vortex", "Quantum", "Mystic", 
    "Ethereal", "Cosmic", "Starlight", "Moonlight", "Sunlight", "Aurora Borealis", "Nebula Ring", 
    "Supernova", "Pulsar", "Blacklight", "UV Ring", "Laser Ring", "Hologram", "Emerald", 
    "Emerald Crown", "Emerald Spiral", "Emerald Wave", "Emerald Heart", "Crystal Grid", 
    "Dodecahedron", "Icosahedron", "Octahedron", "Tetrahedron", "Fibonacci", "Golden Ratio", 
    "Mandala", "Yin Yang", "Tree of Life", "Pentagram", "Hexagram", "Septagram", "Octagram", 
    "Nonagram", "Flower of Life", "Sri Yantra", "Metatron's Cube", "Platonic Solids", 
    "Rainbow Spiral", "Neon Grid", "Laser Grid", "Holographic", "Prism", "Emerald Tablet", 
    "Emerald Flame", "Emerald Storm", "Emerald Dream", "Emerald Night", "Blood Ring", 
    "Soul Ring", "Death Ring", "Life Ring", "Time Ring", "Space Ring", "Reality Ring", 
    "Mind Ring", "Power Ring", "Speed Ring", "Magic Ring", "Chaos Ring", "Order Ring", 
    "Light Ring", "Dark Ring", "Holy Ring", "Unholy Ring", "Nature Ring", "Technology Ring"
}

ringColorModes = {
    "Single", "Rainbow", "Pulse", "Wave", "Random", "Neon", "Pastel", "Fire", "Ice", 
    "Electric", "Cosmic", "Mystic", "Emerald", "Aurora", "Sunset", "Midnight", "Blood", 
    "Royal", "Ocean", "Forest", "Desert", "Arctic", "Volcano", "Storm"
}

ringShapes = {"Cylinder", "Ball", "Block", "Wedge", "Sphere", "Cone", "Pyramid", "Ring"}

-- Aimbot
AimbotEnabled = false
AimbotFov = 90
AimbotFovVisible = true
AimbotFovColor = InterfaceColor
AimbotSmoothness = 5
AimbotPrediction = 0.1
AimbotPredictionMode = "Basic"
AimbotPredictionModes = {"Basic", "Advanced"}
AimbotHitpart = "Head"
AimbotTeamCheck = false
AimbotVisibleCheck = true
AimbotKey = Enum.UserInputType.MouseButton2
AimbotKeyName = "Right Click"
AimbotAutoFire = false
AimbotAutoFireMode = "Normal"
AimbotAutoFireModes = {"Normal", "Rapid", "Burst"}
AimbotFireDelay = 0.1
AimbotBurstCount = 3
AimbotBurstDelay = 0.05
AimbotTriggerDelay = 0.01
AimbotLastFire = 0
AimbotFovCircle = nil
AimbotCurrentTarget = nil
aimbotParts = {"Head", "Torso", "HumanoidRootPart"}

-- Speed System
SpeedEnabled = false
SpeedBaseSpeed = 16
SpeedBoostSpeed = 32
SpeedMode = "Hold"
SpeedModes = {"Hold", "Toggle", "Timed"}
SpeedKey = Enum.KeyCode.X
SpeedKeyName = "X"
SpeedDuration = 0.5
SpeedCooldown = 1
SpeedActive = false
SpeedLastTime = 0

-- Particles
ParticlesEnabled = false
ParticleColor = InterfaceColor
ParticleSize = 0.5
ParticleCount = 20
ParticleSpeed = 0.2
ParticleLifetime = 2
ParticleSpread = 3
ParticleHeight = 2
ParticleGlow = 2
ParticleType = "Sparkles"
particles = {}
particleTypesList = {"Sparkles", "Fire", "Ice", "Magic", "Stars", "Hearts"}
particleShapes = {"Sphere", "Block", "Cylinder"}

-- Sky Particles
SkyParticlesEnabled = false
SkyParticleColor = InterfaceColor
SkyParticleSize = 1.2
SkyParticleCount = 40
SkyParticleSpeed = 0.4
SkyParticleLifetime = 5
SkyParticleSpread = 40
SkyParticleHeight = 50
SkyParticleGlow = 3
SkyParticleType = "Stars"
skyParticles = {}
skyParticleTypesList = {"Stars", "Aurora", "Comets", "Clouds"}

-- Threads
fpsBoostThread = nil
optimizerThread = nil
espUpdateThread = nil

-- GUI State
MainFrameVisible = true
WatermarkVisible = true
TargetHudVisible = true

-- UI Elements for config updates
UIElements = {
    toggles = {},
    sliders = {},
    dropdowns = {},
    colorPickers = {},
    keyBinds = {},
    valueLabels = {},
    fills = {},
    sliderButtons = {}
}

-- ============== ESP СИСТЕМА ==============
function CreateESPForPlayer(player)
    if player == LocalPlayer then return end
    
    local character = player.Character
    if not character then
        character = player.CharacterAdded:Wait(5)
    end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "Crack_ESP_" .. player.Name
    highlight.Adornee = character
    highlight.FillColor = ESPTeamColor
    highlight.OutlineColor = ESPTeamColor
    highlight.FillTransparency = 0.3
    highlight.OutlineTransparency = 0.5
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = CoreGui
    
    ESPObjects[player] = highlight
end

function UpdateESP()
    if not ESPEnabled then
        for _, highlight in pairs(ESPObjects) do
            pcall(function() highlight:Destroy() end)
        end
        ESPObjects = {}
        return
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and not ESPObjects[player] then
            if player.Character then
                task.spawn(function()
                    CreateESPForPlayer(player)
                end)
            else
                player.CharacterAdded:Connect(function()
                    task.wait(0.5)
                    if ESPEnabled and not ESPObjects[player] then
                        task.spawn(function()
                            CreateESPForPlayer(player)
                        end)
                    end
                end)
            end
        end
    end
    
    for player, highlight in pairs(ESPObjects) do
        if player and player.Character then
            highlight.Adornee = player.Character
            
            local color = ESPTeamColor
            if ESPTeamCheck and player.Team == LocalPlayer.Team then
                color = ESPTeamColor
            else
                color = ESPEnemyColor
            end
            
            highlight.FillColor = color
            highlight.OutlineColor = color
        else
            pcall(function() highlight:Destroy() end)
            ESPObjects[player] = nil
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(0.5)
        if ESPEnabled and not ESPObjects[player] then
            task.spawn(function()
                CreateESPForPlayer(player)
            end)
        end
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    if ESPObjects[player] then
        pcall(function() ESPObjects[player]:Destroy() end)
        ESPObjects[player] = nil
    end
end)

espUpdateThread = task.spawn(function()
    while true do
        task.wait(0.12)
        UpdateESP()
    end
end)

-- ============== FLIGHT SYSTEM ==============
function EnableFlight()
    local player = LocalPlayer
    if not player or not player.Character then return end
    
    local root = player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    root.Velocity = Vector3.new(0, 0, 0)
    root.RotVelocity = Vector3.new(0, 0, 0)
    
    if FlightBodyGyro then
        FlightBodyGyro:Destroy()
    end
    FlightBodyGyro = Instance.new("BodyGyro")
    FlightBodyGyro.P = 1000
    FlightBodyGyro.D = 100
    FlightBodyGyro.MaxTorque = Vector3.new(40000, 40000, 40000)
    FlightBodyGyro.CFrame = root.CFrame
    FlightBodyGyro.Parent = root
    
    if FlightBodyVelocity then
        FlightBodyVelocity:Destroy()
    end
    FlightBodyVelocity = Instance.new("BodyVelocity")
    FlightBodyVelocity.P = 1000
    FlightBodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000)
    FlightBodyVelocity.Velocity = Vector3.new(0, 0, 0)
    FlightBodyVelocity.Parent = root
    
    FlightEnabled = true
    Notify("Flight", "Flight enabled", 2, InterfaceColor)
end

function DisableFlight()
    if FlightBodyGyro then
        FlightBodyGyro:Destroy()
        FlightBodyGyro = nil
    end
    if FlightBodyVelocity then
        FlightBodyVelocity:Destroy()
        FlightBodyVelocity = nil
    end
    FlightEnabled = false
    Notify("Flight", "Flight disabled", 2, InterfaceColor)
end

function UpdateFlight()
    if not FlightEnabled then return end
    
    local player = LocalPlayer
    if not player or not player.Character then
        DisableFlight()
        return
    end
    
    local root = player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    local moveDirection = Vector3.new(0, 0, 0)
    local camera = workspace.CurrentCamera
    
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
        moveDirection = moveDirection + camera.CFrame.LookVector
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        moveDirection = moveDirection - camera.CFrame.LookVector
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        moveDirection = moveDirection - camera.CFrame.RightVector
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        moveDirection = moveDirection + camera.CFrame.RightVector
    end
    if UserInputService:IsKeyDown(FlightKey) then
        moveDirection = moveDirection + Vector3.new(0, 1, 0)
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        moveDirection = moveDirection + Vector3.new(0, -1, 0)
    end
    
    if moveDirection.Magnitude > 0 then
        moveDirection = moveDirection.Unit
    end
    
    local speed = FlightSpeed
    if FlightMode == "Fast" then
        speed = FlightSpeed * 2
    elseif FlightMode == "Smooth" then
        speed = FlightSpeed * FlightSmoothness
        moveDirection = root.Velocity.Unit:Lerp(moveDirection, 0.1)
    end
    
    FlightBodyVelocity.Velocity = moveDirection * speed
    FlightBodyGyro.CFrame = camera.CFrame
end

-- ============== INFINITE JUMP ==============
function SetupInfiniteJump()
    if InfiniteJumpConnection then
        InfiniteJumpConnection:Disconnect()
        InfiniteJumpConnection = nil
    end
    
    InfiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
        if InfiniteJumpEnabled and UserInputService:IsKeyDown(InfiniteJumpKey) then
            local player = LocalPlayer
            if player and player.Character then
                local humanoid = player.Character:FindFirstChild("Humanoid")
                if humanoid then
                    local currentTime = tick()
                    if currentTime - InfiniteJumpLastTime >= InfiniteJumpCooldown then
                        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        InfiniteJumpLastTime = currentTime
                    end
                end
            end
        end
    end)
end

SetupInfiniteJump()

-- ============== TRAILS SYSTEM ==============
function UpdateTrail()
    if not TrailsEnabled then
        TrailPoints = {}
        return
    end
    
    local player = LocalPlayer
    if not player or not player.Character then return end
    
    local attachment = player.Character:FindFirstChild(TrailAttachment)
    if not attachment then
        attachment = player.Character:FindFirstChild("HumanoidRootPart")
    end
    
    if not attachment then return end
    
    table.insert(TrailPoints, 1, {
        Position = attachment.Position,
        Time = tick()
    })
    
    while #TrailPoints > TrailLength do
        table.remove(TrailPoints)
    end
    
    local currentTime = tick()
    for i = #TrailPoints, 1, -1 do
        if currentTime - TrailPoints[i].Time > 2 then
            table.remove(TrailPoints, i)
        end
    end
    
    local hue = (tick() * 0.5) % 1
    
    for i = 1, #TrailPoints do
        local point = TrailPoints[i]
        local nextPoint = TrailPoints[i + 1]
        
        if TrailType == "Line" and nextPoint then
            local point1 = point
            local point2 = nextPoint
            
            local distance = (point1.Position - point2.Position).Magnitude
            if distance > 0 then
                local part = Instance.new("Part")
                part.Name = "CrackTrailPart"
                part.Anchored = true
                part.CanCollide = false
                part.Material = Enum.Material.Neon
                part.Size = Vector3.new(TrailWidth, TrailWidth, distance)
                part.Transparency = TrailTransparency * (i / #TrailPoints)
                
                if TrailType == "Rainbow" then
                    part.BrickColor = BrickColor.fromHSV((hue + i * 0.1) % 1, 1, 1)
                elseif TrailType == "Fire" then
                    part.BrickColor = BrickColor.new(Color3.new(1, 0.5 + (i/#TrailPoints)*0.5, 0))
                elseif TrailType == "Ice" then
                    part.BrickColor = BrickColor.new(Color3.new(0.5, 0.8, 1))
                elseif TrailType == "Lightning" then
                    part.BrickColor = BrickColor.new(Color3.new(1, 1, 0))
                elseif TrailType == "Shadow" then
                    part.BrickColor = BrickColor.new(Color3.new(0.2, 0.2, 0.2))
                elseif TrailType == "Plasma" then
                    part.BrickColor = BrickColor.new(Color3.new(0.8, 0.2, 1))
                elseif TrailType == "Magic" then
                    part.BrickColor = BrickColor.new(Color3.new(0.5, 0, 1))
                elseif TrailType == "Crystal" then
                    part.BrickColor = BrickColor.new(Color3.new(0.2, 0.8, 0.8))
                else
                    part.BrickColor = BrickColor.new(TrailColor)
                end
                
                part.CFrame = CFrame.lookAt(point1.Position, point2.Position) * CFrame.new(0, 0, -distance/2)
                part.Parent = workspace
                
                local light = Instance.new("PointLight")
                light.Color = part.BrickColor.Color
                light.Range = TrailWidth * 5
                light.Brightness = 1
                light.Parent = part
                
                game:GetService("Debris"):AddItem(part, 0.1)
            end
            
        elseif TrailType == "Dots" then
            local part = Instance.new("Part")
            part.Name = "CrackTrailPart"
            part.Anchored = true
            part.CanCollide = false
            part.Material = Enum.Material.Neon
            part.Size = Vector3.new(TrailWidth, TrailWidth, TrailWidth)
            part.Transparency = TrailTransparency * (i / #TrailPoints)
            part.Shape = Enum.PartType.Ball
            part.CFrame = CFrame.new(point.Position)
            
            if TrailType == "Rainbow" then
                part.BrickColor = BrickColor.fromHSV((hue + i * 0.1) % 1, 1, 1)
            elseif TrailType == "Fire" then
                part.BrickColor = BrickColor.new(Color3.new(1, 0.5 + (i/#TrailPoints)*0.5, 0))
            elseif TrailType == "Ice" then
                part.BrickColor = BrickColor.new(Color3.new(0.5, 0.8, 1))
            elseif TrailType == "Lightning" then
                part.BrickColor = BrickColor.new(Color3.new(1, 1, 0))
            elseif TrailType == "Shadow" then
                part.BrickColor = BrickColor.new(Color3.new(0.2, 0.2, 0.2))
            elseif TrailType == "Plasma" then
                part.BrickColor = BrickColor.new(Color3.new(0.8, 0.2, 1))
            elseif TrailType == "Magic" then
                part.BrickColor = BrickColor.new(Color3.new(0.5, 0, 1))
            elseif TrailType == "Crystal" then
                part.BrickColor = BrickColor.new(Color3.new(0.2, 0.8, 0.8))
            else
                part.BrickColor = BrickColor.new(TrailColor)
            end
            
            part.Parent = workspace
            
            local light = Instance.new("PointLight")
            light.Color = part.BrickColor.Color
            light.Range = TrailWidth * 3
            light.Brightness = 1
            light.Parent = part
            
            game:GetService("Debris"):AddItem(part, 0.1)
            
        elseif TrailType == "Wave" and nextPoint then
            local point1 = point
            local point2 = nextPoint
            
            local distance = (point1.Position - point2.Position).Magnitude
            if distance > 0 then
                local offset = math.sin(tick() * 5 + i) * 2
                local part = Instance.new("Part")
                part.Name = "CrackTrailPart"
                part.Anchored = true
                part.CanCollide = false
                part.Material = Enum.Material.Neon
                part.Size = Vector3.new(TrailWidth, TrailWidth, distance)
                part.Transparency = TrailTransparency * (i / #TrailPoints)
                
                if TrailType == "Rainbow" then
                    part.BrickColor = BrickColor.fromHSV((hue + i * 0.1) % 1, 1, 1)
                elseif TrailType == "Fire" then
                    part.BrickColor = BrickColor.new(Color3.new(1, 0.5 + (i/#TrailPoints)*0.5, 0))
                elseif TrailType == "Ice" then
                    part.BrickColor = BrickColor.new(Color3.new(0.5, 0.8, 1))
                elseif TrailType == "Lightning" then
                    part.BrickColor = BrickColor.new(Color3.new(1, 1, 0))
                elseif TrailType == "Shadow" then
                    part.BrickColor = BrickColor.new(Color3.new(0.2, 0.2, 0.2))
                elseif TrailType == "Plasma" then
                    part.BrickColor = BrickColor.new(Color3.new(0.8, 0.2, 1))
                elseif TrailType == "Magic" then
                    part.BrickColor = BrickColor.new(Color3.new(0.5, 0, 1))
                elseif TrailType == "Crystal" then
                    part.BrickColor = BrickColor.new(Color3.new(0.2, 0.8, 0.8))
                else
                    part.BrickColor = BrickColor.new(TrailColor)
                end
                
                local midPoint = (point1.Position + point2.Position) / 2
                part.CFrame = CFrame.lookAt(midPoint + Vector3.new(offset, offset, 0), point2.Position) * CFrame.new(0, 0, -distance/2)
                part.Parent = workspace
                
                local light = Instance.new("PointLight")
                light.Color = part.BrickColor.Color
                light.Range = TrailWidth * 5
                light.Brightness = 1
                light.Parent = part
                
                game:GetService("Debris"):AddItem(part, 0.1)
            end
            
        elseif TrailType == "Spiral" and nextPoint then
            local point1 = point
            local point2 = nextPoint
            
            local distance = (point1.Position - point2.Position).Magnitude
            if distance > 0 then
                local angle = tick() * 5 + i
                local offset = Vector3.new(math.cos(angle) * 2, math.sin(angle) * 2, 0)
                local part = Instance.new("Part")
                part.Name = "CrackTrailPart"
                part.Anchored = true
                part.CanCollide = false
                part.Material = Enum.Material.Neon
                part.Size = Vector3.new(TrailWidth, TrailWidth, TrailWidth)
                part.Transparency = TrailTransparency * (i / #TrailPoints)
                part.Shape = Enum.PartType.Ball
                
                if TrailType == "Rainbow" then
                    part.BrickColor = BrickColor.fromHSV((hue + i * 0.1) % 1, 1, 1)
                elseif TrailType == "Fire" then
                    part.BrickColor = BrickColor.new(Color3.new(1, 0.5 + (i/#TrailPoints)*0.5, 0))
                elseif TrailType == "Ice" then
                    part.BrickColor = BrickColor.new(Color3.new(0.5, 0.8, 1))
                elseif TrailType == "Lightning" then
                    part.BrickColor = BrickColor.new(Color3.new(1, 1, 0))
                elseif TrailType == "Shadow" then
                    part.BrickColor = BrickColor.new(Color3.new(0.2, 0.2, 0.2))
                elseif TrailType == "Plasma" then
                    part.BrickColor = BrickColor.new(Color3.new(0.8, 0.2, 1))
                elseif TrailType == "Magic" then
                    part.BrickColor = BrickColor.new(Color3.new(0.5, 0, 1))
                elseif TrailType == "Crystal" then
                    part.BrickColor = BrickColor.new(Color3.new(0.2, 0.8, 0.8))
                else
                    part.BrickColor = BrickColor.new(TrailColor)
                end
                
                part.CFrame = CFrame.new(point1.Position + offset)
                part.Parent = workspace
                
                local light = Instance.new("PointLight")
                light.Color = part.BrickColor.Color
                light.Range = TrailWidth * 3
                light.Brightness = 1
                light.Parent = part
                
                game:GetService("Debris"):AddItem(part, 0.1)
            end
            
        elseif TrailType == "Double" and nextPoint then
            local point1 = point
            local point2 = nextPoint
            
            local distance = (point1.Position - point2.Position).Magnitude
            if distance > 0 then
                local offset1 = Vector3.new(1, 0, 0)
                local offset2 = Vector3.new(-1, 0, 0)
                
                for _, offset in pairs({offset1, offset2}) do
                    local part = Instance.new("Part")
                    part.Name = "CrackTrailPart"
                    part.Anchored = true
                    part.CanCollide = false
                    part.Material = Enum.Material.Neon
                    part.Size = Vector3.new(TrailWidth, TrailWidth, TrailWidth)
                    part.Transparency = TrailTransparency * (i / #TrailPoints)
                    part.Shape = Enum.PartType.Ball
                    
                    if TrailType == "Rainbow" then
                        part.BrickColor = BrickColor.fromHSV((hue + i * 0.1) % 1, 1, 1)
                    elseif TrailType == "Fire" then
                        part.BrickColor = BrickColor.new(Color3.new(1, 0.5 + (i/#TrailPoints)*0.5, 0))
                    elseif TrailType == "Ice" then
                        part.BrickColor = BrickColor.new(Color3.new(0.5, 0.8, 1))
                    elseif TrailType == "Lightning" then
                        part.BrickColor = BrickColor.new(Color3.new(1, 1, 0))
                    elseif TrailType == "Shadow" then
                        part.BrickColor = BrickColor.new(Color3.new(0.2, 0.2, 0.2))
                    elseif TrailType == "Plasma" then
                        part.BrickColor = BrickColor.new(Color3.new(0.8, 0.2, 1))
                    elseif TrailType == "Magic" then
                        part.BrickColor = BrickColor.new(Color3.new(0.5, 0, 1))
                    elseif TrailType == "Crystal" then
                        part.BrickColor = BrickColor.new(Color3.new(0.2, 0.8, 0.8))
                    else
                        part.BrickColor = BrickColor.new(TrailColor)
                    end
                    
                    part.CFrame = CFrame.new(point1.Position + offset)
                    part.Parent = workspace
                    
                    local light = Instance.new("PointLight")
                    light.Color = part.BrickColor.Color
                    light.Range = TrailWidth * 3
                    light.Brightness = 1
                    light.Parent = part
                    
                    game:GetService("Debris"):AddItem(part, 0.1)
                end
            end
            
        elseif TrailType == "Glow" then
            local part = Instance.new("Part")
            part.Name = "CrackTrailPart"
            part.Anchored = true
            part.CanCollide = false
            part.Material = Enum.Material.Neon
            part.Size = Vector3.new(TrailWidth * 2, TrailWidth * 2, TrailWidth * 2)
            part.Transparency = 0.5 * (i / #TrailPoints)
            part.Shape = Enum.PartType.Ball
            part.CFrame = CFrame.new(point.Position)
            
            if TrailType == "Rainbow" then
                part.BrickColor = BrickColor.fromHSV((hue + i * 0.1) % 1, 1, 1)
            elseif TrailType == "Fire" then
                part.BrickColor = BrickColor.new(Color3.new(1, 0.5 + (i/#TrailPoints)*0.5, 0))
            elseif TrailType == "Ice" then
                part.BrickColor = BrickColor.new(Color3.new(0.5, 0.8, 1))
            elseif TrailType == "Lightning" then
                part.BrickColor = BrickColor.new(Color3.new(1, 1, 0))
            elseif TrailType == "Shadow" then
                part.BrickColor = BrickColor.new(Color3.new(0.2, 0.2, 0.2))
            elseif TrailType == "Plasma" then
                part.BrickColor = BrickColor.new(Color3.new(0.8, 0.2, 1))
            elseif TrailType == "Magic" then
                part.BrickColor = BrickColor.new(Color3.new(0.5, 0, 1))
            elseif TrailType == "Crystal" then
                part.BrickColor = BrickColor.new(Color3.new(0.2, 0.8, 0.8))
            else
                part.BrickColor = BrickColor.new(TrailColor)
            end
            
            part.Parent = workspace
            
            local light = Instance.new("PointLight")
            light.Color = part.BrickColor.Color
            light.Range = TrailWidth * 8
            light.Brightness = 2
            light.Parent = part
            
            game:GetService("Debris"):AddItem(part, 0.1)
        end
    end
end

-- ============== RINGS SYSTEM ==============
function getRingColor(index, total, time)
    if RingsColorMode == "Single" then
        return RingsColor
    elseif RingsColorMode == "Rainbow" then
        local hue = (time * 0.1 + index * 0.1) % 1
        return Color3.fromHSV(hue, 1, 1)
    elseif RingsColorMode == "Pulse" then
        local pulse = (math.sin(time * 5) + 1) / 2
        return Color3.new(RingsColor.R * pulse, RingsColor.G * pulse, RingsColor.B * pulse)
    elseif RingsColorMode == "Wave" then
        local wave = (math.sin(time * 3 + index) + 1) / 2
        return Color3.new(RingsColor.R * wave, RingsColor.G * wave, RingsColor.B * wave)
    elseif RingsColorMode == "Random" then
        return Color3.new(math.random(), math.random(), math.random())
    elseif RingsColorMode == "Neon" then
        local neon = (math.sin(time * 8) * 0.5 + 0.5)
        return Color3.new(neon, neon * 0.5, 1 - neon)
    elseif RingsColorMode == "Pastel" then
        local r = 0.5 + 0.5 * math.sin(time * 2 + index)
        local g = 0.5 + 0.5 * math.sin(time * 2 + index + 2)
        local b = 0.5 + 0.5 * math.sin(time * 2 + index + 4)
        return Color3.new(r, g, b)
    elseif RingsColorMode == "Fire" then
        return Color3.new(1, 0.3 + 0.7 * math.sin(time * 10), 0)
    elseif RingsColorMode == "Ice" then
        return Color3.new(0.5 + 0.5 * math.sin(time * 5), 0.8 + 0.2 * math.sin(time * 5), 1)
    elseif RingsColorMode == "Electric" then
        return Color3.new(1, 1, 0.5 + 0.5 * math.sin(time * 20))
    elseif RingsColorMode == "Cosmic" then
        return Color3.fromHSV((time * 0.05) % 1, 0.8, 1)
    elseif RingsColorMode == "Mystic" then
        return Color3.new(0.7 + 0.3 * math.sin(time), 0.3 + 0.3 * math.sin(time + 2), 0.9 + 0.1 * math.sin(time + 4))
    elseif RingsColorMode == "Emerald" then
        return Color3.new(0.2 + 0.3 * math.sin(time), 0.8 + 0.2 * math.sin(time), 0.2 + 0.3 * math.sin(time))
    elseif RingsColorMode == "Aurora" then
        return Color3.new(0.3 + 0.7 * math.sin(time), 0.5 + 0.5 * math.sin(time + 1), 1)
    elseif RingsColorMode == "Sunset" then
        return Color3.new(1, 0.5 + 0.5 * math.sin(time), 0.2)
    elseif RingsColorMode == "Midnight" then
        return Color3.new(0.2, 0.1, 0.5 + 0.5 * math.sin(time))
    elseif RingsColorMode == "Blood" then
        return Color3.new(0.8 + 0.2 * math.sin(time), 0, 0)
    elseif RingsColorMode == "Royal" then
        return Color3.new(0.5 + 0.5 * math.sin(time), 0, 0.8 + 0.2 * math.sin(time))
    elseif RingsColorMode == "Ocean" then
        return Color3.new(0, 0.5 + 0.5 * math.sin(time), 1)
    elseif RingsColorMode == "Forest" then
        return Color3.new(0, 0.8 + 0.2 * math.sin(time), 0)
    elseif RingsColorMode == "Desert" then
        return Color3.new(0.9 + 0.1 * math.sin(time), 0.7 + 0.2 * math.sin(time), 0.4)
    elseif RingsColorMode == "Arctic" then
        return Color3.new(0.8 + 0.2 * math.sin(time), 0.9 + 0.1 * math.sin(time), 1)
    elseif RingsColorMode == "Volcano" then
        return Color3.new(1, 0.3 + 0.7 * math.sin(time), 0)
    elseif RingsColorMode == "Storm" then
        return Color3.new(0.3 + 0.2 * math.sin(time), 0.3 + 0.2 * math.sin(time), 0.5 + 0.5 * math.sin(time))
    end
    return RingsColor
end

function CreateRingElement(position, color, size, rotation)
    local part = Instance.new("Part")
    part.Name = "CrackRing"
    part.Anchored = true
    part.CanCollide = false
    part.Material = Enum.Material.Neon
    part.BrickColor = BrickColor.new(color)
    part.Transparency = RingsTransparency
    part.CFrame = CFrame.new(position) * CFrame.Angles(0, rotation or 0, 0)
    
    if RingsShape == "Cylinder" then
        part.Shape = Enum.PartType.Cylinder
        part.Size = Vector3.new(size, size, size)
    elseif RingsShape == "Ball" or RingsShape == "Sphere" then
        part.Shape = Enum.PartType.Ball
        part.Size = Vector3.new(size, size, size)
    elseif RingsShape == "Block" then
        part.Shape = Enum.PartType.Block
        part.Size = Vector3.new(size, size, size)
    elseif RingsShape == "Wedge" then
        part.Shape = Enum.PartType.Wedge
        part.Size = Vector3.new(size, size, size)
    elseif RingsShape == "Cone" then
        part.Size = Vector3.new(size, size * 1.5, size)
    elseif RingsShape == "Pyramid" then
        part.Size = Vector3.new(size, size * 1.2, size)
    elseif RingsShape == "Ring" then
        part.Size = Vector3.new(size * 2, size * 0.3, size * 2)
    end
    
    local light = Instance.new("PointLight")
    light.Color = color
    light.Range = RingsGlow
    light.Brightness = RingsGlow / 3
    light.Parent = part
    
    part.Parent = workspace
    return part
end

function UpdateRings()
    if not RingsEnabled then
        for _, ring in pairs(Rings) do
            pcall(function() ring:Destroy() end)
        end
        Rings = {}
        return
    end
    
    local player = LocalPlayer
    if not player or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
        return
    end
    
    local root = player.Character.HumanoidRootPart
    local time = tick() * RingsSpeed
    
    for _, ring in pairs(Rings) do
        pcall(function() ring:Destroy() end)
    end
    Rings = {}
    
    for i = 1, RingsCount do
        local currentColor = getRingColor(i, RingsCount, time)
        local offset = (i - RingsCount/2) * 0.8
        
        if RingsType == "Circle" then
            for j = 1, 24 do
                local angle = time + (j * 2 * math.pi / 24)
                local x = math.cos(angle) * RingsRadius
                local z = math.sin(angle) * RingsRadius
                local pos = (root.CFrame * CFrame.new(x, RingsHeight + offset, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
            end
            
        elseif RingsType == "Spiral" then
            for j = 1, 36 do
                local angle = time + (j * 2 * math.pi / 18) + i * 2
                local radius = RingsRadius * (1 - (j/36) * 0.5)
                local x = math.cos(angle) * radius
                local z = math.sin(angle) * radius
                local y = RingsHeight + math.sin(angle * 3) * 3
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
            end
            
        elseif RingsType == "Double" then
            for k = 1, 2 do
                for j = 1, 24 do
                    local angle = time + (j * 2 * math.pi / 24)
                    local x = math.cos(angle) * RingsRadius
                    local z = math.sin(angle) * RingsRadius
                    local y = RingsHeight + (k == 1 and 2 or -2) + offset
                    local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Triple" then
            for k = 1, 3 do
                for j = 1, 24 do
                    local angle = time + (j * 2 * math.pi / 24)
                    local x = math.cos(angle) * RingsRadius
                    local z = math.sin(angle) * RingsRadius
                    local y = RingsHeight + (k - 2) * 3 + offset
                    local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Quad" then
            for k = 1, 4 do
                for j = 1, 24 do
                    local angle = time + (j * 2 * math.pi / 24) + (k * math.pi/2)
                    local x = math.cos(angle) * RingsRadius
                    local z = math.sin(angle) * RingsRadius
                    local y = RingsHeight + offset
                    local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Wave" then
            for j = 1, 36 do
                local angle = time + (j * 2 * math.pi / 36)
                local x = math.cos(angle) * RingsRadius
                local z = math.sin(angle) * RingsRadius
                local y = RingsHeight + math.sin(angle * 5) * 4
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
            end
            
        elseif RingsType == "Helix" then
            for j = 1, 48 do
                local angle = time + (j * 2 * math.pi / 24)
                local x = math.cos(angle) * RingsRadius
                local z = math.sin(angle) * RingsRadius
                local y = RingsHeight + math.sin(angle * 6) * 5
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
            end
            
        elseif RingsType == "Cube" then
            local points = {
                {1,1,1}, {1,1,-1}, {1,-1,1}, {1,-1,-1},
                {-1,1,1}, {-1,1,-1}, {-1,-1,1}, {-1,-1,-1}
            }
            for _, p in pairs(points) do
                local pos = (root.CFrame * CFrame.new(p[1]*RingsRadius, RingsHeight + p[2]*RingsRadius + offset, p[3]*RingsRadius)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth))
            end
            
        elseif RingsType == "Pyramid" then
            for j = 1, 8 do
                for k = 1, i do
                    local angle = time + (j * 2 * math.pi / 8)
                    local radius = RingsRadius * (1 - k/RingsCount * 0.5)
                    local x = math.cos(angle) * radius
                    local z = math.sin(angle) * radius
                    local y = RingsHeight + k * 2 - RingsCount
                    local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Star" then
            for j = 1, 10 do
                local angle = time + (j * 2 * math.pi / 10)
                local radius = (j % 2 == 0) and RingsRadius or RingsRadius * 0.5
                local x = math.cos(angle) * radius
                local z = math.sin(angle) * radius
                local pos = (root.CFrame * CFrame.new(x, RingsHeight + offset, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
            end
            
        elseif RingsType == "Heart" then
            for j = 1, 30 do
                local t = time + (j * 2 * math.pi / 30)
                local x = 16 * math.sin(t)^3 * (RingsRadius / 15)
                local z = 13 * math.cos(t) - 5 * math.cos(2*t) - 2 * math.cos(3*t) - math.cos(4*t)
                z = z * (RingsRadius / 20)
                local y = RingsHeight + math.sin(t * 2) * 2
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, t))
            end
            
        elseif RingsType == "Infinity" then
            for j = 1, 36 do
                local t = time + (j * 2 * math.pi / 36)
                local x = math.cos(t) * RingsRadius
                local z = math.sin(2*t) * RingsRadius * 0.5
                local y = RingsHeight + math.sin(t * 3) * 2
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, t))
            end
            
        elseif RingsType == "Torus" then
            for j = 1, 36 do
                local u = time + (j * 2 * math.pi / 36)
                local v = i * 2 * math.pi / RingsCount
                local x = (RingsRadius + math.cos(v) * 2) * math.cos(u)
                local z = (RingsRadius + math.cos(v) * 2) * math.sin(u)
                local y = math.sin(v) * 2 + offset
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, u))
            end
            
        elseif RingsType == "Sphere" then
            for j = 1, 48 do
                local theta = time + (j * 2 * math.pi / 24)
                local phi = i * math.pi / RingsCount
                local x = math.sin(phi) * math.cos(theta) * RingsRadius
                local y = math.cos(phi) * RingsRadius + offset
                local z = math.sin(phi) * math.sin(theta) * RingsRadius
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, theta))
            end
            
        elseif RingsType == "Diamond" then
            for j = 1, 12 do
                local angle = time + (j * 2 * math.pi / 12)
                local x = math.cos(angle) * RingsRadius
                local z = math.sin(angle) * RingsRadius
                local y = RingsHeight + math.abs(math.sin(angle)) * 3
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
            end
            
        elseif RingsType == "Cross" then
            for j = 1, 4 do
                for k = 1, 3 do
                    local angle = time + j * math.pi/2
                    local x = math.cos(angle) * RingsRadius * (k/3)
                    local z = math.sin(angle) * RingsRadius * (k/3)
                    local pos = (root.CFrame * CFrame.new(x, RingsHeight + offset, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "X" then
            for j = 1, 4 do
                for k = 1, 3 do
                    local angle = time + j * math.pi/4
                    local x = math.cos(angle) * RingsRadius * (k/3)
                    local z = math.sin(angle) * RingsRadius * (k/3)
                    local pos = (root.CFrame * CFrame.new(x, RingsHeight + offset, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Plus" then
            for j = 1, 5 do
                local x = math.cos(time) * RingsRadius * (j/3)
                local z = math.sin(time) * RingsRadius * (j/3)
                local pos = (root.CFrame * CFrame.new(x, RingsHeight + offset, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, time))
            end
            for j = 1, 5 do
                local x = math.cos(time + math.pi) * RingsRadius * (j/3)
                local z = math.sin(time + math.pi) * RingsRadius * (j/3)
                local pos = (root.CFrame * CFrame.new(x, RingsHeight + offset, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, time))
            end
            
        elseif RingsType == "Galaxy" then
            for j = 1, 50 do
                local angle = time + (j * 2 * math.pi / 25)
                local radius = RingsRadius * (0.5 + 0.5 * math.sin(angle * 3))
                local x = math.cos(angle) * radius
                local z = math.sin(angle) * radius
                local y = RingsHeight + math.sin(angle * 5) * 2
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                local color = Color3.fromHSV((j/50 + time*0.1) % 1, 1, 1)
                table.insert(Rings, CreateRingElement(pos, color, RingsWidth, angle))
            end
            
        elseif RingsType == "Black Hole" then
            for j = 1, 40 do
                local angle = time + (j * 2 * math.pi / 20)
                local radius = RingsRadius * (j/40)
                local x = math.cos(angle) * radius
                local z = math.sin(angle) * radius
                local y = RingsHeight
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                local color = Color3.new(0.5 + 0.5 * (j/40), 0, 0.5 + 0.5 * (j/40))
                table.insert(Rings, CreateRingElement(pos, color, RingsWidth * (1 - j/40), angle))
            end
            
        elseif RingsType == "Portal" then
            for j = 1, 32 do
                local angle = time + (j * 2 * math.pi / 16)
                local radius = RingsRadius
                local x = math.cos(angle) * radius
                local z = math.sin(angle) * radius
                local y = RingsHeight + math.sin(angle * 4) * 2
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                local color = Color3.new(0.5 + 0.5 * math.sin(angle * 3), 0.2, 0.8)
                table.insert(Rings, CreateRingElement(pos, color, RingsWidth, angle))
            end
            
        elseif RingsType == "Aura" then
            for j = 1, 30 do
                local angle = time + (j * 2 * math.pi / 15)
                local radius = RingsRadius + math.sin(angle * 8) * 2
                local x = math.cos(angle) * radius
                local z = math.sin(angle) * radius
                local y = RingsHeight
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth * 0.8, angle))
            end
            
        elseif RingsType == "Crystal" then
            for j = 1, 12 do
                for k = 1, 3 do
                    local angle = time + (j * 2 * math.pi / 12)
                    local x = math.cos(angle) * RingsRadius
                    local z = math.sin(angle) * RingsRadius
                    local y = RingsHeight + k * 2 - 3
                    local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Dragon" then
            for j = 1, 30 do
                local t = time + j * 0.5
                local x = math.cos(t) * RingsRadius * (1 + 0.3 * math.sin(t * 2))
                local z = math.sin(t) * RingsRadius * (1 + 0.3 * math.sin(t * 3))
                local y = RingsHeight + math.sin(t * 4) * 3
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                local color = Color3.new(0.8, 0.2 + 0.2 * math.sin(t), 0)
                table.insert(Rings, CreateRingElement(pos, color, RingsWidth, t))
            end
            
        elseif RingsType == "Phoenix" then
            for j = 1, 30 do
                local t = time + j * 0.4
                local x = math.cos(t) * RingsRadius
                local z = math.sin(t) * RingsRadius
                local y = RingsHeight + math.abs(math.sin(t * 5)) * 5
                local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                local color = Color3.new(1, 0.5 + 0.5 * math.sin(t), 0)
                table.insert(Rings, CreateRingElement(pos, color, RingsWidth, t))
            end
            
        elseif RingsType == "Yin Yang" then
            for j = 1, 2 do
                for k = 1, 16 do
                    local angle = time + (k * 2 * math.pi / 16)
                    local x = math.cos(angle) * RingsRadius * 0.5
                    local z = math.sin(angle) * RingsRadius * 0.5
                    local offsetX = (j == 1) and RingsRadius * 0.5 or -RingsRadius * 0.5
                    local pos = (root.CFrame * CFrame.new(x + offsetX, RingsHeight, z)).Position
                    local color = (j == 1) and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
                    table.insert(Rings, CreateRingElement(pos, color, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Tree of Life" then
            for j = 1, 10 do
                local y = RingsHeight - 5 + j
                local radius = RingsRadius * (1 - j/15)
                for k = 1, 8 do
                    local angle = time + (k * 2 * math.pi / 8)
                    local x = math.cos(angle) * radius
                    local z = math.sin(angle) * radius
                    local pos = (root.CFrame * CFrame.new(x, y, z)).Position
                    table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
                end
            end
            
        elseif RingsType == "Mandala" then
            for j = 1, 8 do
                for k = 1, 8 do
                    local angle1 = time + (j * 2 * math.pi / 8)
                    local angle2 = time + (k * 2 * math.pi / 8)
                    local x = math.cos(angle1) * RingsRadius * (0.5 + 0.5 * math.cos(angle2))
                    local z = math.sin(angle1) * RingsRadius * (0.5 + 0.5 * math.sin(angle2))
                    local pos = (root.CFrame * CFrame.new(x, RingsHeight, z)).Position
                    local color = Color3.fromHSV((j/8 + k/8 + time*0.1) % 1, 1, 1)
                    table.insert(Rings, CreateRingElement(pos, color, RingsWidth, angle1))
                end
            end
            
        else
            for j = 1, 24 do
                local angle = time + (j * 2 * math.pi / 24)
                local x = math.cos(angle) * RingsRadius
                local z = math.sin(angle) * RingsRadius
                local pos = (root.CFrame * CFrame.new(x, RingsHeight + offset, z)).Position
                table.insert(Rings, CreateRingElement(pos, currentColor, RingsWidth, angle))
            end
        end
    end
end

-- ============== TARGET HUD ==============
function CreateTargetHud(screenGui)
    if TargetHudFrame then
        pcall(function() TargetHudFrame:Destroy() end)
    end
    
    local theme = GetTheme()
    
    TargetHudFrame = Instance.new("Frame")
    TargetHudFrame.Name = "TargetHud"
    TargetHudFrame.Size = UDim2.new(0, 280, 0, 150)
    TargetHudFrame.Position = UDim2.new(0.5, -140, 0, 30)
    TargetHudFrame.BackgroundColor3 = theme.Tertiary
    TargetHudFrame.BackgroundTransparency = theme.Transparency
    TargetHudFrame.BorderSizePixel = 0
    TargetHudFrame.Active = true
    TargetHudFrame.Draggable = true
    TargetHudFrame.Parent = screenGui
    TargetHudFrame.Visible = TargetHudVisible
    
    local HudCorner = Instance.new("UICorner")
    HudCorner.CornerRadius = UDim.new(0, 8)
    HudCorner.Parent = TargetHudFrame
    
    local AccentLine = Instance.new("Frame")
    AccentLine.Name = "AccentLine"
    AccentLine.Size = UDim2.new(1, 0, 0, 2)
    AccentLine.BackgroundColor3 = TargetHudColor
    AccentLine.BorderSizePixel = 0
    AccentLine.Parent = TargetHudFrame
    
    local PlayerIcon = Instance.new("ImageLabel")
    PlayerIcon.Name = "PlayerIcon"
    PlayerIcon.Size = UDim2.new(0, 45, 0, 45)
    PlayerIcon.Position = UDim2.new(0, 10, 0, 12)
    PlayerIcon.BackgroundColor3 = theme.Tertiary
    PlayerIcon.BackgroundTransparency = 0
    PlayerIcon.BorderSizePixel = 0
    PlayerIcon.Image = "rbxassetid://14799621448"
    PlayerIcon.ScaleType = Enum.ScaleType.Fit
    PlayerIcon.Parent = TargetHudFrame
    
    local IconCorner = Instance.new("UICorner")
    IconCorner.CornerRadius = UDim.new(0, 6)
    IconCorner.Parent = PlayerIcon
    
    local TargetName = Instance.new("TextLabel")
    TargetName.Name = "TargetName"
    TargetName.Size = UDim2.new(0, 180, 0, 20)
    TargetName.Position = UDim2.new(0, 65, 0, 12)
    TargetName.BackgroundTransparency = 1
    TargetName.TextColor3 = theme.Text
    TargetName.Text = "Target: None"
    TargetName.Font = Enum.Font.SourceSansBold
    TargetName.TextSize = 16
    TargetName.TextXAlignment = Enum.TextXAlignment.Left
    TargetName.Parent = TargetHudFrame
    
    local TargetDisplayName = Instance.new("TextLabel")
    TargetDisplayName.Name = "TargetDisplayName"
    TargetDisplayName.Size = UDim2.new(0, 180, 0, 16)
    TargetDisplayName.Position = UDim2.new(0, 65, 0, 32)
    TargetDisplayName.BackgroundTransparency = 1
    TargetDisplayName.TextColor3 = theme.TextSecondary
    TargetDisplayName.Text = "Display: None"
    TargetDisplayName.Font = Enum.Font.SourceSans
    TargetDisplayName.TextSize = 13
    TargetDisplayName.TextXAlignment = Enum.TextXAlignment.Left
    TargetDisplayName.Parent = TargetHudFrame
    
    local HpFrame = Instance.new("Frame")
    HpFrame.Name = "HpFrame"
    HpFrame.Size = UDim2.new(0, 180, 0, 14)
    HpFrame.Position = UDim2.new(0, 65, 0, 52)
    HpFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    HpFrame.BorderSizePixel = 0
    HpFrame.Parent = TargetHudFrame
    
    local HpCorner = Instance.new("UICorner")
    HpCorner.CornerRadius = UDim.new(0, 4)
    HpCorner.Parent = HpFrame
    
    local HpFill = Instance.new("Frame")
    HpFill.Name = "HpFill"
    HpFill.Size = UDim2.new(0, 0, 1, 0)
    HpFill.BackgroundColor3 = TargetHudColor
    HpFill.BorderSizePixel = 0
    HpFill.Parent = HpFrame
    
    local HpFillCorner = Instance.new("UICorner")
    HpFillCorner.CornerRadius = UDim.new(0, 4)
    HpFillCorner.Parent = HpFill
    
    local HpText = Instance.new("TextLabel")
    HpText.Name = "HpText"
    HpText.Size = UDim2.new(1, 0, 1, 0)
    HpText.BackgroundTransparency = 1
    HpText.TextColor3 = theme.Text
    HpText.Text = "HP: 0/0"
    HpText.Font = Enum.Font.SourceSans
    HpText.TextSize = 11
    HpText.Parent = HpFrame
    
    local ArmorFrame = Instance.new("Frame")
    ArmorFrame.Name = "ArmorFrame"
    ArmorFrame.Size = UDim2.new(0, 180, 0, 10)
    ArmorFrame.Position = UDim2.new(0, 65, 0, 70)
    ArmorFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    ArmorFrame.BorderSizePixel = 0
    ArmorFrame.Parent = TargetHudFrame
    
    local ArmorCorner = Instance.new("UICorner")
    ArmorCorner.CornerRadius = UDim.new(0, 4)
    ArmorCorner.Parent = ArmorFrame
    
    local ArmorFill = Instance.new("Frame")
    ArmorFill.Name = "ArmorFill"
    ArmorFill.Size = UDim2.new(0, 0, 1, 0)
    ArmorFill.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
    ArmorFill.BorderSizePixel = 0
    ArmorFill.Parent = ArmorFrame
    
    local ArmorFillCorner = Instance.new("UICorner")
    ArmorFillCorner.CornerRadius = UDim.new(0, 4)
    ArmorFillCorner.Parent = ArmorFill
    
    local ArmorText = Instance.new("TextLabel")
    ArmorText.Name = "ArmorText"
    ArmorText.Size = UDim2.new(1, 0, 1, 0)
    ArmorText.BackgroundTransparency = 1
    ArmorText.TextColor3 = theme.TextSecondary
    ArmorText.Text = "ARMOR: 0"
    ArmorText.Font = Enum.Font.SourceSans
    ArmorText.TextSize = 10
    ArmorText.Parent = ArmorFrame
    
    local TargetDistance = Instance.new("TextLabel")
    TargetDistance.Name = "TargetDistance"
    TargetDistance.Size = UDim2.new(0, 180, 0, 16)
    TargetDistance.Position = UDim2.new(0, 65, 0, 84)
    TargetDistance.BackgroundTransparency = 1
    TargetDistance.TextColor3 = theme.TextSecondary
    TargetDistance.Text = "Distance: 0 studs"
    TargetDistance.Font = Enum.Font.SourceSans
    TargetDistance.TextSize = 12
    TargetDistance.TextXAlignment = Enum.TextXAlignment.Left
    TargetDistance.Parent = TargetHudFrame
    
    local TargetPosition = Instance.new("TextLabel")
    TargetPosition.Name = "TargetPosition"
    TargetPosition.Size = UDim2.new(0, 180, 0, 14)
    TargetPosition.Position = UDim2.new(0, 65, 0, 100)
    TargetPosition.BackgroundTransparency = 1
    TargetPosition.TextColor3 = Color3.fromRGB(100, 100, 110)
    TargetPosition.Text = "X:0 Y:0 Z:0"
    TargetPosition.Font = Enum.Font.SourceSans
    TargetPosition.TextSize = 11
    TargetPosition.TextXAlignment = Enum.TextXAlignment.Left
    TargetPosition.Parent = TargetHudFrame
    
    return TargetHudFrame
end

function UpdateTargetHud()
    if not TargetHudEnabled or not TargetHudFrame then
        if TargetHudFrame then
            TargetHudFrame.Visible = false
        end
        return
    end
    
    local camera = workspace.CurrentCamera
    local viewportSize = camera.ViewportSize
    local centerPos = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
    
    local closestPlayer = nil
    local closestDistance = TargetFov
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= LocalPlayer and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local root = otherPlayer.Character.HumanoidRootPart
            local screenPos, onScreen = camera:WorldToViewportPoint(root.Position)
            
            if onScreen then
                local targetPos = Vector2.new(screenPos.X, screenPos.Y)
                local distance = (centerPos - targetPos).Magnitude
                
                if distance < closestDistance then
                    local ray = Ray.new(camera.CFrame.Position, (root.Position - camera.CFrame.Position).Unit * 1000)
                    local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character})
                    
                    if not hit or hit:IsDescendantOf(otherPlayer.Character) then
                        closestDistance = distance
                        closestPlayer = otherPlayer
                    end
                end
            end
        end
    end
    
    if closestPlayer then
        TargetHudFrame.Visible = true
        
        local humanoid = closestPlayer.Character:FindFirstChild("Humanoid")
        local root = closestPlayer.Character:FindFirstChild("HumanoidRootPart")
        
        if humanoid and root and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            TargetHudFrame.TargetName.Text = "Target: " .. closestPlayer.Name
            TargetHudFrame.TargetDisplayName.Text = "Display: " .. (closestPlayer.DisplayName or closestPlayer.Name)
            
            local hpPercent = humanoid.Health / humanoid.MaxHealth
            local hpWidth = math.max(0, math.min(180, 180 * hpPercent))
            TargetHudFrame.HpFrame.HpFill.Size = UDim2.new(0, hpWidth, 1, 0)
            
            TargetHudFrame.HpFrame.HpText.Text = string.format("HP: %d/%d", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth))
            
            local armorValue = 0
            if closestPlayer.Character:FindFirstChild("ForceField") then
                armorValue = 100
            elseif closestPlayer.Character:FindFirstChild("Shield") then
                armorValue = 50
            end
            
            local armorWidth = math.max(0, math.min(180, 180 * (armorValue / 100)))
            TargetHudFrame.ArmorFrame.ArmorFill.Size = UDim2.new(0, armorWidth, 1, 0)
            TargetHudFrame.ArmorFrame.ArmorText.Text = "ARMOR: " .. armorValue
            
            local distance = (root.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
            TargetHudFrame.TargetDistance.Text = "Distance: " .. math.floor(distance) .. " studs"
            
            local pos = root.Position
            TargetHudFrame.TargetPosition.Text = string.format("X:%.0f Y:%.0f Z:%.0f", pos.X, pos.Y, pos.Z)
        end
    else
        TargetHudFrame.Visible = false
    end
end

-- ============== WATERMARK ==============
function CreateWatermark(screenGui)
    if WatermarkFrame then
        pcall(function() WatermarkFrame:Destroy() end)
    end
    
    local theme = GetTheme()
    
    WatermarkFrame = Instance.new("Frame")
    WatermarkFrame.Name = "Watermark"
    WatermarkFrame.Size = UDim2.new(0, 400, 0, 35)
    WatermarkFrame.Position = UDim2.new(0, 10, 1, -45)
    WatermarkFrame.BackgroundColor3 = theme.Tertiary
    WatermarkFrame.BackgroundTransparency = theme.Transparency
    WatermarkFrame.BorderSizePixel = 0
    WatermarkFrame.Active = true
    WatermarkFrame.Draggable = true
    WatermarkFrame.Parent = screenGui
    WatermarkFrame.ZIndex = 10
    WatermarkFrame.Visible = WatermarkVisible
    
    local WatermarkCorner = Instance.new("UICorner")
    WatermarkCorner.CornerRadius = UDim.new(0, 8)
    WatermarkCorner.Parent = WatermarkFrame
    
    local WatermarkAccent = Instance.new("Frame")
    WatermarkAccent.Size = UDim2.new(1, 0, 0, 1)
    WatermarkAccent.BackgroundColor3 = theme.Accent
    WatermarkAccent.BorderSizePixel = 0
    WatermarkAccent.Parent = WatermarkFrame
    
    local WatermarkLogo = Instance.new("ImageLabel")
    WatermarkLogo.Size = UDim2.new(0, 25, 0, 25)
    WatermarkLogo.Position = UDim2.new(0, 5, 0.5, -12.5)
    WatermarkLogo.BackgroundTransparency = 1
    WatermarkLogo.Image = "rbxassetid://14799621448"
    WatermarkLogo.ScaleType = Enum.ScaleType.Fit
    WatermarkLogo.Parent = WatermarkFrame
    
    WatermarkText = Instance.new("TextLabel")
    WatermarkText.Name = "WatermarkText"
    WatermarkText.Size = UDim2.new(1, -40, 1, 0)
    WatermarkText.Position = UDim2.new(0, 35, 0, 0)
    WatermarkText.BackgroundTransparency = 1
    WatermarkText.TextColor3 = theme.Text
    WatermarkText.RichText = true
    WatermarkText.Font = Enum.Font.SourceSans
    WatermarkText.TextSize = 15
    WatermarkText.TextXAlignment = Enum.TextXAlignment.Left
    WatermarkText.Parent = WatermarkFrame
    
    return WatermarkFrame
end

function UpdateWatermark()
    if not WatermarkEnabled or not WatermarkFrame then
        if WatermarkFrame then
            WatermarkFrame.Visible = false
        end
        return
    end
    
    WatermarkFrame.Visible = true
    
    local fps = math.floor(1 / RunService.RenderStepped:Wait())
    local timeString = os.date("%H:%M:%S")
    
    WatermarkText.Text = string.format(
        "<font color='#B4B4FF'>Crack</font> v1.2.1 | discord.gg/fluga23 | <font color='#FFD700'>%s</font> | FPS: %d | %s",
        LocalPlayer.Name,
        fps,
        timeString
    )
end

-- ============== AIMBOT SYSTEM ==============
function CreateAimbotFovCircle(screenGui)
    if AimbotFovCircle then
        pcall(function() AimbotFovCircle:Destroy() end)
    end
    
    AimbotFovCircle = Instance.new("Frame")
    AimbotFovCircle.Name = "AimbotFovCircle"
    AimbotFovCircle.Size = UDim2.new(0, AimbotFov * 2, 0, AimbotFov * 2)
    AimbotFovCircle.Position = UDim2.new(0.5, -AimbotFov, 0.5, -AimbotFov)
    AimbotFovCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    AimbotFovCircle.BackgroundTransparency = 0.9
    AimbotFovCircle.BorderSizePixel = 1
    AimbotFovCircle.BorderColor3 = AimbotFovColor
    AimbotFovCircle.Active = false
    AimbotFovCircle.Draggable = false
    AimbotFovCircle.Parent = screenGui
    AimbotFovCircle.ZIndex = 5
    
    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = AimbotFovCircle
    
    return AimbotFovCircle
end

function getClosestTarget()
    local camera = workspace.CurrentCamera
    local viewportSize = camera.ViewportSize
    local centerPos = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
    
    local closestTarget = nil
    local closestDistance = AimbotFov
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= LocalPlayer and otherPlayer.Character and otherPlayer.Character:FindFirstChild("Humanoid") then
            local humanoid = otherPlayer.Character.Humanoid
            if humanoid.Health > 0 then
                if AimbotTeamCheck and otherPlayer.Team == LocalPlayer.Team then
                    continue
                end
                
                local targetPart = otherPlayer.Character:FindFirstChild(AimbotHitpart) or otherPlayer.Character:FindFirstChild("Head") or otherPlayer.Character:FindFirstChild("HumanoidRootPart")
                if targetPart then
                    local screenPos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
                    
                    if onScreen then
                        local targetPos = Vector2.new(screenPos.X, screenPos.Y)
                        local distance = (centerPos - targetPos).Magnitude
                        
                        if distance < closestDistance then
                            if AimbotVisibleCheck then
                                local ray = Ray.new(camera.CFrame.Position, (targetPart.Position - camera.CFrame.Position).Unit * 1000)
                                local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character})
                                
                                if hit and not hit:IsDescendantOf(otherPlayer.Character) then
                                    continue
                                end
                            end
                            
                            closestDistance = distance
                            local velocity = otherPlayer.Character.HumanoidRootPart and otherPlayer.Character.HumanoidRootPart.Velocity or Vector3.new(0,0,0)
                            
                            local predictedPos = targetPart.Position
                            if AimbotPredictionMode == "Basic" then
                                predictedPos = targetPart.Position + velocity * AimbotPrediction
                            elseif AimbotPredictionMode == "Advanced" then
                                local distance3D = (targetPart.Position - camera.CFrame.Position).Magnitude
                                predictedPos = targetPart.Position + velocity * AimbotPrediction * (distance3D / 100)
                            end
                            
                            closestTarget = {
                                Player = otherPlayer, 
                                Part = targetPart, 
                                Velocity = velocity,
                                PredictedPos = predictedPos
                            }
                        end
                    end
                end
            end
        end
    end
    
    return closestTarget
end

-- ============== SPEED SYSTEM ==============
function UpdateSpeed()
    if not SpeedEnabled then
        if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = SpeedBaseSpeed
        end
        SpeedActive = false
        return
    end
    
    local player = LocalPlayer
    if not player or not player.Character then return end
    
    local humanoid = player.Character:FindFirstChild("Humanoid")
    if not humanoid then return end
    
    local currentTime = tick()
    local keyPressed = UserInputService:IsKeyDown(SpeedKey)
    
    if SpeedMode == "Hold" then
        if keyPressed then
            SpeedActive = true
            humanoid.WalkSpeed = SpeedBoostSpeed
        else
            SpeedActive = false
            humanoid.WalkSpeed = SpeedBaseSpeed
        end
        
    elseif SpeedMode == "Toggle" then
        if keyPressed and currentTime - SpeedLastTime > 0.3 then
            SpeedActive = not SpeedActive
            SpeedLastTime = currentTime
        end
        
        if SpeedActive then
            humanoid.WalkSpeed = SpeedBoostSpeed
        else
            humanoid.WalkSpeed = SpeedBaseSpeed
        end
        
    elseif SpeedMode == "Timed" then
        if keyPressed and currentTime - SpeedLastTime > SpeedCooldown then
            SpeedActive = true
            SpeedLastTime = currentTime
            task.spawn(function()
                task.wait(SpeedDuration)
                SpeedActive = false
            end)
        end
        
        if SpeedActive then
            humanoid.WalkSpeed = SpeedBoostSpeed
        else
            humanoid.WalkSpeed = SpeedBaseSpeed
        end
    end
end

-- ============== ФУНКЦИЯ ДЛЯ ОБНОВЛЕНИЯ ВСЕХ ЭЛЕМЕНТОВ UI ==============
function UpdateAllUIElements()
    local theme = GetTheme()
    
    -- Обновляем все зарегистрированные тумблеры
    for name, data in pairs(UIElements.toggles) do
        if data.switchKnob and data.toggleSwitch then
            local enabled = false
            
            -- Определяем состояние в зависимости от имени тумблера
            if name == "FPS Boost" then
                enabled = FpsBoostEnabled
            elseif name == "FullBright" then
                enabled = FullBrightEnabled
            elseif name == "Shadow Mode" then
                enabled = InvisibleEnabled
            elseif name == "Shiny Mode" then
                enabled = ShinyEnabled
            elseif name == "Enable ESP" then
                enabled = ESPEnabled
            elseif name == "Team Check" then
                enabled = ESPTeamCheck
            elseif name == "Enable Watermark" then
                enabled = WatermarkEnabled
            elseif name == "Target Hud" then
                enabled = TargetHudEnabled
            elseif name == "GUI Visible" then
                enabled = MainFrameVisible
            elseif name == "Enable Flight" then
                enabled = FlightEnabled
            elseif name == "Infinite Jump" then
                enabled = InfiniteJumpEnabled
            elseif name == "Enable Trails" then
                enabled = TrailsEnabled
            elseif name == "Enable Rings" then
                enabled = RingsEnabled
            elseif name == "Show FOV" then
                enabled = AimbotFovVisible
            elseif name == "Team Check Aimbot" then
                enabled = AimbotTeamCheck
            elseif name == "Visible Check" then
                enabled = AimbotVisibleCheck
            elseif name == "Auto Fire" then
                enabled = AimbotAutoFire
            elseif name == "Enable Speed Boost" then
                enabled = SpeedEnabled
            elseif name == "Enable Particles" then
                enabled = ParticlesEnabled
            elseif name == "Enable Sky Particles" then
                enabled = SkyParticlesEnabled
            elseif name == "Optimizer" then
                enabled = OptimizerEnabled
            end
            
            local goalPos = enabled and UDim2.new(0, 22, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
            local goalColor = enabled and theme.Accent or Color3.fromRGB(180, 180, 180)
            local goalBg = enabled and theme.Accent or Color3.fromRGB(30, 30, 40)
            
            data.switchKnob.Position = goalPos
            data.switchKnob.BackgroundColor3 = goalColor
            data.toggleSwitch.BackgroundColor3 = goalBg
        end
    end
    
    -- Обновляем все зарегистрированные слайдеры
    for name, data in pairs(UIElements.sliders) do
        if data.valueLabel and data.fill and data.sliderButton then
            local value = data.value
            local min = data.min
            local max = data.max
            local percent = (value - min) / (max - min)
            
            data.valueLabel.Text = tostring(value) .. (data.suffix or "")
            data.fill.Size = UDim2.new(percent, 0, 1, 0)
            data.sliderButton.Position = UDim2.new(percent, -8, 0.5, -8)
        end
    end
    
    -- Обновляем все зарегистрированные дропдауны
    for name, data in pairs(UIElements.dropdowns) do
        if data.button then
            data.button.Text = data.options[data.currentIndex]
        end
    end
    
    -- Обновляем все зарегистрированные цветовые пикеры
    for name, data in pairs(UIElements.colorPickers) do
        if data.display then
            data.display.BackgroundColor3 = data.color
        end
    end
    
    -- Обновляем все зарегистрированные кнопки биндов
    for name, data in pairs(UIElements.keyBinds) do
        if data.button then
            data.button.Text = data.keyName
        end
    end
    
    -- Обновляем FOV круг
    if AimbotFovCircle then
        AimbotFovCircle.Size = UDim2.new(0, AimbotFov * 2, 0, AimbotFov * 2)
        AimbotFovCircle.Position = UDim2.new(0.5, -AimbotFov, 0.5, -AimbotFov)
        AimbotFovCircle.BorderColor3 = AimbotFovColor
        AimbotFovCircle.Visible = AimbotFovVisible
    end
    
    -- Обновляем TargetHud
    if TargetHudFrame then
        TargetHudFrame.AccentLine.BackgroundColor3 = TargetHudColor
        TargetHudFrame.HpFrame.HpFill.BackgroundColor3 = TargetHudColor
    end
    
    -- Обновляем ESP
    UpdateESP()
    
    -- Обновляем тему
    SetTheme(CurrentTheme)
end

-- ============== CONFIG SYSTEM (ИСПРАВЛЕННАЯ) ==============
ConfigSystem = {}
ConfigSystem.Configs = {}
ConfigSystem.ConfigFolder = "CrackConfigs/"
ConfigSystem.UIElements = UIElements

ConfigSystem.canSave = (writefile ~= nil) or (syn and syn.write)
ConfigSystem.canLoad = (readfile ~= nil) or (syn and syn.read)
ConfigSystem.canList = (listfiles ~= nil) or (syn and syn.list)
ConfigSystem.canDelete = (delfile ~= nil) or (syn and syn.delete)

function ConfigSystem:createFolder()
    if makefolder then
        pcall(function()
            makefolder(self.ConfigFolder)
        end)
    end
end

ConfigSystem:createFolder()

function ConfigSystem:registerToggle(name, switchKnob, toggleSwitch)
    self.UIElements.toggles[name] = {
        switchKnob = switchKnob,
        toggleSwitch = toggleSwitch
    }
end

function ConfigSystem:registerSlider(name, valueLabel, fill, sliderButton, value, min, max, suffix)
    self.UIElements.sliders[name] = {
        valueLabel = valueLabel,
        fill = fill,
        sliderButton = sliderButton,
        value = value,
        min = min,
        max = max,
        suffix = suffix
    }
end

function ConfigSystem:registerDropdown(name, button, options, currentIndex)
    self.UIElements.dropdowns[name] = {
        button = button,
        options = options,
        currentIndex = currentIndex
    }
end

function ConfigSystem:registerColorPicker(name, display, color)
    self.UIElements.colorPickers[name] = {
        display = display,
        color = color
    }
end

function ConfigSystem:registerKeyBind(name, button, keyName)
    self.UIElements.keyBinds[name] = {
        button = button,
        keyName = keyName
    }
end

function ConfigSystem:updateSliderValue(name, newValue)
    if self.UIElements.sliders[name] then
        self.UIElements.sliders[name].value = newValue
    end
end

function ConfigSystem:updateDropdownIndex(name, newIndex)
    if self.UIElements.dropdowns[name] then
        self.UIElements.dropdowns[name].currentIndex = newIndex
    end
end

function ConfigSystem:updateColorPicker(name, newColor)
    if self.UIElements.colorPickers[name] then
        self.UIElements.colorPickers[name].color = newColor
    end
end

function ConfigSystem:updateKeyBind(name, newKeyName)
    if self.UIElements.keyBinds[name] then
        self.UIElements.keyBinds[name].keyName = newKeyName
    end
end

function ConfigSystem:updateUIFromConfig()
    -- Обновляем все элементы UI
    UpdateAllUIElements()
    
    Notify("Config", "UI updated from config", 1.5, InterfaceColor)
end

function ConfigSystem:getConfigs()
    if not self.canList then return {} end
    
    local files = {}
    local success = pcall(function()
        local list = listfiles(self.ConfigFolder)
        for _, file in pairs(list) do
            if file:sub(-4) == ".cfg" then
                local name = file:gsub(self.ConfigFolder, ""):gsub(".cfg", "")
                table.insert(files, name)
            end
        end
    end)
    
    return files
end

function ConfigSystem:saveConfig(name)
    if not self.canSave then return false end
    
    local config = {
        Name = name,
        Date = os.date("%Y-%m-%d %H:%M:%S"),
        
        FpsBoostEnabled = FpsBoostEnabled,
        FullBrightEnabled = FullBrightEnabled,
        InvisibleEnabled = InvisibleEnabled,
        ShinyEnabled = ShinyEnabled,
        
        ESPEnabled = ESPEnabled,
        ESPTeamColor = {ESPTeamColor.R, ESPTeamColor.G, ESPTeamColor.B},
        ESPEnemyColor = {ESPEnemyColor.R, ESPEnemyColor.G, ESPEnemyColor.B},
        ESPTeamCheck = ESPTeamCheck,
        
        TargetHudEnabled = TargetHudEnabled,
        TargetFov = TargetFov,
        TargetHudColor = {TargetHudColor.R, TargetHudColor.G, TargetHudColor.B},
        
        WatermarkEnabled = WatermarkEnabled,
        
        FlightEnabled = FlightEnabled,
        FlightSpeed = FlightSpeed,
        FlightMode = FlightMode,
        FlightSmoothness = FlightSmoothness,
        FlightKeyName = FlightKeyName,
        
        InfiniteJumpEnabled = InfiniteJumpEnabled,
        InfiniteJumpPower = InfiniteJumpPower,
        InfiniteJumpCooldown = InfiniteJumpCooldown,
        InfiniteJumpKeyName = InfiniteJumpKeyName,
        
        TrailsEnabled = TrailsEnabled,
        TrailColor = {TrailColor.R, TrailColor.G, TrailColor.B},
        TrailLength = TrailLength,
        TrailWidth = TrailWidth,
        TrailTransparency = TrailTransparency,
        TrailType = TrailType,
        TrailAttachment = TrailAttachment,
        
        RingsEnabled = RingsEnabled,
        RingsColor = {RingsColor.R, RingsColor.G, RingsColor.B},
        RingsCount = RingsCount,
        RingsRadius = RingsRadius,
        RingsWidth = RingsWidth,
        RingsSpeed = RingsSpeed,
        RingsHeight = RingsHeight,
        RingsTransparency = RingsTransparency,
        RingsGlow = RingsGlow,
        RingsType = RingsType,
        RingsColorMode = RingsColorMode,
        RingsRainbowSpeed = RingsRainbowSpeed,
        RingsShape = RingsShape,
        
        AimbotEnabled = AimbotEnabled,
        AimbotFov = AimbotFov,
        AimbotFovVisible = AimbotFovVisible,
        AimbotFovColor = {AimbotFovColor.R, AimbotFovColor.G, AimbotFovColor.B},
        AimbotSmoothness = AimbotSmoothness,
        AimbotPrediction = AimbotPrediction,
        AimbotPredictionMode = AimbotPredictionMode,
        AimbotHitpart = AimbotHitpart,
        AimbotTeamCheck = AimbotTeamCheck,
        AimbotVisibleCheck = AimbotVisibleCheck,
        AimbotAutoFire = AimbotAutoFire,
        AimbotAutoFireMode = AimbotAutoFireMode,
        AimbotFireDelay = AimbotFireDelay,
        AimbotBurstCount = AimbotBurstCount,
        AimbotBurstDelay = AimbotBurstDelay,
        AimbotKeyName = AimbotKeyName,
        
        SpeedEnabled = SpeedEnabled,
        SpeedBaseSpeed = SpeedBaseSpeed,
        SpeedBoostSpeed = SpeedBoostSpeed,
        SpeedMode = SpeedMode,
        SpeedKeyName = SpeedKeyName,
        SpeedDuration = SpeedDuration,
        SpeedCooldown = SpeedCooldown,
        
        ParticlesEnabled = ParticlesEnabled,
        ParticleColor = {ParticleColor.R, ParticleColor.G, ParticleColor.B},
        ParticleSize = ParticleSize,
        ParticleCount = ParticleCount,
        ParticleSpeed = ParticleSpeed,
        ParticleLifetime = ParticleLifetime,
        ParticleSpread = ParticleSpread,
        ParticleHeight = ParticleHeight,
        ParticleGlow = ParticleGlow,
        ParticleType = ParticleType,
        
        SkyParticlesEnabled = SkyParticlesEnabled,
        SkyParticleColor = {SkyParticleColor.R, SkyParticleColor.G, SkyParticleColor.B},
        SkyParticleSize = SkyParticleSize,
        SkyParticleCount = SkyParticleCount,
        SkyParticleSpeed = SkyParticleSpeed,
        SkyParticleLifetime = SkyParticleLifetime,
        SkyParticleSpread = SkyParticleSpread,
        SkyParticleHeight = SkyParticleHeight,
        SkyParticleGlow = SkyParticleGlow,
        SkyParticleType = SkyParticleType,
        
        CurrentTheme = CurrentTheme,
        CurrentAnimation = CurrentAnimation,
    }
    
    local success = pcall(function()
        writefile(self.ConfigFolder .. name .. ".cfg", HttpService:JSONEncode(config))
    end)
    
    if success then
        Notify("Config", "Config saved: " .. name, 2, InterfaceColor)
    end
    
    return success
end

function ConfigSystem:loadConfig(name)
    if not self.canLoad then return false end
    
    local success, data = pcall(function()
        local content = readfile(self.ConfigFolder .. name .. ".cfg")
        return HttpService:JSONDecode(content)
    end)
    
    if not success then return false end
    
    local config = data
    
    FpsBoostEnabled = config.FpsBoostEnabled or false
    FullBrightEnabled = config.FullBrightEnabled or false
    InvisibleEnabled = config.InvisibleEnabled or false
    ShinyEnabled = config.ShinyEnabled or false
    
    ESPEnabled = config.ESPEnabled or false
    if config.ESPTeamColor then
        ESPTeamColor = Color3.new(config.ESPTeamColor[1], config.ESPTeamColor[2], config.ESPTeamColor[3])
    end
    if config.ESPEnemyColor then
        ESPEnemyColor = Color3.new(config.ESPEnemyColor[1], config.ESPEnemyColor[2], config.ESPEnemyColor[3])
    end
    ESPTeamCheck = config.ESPTeamCheck or false
    
    TargetHudEnabled = config.TargetHudEnabled or true
    TargetFov = config.TargetFov or 30
    if config.TargetHudColor then
        TargetHudColor = Color3.new(config.TargetHudColor[1], config.TargetHudColor[2], config.TargetHudColor[3])
    end
    
    WatermarkEnabled = config.WatermarkEnabled or true
    
    FlightEnabled = config.FlightEnabled or false
    FlightSpeed = config.FlightSpeed or 50
    FlightMode = config.FlightMode or "Normal"
    FlightSmoothness = config.FlightSmoothness or 0.5
    FlightKeyName = config.FlightKeyName or "Space"
    
    InfiniteJumpEnabled = config.InfiniteJumpEnabled or false
    InfiniteJumpPower = config.InfiniteJumpPower or 50
    InfiniteJumpCooldown = config.InfiniteJumpCooldown or 0
    InfiniteJumpKeyName = config.InfiniteJumpKeyName or "LeftControl"
    
    TrailsEnabled = config.TrailsEnabled or false
    if config.TrailColor then
        TrailColor = Color3.new(config.TrailColor[1], config.TrailColor[2], config.TrailColor[3])
    end
    TrailLength = config.TrailLength or 10
    TrailWidth = config.TrailWidth or 1
    TrailTransparency = config.TrailTransparency or 0.3
    TrailType = config.TrailType or "Line"
    TrailAttachment = config.TrailAttachment or "HumanoidRootPart"
    
    RingsEnabled = config.RingsEnabled or false
    if config.RingsColor then
        RingsColor = Color3.new(config.RingsColor[1], config.RingsColor[2], config.RingsColor[3])
    end
    RingsCount = config.RingsCount or 1
    RingsRadius = config.RingsRadius or 5
    RingsWidth = config.RingsWidth or 0.3
    RingsSpeed = config.RingsSpeed or 1
    RingsHeight = config.RingsHeight or 0
    RingsTransparency = config.RingsTransparency or 0.3
    RingsGlow = config.RingsGlow or 3
    RingsType = config.RingsType or "Circle"
    RingsColorMode = config.RingsColorMode or "Single"
    RingsRainbowSpeed = config.RingsRainbowSpeed or 0.1
    RingsShape = config.RingsShape or "Cylinder"
    
    AimbotEnabled = config.AimbotEnabled or false
    AimbotFov = config.AimbotFov or 90
    AimbotFovVisible = config.AimbotFovVisible or true
    if config.AimbotFovColor then
        AimbotFovColor = Color3.new(config.AimbotFovColor[1], config.AimbotFovColor[2], config.AimbotFovColor[3])
    end
    AimbotSmoothness = config.AimbotSmoothness or 5
    AimbotPrediction = config.AimbotPrediction or 0.1
    AimbotPredictionMode = config.AimbotPredictionMode or "Basic"
    AimbotHitpart = config.AimbotHitpart or "Head"
    AimbotTeamCheck = config.AimbotTeamCheck or false
    AimbotVisibleCheck = config.AimbotVisibleCheck or true
    AimbotAutoFire = config.AimbotAutoFire or false
    AimbotAutoFireMode = config.AimbotAutoFireMode or "Normal"
    AimbotFireDelay = config.AimbotFireDelay or 0.1
    AimbotBurstCount = config.AimbotBurstCount or 3
    AimbotBurstDelay = config.AimbotBurstDelay or 0.05
    AimbotKeyName = config.AimbotKeyName or "Right Click"
    
    SpeedEnabled = config.SpeedEnabled or false
    SpeedBaseSpeed = config.SpeedBaseSpeed or 16
    SpeedBoostSpeed = config.SpeedBoostSpeed or 32
    SpeedMode = config.SpeedMode or "Hold"
    SpeedKeyName = config.SpeedKeyName or "X"
    SpeedDuration = config.SpeedDuration or 0.5
    SpeedCooldown = config.SpeedCooldown or 1
    
    ParticlesEnabled = config.ParticlesEnabled or false
    if config.ParticleColor then
        ParticleColor = Color3.new(config.ParticleColor[1], config.ParticleColor[2], config.ParticleColor[3])
    end
    ParticleSize = config.ParticleSize or 0.5
    ParticleCount = config.ParticleCount or 20
    ParticleSpeed = config.ParticleSpeed or 0.2
    ParticleLifetime = config.ParticleLifetime or 2
    ParticleSpread = config.ParticleSpread or 3
    ParticleHeight = config.ParticleHeight or 2
    ParticleGlow = config.ParticleGlow or 2
    ParticleType = config.ParticleType or "Sparkles"
    
    SkyParticlesEnabled = config.SkyParticlesEnabled or false
    if config.SkyParticleColor then
        SkyParticleColor = Color3.new(config.SkyParticleColor[1], config.SkyParticleColor[2], config.SkyParticleColor[3])
    end
    SkyParticleSize = config.SkyParticleSize or 1.2
    SkyParticleCount = config.SkyParticleCount or 40
    SkyParticleSpeed = config.SkyParticleSpeed or 0.4
    SkyParticleLifetime = config.SkyParticleLifetime or 5
    SkyParticleSpread = config.SkyParticleSpread or 40
    SkyParticleHeight = config.SkyParticleHeight or 50
    SkyParticleGlow = config.SkyParticleGlow or 3
    SkyParticleType = config.SkyParticleType or "Stars"
    
    if config.CurrentTheme then
        CurrentTheme = config.CurrentTheme
    end
    
    if config.CurrentAnimation then
        CurrentAnimation = config.CurrentAnimation
    end
    
    -- Обновляем значения в зарегистрированных слайдерах
    for name, data in pairs(self.UIElements.sliders) do
        if name == "Flight Speed" then
            data.value = FlightSpeed
        elseif name == "Flight Smoothness" then
            data.value = FlightSmoothness
        elseif name == "Jump Power" then
            data.value = InfiniteJumpPower
        elseif name == "Jump Cooldown" then
            data.value = InfiniteJumpCooldown
        elseif name == "Target FOV" then
            data.value = TargetFov
        elseif name == "Aimbot FOV" then
            data.value = AimbotFov
        elseif name == "Smoothness" then
            data.value = AimbotSmoothness
        elseif name == "Prediction" then
            data.value = AimbotPrediction
        elseif name == "Fire Delay" then
            data.value = AimbotFireDelay
        elseif name == "Burst Count" then
            data.value = AimbotBurstCount
        elseif name == "Burst Delay" then
            data.value = AimbotBurstDelay
        elseif name == "Base Speed" then
            data.value = SpeedBaseSpeed
        elseif name == "Boost Speed" then
            data.value = SpeedBoostSpeed
        elseif name == "Boost Duration" then
            data.value = SpeedDuration
        elseif name == "Boost Cooldown" then
            data.value = SpeedCooldown
        elseif name == "Trail Length" then
            data.value = TrailLength
        elseif name == "Trail Width" then
            data.value = TrailWidth
        elseif name == "Trail Transparency" then
            data.value = TrailTransparency
        elseif name == "Ring Count" then
            data.value = RingsCount
        elseif name == "Radius" then
            data.value = RingsRadius
        elseif name == "Width" then
            data.value = RingsWidth
        elseif name == "Speed" then
            data.value = RingsSpeed
        elseif name == "Height" then
            data.value = RingsHeight
        elseif name == "Transparency" then
            data.value = RingsTransparency
        elseif name == "Glow" then
            data.value = RingsGlow
        elseif name == "Rainbow Speed" then
            data.value = RingsRainbowSpeed
        elseif name == "Size" then
            data.value = ParticleSize
        elseif name == "Count" then
            data.value = ParticleCount
        elseif name == "Particle Speed" then
            data.value = ParticleSpeed
        elseif name == "Lifetime" then
            data.value = ParticleLifetime
        elseif name == "Spread" then
            data.value = ParticleSpread
        elseif name == "Height" then
            data.value = ParticleHeight
        elseif name == "Glow" then
            data.value = ParticleGlow
        elseif name == "Sky Size" then
            data.value = SkyParticleSize
        elseif name == "Sky Count" then
            data.value = SkyParticleCount
        elseif name == "Sky Speed" then
            data.value = SkyParticleSpeed
        elseif name == "Sky Lifetime" then
            data.value = SkyParticleLifetime
        elseif name == "Sky Spread" then
            data.value = SkyParticleSpread
        elseif name == "Sky Height" then
            data.value = SkyParticleHeight
        elseif name == "Sky Glow" then
            data.value = SkyParticleGlow
        end
    end
    
    -- Обновляем индексы дропдаунов
    for name, data in pairs(self.UIElements.dropdowns) do
        if name == "Flight Mode" then
            for i, mode in ipairs(flightModes) do
                if mode == FlightMode then
                    data.currentIndex = i
                end
            end
        elseif name == "Prediction Mode" then
            for i, mode in ipairs(AimbotPredictionModes) do
                if mode == AimbotPredictionMode then
                    data.currentIndex = i
                end
            end
        elseif name == "Hit Part" then
            for i, part in ipairs(aimbotParts) do
                if part == AimbotHitpart then
                    data.currentIndex = i
                end
            end
        elseif name == "Auto Fire Mode" then
            for i, mode in ipairs(AimbotAutoFireModes) do
                if mode == AimbotAutoFireMode then
                    data.currentIndex = i
                end
            end
        elseif name == "Speed Mode" then
            for i, mode in ipairs(SpeedModes) do
                if mode == SpeedMode then
                    data.currentIndex = i
                end
            end
        elseif name == "Trail Type" then
            for i, t in ipairs(trailTypes) do
                if t == TrailType then
                    data.currentIndex = i
                end
            end
        elseif name == "Attachment" then
            for i, a in ipairs(trailAttachments) do
                if a == TrailAttachment then
                    data.currentIndex = i
                end
            end
        elseif name == "Ring Type" then
            for i, r in ipairs(ringTypes) do
                if r == RingsType then
                    data.currentIndex = i
                end
            end
        elseif name == "Ring Shape" then
            for i, s in ipairs(ringShapes) do
                if s == RingsShape then
                    data.currentIndex = i
                end
            end
        elseif name == "Color Mode" then
            for i, c in ipairs(ringColorModes) do
                if c == RingsColorMode then
                    data.currentIndex = i
                end
            end
        elseif name == "Particle Type" then
            for i, p in ipairs(particleTypesList) do
                if p == ParticleType then
                    data.currentIndex = i
                end
            end
        elseif name == "Particle Shape" then
            for i, s in ipairs(particleShapes) do
                if s == ParticleShape then
                    data.currentIndex = i
                end
            end
        elseif name == "Sky Type" then
            for i, s in ipairs(skyParticleTypesList) do
                if s == SkyParticleType then
                    data.currentIndex = i
                end
            end
        elseif name == "Animation Style" then
            for i, a in ipairs(AnimationTypes) do
                if a == CurrentAnimation then
                    data.currentIndex = i
                end
            end
        end
    end
    
    -- Обновляем цвета в пикерах
    for name, data in pairs(self.UIElements.colorPickers) do
        if name == "Team Color" then
            data.color = ESPTeamColor
        elseif name == "Enemy Color" then
            data.color = ESPEnemyColor
        elseif name == "FOV Color" then
            data.color = AimbotFovColor
        elseif name == "Trail Color" then
            data.color = TrailColor
        elseif name == "Base Color" then
            data.color = RingsColor
        elseif name == "Particle Color" then
            data.color = ParticleColor
        elseif name == "Sky Color" then
            data.color = SkyParticleColor
        end
    end
    
    -- Обновляем ключи в биндах
    for name, data in pairs(self.UIElements.keyBinds) do
        if name == "Flight Key" then
            data.keyName = FlightKeyName
        elseif name == "Jump Key" then
            data.keyName = InfiniteJumpKeyName
        elseif name == "Aimbot Key" then
            data.keyName = AimbotKeyName
        elseif name == "Speed Key" then
            data.keyName = SpeedKeyName
        end
    end
    
    -- Обновляем интерфейс после загрузки
    self:updateUIFromConfig()
    
    Notify("Config", "Config loaded: " .. name, 2, InterfaceColor)
    return true
end

function ConfigSystem:deleteConfig(name)
    if not self.canDelete then return false end
    
    local success = pcall(function()
        delfile(self.ConfigFolder .. name .. ".cfg")
    end)
    
    if success then
        Notify("Config", "Config deleted: " .. name, 2, InterfaceColor)
    end
    
    return success
end

-- ============== ФУНКЦИЯ ДЛЯ АНИМАЦИИ ПОЯВЛЕНИЯ/ИСЧЕЗНОВЕНИЯ ==============
function AnimateVisibility(element, visible, duration)
    if not element then return end
    
    local theme = GetTheme()
    
    if visible then
        element.Visible = true
        
        if CurrentAnimation == "Fade" then
            element.BackgroundTransparency = 1
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = theme.Transparency
            }):Play()
            
        elseif CurrentAnimation == "Slide" then
            local originalPos = element.Position
            element.Position = originalPos + UDim2.new(0, 50, 0, 0)
            element.BackgroundTransparency = theme.Transparency
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = originalPos
            }):Play()
            
        elseif CurrentAnimation == "Scale" then
            local originalSize = element.Size
            element.Size = originalSize * 0.5
            element.BackgroundTransparency = theme.Transparency
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = originalSize
            }):Play()
            
        elseif CurrentAnimation == "Bounce" then
            element.BackgroundTransparency = theme.Transparency
            element.Position = element.Position - UDim2.new(0, 0, 0, 20)
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
                Position = element.Position + UDim2.new(0, 0, 0, 20)
            }):Play()
            
        elseif CurrentAnimation == "Rotate" then
            element.BackgroundTransparency = theme.Transparency
            element.Rotation = -10
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Rotation = 0
            }):Play()
        end
    else
        if CurrentAnimation == "Fade" then
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                BackgroundTransparency = 1
            }):Play()
            task.wait(duration or 0.3)
            
        elseif CurrentAnimation == "Slide" then
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Position = element.Position - UDim2.new(0, 50, 0, 0)
            }):Play()
            task.wait(duration or 0.3)
            
        elseif CurrentAnimation == "Scale" then
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = element.Size * 0.5
            }):Play()
            task.wait(duration or 0.3)
            
        elseif CurrentAnimation == "Bounce" then
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Bounce, Enum.EasingDirection.In), {
                Position = element.Position - UDim2.new(0, 0, 0, 20)
            }):Play()
            task.wait(duration or 0.3)
            
        elseif CurrentAnimation == "Rotate" then
            TweenService:Create(element, TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Rotation = -10
            }):Play()
            task.wait(duration or 0.3)
        end
        
        element.Visible = false
    end
end

-- ============== ФУНКЦИЯ ДЛЯ СМЕНЫ ТЕМЫ ==============
function SetTheme(themeName)
    if Themes[themeName] then
        CurrentTheme = themeName
        local theme = Themes[themeName]
        InterfaceColor = theme.Accent
        
        -- Обновляем цвета основных элементов
        if MainFrame then
            MainFrame.BackgroundColor3 = theme.Main
            TitleBar.BackgroundColor3 = theme.Secondary
            TabContainer.BackgroundColor3 = theme.Secondary
            ContentFrame.BackgroundColor3 = theme.Secondary
            for _, tab in pairs(Tabs) do
                tab.Button.BackgroundColor3 = theme.Secondary
            end
        end
        
        if WatermarkFrame then
            WatermarkFrame.BackgroundColor3 = theme.Tertiary
            if WatermarkFrame:FindFirstChild("WatermarkAccent") then
                WatermarkFrame.WatermarkAccent.BackgroundColor3 = theme.Accent
            end
        end
        
        if TargetHudFrame then
            TargetHudFrame.BackgroundColor3 = theme.Tertiary
            if TargetHudFrame:FindFirstChild("PlayerIcon") then
                TargetHudFrame.PlayerIcon.BackgroundColor3 = theme.Tertiary
            end
            if TargetHudFrame:FindFirstChild("AccentLine") then
                TargetHudFrame.AccentLine.BackgroundColor3 = TargetHudColor
            end
        end
        
        if AimbotFovCircle then
            AimbotFovCircle.BorderColor3 = AimbotFovColor
        end
        
        Notify("Theme", "Changed to " .. themeName, 2, theme.Accent)
    end
end

-- ============== ОСНОВНОЙ GUI ==============
function loadMainGUI()
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CrackGUI"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = true
ScreenGui.ResetOnSpawn = false

Notify("Crack", "Welcome " .. LocalPlayer.Name .. "!", 3, InterfaceColor)

local theme = GetTheme()

MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 900, 0, 700)
MainFrame.Position = UDim2.new(0.5, -450, 0.5, -350)
MainFrame.BackgroundColor3 = theme.Main
MainFrame.BackgroundTransparency = theme.Transparency
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Visible = MainFrameVisible
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- Title Bar
TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, -20, 0, 55)
TitleBar.Position = UDim2.new(0, 10, 0, 10)
TitleBar.BackgroundColor3 = theme.Secondary
TitleBar.BackgroundTransparency = theme.Transparency
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleLogo = Instance.new("ImageLabel")
TitleLogo.Size = UDim2.new(0, 35, 0, 35)
TitleLogo.Position = UDim2.new(0, 10, 0.5, -17.5)
TitleLogo.BackgroundTransparency = 1
TitleLogo.Image = "rbxassetid://14799621448"
TitleLogo.ScaleType = Enum.ScaleType.Fit
TitleLogo.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Name = "TitleText"
TitleText.Size = UDim2.new(1, -100, 1, 0)
TitleText.Position = UDim2.new(0, 50, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.TextColor3 = theme.Text
TitleText.RichText = true
TitleText.Text = "Crack | <font color='#FFD700'>v1.2.1 | discord.gg/fluga23</font> | Player: " .. LocalPlayer.Name
TitleText.Font = Enum.Font.SourceSansBold
TitleText.TextSize = 22
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 35, 0, 35)
CloseButton.Position = UDim2.new(1, -45, 0.5, -17.5)
CloseButton.BackgroundColor3 = theme.Tertiary
CloseButton.BackgroundTransparency = theme.Transparency
CloseButton.TextColor3 = theme.TextSecondary
CloseButton.Text = "✕"
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextSize = 20
CloseButton.BorderSizePixel = 0
CloseButton.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

CloseButton.MouseEnter:Connect(function()
    CloseButton.BackgroundColor3 = theme.Accent
end)

CloseButton.MouseLeave:Connect(function()
    CloseButton.BackgroundColor3 = theme.Tertiary
end)

-- Tab Container
TabContainer = Instance.new("Frame")
TabContainer.Name = "TabContainer"
TabContainer.Size = UDim2.new(1, -20, 0, 50)
TabContainer.Position = UDim2.new(0, 10, 0, 75)
TabContainer.BackgroundColor3 = theme.Secondary
TabContainer.BackgroundTransparency = theme.Transparency
TabContainer.BorderSizePixel = 0
TabContainer.ClipsDescendants = false
TabContainer.Parent = MainFrame

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 8)
TabCorner.Parent = TabContainer

local TabScroller = Instance.new("ScrollingFrame")
TabScroller.Name = "TabScroller"
TabScroller.Size = UDim2.new(1, -20, 1, 0)
TabScroller.Position = UDim2.new(0, 10, 0, 0)
TabScroller.BackgroundTransparency = 1
TabScroller.BorderSizePixel = 0
TabScroller.ScrollBarThickness = 4
TabScroller.ScrollBarImageColor3 = theme.Accent
TabScroller.CanvasSize = UDim2.new(2, 0, 0, 0)
TabScroller.ScrollingEnabled = true
TabScroller.HorizontalScrollBarInset = Enum.ScrollBarInset.ScrollBar
TabScroller.VerticalScrollBarInset = Enum.ScrollBarInset.None
TabScroller.ElasticBehavior = Enum.ElasticBehavior.Always
TabScroller.Parent = TabContainer

local TabList = Instance.new("UIListLayout")
TabList.FillDirection = Enum.FillDirection.Horizontal
TabList.HorizontalAlignment = Enum.HorizontalAlignment.Left
TabList.VerticalAlignment = Enum.VerticalAlignment.Center
TabList.Padding = UDim.new(0, 5)
TabList.Parent = TabScroller

-- Content Frame
ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -20, 1, -150)
ContentFrame.Position = UDim2.new(0, 10, 0, 135)
ContentFrame.BackgroundColor3 = theme.Secondary
ContentFrame.BackgroundTransparency = theme.Transparency
ContentFrame.BorderSizePixel = 0
ContentFrame.ClipsDescendants = true
ContentFrame.Parent = MainFrame

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 8)
ContentCorner.Parent = ContentFrame

Tabs = {}
CurrentTab = nil

function CreateTab(name)
    local TabButton = Instance.new("TextButton")
    TabButton.Name = name .. "Tab"
    TabButton.Size = UDim2.new(0, 100, 0, 40)
    TabButton.BackgroundColor3 = theme.Secondary
    TabButton.BackgroundTransparency = theme.Transparency
    TabButton.TextColor3 = theme.TextSecondary
    TabButton.Text = name
    TabButton.Font = Enum.Font.SourceSans
    TabButton.TextSize = 16
    TabButton.BorderSizePixel = 0
    TabButton.Parent = TabScroller
    
    local Indicator = Instance.new("Frame")
    Indicator.Name = "Indicator"
    Indicator.Size = UDim2.new(0.8, 0, 0, 3)
    Indicator.Position = UDim2.new(0.1, 0, 1, -3)
    Indicator.BackgroundColor3 = theme.Accent
    Indicator.BorderSizePixel = 0
    Indicator.Visible = false
    Indicator.Parent = TabButton
    
    local TabContent = Instance.new("ScrollingFrame")
    TabContent.Name = name .. "Content"
    TabContent.Size = UDim2.new(1, -20, 1, -20)
    TabContent.Position = UDim2.new(0, 10, 0, 10)
    TabContent.BackgroundTransparency = 1
    TabContent.BorderSizePixel = 0
    TabContent.ScrollBarThickness = 8
    TabContent.ScrollBarImageColor3 = theme.Accent
    TabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
    TabContent.Parent = ContentFrame
    TabContent.Visible = false
    TabContent.ScrollingEnabled = true
    TabContent.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right
    TabContent.ElasticBehavior = Enum.ElasticBehavior.Always
    TabContent.ScrollBarImageTransparency = 0.3
    TabContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
    
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingTop = UDim.new(0, 5)
    UIPadding.PaddingBottom = UDim.new(0, 5)
    UIPadding.Parent = TabContent
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 5)
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = TabContent
    
    local function updateCanvasSize()
        local totalHeight = UIListLayout.AbsoluteContentSize.Y
        TabContent.CanvasSize = UDim2.new(0, 0, 0, totalHeight + 20)
    end
    
    UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvasSize)
    TabContent.ChildAdded:Connect(updateCanvasSize)
    TabContent.ChildRemoved:Connect(updateCanvasSize)
    
    local tab = {
        Button = TabButton,
        Content = TabContent,
        Indicator = Indicator,
        Items = {},
        Layout = UIListLayout
    }
    
    TabButton.MouseButton1Click:Connect(function()
        for _, t in pairs(Tabs) do
            t.Button.TextColor3 = theme.TextSecondary
            t.Indicator.Visible = false
            t.Content.Visible = false
        end
        TabButton.TextColor3 = theme.Text
        Indicator.Visible = true
        TabContent.Visible = true
        CurrentTab = tab
        
        TabContent.CanvasPosition = Vector2.new(0, 0)
    end)
    
    table.insert(Tabs, tab)
    
    task.wait()
    TabScroller.CanvasSize = UDim2.new(0, #Tabs * 105, 0, 0)
    
    return tab
end

-- Переключатель
function CreateToggle(tab, text, desc, callback, default)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Name = text .. "Frame"
    ToggleFrame.Size = UDim2.new(1, -10, 0, 55)
    ToggleFrame.BackgroundColor3 = theme.Tertiary
    ToggleFrame.BackgroundTransparency = theme.Transparency
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Parent = tab.Content
    ToggleFrame.LayoutOrder = #tab.Items

    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 8)
    ToggleCorner.Parent = ToggleFrame
    
    local ToggleSwitch = Instance.new("Frame")
    ToggleSwitch.Name = "ToggleSwitch"
    ToggleSwitch.Size = UDim2.new(0, 40, 0, 20)
    ToggleSwitch.Position = UDim2.new(1, -50, 0.5, -10)
    ToggleSwitch.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    ToggleSwitch.BackgroundTransparency = 0.1
    ToggleSwitch.BorderSizePixel = 0
    ToggleSwitch.Parent = ToggleFrame
    
    local SwitchCorner = Instance.new("UICorner")
    SwitchCorner.CornerRadius = UDim.new(1, 0)
    SwitchCorner.Parent = ToggleSwitch
    
    local SwitchKnob = Instance.new("Frame")
    SwitchKnob.Name = "SwitchKnob"
    SwitchKnob.Size = UDim2.new(0, 16, 0, 16)
    SwitchKnob.Position = UDim2.new(0, 2, 0.5, -8)
    SwitchKnob.BackgroundColor3 = Color3.fromRGB(180, 180, 180)
    SwitchKnob.BackgroundTransparency = 0.1
    SwitchKnob.BorderSizePixel = 0
    SwitchKnob.Parent = ToggleSwitch
    
    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(1, 0)
    KnobCorner.Parent = SwitchKnob
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Name = "ToggleButton"
    ToggleButton.Size = UDim2.new(1, 0, 1, 0)
    ToggleButton.BackgroundTransparency = 1
    ToggleButton.Text = ""
    ToggleButton.Parent = ToggleFrame
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -70, 0, 24)
    Title.Position = UDim2.new(0, 12, 0, 6)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = theme.Text
    Title.Text = text
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 15
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = ToggleFrame
    
    local Desc = Instance.new("TextLabel")
    Desc.Name = "Desc"
    Desc.Size = UDim2.new(1, -70, 0, 18)
    Desc.Position = UDim2.new(0, 12, 0, 30)
    Desc.BackgroundTransparency = 1
    Desc.TextColor3 = theme.TextSecondary
    Desc.Text = desc or "Toggle this feature"
    Desc.Font = Enum.Font.SourceSans
    Desc.TextSize = 12
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = ToggleFrame
    
    local enabled = default or false
    
    local function updateToggle(state)
        enabled = state
        local goalPos = enabled and UDim2.new(0, 22, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        local goalColor = enabled and theme.Accent or Color3.fromRGB(180, 180, 180)
        local goalBg = enabled and theme.Accent or Color3.fromRGB(30, 30, 40)
        
        TweenService:Create(SwitchKnob, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = goalPos}):Play()
        TweenService:Create(SwitchKnob, TweenInfo.new(0.2), {BackgroundColor3 = goalColor}):Play()
        TweenService:Create(ToggleSwitch, TweenInfo.new(0.2), {BackgroundColor3 = goalBg}):Play()
        
        callback(enabled)
    end
    
    ToggleButton.MouseButton1Click:Connect(function()
        updateToggle(not enabled)
    end)
    
    table.insert(tab.Items, ToggleFrame)
    
    -- Сохраняем ссылку на тумблер для обновления из конфига
    ConfigSystem:registerToggle(text, SwitchKnob, ToggleSwitch)
    
    return ToggleFrame, updateToggle
end

function CreateSlider(tab, text, desc, min, max, default, callback, suffix)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Name = text .. "Frame"
    SliderFrame.Size = UDim2.new(1, -10, 0, 60)
    SliderFrame.BackgroundColor3 = theme.Tertiary
    SliderFrame.BackgroundTransparency = theme.Transparency
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Parent = tab.Content
    SliderFrame.LayoutOrder = #tab.Items
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 8)
    SliderCorner.Parent = SliderFrame
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -80, 0, 22)
    Title.Position = UDim2.new(0, 12, 0, 8)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = theme.Text
    Title.Text = text
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 14
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = SliderFrame
    
    local Desc = Instance.new("TextLabel")
    Desc.Name = "Desc"
    Desc.Size = UDim2.new(1, -80, 0, 18)
    Desc.Position = UDim2.new(0, 12, 0, 30)
    Desc.BackgroundTransparency = 1
    Desc.TextColor3 = theme.TextSecondary
    Desc.Text = desc or "Adjust value"
    Desc.Font = Enum.Font.SourceSans
    Desc.TextSize = 12
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = SliderFrame
    
    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Name = "ValueLabel"
    ValueLabel.Size = UDim2.new(0, 60, 0, 22)
    ValueLabel.Position = UDim2.new(1, -70, 0, 10)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.TextColor3 = theme.Accent
    ValueLabel.Text = tostring(default) .. (suffix or "")
    ValueLabel.Font = Enum.Font.SourceSansBold
    ValueLabel.TextSize = 13
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
    ValueLabel.Parent = SliderFrame
    
    local SliderBg = Instance.new("Frame")
    SliderBg.Name = "SliderBg"
    SliderBg.Size = UDim2.new(0.85, -20, 0, 5)
    SliderBg.Position = UDim2.new(0.1, 0, 0, 48)
    SliderBg.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    SliderBg.BackgroundTransparency = 0.1
    SliderBg.BorderSizePixel = 0
    SliderBg.Parent = SliderFrame
    
    local SliderBgCorner = Instance.new("UICorner")
    SliderBgCorner.CornerRadius = UDim.new(0, 2)
    SliderBgCorner.Parent = SliderBg
    
    local Fill = Instance.new("Frame")
    Fill.Name = "Fill"
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = theme.Accent
    Fill.BorderSizePixel = 0
    Fill.Parent = SliderBg
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(0, 2)
    FillCorner.Parent = Fill
    
    local SliderButton = Instance.new("TextButton")
    SliderButton.Name = "SliderButton"
    SliderButton.Size = UDim2.new(0, 16, 0, 16)
    SliderButton.Position = UDim2.new((default - min) / (max - min), -8, 0.5, -8)
    SliderButton.BackgroundColor3 = theme.Accent
    SliderButton.BackgroundTransparency = 0.1
    SliderButton.Text = ""
    SliderButton.BorderSizePixel = 0
    SliderButton.Parent = SliderBg
    SliderButton.AutoButtonColor = false
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = SliderButton
    
    local Value = default
    local dragging = false
    
    local function updateSlider(input)
        local absPos = SliderBg.AbsolutePosition
        local absSize = SliderBg.AbsoluteSize
        local percent = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
        Value = min + (max - min) * percent
        if math.floor(Value) == Value then
            Value = math.floor(Value)
        else
            Value = math.floor(Value * 100) / 100
        end
        Fill.Size = UDim2.new(percent, 0, 1, 0)
        SliderButton.Position = UDim2.new(percent, -8, 0.5, -8)
        ValueLabel.Text = tostring(Value) .. (suffix or "")
        callback(Value)
        
        -- Обновляем значение в системе конфигов
        ConfigSystem:updateSliderValue(text, Value)
    end
    
    SliderButton.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            updateSlider(input)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    SliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            updateSlider(input)
            dragging = true
        end
    end)
    
    table.insert(tab.Items, SliderFrame)
    
    -- Сохраняем ссылку на слайдер для обновления из конфига
    ConfigSystem:registerSlider(text, ValueLabel, Fill, SliderButton, default, min, max, suffix)
    
    return SliderFrame, ValueLabel, Fill, SliderButton
end

function CreateDropdown(tab, text, desc, options, defaultIndex, callback)
    local DropdownFrame = Instance.new("Frame")
    DropdownFrame.Name = text .. "Frame"
    DropdownFrame.Size = UDim2.new(1, -10, 0, 55)
    DropdownFrame.BackgroundColor3 = theme.Tertiary
    DropdownFrame.BackgroundTransparency = theme.Transparency
    DropdownFrame.BorderSizePixel = 0
    DropdownFrame.Parent = tab.Content
    DropdownFrame.LayoutOrder = #tab.Items
    
    local DropdownCorner = Instance.new("UICorner")
    DropdownCorner.CornerRadius = UDim.new(0, 8)
    DropdownCorner.Parent = DropdownFrame
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -120, 0, 22)
    Title.Position = UDim2.new(0, 12, 0, 8)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = theme.Text
    Title.Text = text
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 14
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = DropdownFrame
    
    local Desc = Instance.new("TextLabel")
    Desc.Name = "Desc"
    Desc.Size = UDim2.new(1, -120, 0, 18)
    Desc.Position = UDim2.new(0, 12, 0, 30)
    Desc.BackgroundTransparency = 1
    Desc.TextColor3 = theme.TextSecondary
    Desc.Text = desc or "Select option"
    Desc.Font = Enum.Font.SourceSans
    Desc.TextSize = 12
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = DropdownFrame
    
    local DropdownButton = Instance.new("TextButton")
    DropdownButton.Name = "DropdownButton"
    DropdownButton.Size = UDim2.new(0, 100, 0, 30)
    DropdownButton.Position = UDim2.new(1, -115, 0.5, -15)
    DropdownButton.BackgroundColor3 = theme.Tertiary
    DropdownButton.BackgroundTransparency = theme.Transparency
    DropdownButton.TextColor3 = theme.Text
    DropdownButton.Text = options[defaultIndex]
    DropdownButton.Font = Enum.Font.SourceSans
    DropdownButton.TextSize = 13
    DropdownButton.BorderSizePixel = 0
    DropdownButton.Parent = DropdownFrame
    
    local DropdownCornerBtn = Instance.new("UICorner")
    DropdownCornerBtn.CornerRadius = UDim.new(0, 4)
    DropdownCornerBtn.Parent = DropdownButton
    
    local currentIndex = defaultIndex
    
    DropdownButton.MouseButton1Click:Connect(function()
        currentIndex = currentIndex + 1
        if currentIndex > #options then currentIndex = 1 end
        DropdownButton.Text = options[currentIndex]
        callback(options[currentIndex], currentIndex)
        
        -- Обновляем индекс в системе конфигов
        ConfigSystem:updateDropdownIndex(text, currentIndex)
    end)
    
    table.insert(tab.Items, DropdownFrame)
    
    -- Сохраняем ссылку на дропдаун для обновления из конфига
    ConfigSystem:registerDropdown(text, DropdownButton, options, currentIndex)
    
    return DropdownFrame, DropdownButton
end

function CreateButton(tab, text, desc, callback)
    local ButtonFrame = Instance.new("Frame")
    ButtonFrame.Name = text .. "Frame"
    ButtonFrame.Size = UDim2.new(1, -10, 0, 55)
    ButtonFrame.BackgroundColor3 = theme.Tertiary
    ButtonFrame.BackgroundTransparency = theme.Transparency
    ButtonFrame.BorderSizePixel = 0
    ButtonFrame.Parent = tab.Content
    ButtonFrame.LayoutOrder = #tab.Items

    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = ButtonFrame
    
    local ActionButton = Instance.new("TextButton")
    ActionButton.Name = "ActionButton"
    ActionButton.Size = UDim2.new(0, 80, 0, 32)
    ActionButton.Position = UDim2.new(1, -95, 0.5, -16)
    ActionButton.BackgroundColor3 = theme.Accent
    ActionButton.BackgroundTransparency = theme.Transparency
    ActionButton.TextColor3 = theme.Text
    ActionButton.Text = "Run"
    ActionButton.Font = Enum.Font.SourceSansBold
    ActionButton.TextSize = 14
    ActionButton.BorderSizePixel = 0
    ActionButton.Parent = ButtonFrame
    
    local ActionButtonCorner = Instance.new("UICorner")
    ActionButtonCorner.CornerRadius = UDim.new(0, 4)
    ActionButtonCorner.Parent = ActionButton
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -100, 0, 22)
    Title.Position = UDim2.new(0, 12, 0, 8)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = theme.Text
    Title.Text = text
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 14
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = ButtonFrame
    
    local Desc = Instance.new("TextLabel")
    Desc.Name = "Desc"
    Desc.Size = UDim2.new(1, -100, 0, 18)
    Desc.Position = UDim2.new(0, 12, 0, 30)
    Desc.BackgroundTransparency = 1
    Desc.TextColor3 = theme.TextSecondary
    Desc.Text = desc or "Click to execute"
    Desc.Font = Enum.Font.SourceSans
    Desc.TextSize = 12
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = ButtonFrame
    
    ActionButton.MouseButton1Click:Connect(callback)
    
    table.insert(tab.Items, ButtonFrame)
    
    return ButtonFrame
end

function CreateKeyBind(tab, text, desc, defaultKey, callback)
    local BindFrame = Instance.new("Frame")
    BindFrame.Name = text .. "Frame"
    BindFrame.Size = UDim2.new(1, -10, 0, 55)
    BindFrame.BackgroundColor3 = theme.Tertiary
    BindFrame.BackgroundTransparency = theme.Transparency
    BindFrame.BorderSizePixel = 0
    BindFrame.Parent = tab.Content
    BindFrame.LayoutOrder = #tab.Items
    
    local BindCorner = Instance.new("UICorner")
    BindCorner.CornerRadius = UDim.new(0, 8)
    BindCorner.Parent = BindFrame
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -120, 0, 22)
    Title.Position = UDim2.new(0, 12, 0, 8)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = theme.Text
    Title.Text = text
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 14
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = BindFrame
    
    local Desc = Instance.new("TextLabel")
    Desc.Name = "Desc"
    Desc.Size = UDim2.new(1, -120, 0, 18)
    Desc.Position = UDim2.new(0, 12, 0, 30)
    Desc.BackgroundTransparency = 1
    Desc.TextColor3 = theme.TextSecondary
    Desc.Text = desc or "Set keybind"
    Desc.Font = Enum.Font.SourceSans
    Desc.TextSize = 12
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = BindFrame
    
    local BindButton = Instance.new("TextButton")
    BindButton.Name = "BindButton"
    BindButton.Size = UDim2.new(0, 100, 0, 30)
    BindButton.Position = UDim2.new(1, -115, 0.5, -15)
    BindButton.BackgroundColor3 = theme.Tertiary
    BindButton.BackgroundTransparency = theme.Transparency
    BindButton.TextColor3 = theme.Text
    BindButton.Text = defaultKey
    BindButton.Font = Enum.Font.SourceSans
    BindButton.TextSize = 13
    BindButton.BorderSizePixel = 0
    BindButton.Parent = BindFrame
    
    local BindButtonCorner = Instance.new("UICorner")
    BindButtonCorner.CornerRadius = UDim.new(0, 4)
    BindButtonCorner.Parent = BindButton
    
    BindButton.MouseButton1Click:Connect(function()
        BindButton.Text = "..."
        BindButton.BackgroundColor3 = theme.Accent
        BindButton.BackgroundTransparency = theme.Transparency
        BindButton.TextColor3 = theme.Text
        
        local connection
        connection = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local keyName = tostring(input.KeyCode):gsub("Enum.KeyCode.", "")
                BindButton.Text = keyName
                BindButton.BackgroundColor3 = theme.Tertiary
                BindButton.BackgroundTransparency = theme.Transparency
                BindButton.TextColor3 = theme.Text
                callback(input.KeyCode, keyName)
                
                -- Обновляем имя ключа в системе конфигов
                ConfigSystem:updateKeyBind(text, keyName)
                
                connection:Disconnect()
            end
        end)
        
        task.wait(3)
        if connection then
            connection:Disconnect()
            BindButton.Text = defaultKey
            BindButton.BackgroundColor3 = theme.Tertiary
            BindButton.BackgroundTransparency = theme.Transparency
            BindButton.TextColor3 = theme.Text
        end
    end)
    
    table.insert(tab.Items, BindFrame)
    
    -- Сохраняем ссылку на кнопку бинда для обновления из конфига
    ConfigSystem:registerKeyBind(text, BindButton, defaultKey)
    
    return BindFrame, BindButton
end

function CreateColorPicker(tab, text, desc, defaultColor, callback)
    local ColorFrame = Instance.new("Frame")
    ColorFrame.Name = text .. "Frame"
    ColorFrame.Size = UDim2.new(1, -10, 0, 55)
    ColorFrame.BackgroundColor3 = theme.Tertiary
    ColorFrame.BackgroundTransparency = theme.Transparency
    ColorFrame.BorderSizePixel = 0
    ColorFrame.Parent = tab.Content
    ColorFrame.LayoutOrder = #tab.Items
    
    local ColorCorner = Instance.new("UICorner")
    ColorCorner.CornerRadius = UDim.new(0, 8)
    ColorCorner.Parent = ColorFrame
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -100, 0, 22)
    Title.Position = UDim2.new(0, 12, 0, 8)
    Title.BackgroundTransparency = 1
    Title.TextColor3 = theme.Text
    Title.Text = text
    Title.Font = Enum.Font.SourceSansBold
    Title.TextSize = 14
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = ColorFrame
    
    local Desc = Instance.new("TextLabel")
    Desc.Name = "Desc"
    Desc.Size = UDim2.new(1, -100, 0, 18)
    Desc.Position = UDim2.new(0, 12, 0, 30)
    Desc.BackgroundTransparency = 1
    Desc.TextColor3 = theme.TextSecondary
    Desc.Text = desc or "Choose color"
    Desc.Font = Enum.Font.SourceSans
    Desc.TextSize = 12
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = ColorFrame
    
    local ColorDisplay = Instance.new("Frame")
    ColorDisplay.Name = "ColorDisplay"
    ColorDisplay.Size = UDim2.new(0, 30, 0, 30)
    ColorDisplay.Position = UDim2.new(1, -90, 0.5, -15)
    ColorDisplay.BackgroundColor3 = defaultColor
    ColorDisplay.BackgroundTransparency = 0.1
    ColorDisplay.BorderSizePixel = 0
    ColorDisplay.Parent = ColorFrame
    
    local DisplayCorner = Instance.new("UICorner")
    DisplayCorner.CornerRadius = UDim.new(0, 6)
    DisplayCorner.Parent = ColorDisplay
    
    local PickButton = Instance.new("TextButton")
    PickButton.Name = "PickButton"
    PickButton.Size = UDim2.new(0, 55, 0, 30)
    PickButton.Position = UDim2.new(1, -55, 0.5, -15)
    PickButton.BackgroundColor3 = theme.Tertiary
    PickButton.BackgroundTransparency = theme.Transparency
    PickButton.TextColor3 = theme.Text
    PickButton.Text = "Pick"
    PickButton.Font = Enum.Font.SourceSans
    PickButton.TextSize = 13
    PickButton.BorderSizePixel = 0
    PickButton.Parent = ColorFrame
    
    local PickCorner = Instance.new("UICorner")
    PickCorner.CornerRadius = UDim.new(0, 4)
    PickCorner.Parent = PickButton
    
    local currentColor = defaultColor
    
    PickButton.MouseButton1Click:Connect(function()
        local colors = {
            Color3.new(1, 0, 0),
            Color3.new(0, 1, 0),
            Color3.new(0, 0, 1),
            Color3.new(1, 1, 0),
            Color3.new(1, 0, 1),
            Color3.new(0, 1, 1),
            Color3.new(1, 1, 1),
            Color3.new(0.5, 0, 0.5),
            Color3.new(1, 0.5, 0),
            Color3.new(0.5, 1, 0),
            Color3.new(0, 1, 0.5),
            Color3.new(0.2, 0.8, 0.2),
            theme.Accent
        }
        currentColor = colors[math.random(1, #colors)]
        ColorDisplay.BackgroundColor3 = currentColor
        callback(currentColor)
        
        -- Обновляем цвет в системе конфигов
        ConfigSystem:updateColorPicker(text, currentColor)
    end)
    
    table.insert(tab.Items, ColorFrame)
    
    -- Сохраняем ссылку на пикер цвета для обновления из конфига
    ConfigSystem:registerColorPicker(text, ColorDisplay, defaultColor)
    
    return ColorFrame, ColorDisplay
end

-- Создаем вкладки
local VisualsTab = CreateTab("VISUALS")
local PlayerTab = CreateTab("PLAYER")
local ESPTab = CreateTab("ESP")
local HudTab = CreateTab("HUD")
local MovementTab = CreateTab("MOVEMENT")
local TrailsTab = CreateTab("TRAILS")
local RingsTab = CreateTab("RINGS")
local AimbotTab = CreateTab("AIMBOT")
local SpeedTab = CreateTab("SPEED")
local ParticlesTab = CreateTab("PARTICLES")
local SkyTab = CreateTab("SKY")
local ConfigTab = CreateTab("CONFIG")
local SettingsTab = CreateTab("SETTINGS")

-- Активируем первую вкладку
Tabs[1].Button.TextColor3 = theme.Text
Tabs[1].Indicator.Visible = true
Tabs[1].Content.Visible = true

-- ============== VISUALS TAB ==============
CreateToggle(VisualsTab, "FPS Boost", "Optimize game for better performance", function(state)
    FpsBoostEnabled = state
    
    if state then
        if fpsBoostThread then
            coroutine.close(fpsBoostThread)
            fpsBoostThread = nil
        end
        
        fpsBoostThread = coroutine.create(function()
            while FpsBoostEnabled do
                pcall(function()
                    settings().Rendering.QualityLevel = 1
                    Lighting.GlobalShadows = false
                    Lighting.FogEnd = 9e9
                    setfpscap(30)
                end)
                wait(0.5)
            end
        end)
        coroutine.resume(fpsBoostThread)
        Notify("FPS Boost", "Enabled - Quality reduced", 2, theme.Accent)
    else
        pcall(function()
            settings().Rendering.QualityLevel = 21
            Lighting.GlobalShadows = true
            Lighting.FogEnd = 100000
            setfpscap(60)
        end)
        if fpsBoostThread then
            coroutine.close(fpsBoostThread)
            fpsBoostThread = nil
        end
        Notify("FPS Boost", "Disabled", 2, theme.Accent)
    end
end)

CreateToggle(VisualsTab, "FullBright", "Maximum brightness everywhere", function(state)
    FullBrightEnabled = state
    
    if state then
        Lighting.Brightness = 3
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = false
        Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
        Lighting.Ambient = Color3.new(1, 1, 1)
        Notify("FullBright", "Enabled", 1.5, theme.Accent)
    else
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
        Lighting.OutdoorAmbient = Color3.new(0.5, 0.5, 0.5)
        Lighting.Ambient = Color3.new(0, 0, 0)
        Notify("FullBright", "Disabled", 1.5, theme.Accent)
    end
end)

-- ============== PLAYER TAB ==============
function ApplyInvisible()
    local player = LocalPlayer
    if not player or not player.Character then return end
    
    for _, part in pairs(player.Character:GetDescendants()) do
        if part:IsA("BasePart") then
            OriginalTransparency[part] = part.Transparency
            part.Transparency = 0.85
        end
    end
end

function RemoveInvisible()
    for part, transparency in pairs(OriginalTransparency) do
        pcall(function() part.Transparency = transparency end)
    end
    OriginalTransparency = {}
end

CreateToggle(PlayerTab, "Shadow Mode", "Make YOUR character semi-transparent", function(state)
    InvisibleEnabled = state
    
    if state then
        ApplyInvisible()
        
        LocalPlayer.CharacterAdded:Connect(function()
            if InvisibleEnabled then
                wait(0.5)
                ApplyInvisible()
            end
        end)
        Notify("Shadow Mode", "Enabled", 1.5, theme.Accent)
    else
        RemoveInvisible()
        Notify("Shadow Mode", "Disabled", 1.5, theme.Accent)
    end
end)

function ApplyShiny()
    local player = LocalPlayer
    if not player or not player.Character then return end
    
    for _, part in pairs(player.Character:GetDescendants()) do
        if part:IsA("BasePart") then
            OriginalMaterials[part] = part.Material
            part.Material = Enum.Material.Neon
            part.Reflectance = 0.5
        end
    end
end

function RemoveShiny()
    for part, material in pairs(OriginalMaterials) do
        pcall(function() 
            part.Material = material
            part.Reflectance = 0
        end)
    end
    OriginalMaterials = {}
end

CreateToggle(PlayerTab, "Shiny Mode", "Make YOUR character glossy", function(state)
    ShinyEnabled = state
    
    if state then
        ApplyShiny()
        
        LocalPlayer.CharacterAdded:Connect(function()
            if ShinyEnabled then
                wait(0.5)
                ApplyShiny()
            end
        end)
        Notify("Shiny Mode", "Enabled", 1.5, theme.Accent)
    else
        RemoveShiny()
        Notify("Shiny Mode", "Disabled", 1.5, theme.Accent)
    end
end)

-- ============== ESP TAB ==============
CreateToggle(ESPTab, "Enable ESP", "Show player highlight (Chams)", function(state)
    ESPEnabled = state
    UpdateESP()
    if state then
        Notify("ESP", "Enabled - Beautiful chams", 2, theme.Accent)
    else
        Notify("ESP", "Disabled", 1.5, theme.Accent)
    end
end)

CreateColorPicker(ESPTab, "Team Color", "Color for teammates", ESPTeamColor, function(color)
    ESPTeamColor = color
    UpdateESP()
end)

CreateColorPicker(ESPTab, "Enemy Color", "Color for enemies", ESPEnemyColor, function(color)
    ESPEnemyColor = color
    UpdateESP()
end)

CreateToggle(ESPTab, "Team Check", "Use team colors", function(state)
    ESPTeamCheck = state
    UpdateESP()
end)

-- ============== HUD TAB ==============
CreateToggle(HudTab, "Enable Watermark", "Show Crack watermark on screen", function(state)
    WatermarkEnabled = state
    AnimateVisibility(WatermarkFrame, state, 0.3)
end, true)

CreateToggle(HudTab, "Target Hud", "Show player info when aiming", function(state)
    TargetHudEnabled = state
    AnimateVisibility(TargetHudFrame, state, 0.3)
end, true)

CreateToggle(HudTab, "GUI Visible", "Show/hide main GUI", function(state)
    MainFrameVisible = state
    AnimateVisibility(MainFrame, state, 0.3)
end, true)

CreateDropdown(HudTab, "Animation Style", "Choose animation for visibility toggles", AnimationTypes, 1, function(mode, index)
    CurrentAnimation = mode
    Notify("Animation", "Changed to " .. mode, 1.5, theme.Accent)
end)

CreateSlider(HudTab, "Target FOV", "Detection range from screen center", 10, 200, TargetFov, function(value)
    TargetFov = value
    -- Обновляем значение в системе конфигов
    ConfigSystem:updateSliderValue("Target FOV", value)
end, "")

-- ============== MOVEMENT TAB ==============
CreateToggle(MovementTab, "Enable Flight", "Fly around the map", function(state)
    if state then
        EnableFlight()
    else
        DisableFlight()
    end
end)

CreateKeyBind(MovementTab, "Flight Key", "Key to fly up", FlightKeyName, function(keyCode, keyName)
    FlightKey = keyCode
    FlightKeyName = keyName
    Notify("Flight", "Key set to: " .. keyName, 1.5, theme.Accent)
end)

CreateSlider(MovementTab, "Flight Speed", "How fast you fly", 10, 200, FlightSpeed, function(value)
    FlightSpeed = value
end, "")

CreateDropdown(MovementTab, "Flight Mode", "Choose flight style", flightModes, 1, function(mode, index)
    FlightMode = mode
end)

CreateSlider(MovementTab, "Flight Smoothness", "For Smooth mode only", 0.1, 1, FlightSmoothness, function(value)
    FlightSmoothness = value
end, "")

CreateToggle(MovementTab, "Infinite Jump", "Jump infinitely in the air", function(state)
    InfiniteJumpEnabled = state
    if state then
        Notify("Infinite Jump", "Enabled - Hold key to jump", 2, theme.Accent)
    else
        Notify("Infinite Jump", "Disabled", 1.5, theme.Accent)
    end
end)

CreateKeyBind(MovementTab, "Jump Key", "Key to activate infinite jump", InfiniteJumpKeyName, function(keyCode, keyName)
    InfiniteJumpKey = keyCode
    InfiniteJumpKeyName = keyName
    Notify("Infinite Jump", "Key set to: " .. keyName, 1.5, theme.Accent)
end)

CreateSlider(MovementTab, "Jump Power", "How high you jump", 30, 200, InfiniteJumpPower, function(value)
    InfiniteJumpPower = value
end, "")

CreateSlider(MovementTab, "Jump Cooldown", "Time between jumps (seconds)", 0, 1, InfiniteJumpCooldown, function(value)
    InfiniteJumpCooldown = value
end, "s")

-- ============== TRAILS TAB ==============
CreateToggle(TrailsTab, "Enable Trails", "Create trails behind YOUR character", function(state)
    TrailsEnabled = state
    if not state then
        TrailPoints = {}
    end
    if state then
        Notify("Trails", "Enabled - Type: " .. TrailType, 2, TrailColor)
    else
        Notify("Trails", "Disabled", 1.5, theme.Accent)
    end
end)

CreateDropdown(TrailsTab, "Trail Type", "Choose trail style", trailTypes, 1, function(mode, index)
    TrailType = mode
    Notify("Trails", "Type changed to: " .. mode, 1.5, TrailColor)
end)

CreateColorPicker(TrailsTab, "Trail Color", "Choose trail color (for non-special types)", TrailColor, function(color)
    TrailColor = color
end)

CreateDropdown(TrailsTab, "Attachment", "Which body part to attach trail to", trailAttachments, 1, function(mode, index)
    TrailAttachment = mode
end)

CreateSlider(TrailsTab, "Trail Length", "Number of trail points", 5, 30, TrailLength, function(value)
    TrailLength = math.floor(value)
end, "")

CreateSlider(TrailsTab, "Trail Width", "Thickness of trail", 0.1, 3, TrailWidth, function(value)
    TrailWidth = value
end, "")

CreateSlider(TrailsTab, "Trail Transparency", "Opacity of trail", 0, 0.8, TrailTransparency, function(value)
    TrailTransparency = value
end, "")

-- ============== RINGS TAB ==============
CreateToggle(RingsTab, "Enable Rings", "Show rings around YOUR character", function(state)
    RingsEnabled = state
    if not state then
        for _, ring in pairs(Rings) do
            pcall(function() ring:Destroy() end)
        end
        Rings = {}
    end
    if state then
        Notify("Rings", "Enabled - Type: " .. RingsType, 2, RingsColor)
    else
        Notify("Rings", "Disabled", 1.5, theme.Accent)
    end
end)

CreateDropdown(RingsTab, "Ring Type", "Choose ring style", ringTypes, 1, function(mode, index)
    RingsType = mode
    Notify("Rings", "Type changed to: " .. mode, 1.5, RingsColor)
end)

CreateDropdown(RingsTab, "Ring Shape", "Choose shape of ring elements", ringShapes, 1, function(mode, index)
    RingsShape = mode
end)

CreateDropdown(RingsTab, "Color Mode", "How colors change", ringColorModes, 1, function(mode, index)
    RingsColorMode = mode
end)

CreateColorPicker(RingsTab, "Base Color", "Main ring color", RingsColor, function(color)
    RingsColor = color
end)

CreateSlider(RingsTab, "Ring Count", "Number of rings", 1, 10, RingsCount, function(value)
    RingsCount = math.floor(value)
end, "")

CreateSlider(RingsTab, "Radius", "Distance from player", 2, 30, RingsRadius, function(value)
    RingsRadius = value
end, "")

CreateSlider(RingsTab, "Width", "Thickness of rings", 0.1, 3, RingsWidth, function(value)
    RingsWidth = value
end, "")

CreateSlider(RingsTab, "Speed", "Rotation speed", 0, 20, RingsSpeed, function(value)
    RingsSpeed = value
end, "")

CreateSlider(RingsTab, "Height", "Vertical position", -15, 15, RingsHeight, function(value)
    RingsHeight = value
end, "")

CreateSlider(RingsTab, "Transparency", "Ring opacity", 0, 0.9, RingsTransparency, function(value)
    RingsTransparency = value
end, "")

CreateSlider(RingsTab, "Glow", "Light intensity", 1, 30, RingsGlow, function(value)
    RingsGlow = value
end, "")

CreateSlider(RingsTab, "Rainbow Speed", "Speed of color change", 0.01, 2, RingsRainbowSpeed, function(value)
    RingsRainbowSpeed = value
end, "")

-- ============== AIMBOT TAB ==============
CreateToggle(AimbotTab, "Enable Aimbot", "Advanced aimbot with prediction", function(state)
    AimbotEnabled = state
    if state then
        Notify("Aimbot", "Enabled - FOV: " .. AimbotFov, 2, theme.Accent)
    else
        Notify("Aimbot", "Disabled", 1.5, theme.Accent)
    end
end)

CreateSlider(AimbotTab, "Aimbot FOV", "Detection range in pixels", 30, 300, AimbotFov, function(value)
    AimbotFov = value
    if AimbotFovCircle then
        AimbotFovCircle.Size = UDim2.new(0, value * 2, 0, value * 2)
        AimbotFovCircle.Position = UDim2.new(0.5, -value, 0.5, -value)
    end
end, "")

CreateToggle(AimbotTab, "Show FOV", "Display aimbot range circle", function(state)
    AimbotFovVisible = state
    if AimbotFovCircle then
        AimbotFovCircle.Visible = state
    end
end, true)

CreateColorPicker(AimbotTab, "FOV Color", "Choose FOV circle color", AimbotFovColor, function(color)
    AimbotFovColor = color
    if AimbotFovCircle then
        AimbotFovCircle.BorderColor3 = color
    end
end)

CreateSlider(AimbotTab, "Smoothness", "Aiming smoothness (1-100)", 1, 100, AimbotSmoothness, function(value)
    AimbotSmoothness = value
end, "")

CreateSlider(AimbotTab, "Prediction", "Movement prediction amount", 0.01, 0.5, AimbotPrediction, function(value)
    AimbotPrediction = value
end, "")

CreateDropdown(AimbotTab, "Prediction Mode", "How prediction is calculated", AimbotPredictionModes, 1, function(mode, index)
    AimbotPredictionMode = mode
end)

CreateDropdown(AimbotTab, "Hit Part", "Which part to aim at", aimbotParts, 1, function(mode, index)
    AimbotHitpart = mode
end)

CreateToggle(AimbotTab, "Team Check", "Don't aim at teammates", function(state)
    AimbotTeamCheck = state
end)

CreateToggle(AimbotTab, "Visible Check", "Only aim if visible", function(state)
    AimbotVisibleCheck = state
end)

CreateKeyBind(AimbotTab, "Aimbot Key", "Key to activate aimbot", AimbotKeyName, function(keyCode, keyName)
    AimbotKey = keyCode
    AimbotKeyName = keyName
    Notify("Aimbot", "Key set to: " .. keyName, 1.5, theme.Accent)
end)

CreateToggle(AimbotTab, "Auto Fire", "Automatically shoot when aiming", function(state)
    AimbotAutoFire = state
end)

CreateDropdown(AimbotTab, "Auto Fire Mode", "Shooting pattern", AimbotAutoFireModes, 1, function(mode, index)
    AimbotAutoFireMode = mode
end)

CreateSlider(AimbotTab, "Fire Delay", "Delay between shots (seconds)", 0.01, 0.5, AimbotFireDelay, function(value)
    AimbotFireDelay = value
end, "s")

CreateSlider(AimbotTab, "Burst Count", "Shots per burst", 1, 5, AimbotBurstCount, function(value)
    AimbotBurstCount = math.floor(value)
end, "")

CreateSlider(AimbotTab, "Burst Delay", "Delay between burst shots", 0.01, 0.2, AimbotBurstDelay, function(value)
    AimbotBurstDelay = value
end, "s")

-- ============== SPEED TAB ==============
CreateToggle(SpeedTab, "Enable Speed Boost", "Enhanced speed control system", function(state)
    SpeedEnabled = state
    if not state then
        if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = SpeedBaseSpeed
        end
    end
    if state then
        Notify("Speed Boost", "Enabled - Mode: " .. SpeedMode, 2, theme.Accent)
    else
        Notify("Speed Boost", "Disabled", 1.5, theme.Accent)
    end
end)

CreateDropdown(SpeedTab, "Speed Mode", "How speed boost works", SpeedModes, 1, function(mode, index)
    SpeedMode = mode
end)

CreateSlider(SpeedTab, "Base Speed", "Normal walking speed", 10, 30, SpeedBaseSpeed, function(value)
    SpeedBaseSpeed = value
    if not SpeedEnabled then
        if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = value
        end
    end
end, "")

CreateSlider(SpeedTab, "Boost Speed", "Speed when boosted", 20, 120, SpeedBoostSpeed, function(value)
    SpeedBoostSpeed = value
end, "")

CreateKeyBind(SpeedTab, "Speed Key", "Key to activate speed boost", SpeedKeyName, function(keyCode, keyName)
    SpeedKey = keyCode
    SpeedKeyName = keyName
    Notify("Speed", "Key set to: " .. keyName, 1.5, theme.Accent)
end)

CreateSlider(SpeedTab, "Boost Duration", "How long boost lasts (Timed mode)", 0.1, 5, SpeedDuration, function(value)
    SpeedDuration = value
end, "s")

CreateSlider(SpeedTab, "Boost Cooldown", "Time between boosts", 0, 5, SpeedCooldown, function(value)
    SpeedCooldown = value
end, "s")

-- ============== PARTICLES TAB ==============
CreateToggle(ParticlesTab, "Enable Particles", "Spawn particles around YOUR character", function(state)
    ParticlesEnabled = state
    
    if state then
        task.spawn(function()
            while ParticlesEnabled do
                pcall(function()
                    if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local root = LocalPlayer.Character.HumanoidRootPart
                        
                        for i = 1, ParticleCount do
                            local particle = Instance.new("Part")
                            particle.Name = "CrackPlayerParticle"
                            particle.Anchored = true
                            particle.CanCollide = false
                            particle.Material = Enum.Material.Neon
                            particle.BrickColor = BrickColor.new(ParticleColor)
                            particle.Transparency = 0.2
                            particle.Size = Vector3.new(ParticleSize, ParticleSize, ParticleSize)
                            
                            local angle = math.random() * 2 * math.pi
                            local radius = math.random(ParticleSpread * 5, ParticleSpread * 15) / 10
                            local height = math.random(-ParticleHeight * 10, ParticleHeight * 20) / 10
                            
                            particle.CFrame = root.CFrame * CFrame.new(
                                math.cos(angle) * radius,
                                height,
                                math.sin(angle) * radius
                            )
                            
                            particle.Parent = workspace
                            
                            table.insert(particles, {particle, tick()})
                        end
                        
                        local currentTime = tick()
                        for i = #particles, 1, -1 do
                            if currentTime - particles[i][2] > ParticleLifetime then
                                pcall(function() particles[i][1]:Destroy() end)
                                table.remove(particles, i)
                            end
                        end
                    end
                end)
                wait(ParticleSpeed)
            end
        end)
        Notify("Particles", "Enabled - Color: " .. ParticleType, 2, ParticleColor)
    else
        for _, particle in pairs(particles) do
            pcall(function() particle[1]:Destroy() end)
        end
        particles = {}
        Notify("Particles", "Disabled", 1.5, theme.Accent)
    end
end)

CreateDropdown(ParticlesTab, "Particle Type", "Choose visual effect", particleTypesList, 1, function(mode, index)
    ParticleType = mode
end)

CreateDropdown(ParticlesTab, "Particle Shape", "Choose particle shape", particleShapes, 1, function(mode, index)
    ParticleShape = mode
end)

CreateColorPicker(ParticlesTab, "Particle Color", "Choose particle color", ParticleColor, function(color)
    ParticleColor = color
end)

CreateSlider(ParticlesTab, "Size", "Particle size", 0.1, 3, ParticleSize, function(value)
    ParticleSize = value
end, "")

CreateSlider(ParticlesTab, "Count", "Number of particles", 5, 30, ParticleCount, function(value)
    ParticleCount = math.floor(value)
end, "")

CreateSlider(ParticlesTab, "Speed", "Spawn rate", 0.05, 0.5, ParticleSpeed, function(value)
    ParticleSpeed = value
end, "s")

CreateSlider(ParticlesTab, "Lifetime", "How long particles last", 0.5, 5, ParticleLifetime, function(value)
    ParticleLifetime = value
end, "s")

-- ============== SKY TAB ==============
CreateToggle(SkyTab, "Enable Sky Particles", "Spawn particles in the sky", function(state)
    SkyParticlesEnabled = state
    
    if state then
        task.spawn(function()
            while SkyParticlesEnabled do
                pcall(function()
                    if LocalPlayer and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local root = LocalPlayer.Character.HumanoidRootPart
                        
                        for i = 1, SkyParticleCount do
                            local particle = Instance.new("Part")
                            particle.Name = "CrackSkyParticle"
                            particle.Anchored = true
                            particle.CanCollide = false
                            particle.Material = Enum.Material.Neon
                            particle.BrickColor = BrickColor.new(SkyParticleColor)
                            particle.Size = Vector3.new(SkyParticleSize, SkyParticleSize, SkyParticleSize)
                            particle.Transparency = 0.1
                            
                            local x = math.random(-SkyParticleSpread, SkyParticleSpread)
                            local z = math.random(-SkyParticleSpread, SkyParticleSpread)
                            local y = math.random(30, SkyParticleHeight)
                            
                            particle.CFrame = CFrame.new(
                                root.Position.X + x,
                                root.Position.Y + y,
                                root.Position.Z + z
                            )
                            
                            particle.Parent = workspace
                            
                            table.insert(skyParticles, {particle, tick()})
                        end
                        
                        local currentTime = tick()
                        for i = #skyParticles, 1, -1 do
                            if currentTime - skyParticles[i][2] > SkyParticleLifetime then
                                pcall(function() skyParticles[i][1]:Destroy() end)
                                table.remove(skyParticles, i)
                            end
                        end
                    end
                end)
                wait(SkyParticleSpeed)
            end
        end)
        Notify("Sky Particles", "Enabled - Type: " .. SkyParticleType, 2, SkyParticleColor)
    else
        for _, particle in pairs(skyParticles) do
            pcall(function() particle[1]:Destroy() end)
        end
        skyParticles = {}
        Notify("Sky Particles", "Disabled", 1.5, theme.Accent)
    end
end)

CreateDropdown(SkyTab, "Sky Type", "Choose sky effect", skyParticleTypesList, 1, function(mode, index)
    SkyParticleType = mode
end)

CreateColorPicker(SkyTab, "Sky Color", "Choose sky particle color", SkyParticleColor, function(color)
    SkyParticleColor = color
end)

CreateSlider(SkyTab, "Size", "Particle size", 0.3, 5, SkyParticleSize, function(value)
    SkyParticleSize = value
end, "")

CreateSlider(SkyTab, "Count", "Number of particles", 10, 100, SkyParticleCount, function(value)
    SkyParticleCount = math.floor(value)
end, "")

CreateSlider(SkyTab, "Speed", "Spawn rate", 0.1, 1, SkyParticleSpeed, function(value)
    SkyParticleSpeed = value
end, "s")

CreateSlider(SkyTab, "Lifetime", "How long particles last", 2, 10, SkyParticleLifetime, function(value)
    SkyParticleLifetime = value
end, "s")

-- ============== CONFIG TAB ==============
CreateButton(ConfigTab, "Refresh Configs", "Reload list of saved configs", function()
    for _, child in pairs(ConfigTab.Content:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    local configs = ConfigSystem:getConfigs()
    
    for _, configName in pairs(configs) do
        local ConfigFrame = Instance.new("Frame")
        ConfigFrame.Name = configName .. "Frame"
        ConfigFrame.Size = UDim2.new(1, -10, 0, 50)
        ConfigFrame.BackgroundColor3 = theme.Tertiary
        ConfigFrame.BackgroundTransparency = theme.Transparency
        ConfigFrame.BorderSizePixel = 0
        ConfigFrame.Parent = ConfigTab.Content
        
        local ConfigCorner = Instance.new("UICorner")
        ConfigCorner.CornerRadius = UDim.new(0, 8)
        ConfigCorner.Parent = ConfigFrame
        
        local ConfigName = Instance.new("TextLabel")
        ConfigName.Size = UDim2.new(0.5, -10, 1, 0)
        ConfigName.Position = UDim2.new(0, 10, 0, 0)
        ConfigName.BackgroundTransparency = 1
        ConfigName.TextColor3 = theme.Text
        ConfigName.Text = configName
        ConfigName.Font = Enum.Font.SourceSans
        ConfigName.TextSize = 14
        ConfigName.TextXAlignment = Enum.TextXAlignment.Left
        ConfigName.Parent = ConfigFrame
        
        local LoadButton = Instance.new("TextButton")
        LoadButton.Size = UDim2.new(0, 60, 0, 30)
        LoadButton.Position = UDim2.new(1, -130, 0.5, -15)
        LoadButton.BackgroundColor3 = theme.Success
        LoadButton.BackgroundTransparency = theme.Transparency
        LoadButton.TextColor3 = theme.Text
        LoadButton.Text = "Load"
        LoadButton.Font = Enum.Font.SourceSans
        LoadButton.TextSize = 13
        LoadButton.BorderSizePixel = 0
        LoadButton.Parent = ConfigFrame
        
        local LoadCorner = Instance.new("UICorner")
        LoadCorner.CornerRadius = UDim.new(0, 4)
        LoadCorner.Parent = LoadButton
        
        local DeleteButton = Instance.new("TextButton")
        DeleteButton.Size = UDim2.new(0, 60, 0, 30)
        DeleteButton.Position = UDim2.new(1, -65, 0.5, -15)
        DeleteButton.BackgroundColor3 = theme.Error
        DeleteButton.BackgroundTransparency = theme.Transparency
        DeleteButton.TextColor3 = theme.Text
        DeleteButton.Text = "Delete"
        DeleteButton.Font = Enum.Font.SourceSans
        DeleteButton.TextSize = 13
        DeleteButton.BorderSizePixel = 0
        DeleteButton.Parent = ConfigFrame
        
        local DeleteCorner = Instance.new("UICorner")
        DeleteCorner.CornerRadius = UDim.new(0, 4)
        DeleteCorner.Parent = DeleteButton
        
        LoadButton.MouseButton1Click:Connect(function()
            if ConfigSystem:loadConfig(configName) then
                ConfigSystem:updateUIFromConfig()
            end
        end)
        
        DeleteButton.MouseButton1Click:Connect(function()
            if ConfigSystem:deleteConfig(configName) then
                ConfigFrame:Destroy()
            end
        end)
    end
    
    local SaveFrame = Instance.new("Frame")
    SaveFrame.Name = "SaveFrame"
    SaveFrame.Size = UDim2.new(1, -10, 0, 55)
    SaveFrame.BackgroundColor3 = theme.Tertiary
    SaveFrame.BackgroundTransparency = theme.Transparency
    SaveFrame.BorderSizePixel = 0
    SaveFrame.Parent = ConfigTab.Content
    
    local SaveCorner = Instance.new("UICorner")
    SaveCorner.CornerRadius = UDim.new(0, 8)
    SaveCorner.Parent = SaveFrame
    
    local SaveBox = Instance.new("TextBox")
    SaveBox.Size = UDim2.new(0.7, -15, 0, 35)
    SaveBox.Position = UDim2.new(0, 10, 0.5, -17.5)
    SaveBox.BackgroundColor3 = theme.Tertiary
    SaveBox.BackgroundTransparency = theme.Transparency
    SaveBox.TextColor3 = theme.Text
    SaveBox.PlaceholderColor3 = theme.TextSecondary
    SaveBox.PlaceholderText = "Config name"
    SaveBox.Font = Enum.Font.SourceSans
    SaveBox.TextSize = 14
    SaveBox.Text = ""
    SaveBox.ClearTextOnFocus = false
    SaveBox.Parent = SaveFrame
    
    local SaveBoxCorner = Instance.new("UICorner")
    SaveBoxCorner.CornerRadius = UDim.new(0, 4)
    SaveBoxCorner.Parent = SaveBox
    
    local SaveButton = Instance.new("TextButton")
    SaveButton.Size = UDim2.new(0.25, -5, 0, 35)
    SaveButton.Position = UDim2.new(0.75, -5, 0.5, -17.5)
    SaveButton.BackgroundColor3 = theme.Accent
    SaveButton.BackgroundTransparency = theme.Transparency
    SaveButton.TextColor3 = theme.Text
    SaveButton.Text = "Save"
    SaveButton.Font = Enum.Font.SourceSansBold
    SaveButton.TextSize = 14
    SaveButton.BorderSizePixel = 0
    SaveButton.Parent = SaveFrame
    
    local SaveButtonCorner = Instance.new("UICorner")
    SaveButtonCorner.CornerRadius = UDim.new(0, 4)
    SaveButtonCorner.Parent = SaveButton
    
    SaveButton.MouseButton1Click:Connect(function()
        local name = SaveBox.Text
        if name and name ~= "" then
            if ConfigSystem:saveConfig(name) then
                SaveBox.Text = ""
                for _, child in pairs(ConfigTab.Content:GetChildren()) do
                    if child:IsA("Frame") then
                        child:Destroy()
                    end
                end
                wait(0.1)
                CreateButton(ConfigTab, "Refresh Configs", "Reload list of saved configs", function() end)
            end
        end
    end)
end)

-- ============== SETTINGS TAB ==============
function ApplyOptimizer()
    if optimizerThread then
        coroutine.close(optimizerThread)
        optimizerThread = nil
    end
    
    optimizerThread = coroutine.create(function()
        while OptimizerEnabled do
            pcall(function()
                settings().Rendering.QualityLevel = 1
                Lighting.GlobalShadows = false
                Lighting.FogEnd = 9e9
                setfpscap(30)
                collectgarbage()
            end)
            wait(1)
        end
    end)
    coroutine.resume(optimizerThread)
end

function RemoveOptimizer()
    if optimizerThread then
        coroutine.close(optimizerThread)
        optimizerThread = nil
    end
    
    pcall(function()
        settings().Rendering.QualityLevel = 21
        Lighting.GlobalShadows = true
        Lighting.FogEnd = 100000
        setfpscap(60)
    end)
end

CreateToggle(SettingsTab, "Optimizer", "Optimize Roblox for maximum performance", function(state)
    OptimizerEnabled = state
    
    if state then
        ApplyOptimizer()
        Notify("Optimizer", "Enabled - Performance mode", 2, theme.Accent)
    else
        RemoveOptimizer()
        Notify("Optimizer", "Disabled - Quality restored", 2, theme.Accent)
    end
end)

-- Кнопки для смены темы
CreateButton(SettingsTab, "Default Theme", "Switch to Default theme", function()
    SetTheme("Default")
end)

CreateButton(SettingsTab, "Dark Theme", "Switch to Dark theme", function()
    SetTheme("Dark")
end)

CreateButton(SettingsTab, "Light Theme", "Switch to Light theme", function()
    SetTheme("Light")
end)

CreateButton(SettingsTab, "Purple Theme", "Switch to Purple theme", function()
    SetTheme("Purple")
end)

CreateButton(SettingsTab, "Blue Theme", "Switch to Blue theme", function()
    SetTheme("Blue")
end)

CreateButton(SettingsTab, "Red Theme", "Switch to Red theme", function()
    SetTheme("Red")
end)

CreateButton(SettingsTab, "Green Theme", "Switch to Green theme", function()
    SetTheme("Green")
end)

CreateButton(SettingsTab, "Destroy GUI", "Close and remove all features", function()
    for _, particle in pairs(particles) do
        pcall(function() particle[1]:Destroy() end)
    end
    for _, particle in pairs(skyParticles) do
        pcall(function() particle[1]:Destroy() end)
    end
    for _, ring in pairs(Rings) do
        pcall(function() ring:Destroy() end)
    end
    if AimbotFovCircle then
        AimbotFovCircle:Destroy()
    end
    DisableFlight()
    RemoveInvisible()
    RemoveShiny()
    RemoveOptimizer()
    if TargetHudFrame then
        TargetHudFrame:Destroy()
    end
    if WatermarkFrame then
        WatermarkFrame:Destroy()
    end
    if fpsBoostThread then
        coroutine.close(fpsBoostThread)
    end
    if espUpdateThread then
        task.cancel(espUpdateThread)
    end
    ScreenGui:Destroy()
    Notify("Crack", "Goodbye!", 2, theme.Accent)
end)

-- ============== СОЗДАНИЕ ЭЛЕМЕНТОВ GUI ==============
CreateTargetHud(ScreenGui)
CreateWatermark(ScreenGui)
CreateAimbotFovCircle(ScreenGui)
AimbotFovCircle.Visible = AimbotFovVisible

-- ============== ОБРАБОТЧИКИ КЛАВИШ ==============
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        MainFrameVisible = not MainFrameVisible
        AnimateVisibility(MainFrame, MainFrameVisible, 0.3)
    end
end)

-- ============== ОСНОВНЫЕ ЦИКЛЫ ОБНОВЛЕНИЯ ==============
RunService.RenderStepped:Connect(function()
    if FlightEnabled then
        UpdateFlight()
    end
end)

RunService.RenderStepped:Connect(UpdateTargetHud)
RunService.RenderStepped:Connect(UpdateWatermark)
RunService.RenderStepped:Connect(UpdateTrail)
RunService.RenderStepped:Connect(UpdateRings)
RunService.RenderStepped:Connect(UpdateSpeed)

RunService.RenderStepped:Connect(function()
    if AimbotEnabled then
        local shouldAim = false
        if AimbotKey == "Always" then
            shouldAim = true
        elseif typeof(AimbotKey) == "EnumItem" then
            if AimbotKey.EnumType == Enum.UserInputType then
                shouldAim = UserInputService:IsMouseButtonPressed(AimbotKey)
            else
                shouldAim = UserInputService:IsKeyDown(AimbotKey)
            end
        end
        
        if shouldAim then
            local target = getClosestTarget()
            AimbotCurrentTarget = target
            
            if target then
                local camera = workspace.CurrentCamera
                local targetPos = target.PredictedPos or target.Part.Position
                
                local cameraPos = camera.CFrame.Position
                local direction = (targetPos - cameraPos).Unit
                
                local currentLook = camera.CFrame.LookVector
                local smoothFactor = 1 / (AimbotSmoothness * 2)
                local newLook = currentLook:Lerp(direction, smoothFactor)
                
                camera.CFrame = CFrame.lookAt(cameraPos, cameraPos + newLook)
                
                if AimbotAutoFire then
                    local currentTime = tick()
                    
                    if AimbotAutoFireMode == "Normal" then
                        if currentTime - AimbotLastFire > AimbotFireDelay then
                            wait(AimbotTriggerDelay)
                            mouse1click()
                            AimbotLastFire = currentTime
                        end
                        
                    elseif AimbotAutoFireMode == "Rapid" then
                        if currentTime - AimbotLastFire > AimbotFireDelay * 0.5 then
                            wait(AimbotTriggerDelay)
                            mouse1click()
                            AimbotLastFire = currentTime
                        end
                        
                    elseif AimbotAutoFireMode == "Burst" then
                        if currentTime - AimbotLastFire > AimbotFireDelay then
                            for i = 1, AimbotBurstCount do
                                wait(AimbotTriggerDelay)
                                mouse1click()
                                wait(AimbotBurstDelay)
                            end
                            AimbotLastFire = currentTime
                        end
                    end
                end
            end
        else
            AimbotCurrentTarget = nil
        end
    end
end)

-- ============== ЗАВЕРШЕНИЕ ==============
CloseButton.MouseButton1Click:Connect(function()
    for _, particle in pairs(particles) do
        pcall(function() particle[1]:Destroy() end)
    end
    for _, particle in pairs(skyParticles) do
        pcall(function() particle[1]:Destroy() end)
    end
    for _, ring in pairs(Rings) do
        pcall(function() ring:Destroy() end)
    end
    if AimbotFovCircle then
        AimbotFovCircle:Destroy()
    end
    DisableFlight()
    RemoveInvisible()
    RemoveShiny()
    RemoveOptimizer()
    if TargetHudFrame then
        TargetHudFrame:Destroy()
    end
    if WatermarkFrame then
        WatermarkFrame:Destroy()
    end
    if fpsBoostThread then
        coroutine.close(fpsBoostThread)
    end
    if espUpdateThread then
        task.cancel(espUpdateThread)
    end
    ScreenGui:Destroy()
    Notify("Crack", "Goodbye!", 2, theme.Accent)
end)

print("========================================")

Notify("Crack", "Successfully loaded v1.2.1", 3, theme.Accent)
end
