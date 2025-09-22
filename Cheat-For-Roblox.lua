local Player = game:GetService("Players").LocalPlayer
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

if CoreGui:FindFirstChild("MegaCheatMenu") then
    CoreGui.MegaCheatMenu:Destroy()
end

-- СОЗДАЕМ МЕНЮ
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MegaCheatMenu"
ScreenGui.Parent = CoreGui

-- МАЛЕНЬКАЯ КНОПКА
local MiniButton = Instance.new("TextButton")
MiniButton.Size = UDim2.new(0, 40, 0, 40)
MiniButton.Position = UDim2.new(0, 10, 0, 10)
MiniButton.Text = "🔥"
MiniButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
MiniButton.TextColor3 = Color3.new(1, 1, 1)
MiniButton.Font = Enum.Font.GothamBold
MiniButton.TextSize = 18
MiniButton.AutoButtonColor = false
MiniButton.ZIndex = 10

local MiniCorner = Instance.new("UICorner")
MiniCorner.CornerRadius = UDim.new(0, 8)
MiniCorner.Parent = MiniButton

-- ОСНОВНОЕ МЕНЮ (СКРЫТОЕ)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 400)
MainFrame.Position = UDim2.new(0, 10, 0, 10)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- ЗАГОЛОВОК
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.Text = "🔥 MEGA CHEAT MENU [Drag]"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame

-- КНОПКА ЗАКРЫТИЯ
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 25, 0, 25)
CloseButton.Position = UDim2.new(1, -30, 0, 5)
CloseButton.Text = "X"
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CloseButton.TextColor3 = Color3.new(1, 1, 1)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 12
CloseButton.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 4)
CloseCorner.Parent = CloseButton

-- ТАБЫ
local TabsFrame = Instance.new("Frame")
TabsFrame.Size = UDim2.new(1, 0, 0, 30)
TabsFrame.Position = UDim2.new(0, 0, 0, 35)
TabsFrame.BackgroundTransparency = 1
TabsFrame.Parent = MainFrame

local MovementTab = Instance.new("TextButton")
MovementTab.Size = UDim2.new(0.5, 0, 1, 0)
MovementTab.Position = UDim2.new(0, 0, 0, 0)
MovementTab.Text = "MOVEMENT"
MovementTab.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
MovementTab.TextColor3 = Color3.new(1, 1, 1)
MovementTab.Font = Enum.Font.Gotham
MovementTab.TextSize = 12
MovementTab.Parent = TabsFrame

local TeleportTab = Instance.new("TextButton")
TeleportTab.Size = UDim2.new(0.5, 0, 1, 0)
TeleportTab.Position = UDim2.new(0.5, 0, 0, 0)
TeleportTab.Text = "TELEPORT"
TeleportTab.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
TeleportTab.TextColor3 = Color3.new(1, 1, 1)
TeleportTab.Font = Enum.Font.Gotham
TeleportTab.TextSize = 12
TeleportTab.Parent = TabsFrame

-- КОНТЕНТ MOVEMENT
local MovementContent = Instance.new("Frame")
MovementContent.Size = UDim2.new(1, 0, 1, -65)
MovementContent.Position = UDim2.new(0, 0, 0, 65)
MovementContent.BackgroundTransparency = 1
MovementContent.Parent = MainFrame

-- INF JUMP
local InfJumpToggle = Instance.new("TextButton")
InfJumpToggle.Size = UDim2.new(0.9, 0, 0, 35)
InfJumpToggle.Position = UDim2.new(0.05, 0, 0, 10)
InfJumpToggle.Text = "INF JUMP: OFF"
InfJumpToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
InfJumpToggle.TextColor3 = Color3.new(1, 1, 1)
InfJumpToggle.Font = Enum.Font.Gotham
InfJumpToggle.TextSize = 12
InfJumpToggle.AutoButtonColor = false
InfJumpToggle.Parent = MovementContent

-- NOCLIP
local NoclipToggle = Instance.new("TextButton")
NoclipToggle.Size = UDim2.new(0.9, 0, 0, 35)
NoclipToggle.Position = UDim2.new(0.05, 0, 0, 55)
NoclipToggle.Text = "NOCLIP: OFF"
NoclipToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
NoclipToggle.TextColor3 = Color3.new(1, 1, 1)
NoclipToggle.Font = Enum.Font.Gotham
NoclipToggle.TextSize = 12
NoclipToggle.AutoButtonColor = false
NoclipToggle.Parent = MovementContent

-- WALKSPEED
local WalkSpeedLabel = Instance.new("TextLabel")
WalkSpeedLabel.Size = UDim2.new(0.9, 0, 0, 20)
WalkSpeedLabel.Position = UDim2.new(0.05, 0, 0, 100)
WalkSpeedLabel.Text = "WALKSPEED: 16"
WalkSpeedLabel.TextColor3 = Color3.new(1, 1, 1)
WalkSpeedLabel.BackgroundTransparency = 1
WalkSpeedLabel.Font = Enum.Font.Gotham
WalkSpeedLabel.TextSize = 12
WalkSpeedLabel.Parent = MovementContent

local WalkSpeedSlider = Instance.new("TextButton")
WalkSpeedSlider.Size = UDim2.new(0.9, 0, 0, 20)
WalkSpeedSlider.Position = UDim2.new(0.05, 0, 0, 125)
WalkSpeedSlider.Text = ""
WalkSpeedSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
WalkSpeedSlider.BorderSizePixel = 0
WalkSpeedSlider.Parent = MovementContent

local WalkSpeedFill = Instance.new("Frame")
WalkSpeedFill.Size = UDim2.new(16/100, 0, 1, 0)
WalkSpeedFill.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
WalkSpeedFill.BorderSizePixel = 0
WalkSpeedFill.Parent = WalkSpeedSlider

-- JUMP POWER
local JumpPowerLabel = Instance.new("TextLabel")
JumpPowerLabel.Size = UDim2.new(0.9, 0, 0, 20)
JumpPowerLabel.Position = UDim2.new(0.05, 0, 0, 155)
JumpPowerLabel.Text = "JUMP POWER: 50"
JumpPowerLabel.TextColor3 = Color3.new(1, 1, 1)
JumpPowerLabel.BackgroundTransparency = 1
JumpPowerLabel.Font = Enum.Font.Gotham
JumpPowerLabel.TextSize = 12
JumpPowerLabel.Parent = MovementContent

local JumpPowerSlider = Instance.new("TextButton")
JumpPowerSlider.Size = UDim2.new(0.9, 0, 0, 20)
JumpPowerSlider.Position = UDim2.new(0.05, 0, 0, 180)
JumpPowerSlider.Text = ""
JumpPowerSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
JumpPowerSlider.BorderSizePixel = 0
JumpPowerSlider.Parent = MovementContent

local JumpPowerFill = Instance.new("Frame")
JumpPowerFill.Size = UDim2.new(50/500, 0, 1, 0)
JumpPowerFill.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
JumpPowerFill.BorderSizePixel = 0
JumpPowerFill.Parent = JumpPowerSlider

-- КНОПКИ БЫСТРОЙ УСТАНОВКИ
local SpeedButtonsFrame = Instance.new("Frame")
SpeedButtonsFrame.Size = UDim2.new(0.9, 0, 0, 25)
SpeedButtonsFrame.Position = UDim2.new(0.05, 0, 0, 210)
SpeedButtonsFrame.BackgroundTransparency = 1
SpeedButtonsFrame.Parent = MovementContent

local Speed16 = Instance.new("TextButton")
Speed16.Size = UDim2.new(0.3, 0, 1, 0)
Speed16.Position = UDim2.new(0, 0, 0, 0)
Speed16.Text = "16"
Speed16.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
Speed16.TextColor3 = Color3.new(1, 1, 1)
Speed16.Font = Enum.Font.Gotham
Speed16.TextSize = 10
Speed16.Parent = SpeedButtonsFrame

local Speed50 = Instance.new("TextButton")
Speed50.Size = UDim2.new(0.3, 0, 1, 0)
Speed50.Position = UDim2.new(0.35, 0, 0, 0)
Speed50.Text = "50"
Speed50.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
Speed50.TextColor3 = Color3.new(1, 1, 1)
Speed50.Font = Enum.Font.Gotham
Speed50.TextSize = 10
Speed50.Parent = SpeedButtonsFrame

local Speed100 = Instance.new("TextButton")
Speed100.Size = UDim2.new(0.3, 0, 1, 0)
Speed100.Position = UDim2.new(0.7, 0, 0, 0)
Speed100.Text = "100"
Speed100.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
Speed100.TextColor3 = Color3.new(1, 1, 1)
Speed100.Font = Enum.Font.Gotham
Speed100.TextSize = 10
Speed100.Parent = SpeedButtonsFrame

local JumpButtonsFrame = Instance.new("Frame")
JumpButtonsFrame.Size = UDim2.new(0.9, 0, 0, 25)
JumpButtonsFrame.Position = UDim2.new(0.05, 0, 0, 245)
JumpButtonsFrame.BackgroundTransparency = 1
JumpButtonsFrame.Parent = MovementContent

local Jump50 = Instance.new("TextButton")
Jump50.Size = UDim2.new(0.3, 0, 1, 0)
Jump50.Position = UDim2.new(0, 0, 0, 0)
Jump50.Text = "50"
Jump50.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
Jump50.TextColor3 = Color3.new(1, 1, 1)
Jump50.Font = Enum.Font.Gotham
Jump50.TextSize = 10
Jump50.Parent = JumpButtonsFrame

local Jump500 = Instance.new("TextButton")
Jump500.Size = UDim2.new(0.3, 0, 1, 0)
Jump500.Position = UDim2.new(0.35, 0, 0, 0)
Jump500.Text = "500"
Jump500.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
Jump500.TextColor3 = Color3.new(1, 1, 1)
Jump500.Font = Enum.Font.Gotham
Jump500.TextSize = 10
Jump500.Parent = JumpButtonsFrame

local Jump1000 = Instance.new("TextButton")
Jump1000.Size = UDim2.new(0.3, 0, 1, 0)
Jump1000.Position = UDim2.new(0.7, 0, 0, 0)
Jump1000.Text = "1000"
Jump1000.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
Jump1000.TextColor3 = Color3.new(1, 1, 1)
Jump1000.Font = Enum.Font.Gotham
Jump1000.TextSize = 10
Jump1000.Parent = JumpButtonsFrame

-- КОНТЕНТ TELEPORT (СКРЫТЫЙ)
local TeleportContent = Instance.new("Frame")
TeleportContent.Size = UDim2.new(1, 0, 1, -65)
TeleportContent.Position = UDim2.new(0, 0, 0, 65)
TeleportContent.BackgroundTransparency = 1
TeleportContent.Visible = false
TeleportContent.Parent = MainFrame

-- TELEPORT TO PLAYER
local PlayerNameBox = Instance.new("TextBox")
PlayerNameBox.Size = UDim2.new(0.6, 0, 0, 30)
PlayerNameBox.Position = UDim2.new(0.05, 0, 0, 10)
PlayerNameBox.Text = "PlayerName"
PlayerNameBox.PlaceholderText = "Enter player name"
PlayerNameBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
PlayerNameBox.TextColor3 = Color3.new(1, 1, 1)
PlayerNameBox.Font = Enum.Font.Gotham
PlayerNameBox.TextSize = 12
PlayerNameBox.Parent = TeleportContent

local TeleportPlayerBtn = Instance.new("TextButton")
TeleportPlayerBtn.Size = UDim2.new(0.3, 0, 0, 30)
TeleportPlayerBtn.Position = UDim2.new(0.67, 0, 0, 10)
TeleportPlayerBtn.Text = "TP TO"
TeleportPlayerBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
TeleportPlayerBtn.TextColor3 = Color3.new(1, 1, 1)
TeleportPlayerBtn.Font = Enum.Font.Gotham
TeleportPlayerBtn.TextSize = 12
TeleportPlayerBtn.Parent = TeleportContent

-- TELEPORT TO COORDS
local CoordXBox = Instance.new("TextBox")
CoordXBox.Size = UDim2.new(0.3, 0, 0, 30)
CoordXBox.Position = UDim2.new(0.05, 0, 0, 50)
CoordXBox.Text = "0"
CoordXBox.PlaceholderText = "X"
CoordXBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
CoordXBox.TextColor3 = Color3.new(1, 1, 1)
CoordXBox.Font = Enum.Font.Gotham
CoordXBox.TextSize = 12
CoordXBox.Parent = TeleportContent

local CoordYBox = Instance.new("TextBox")
CoordYBox.Size = UDim2.new(0.3, 0, 0, 30)
CoordYBox.Position = UDim2.new(0.37, 0, 0, 50)
CoordYBox.Text = "0"
CoordYBox.PlaceholderText = "Y"
CoordYBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
CoordYBox.TextColor3 = Color3.new(1, 1, 1)
CoordXBox.Font = Enum.Font.Gotham
CoordYBox.TextSize = 12
CoordYBox.Parent = TeleportContent

local CoordZBox = Instance.new("TextBox")
CoordZBox.Size = UDim2.new(0.3, 0, 0, 30)
CoordZBox.Position = UDim2.new(0.69, 0, 0, 50)
CoordZBox.Text = "0"
CoordZBox.PlaceholderText = "Z"
CoordZBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
CoordZBox.TextColor3 = Color3.new(1, 1, 1)
CoordZBox.Font = Enum.Font.Gotham
CoordZBox.TextSize = 12
CoordZBox.Parent = TeleportContent

local TeleportCoordBtn = Instance.new("TextButton")
TeleportCoordBtn.Size = UDim2.new(0.9, 0, 0, 30)
TeleportCoordBtn.Position = UDim2.new(0.05, 0, 0, 90)
TeleportCoordBtn.Text = "TELEPORT TO COORDS"
TeleportCoordBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
TeleportCoordBtn.TextColor3 = Color3.new(1, 1, 1)
TeleportCoordBtn.Font = Enum.Font.Gotham
TeleportCoordBtn.TextSize = 12
TeleportCoordBtn.Parent = TeleportContent

MiniButton.Parent = ScreenGui
MainFrame.Parent = ScreenGui

-- ПЕРЕМЕННЫЕ
local infJumpEnabled = false
local noclipEnabled = false
local currentWalkSpeed = 16
local currentJumpPower = 50
local jumpLoop = nil
local noclipLoop = nil

-- ФУНКЦИИ
local function StopInfJump()
    if jumpLoop then
        jumpLoop:Disconnect()
        jumpLoop = nil
    end
end

local function StartInfJump()
    StopInfJump()
    jumpLoop = game:GetService("RunService").Heartbeat:Connect(function()
        if infJumpEnabled and Player.Character and Player.Character:FindFirstChild("Humanoid") then
            if UIS:IsKeyDown(Enum.KeyCode.Space) then
                Player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
end

local function StopNoclip()
    if noclipLoop then
        noclipLoop:Disconnect()
        noclipLoop = nil
    end
end

local function StartNoclip()
    StopNoclip()
    noclipLoop = game:GetService("RunService").Stepped:Connect(function()
        if noclipEnabled and Player.Character then
            for _, part in pairs(Player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end)
end

local function UpdateWalkSpeed()
    if Player.Character and Player.Character:FindFirstChild("Humanoid") then
        Player.Character.Humanoid.WalkSpeed = currentWalkSpeed
    end
    WalkSpeedLabel.Text = "WALKSPEED: " .. currentWalkSpeed
    WalkSpeedFill.Size = UDim2.new(currentWalkSpeed/100, 0, 1, 0)
end

local function UpdateJumpPower()
    if Player.Character and Player.Character:FindFirstChild("Humanoid") then
        Player.Character.Humanoid.JumpPower = currentJumpPower
    end
    JumpPowerLabel.Text = "JUMP POWER: " .. currentJumpPower
    JumpPowerFill.Size = UDim2.new(currentJumpPower/500, 0, 1, 0)
end

local function TeleportToPlayer(playerName)
    local targetPlayer = game:GetService("Players"):FindFirstChild(playerName)
    if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
        Player.Character:SetPrimaryPartCFrame(targetPlayer.Character.HumanoidRootPart.CFrame)
        print("Teleported to " .. playerName)
    else
        print("Player not found!")
    end
end

local function TeleportToCoords(x, y, z)
    if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
        Player.Character.HumanoidRootPart.CFrame = CFrame.new(tonumber(x), tonumber(y), tonumber(z))
        print("Teleported to " .. x .. ", " .. y .. ", " .. z)
    end
end

-- ОТКРЫТИЕ/ЗАКРЫТИЕ МЕНЮ
MiniButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    if MainFrame.Visible then
        MiniButton.Text = "📂"
    else
        MiniButton.Text = "🔥"
    end
end)

CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    MiniButton.Text = "🔥"
end)

-- ПЕРЕКЛЮЧЕНИЕ ТАБОВ
MovementTab.MouseButton1Click:Connect(function()
    MovementContent.Visible = true
    TeleportContent.Visible = false
    MovementTab.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
    TeleportTab.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
end)

TeleportTab.MouseButton1Click:Connect(function()
    MovementContent.Visible = false
    TeleportContent.Visible = true
    MovementTab.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    TeleportTab.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
end)

-- INF JUMP
InfJumpToggle.MouseButton1Click:Connect(function()
    infJumpEnabled = not infJumpEnabled
    if infJumpEnabled then
        InfJumpToggle.Text = "INF JUMP: ON"
        InfJumpToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        StartInfJump()
    else
        InfJumpToggle.Text = "INF JUMP: OFF"
        InfJumpToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        StopInfJump()
    end
end)

-- NOCLIP
NoclipToggle.MouseButton1Click:Connect(function()
    noclipEnabled = not noclipEnabled
    if noclipEnabled then
        NoclipToggle.Text = "NOCLIP: ON"
        NoclipToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        StartNoclip()
    else
        NoclipToggle.Text = "NOCLIP: OFF"
        NoclipToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
        StopNoclip()
    end
end)

-- СЛАЙДЕРЫ
local function CreateSlider(slider, fill, min, max, updateFunc)
    slider.MouseButton1Down:Connect(function()
        local connection
        connection = game:GetService("RunService").Heartbeat:Connect(function()
            local mouse = game:GetService("Players").LocalPlayer:GetMouse()
            local x = math.clamp(mouse.X - slider.AbsolutePosition.X, 0, slider.AbsoluteSize.X)
            local ratio = x / slider.AbsoluteSize.X
            local value = math.floor(min + ratio * (max - min))
            updateFunc(value)
            
            if not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                connection:Disconnect()
            end
        end)
    end)
end

CreateSlider(WalkSpeedSlider, WalkSpeedFill, 16, 100, function(value)
    currentWalkSpeed = value
    UpdateWalkSpeed()
end)

CreateSlider(JumpPowerSlider, JumpPowerFill, 50, 500, function(value)
    currentJumpPower = value
    UpdateJumpPower()
end)

-- БЫСТРЫЕ КНОПКИ
Speed16.MouseButton1Click:Connect(function() currentWalkSpeed = 16 UpdateWalkSpeed() end)
Speed50.MouseButton1Click:Connect(function() currentWalkSpeed = 50 UpdateWalkSpeed() end)
Speed100.MouseButton1Click:Connect(function() currentWalkSpeed = 100 UpdateWalkSpeed() end)

Jump50.MouseButton1Click:Connect(function() currentJumpPower = 50 UpdateJumpPower() end)
Jump500.MouseButton1Click:Connect(function() currentJumpPower = 500 UpdateJumpPower() end)
Jump1000.MouseButton1Click:Connect(function() currentJumpPower = 1000 UpdateJumpPower() end)

-- TELEPORT
TeleportPlayerBtn.MouseButton1Click:Connect(function()
    TeleportToPlayer(PlayerNameBox.Text)
end)

TeleportCoordBtn.MouseButton1Click:Connect(function()
    TeleportToCoords(CoordXBox.Text, CoordYBox.Text, CoordZBox.Text)
end)

-- ПЕРЕТАСКИВАНИЕ МЕНЮ
local dragging = false
local dragStart, startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

Title.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ЗАПУСК
UpdateWalkSpeed()
UpdateJumpPower()
print("MEGA CHEAT MENU LOADED - CLICK FIRE BUTTON TO OPEN")
