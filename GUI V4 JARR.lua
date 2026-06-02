--[[
    BROOKHAVEN ELITE | PREMIUM EDITION
    VERSION: 5.0 | LANGUAGE: ENGLISH
    🎨 MODERN UI | SMOOTH ANIMATION | DRAGGABLE
    📂 COLLAPSIBLE MENU (OPEN/CLOSE)
    👁️ ADVANCED ESP | ALL FEATURES
    💎 LUXURY DESIGN | CLEAN & ELEGANT
]]

-- SERVICES
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Debris = game:GetService("Debris")

-- // CORE CONFIG & STATE MANAGEMENT
local Config = {
    Enabled = {
        Flight = false,
        Speed = false,
        GodMode = false,
        NoClip = false,
        Invisible = false,
        AlwaysDay = false,
        UnlockAll = false,
        SuperCar = false,
        ESP = false
    },
    Settings = {
        FlightSpeed = 130,
        WalkSpeed = 480,
        JumpPower = 650,
        Gravity = 0,
        NormalGravity = 1,
        MenuOpen = true -- STATE MENU BUKA/TUTUP
    },
    Character = nil,
    Humanoid = nil,
    RootPart = nil,
    UI = {},
    ESP = {}
}

-- // COLOR PALETTE (ELEGANT THEME)
local Theme = {
    Primary = Color3.fromRGB(40, 120, 255),      -- BIRU ELEGAN
    Secondary = Color3.fromRGB(30, 30, 40),     -- DARK BACKGROUND
    Accent = Color3.fromRGB(255, 80, 120),      -- MERAH MUDA LEMBUT
    Success = Color3.fromRGB(40, 200, 80),      -- HIJAU AKTIF
    Text = Color3.fromRGB(255, 255, 255),        -- PUTIH TEKS
    Dark = Color3.fromRGB(15, 15, 25)            -- GELAP DALAM
}

-- ==============================================
-- 🎨 ADVANCED UI SYSTEM | LUXURY DESIGN
-- ==============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrookhavenElite_Premium"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 99999
ScreenGui.IgnoreGuiInset = true

-- MAIN CONTAINER (ROOT)
local MainContainer = Instance.new("Frame")
MainContainer.Name = "MainContainer"
MainContainer.Parent = ScreenGui
MainContainer.Size = UDim2.new(0, 240, 0, 520)
MainContainer.Position = UDim2.new(0.02, 0, 0.02, 0)
MainContainer.BackgroundTransparency = 1
MainContainer.Active = true
MainContainer.Draggable = true -- BISA GESER SEMUA

-- BACKGROUND PANEL
local Background = Instance.new("Frame")
Background.Name = "Background"
Background.Parent = MainContainer
Background.Size = UDim2.new(1, 0, 1, 0)
Background.BackgroundColor3 = Theme.Secondary
Background.BorderSizePixel = 0
Background.ClipsDescendants = true
Background.CornerRadius = UDim.new(0, 12) -- SUDUT BULAT ELEGAN

-- GRADIENT BACKGROUND
local BackgroundGradient = Instance.new("UIGradient")
BackgroundGradient.Parent = Background
BackgroundGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Dark),
    ColorSequenceKeypoint.new(1, Theme.Secondary)
})
BackgroundGradient.Rotation = 45

-- SHADOW EFFECT (TAMBAH KEDALAMAN)
local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Parent = MainContainer
Shadow.Size = UDim2.new(1, 20, 1, 20)
Shadow.Position = UDim2.new(0, -10, 0, -10)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261983"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.6
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.ZIndex = -1

-- ==============================================
-- 📂 TITLE BAR WITH TOGGLE BUTTON (BUKA/TUTUP)
-- ==============================================
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = Background
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Theme.Primary
TitleBar.BorderSizePixel = 0
TitleBar.CornerRadius = UDim.new(0, 12)

-- TITLE GRADIENT
local TitleGradient = Instance.new("UIGradient")
TitleGradient.Parent = TitleBar
TitleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Theme.Primary),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 160, 255))
})

-- JUDUL TEKS
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = TitleBar
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "🚀 BROOKHAVEN ELITE"
TitleLabel.TextColor3 = Theme.Text
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

-- TOMBOL BUKA/TUTUP MENU
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = TitleBar
ToggleButton.Size = UDim2.new(0, 35, 0, 35)
ToggleButton.Position = UDim2.new(1, -40, 0.5, -17.5)
ToggleButton.BackgroundColor3 = Color3.new(1,1,1)
ToggleButton.BackgroundTransparency = 0.9
ToggleButton.Text = "−"
ToggleButton.TextColor3 = Theme.Text
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 20
ToggleButton.AutoButtonColor = false
ToggleButton.CornerRadius = UDim.new(0, 8)

-- KONTEN MENU (YANG BISA DISEMBUNYIKAN)
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = Background
ContentFrame.Size = UDim2.new(1, -10, 1, -55)
ContentFrame.Position = UDim2.new(0, 5, 0, 50)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Visible = true

-- ANIMASI BUKA TUTUP
ToggleButton.MouseButton1Click:Connect(function()
    Config.Settings.MenuOpen = not Config.Settings.MenuOpen
    ToggleButton.Text = Config.Settings.MenuOpen and "−" or "+"
    
    if Config.Settings.MenuOpen then
        -- BUKA DENGAN ANIMASI
        TweenService:Create(Background, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 240, 0, 520)
        }):Play()
        task.delay(0.2, function() ContentFrame.Visible = true end)
    else
        -- TUTUP RAPI
        ContentFrame.Visible = false
        TweenService:Create(Background, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 240, 0, 45)
        }):Play()
    end
end)

-- ==============================================
-- 🎯 PREMIUM BUTTON SYSTEM (ELEGAN & HALUS)
-- ==============================================
local function CreatePremiumButton(Name, PositionY, Icon)
    -- TOMBOL UTAMA
    local Button = Instance.new("Frame")
    Button.Name = "Btn_"..Name
    Button.Parent = ContentFrame
    Button.Size = UDim2.new(1, -10, 0, 45)
    Button.Position = UDim2.new(0, 5, 0, PositionY * 50)
    Button.BackgroundColor3 = Theme.Dark
    Button.BorderSizePixel = 0
    Button.CornerRadius = UDim.new(0, 10)
    
    -- HOVER EFFECT
    local ButtonUI = Instance.new("UIStroke")
    ButtonUI.Parent = Button
    ButtonUI.Color = Theme.Primary
    ButtonUI.Thickness = 1
    ButtonUI.Transparency = 0.8
    
    -- IKON
    local IconLabel = Instance.new("TextLabel")
    IconLabel.Parent = Button
    IconLabel.Size = UDim2.new(0, 30, 1, -10)
    IconLabel.Position = UDim2.new(0, 10, 0, 5)
    IconLabel.BackgroundTransparency = 1
    IconLabel.Text = Icon
    IconLabel.TextColor3 = Theme.Text
    IconLabel.Font = Enum.Font.GothamBold
    IconLabel.TextSize = 18
    
    -- TEKS NAMA FITUR
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Parent = Button
    TextLabel.Size = UDim2.new(1, -50, 1, 0)
    TextLabel.Position = UDim2.new(0, 45, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = Name
    TextLabel.TextColor3 = Theme.Text
    TextLabel.Font = Enum.Font.GothamSemibold
    TextLabel.TextSize = 14
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    -- INDIKATOR STATUS (LINGKARAN KECIL)
    local Indicator = Instance.new("Frame")
    Indicator.Parent = Button
    Indicator.Size = UDim2.new(0, 12, 0, 12)
    Indicator.Position = UDim2.new(1, -20, 0.5, -6)
    Indicator.BackgroundColor3 = Color3.fromRGB(60,60,70)
    Indicator.CornerRadius = UDim.new(1, 0)
    
    -- AREA KLIK
    local Clicker = Instance.new("TextButton")
    Clicker.Parent = Button
    Clicker.Size = UDim2.new(1, 0, 1, 0)
    Clicker.BackgroundTransparency = 1
    Clicker.Text = ""
    Clicker.AutoButtonColor = false
    
    -- FUNGSI SET AKTIF/MATI
    function Button:SetActive(State)
        if State then
            TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Primary}):Play()
            TweenService:Create(Indicator, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Success}):Play()
            ButtonUI.Transparency = 0
        else
            TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Dark}):Play()
            TweenService:Create(Indicator, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60,60,70)}):Play()
            ButtonUI.Transparency = 0.8
        end
    end
    
    -- EFEK SENTUH
    Clicker.MouseEnter:Connect(function()
        TweenService:Create(ButtonUI, TweenInfo.new(0.1), {Transparency = 0}):Play()
    end)
    Clicker.MouseLeave:Connect(function()
        if not Button.ActiveState then
            TweenService:Create(ButtonUI, TweenInfo.new(0.1), {Transparency = 0.8}):Play()
        end
    end)
    
    Button.Clicker = Clicker
    Button.ActiveState = false
    return Button
end

-- // MEMBUAT SEMUA TOMBOL DENGAN DESAIN BARU
local Buttons = {
    Flight      = CreatePremiumButton("Flight", 0, "✈️"),
    Speed       = CreatePremiumButton("Super Speed", 1, "⚡"),
    GodMode     = CreatePremiumButton("God Mode", 2, "🛡️"),
    NoClip      = CreatePremiumButton("No Clip", 3, "🧱"),
    Invisible   = CreatePremiumButton("Invisible", 4, "👻"),
    ESP         = CreatePremiumButton("Player ESP", 5, "👁️"),
    AlwaysDay   = CreatePremiumButton("Always Day", 6, "☀️"),
    UnlockAll   = CreatePremiumButton("Unlock All", 7, "🔓"),
    SuperCar    = CreatePremiumButton("Super Car", 8, "🏎️")
}

-- // LOGIKA TOGGLE TOMBOL
for Name, Button in pairs(Buttons) do
    Button.Clicker.MouseButton1Click:Connect(function()
        Config.Enabled[Name] = not Config.Enabled[Name]
        Button.ActiveState = Config.Enabled[Name]
        Button:SetActive(Config.Enabled[Name])
        
        -- MATIKAN ESP & HAPUS GAMBAR JIKA DIMATIKAN
        if Name == "ESP" and not Config.Enabled.ESP then
            for _, DrawObj in pairs(Config.ESP) do
                if DrawObj then DrawObj:Remove() end
            end
            Config.ESP = {}
        end
    end)
end

-- ==============================================
-- 👁️ ADVANCED ESP SYSTEM (MODERN & RAPI)
-- ==============================================
local Drawing = loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Script/main/Module/Drawing.lua"))()

local function UpdateESP()
    if not Config.Enabled.ESP or not Config.RootPart then return end
    
    -- TAMBAH PLAYER BARU
    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and not Config.ESP[Player] then
            Config.ESP[Player] = {
                Line = Drawing.new("Line", {Thickness = 1.5, Color = Color3.fromRGB(0,255,120), Transparency = 0.7}),
                Box = Drawing.new("Square", {Thickness = 1, Color = Color3.fromRGB(255,50,50), Filled = false}),
                Text = Drawing.new("Text", {Font = 2, Size = 12, Color = Color3.new(1,1,1), Outline = true})
            }
        end
    end
    
    -- UPDATE POSISI
    for Player, ESP in pairs(Config.ESP) do
        if Player and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
            local HRP = Player.Character.HumanoidRootPart
            local Hum = Player.Character.Humanoid
            
            local Pos, Visible = Camera:WorldToViewportPoint(HRP.Position)
            
            if Visible then
                -- GARIS DARI TENGAH BAWAH LAYAR KE MUSUH
                ESP.Line.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
                ESP.Line.To = Vector2.new(Pos.X, Pos.Y)
                ESP.Line.Visible = true
                
                -- KOTAK DI ATAS KEPALA
                ESP.Box.Position = Vector2.new(Pos.X - 25, Pos.Y - 50)
                ESP.Box.Size = Vector2.new(50, 50)
                ESP.Box.Visible = true
                
                -- TEKS INFO
                local Distance = math.floor((Config.RootPart.Position - HRP.Position).Magnitude)
                ESP.Text.Text = string.format("%s\n❤️ %d | 📍 %dm", Player.Name, Hum.Health, Distance)
                ESP.Text.Position = Vector2.new(Pos.X - (ESP.Text.TextBounds.X/2), Pos.Y - 60)
                ESP.Text.Visible = true
            else
                ESP.Line.Visible = false
                ESP.Box.Visible = false
                ESP.Text.Visible = false
            end
        else
            if ESP.Line then ESP.Line.Visible = false end
            if ESP.Box then ESP.Box.Visible = false end
            if ESP.Text then ESP.Text.Visible = false end
        end
    end
end

-- ==============================================
-- ⚙️ CORE GAME SYSTEMS (OPTIMIZED)
-- ==============================================
-- REFRESH KARAKTER
local function RefreshCharacter()
    Config.Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    Config.Humanoid = Config.Character:WaitForChild("Humanoid")
    Config.RootPart = Config.Character:WaitForChild("HumanoidRootPart")
    
    -- RESET KEADAAN
    Config.Humanoid.PlatformStand = false
    Config.Humanoid.GravityScale = Config.Settings.NormalGravity
    Config.Humanoid.WalkSpeed = 16
    Config.Humanoid.JumpPower = 50
end

RefreshCharacter()
LocalPlayer.CharacterAdded:Connect(RefreshCharacter)

-- // MAIN LOOP
RunService.RenderStepped:Connect(function(Delta)
    if not Config.Character or not Config.Humanoid or not Config.RootPart then return end

    -- ✈️ FLIGHT
    if Config.Enabled.Flight then
        Config.Humanoid.PlatformStand = true
        Config.Humanoid.GravityScale = Config.Settings.Gravity
        local Dir = Camera.CFrame.LookVector
        Dir = Vector3.new(Dir.X, 0, Dir.Z).Unit
        Config.RootPart.Velocity = Dir * Config.Settings.FlightSpeed + Vector3.new(0, 10, 0)
    else
        if Config.Humanoid.PlatformStand then Config.Humanoid.PlatformStand = false end
        if Config.Humanoid.GravityScale ~= 1 then Config.Humanoid.GravityScale = 1 end
    end

    -- ⚡ SPEED
    Config.Humanoid.WalkSpeed = Config.Enabled.Speed and Config.Settings.WalkSpeed or 16
    Config.Humanoid.JumpPower = Config.Enabled.Speed and Config.Settings.JumpPower or 50

    -- 🛡️ GOD MODE
    if Config.Enabled.GodMode then
        pcall(function() Config.Humanoid.Health = math.huge Config.Humanoid.MaxHealth = math.huge end)
    end

    -- 🧱 NO CLIP
    Config.RootPart.CanCollide = not Config.Enabled.NoClip
    for _, Part in pairs(Config.Character:GetDescendants()) do
        if Part:IsA("BasePart") then Part.CanCollide = not Config.Enabled.NoClip end
    end

    -- 👻 INVISIBLE
    local Transp = Config.Enabled.Invisible and 1 or 0
    for _, Obj in pairs(Config.Character:GetDescendants()) do
        if Obj:IsA("BasePart") or Obj:IsA("Decal") then Obj.Transparency = Transp end
    end
    Config.Humanoid.DisplayDistanceType = Config.Enabled.Invisible and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer

    -- ☀️ ALWAYS DAY
    if Config.Enabled.AlwaysDay then
        Workspace.Lighting.ClockTime = 12
        Workspace.Lighting.Brightness = 5
        Workspace.Lighting.FogEnd = 9e9
    end

    -- 🔓 UNLOCK ALL
    if Config.Enabled.UnlockAll then
        pcall(function()
            for _, Obj in pairs(Workspace:GetDescendants()) do
                if Obj:IsA("ClickDetector") and Obj.Parent:FindFirstChild("Door") then fireclickdetector(Obj) end
                if Obj:IsA("ProximityPrompt") then Obj.MaxActivationDistance = 9999 end
            end
        end)
    end

    -- 🏎️ SUPER CAR
    if Config.Enabled.SuperCar then
        local Seat = Config.Character.Parent:FindFirstChildOfClass("VehicleSeat")
        if Seat then
            for _, Motor in pairs(Seat.Parent:GetDescendants()) do
                if Motor:IsA("LinearVelocity") then Motor.MaxForce = Vector3.new(math.huge,math.huge,math.huge) Motor.Velocity *= 4 end
            end
        end
    end

    -- 👁️ UPDATE ESP
    UpdateESP()
end)
