-- ============================================
-- STEAL A BRAINROT - PREMIUM DELTA SCRIPT
-- FULLY DRAGGABLE & MOVABLE UI
-- ============================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local plr = Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")
local pg = plr:WaitForChild("PlayerGui")

-- Game State
local gameState = {
    lagEnabled = false,
    lagAmount = 0.15,
    autoPlayActive = false,
    autoLeftActive = false,
    autoRightActive = false,
    botLockActive = false,
    dropBrainrotActive = false,
    lagSteal = 8,
    lagBoost = 10.1,
    normalSpeed = 53,
    carrySpeed = 29,
    currentMode = "Carrying",
}

local targetPlayer = nil
local lastLagTime = 0

-- Create Main Container
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DeltaMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = pg

-- ============ MAIN PANEL (LEFT) ============

local mainPanel = Instance.new("Frame")
mainPanel.Name = "MainPanel"
mainPanel.Size = UDim2.new(0, 300, 0, 420)
mainPanel.Position = UDim2.new(0, 160, 0.5, -210)
mainPanel.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
mainPanel.BorderColor3 = Color3.fromRGB(100, 100, 120)
mainPanel.BorderSizePixel = 2
mainPanel.Parent = screenGui

-- Make main panel draggable
local mainDragging = false
local mainDragStart = nil
local mainFrameStart = nil

-- Draggable Header
local headerBg = Instance.new("Frame")
headerBg.Name = "Header"
headerBg.Size = UDim2.new(1, 0, 0, 50)
headerBg.BackgroundColor3 = Color3.fromRGB(40, 20, 20)
headerBg.BorderColor3 = Color3.fromRGB(200, 50, 50)
headerBg.BorderSizePixel = 2
headerBg.Parent = mainPanel

-- Gradient Effect
local gradientFrame = Instance.new("Frame")
gradientFrame.Size = UDim2.new(1, 0, 0, 3)
gradientFrame.Position = UDim2.new(0, 0, 0, 50)
gradientFrame.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
gradientFrame.BorderSizePixel = 0
gradientFrame.Parent = mainPanel

-- Logo
local logoIcon = Instance.new("TextLabel")
logoIcon.Size = UDim2.new(0, 30, 0, 30)
logoIcon.Position = UDim2.new(0, 8, 0, 10)
logoIcon.BackgroundColor3 = Color3.fromRGB(255, 100, 50)
logoIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
logoIcon.TextSize = 16
logoIcon.Font = Enum.Font.GothamBold
logoIcon.Text = "Δ"
logoIcon.BorderColor3 = Color3.fromRGB(255, 100, 100)
logoIcon.BorderSizePixel = 1
logoIcon.Parent = headerBg

-- Title
local headerText = Instance.new("TextLabel")
headerText.Size = UDim2.new(0.7, 0, 1, 0)
headerText.Position = UDim2.new(0, 45, 0, 0)
headerText.BackgroundTransparency = 1
headerText.TextColor3 = Color3.fromRGB(255, 150, 100)
headerText.TextSize = 14
headerText.Font = Enum.Font.GothamBold
headerText.Text = "DELTA EXPLOIT"
headerText.TextXAlignment = Enum.TextXAlignment.Left
headerText.Parent = headerBg

-- Minimize Button
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -68, 0, 10)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 50)
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 18
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Text = "−"
minimizeBtn.BorderColor3 = Color3.fromRGB(200, 200, 0)
minimizeBtn.BorderSizePixel = 1
minimizeBtn.Parent = headerBg

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -38, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Text = "×"
closeBtn.BorderColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.BorderSizePixel = 1
closeBtn.Parent = headerBg

local mainMenuVisible = true
local scrollVisible = true

minimizeBtn.MouseButton1Click:Connect(function()
    scrollVisible = not scrollVisible
    scrollFrame.Visible = scrollVisible
    mainPanel.Size = scrollVisible and UDim2.new(0, 300, 0, 420) or UDim2.new(0, 300, 0, 55)
end)

closeBtn.MouseButton1Click:Connect(function()
    mainMenuVisible = not mainMenuVisible
    mainPanel.Visible = mainMenuVisible
    buttonPanel.Visible = mainMenuVisible
end)

-- Header drag setup
headerBg.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        mainDragging = true
        mainDragStart = input.Position
        mainFrameStart = mainPanel.Position
    end
end)

UserInputService.InputChanged:Connect(function(input, gp)
    if mainDragging and input.UserInputType == Enum.UserInputType.Mouse then
        local delta = input.Position - mainDragStart
        mainPanel.Position = mainFrameStart + UDim2.new(0, delta.X, 0, delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input, gp)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        mainDragging = false
    end
end)

-- ============ SCROLLING CONTENT FRAME ============

local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Name = "ScrollFrame"
scrollFrame.Size = UDim2.new(1, 0, 1, -55)
scrollFrame.Position = UDim2.new(0, 0, 0, 55)
scrollFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 150)
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 700)
scrollFrame.Parent = mainPanel

-- ============ SPEED SETTINGS SECTION ============

local speedTitle = Instance.new("TextLabel")
speedTitle.Size = UDim2.new(1, -20, 0, 22)
speedTitle.Position = UDim2.new(0, 10, 0, 10)
speedTitle.BackgroundColor3 = Color3.fromRGB(30, 15, 15)
speedTitle.TextColor3 = Color3.fromRGB(255, 150, 100)
speedTitle.TextSize = 11
speedTitle.Font = Enum.Font.GothamBold
speedTitle.Text = "⚙️ SPEED SETTINGS"
speedTitle.TextXAlignment = Enum.TextXAlignment.Left
speedTitle.BorderColor3 = Color3.fromRGB(200, 50, 50)
speedTitle.BorderSizePixel = 1
speedTitle.Parent = scrollFrame

local speedFrame1 = Instance.new("Frame")
speedFrame1.Size = UDim2.new(1, -20, 0, 30)
speedFrame1.Position = UDim2.new(0, 10, 0, 40)
speedFrame1.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
speedFrame1.BorderColor3 = Color3.fromRGB(80, 80, 100)
speedFrame1.BorderSizePixel = 1
speedFrame1.Parent = scrollFrame

local speedLabel1 = Instance.new("TextLabel")
speedLabel1.Size = UDim2.new(0.6, 0, 1, 0)
speedLabel1.BackgroundTransparency = 1
speedLabel1.TextColor3 = Color3.fromRGB(200, 200, 200)
speedLabel1.TextSize = 10
speedLabel1.Font = Enum.Font.Gotham
speedLabel1.Text = "Normal Speed"
speedLabel1.TextXAlignment = Enum.TextXAlignment.Left
speedLabel1.Parent = speedFrame1

local speedValue1 = Instance.new("TextLabel")
speedValue1.Size = UDim2.new(0.4, 0, 1, 0)
speedValue1.BackgroundTransparency = 1
speedValue1.TextColor3 = Color3.fromRGB(100, 255, 100)
speedValue1.TextSize = 11
speedValue1.Font = Enum.Font.GothamBold
speedValue1.Text = gameState.normalSpeed
speedValue1.TextXAlignment = Enum.TextXAlignment.Right
speedValue1.Parent = speedFrame1

local speedBar1 = Instance.new("Frame")
speedBar1.Size = UDim2.new(1, 0, 0, 2)
speedBar1.Position = UDim2.new(0, 0, 1, -2)
speedBar1.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
speedBar1.BorderSizePixel = 0
speedBar1.Parent = speedFrame1

local speedFrame2 = Instance.new("Frame")
speedFrame2.Size = UDim2.new(1, -20, 0, 30)
speedFrame2.Position = UDim2.new(0, 10, 0, 75)
speedFrame2.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
speedFrame2.BorderColor3 = Color3.fromRGB(80, 80, 100)
speedFrame2.BorderSizePixel = 1
speedFrame2.Parent = scrollFrame

local speedLabel2 = Instance.new("TextLabel")
speedLabel2.Size = UDim2.new(0.6, 0, 1, 0)
speedLabel2.BackgroundTransparency = 1
speedLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
speedLabel2.TextSize = 10
speedLabel2.Font = Enum.Font.Gotham
speedLabel2.Text = "Carry Speed"
speedLabel2.TextXAlignment = Enum.TextXAlignment.Left
speedLabel2.Parent = speedFrame2

local speedValue2 = Instance.new("TextLabel")
speedValue2.Size = UDim2.new(0.4, 0, 1, 0)
speedValue2.BackgroundTransparency = 1
speedValue2.TextColor3 = Color3.fromRGB(100, 255, 100)
speedValue2.TextSize = 11
speedValue2.Font = Enum.Font.GothamBold
speedValue2.Text = gameState.carrySpeed
speedValue2.TextXAlignment = Enum.TextXAlignment.Right
speedValue2.Parent = speedFrame2

local speedBar2 = Instance.new("Frame")
speedBar2.Size = UDim2.new(1, 0, 0, 2)
speedBar2.Position = UDim2.new(0, 0, 1, -2)
speedBar2.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
speedBar2.BorderSizePixel = 0
speedBar2.Parent = speedFrame2

local modeFrame = Instance.new("Frame")
modeFrame.Size = UDim2.new(1, -20, 0, 30)
modeFrame.Position = UDim2.new(0, 10, 0, 110)
modeFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
modeFrame.BorderColor3 = Color3.fromRGB(80, 80, 100)
modeFrame.BorderSizePixel = 1
modeFrame.Parent = scrollFrame

local modeLabel = Instance.new("TextLabel")
modeLabel.Size = UDim2.new(0.6, 0, 1, 0)
modeLabel.BackgroundTransparency = 1
modeLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
modeLabel.TextSize = 10
modeLabel.Font = Enum.Font.Gotham
modeLabel.Text = "Current Mode"
modeLabel.TextXAlignment = Enum.TextXAlignment.Left
modeLabel.Parent = modeFrame

local modeValue = Instance.new("TextLabel")
modeValue.Size = UDim2.new(0.4, 0, 1, 0)
modeValue.BackgroundTransparency = 1
modeValue.TextColor3 = Color3.fromRGB(255, 165, 0)
modeValue.TextSize = 11
modeValue.Font = Enum.Font.GothamBold
modeValue.Text = gameState.currentMode
modeValue.TextXAlignment = Enum.TextXAlignment.Right
modeValue.Parent = modeFrame

-- ============ LAGGER MODE SECTION ============

local laggerTitle = Instance.new("TextLabel")
laggerTitle.Size = UDim2.new(1, -20, 0, 22)
laggerTitle.Position = UDim2.new(0, 10, 0, 150)
laggerTitle.BackgroundColor3 = Color3.fromRGB(30, 25, 15)
laggerTitle.TextColor3 = Color3.fromRGB(255, 200, 100)
laggerTitle.TextSize = 11
laggerTitle.Font = Enum.Font.GothamBold
laggerTitle.Text = "⚡ LAGGER MODE"
laggerTitle.TextXAlignment = Enum.TextXAlignment.Left
laggerTitle.BorderColor3 = Color3.fromRGB(200, 150, 50)
laggerTitle.BorderSizePixel = 1
laggerTitle.Parent = scrollFrame

local lagBoostFrame = Instance.new("Frame")
lagBoostFrame.Size = UDim2.new(1, -20, 0, 30)
lagBoostFrame.Position = UDim2.new(0, 10, 0, 180)
lagBoostFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
lagBoostFrame.BorderColor3 = Color3.fromRGB(100, 80, 30)
lagBoostFrame.BorderSizePixel = 1
lagBoostFrame.Parent = scrollFrame

local lagBoostLabel = Instance.new("TextLabel")
lagBoostLabel.Size = UDim2.new(0.6, 0, 1, 0)
lagBoostLabel.BackgroundTransparency = 1
lagBoostLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
lagBoostLabel.TextSize = 10
lagBoostLabel.Font = Enum.Font.Gotham
lagBoostLabel.Text = "Lagger Boost"
lagBoostLabel.TextXAlignment = Enum.TextXAlignment.Left
lagBoostLabel.Parent = lagBoostFrame

local lagBoostValue = Instance.new("TextLabel")
lagBoostValue.Size = UDim2.new(0.4, 0, 1, 0)
lagBoostValue.BackgroundTransparency = 1
lagBoostValue.TextColor3 = Color3.fromRGB(255, 200, 100)
lagBoostValue.TextSize = 11
lagBoostValue.Font = Enum.Font.GothamBold
lagBoostValue.Text = gameState.lagBoost
lagBoostValue.TextXAlignment = Enum.TextXAlignment.Right
lagBoostValue.Parent = lagBoostFrame

local lagBar1 = Instance.new("Frame")
lagBar1.Size = UDim2.new(1, 0, 0, 2)
lagBar1.Position = UDim2.new(0, 0, 1, -2)
lagBar1.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
lagBar1.BorderSizePixel = 0
lagBar1.Parent = lagBoostFrame

local lagStealFrame = Instance.new("Frame")
lagStealFrame.Size = UDim2.new(1, -20, 0, 30)
lagStealFrame.Position = UDim2.new(0, 10, 0, 215)
lagStealFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
lagStealFrame.BorderColor3 = Color3.fromRGB(100, 80, 30)
lagStealFrame.BorderSizePixel = 1
lagStealFrame.Parent = scrollFrame

local lagStealLabel = Instance.new("TextLabel")
lagStealLabel.Size = UDim2.new(0.6, 0, 1, 0)
lagStealLabel.BackgroundTransparency = 1
lagStealLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
lagStealLabel.TextSize = 10
lagStealLabel.Font = Enum.Font.Gotham
lagStealLabel.Text = "Lagger Steal"
lagStealLabel.TextXAlignment = Enum.TextXAlignment.Left
lagStealLabel.Parent = lagStealFrame

local lagStealValue = Instance.new("TextLabel")
lagStealValue.Size = UDim2.new(0.4, 0, 1, 0)
lagStealValue.BackgroundTransparency = 1
lagStealValue.TextColor3 = Color3.fromRGB(255, 200, 100)
lagStealValue.TextSize = 11
lagStealValue.Font = Enum.Font.GothamBold
lagStealValue.Text = gameState.lagSteal
lagStealValue.TextXAlignment = Enum.TextXAlignment.Right
lagStealValue.Parent = lagStealFrame

local lagBar2 = Instance.new("Frame")
lagBar2.Size = UDim2.new(1, 0, 0, 2)
lagBar2.Position = UDim2.new(0, 0, 1, -2)
lagBar2.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
lagBar2.BorderSizePixel = 0
lagBar2.Parent = lagStealFrame

-- ============ FEATURES SECTION ============

local featureTitle = Instance.new("TextLabel")
featureTitle.Size = UDim2.new(1, -20, 0, 22)
featureTitle.Position = UDim2.new(0, 10, 0, 255)
featureTitle.BackgroundColor3 = Color3.fromRGB(15, 30, 20)
featureTitle.TextColor3 = Color3.fromRGB(100, 255, 150)
featureTitle.TextSize = 11
featureTitle.Font = Enum.Font.GothamBold
featureTitle.Text = "✓ FEATURES"
featureTitle.TextXAlignment = Enum.TextXAlignment.Left
featureTitle.BorderColor3 = Color3.fromRGB(50, 200, 100)
featureTitle.BorderSizePixel = 1
featureTitle.Parent = scrollFrame

local espFrame = Instance.new("Frame")
espFrame.Size = UDim2.new(1, -20, 0, 30)
espFrame.Position = UDim2.new(0, 10, 0, 285)
espFrame.BackgroundColor3 = Color3.fromRGB(25, 35, 25)
espFrame.BorderColor3 = Color3.fromRGB(80, 120, 80)
espFrame.BorderSizePixel = 1
espFrame.Parent = scrollFrame

local espLabel = Instance.new("TextLabel")
espLabel.Size = UDim2.new(0.7, 0, 1, 0)
espLabel.BackgroundTransparency = 1
espLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
espLabel.TextSize = 10
espLabel.Font = Enum.Font.Gotham
espLabel.Text = "Bot Lock"
espLabel.TextXAlignment = Enum.TextXAlignment.Left
espLabel.Parent = espFrame

local espToggle = Instance.new("TextButton")
espToggle.Size = UDim2.new(0.25, 0, 0.6, 0)
espToggle.Position = UDim2.new(0.7, 0, 0.2, 0)
espToggle.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
espToggle.TextColor3 = Color3.fromRGB(200, 200, 200)
espToggle.TextSize = 9
espToggle.Font = Enum.Font.GothamBold
espToggle.Text = "OFF"
espToggle.BorderColor3 = Color3.fromRGB(100, 100, 100)
espToggle.BorderSizePixel = 1
espToggle.Parent = espFrame

espToggle.MouseButton1Click:Connect(function()
    gameState.botLockActive = not gameState.botLockActive
    espToggle.BackgroundColor3 = gameState.botLockActive and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(100, 100, 100)
    espToggle.Text = gameState.botLockActive and "ON" or "OFF"
    espToggle.TextColor3 = gameState.botLockActive and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(200, 200, 200)
end)

-- ============ BUTTON PANEL (RIGHT) - DRAGGABLE ============

local buttonPanel = Instance.new("Frame")
buttonPanel.Name = "ButtonPanel"
buttonPanel.Size = UDim2.new(0, 160, 0, 420)
buttonPanel.Position = UDim2.new(0, 1080, 0.5, -210)
buttonPanel.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
buttonPanel.BorderColor3 = Color3.fromRGB(100, 100, 120)
buttonPanel.BorderSizePixel = 2
buttonPanel.Parent = screenGui

-- Make button panel draggable
local buttonDragging = false
local buttonDragStart = nil
local buttonFrameStart = nil

local buttonHeader = Instance.new("Frame")
buttonHeader.Name = "ButtonHeader"
buttonHeader.Size = UDim2.new(1, 0, 0, 40)
buttonHeader.BackgroundColor3 = Color3.fromRGB(40, 20, 20)
buttonHeader.BorderColor3 = Color3.fromRGB(200, 50, 50)
buttonHeader.BorderSizePixel = 2
buttonHeader.Parent = buttonPanel

local buttonHeaderText = Instance.new("TextLabel")
buttonHeaderText.Size = UDim2.new(0.7, 0, 1, 0)
buttonHeaderText.BackgroundTransparency = 1
buttonHeaderText.TextColor3 = Color3.fromRGB(255, 150, 100)
buttonHeaderText.TextSize = 12
buttonHeaderText.Font = Enum.Font.GothamBold
buttonHeaderText.Text = "ACTIONS"
buttonHeaderText.TextXAlignment = Enum.TextXAlignment.Left
buttonHeaderText.Parent = buttonHeader

-- Minimize Button for Button Panel
local buttonMinimizeBtn = Instance.new("TextButton")
buttonMinimizeBtn.Size = UDim2.new(0, 25, 0, 25)
buttonMinimizeBtn.Position = UDim2.new(1, -63, 0, 7)
buttonMinimizeBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 50)
buttonMinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
buttonMinimizeBtn.TextSize = 16
buttonMinimizeBtn.Font = Enum.Font.GothamBold
buttonMinimizeBtn.Text = "−"
buttonMinimizeBtn.BorderColor3 = Color3.fromRGB(200, 200, 0)
buttonMinimizeBtn.BorderSizePixel = 1
buttonMinimizeBtn.Parent = buttonHeader

local buttonGridVisible = true

buttonMinimizeBtn.MouseButton1Click:Connect(function()
    buttonGridVisible = not buttonGridVisible
    for _, btn in pairs(buttonPanel:GetChildren()) do
        if btn.Name:find("Btn") then
            btn.Visible = buttonGridVisible
        end
    end
    buttonPanel.Size = buttonGridVisible and UDim2.new(0, 160, 0, 420) or UDim2.new(0, 160, 0, 40)
end)

-- Close Button for Button Panel
local buttonCloseBtn = Instance.new("TextButton")
buttonCloseBtn.Size = UDim2.new(0, 25, 0, 25)
buttonCloseBtn.Position = UDim2.new(1, -32, 0, 7)
buttonCloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
buttonCloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
buttonCloseBtn.TextSize = 16
buttonCloseBtn.Font = Enum.Font.GothamBold
buttonCloseBtn.Text = "×"
buttonCloseBtn.BorderColor3 = Color3.fromRGB(255, 100, 100)
buttonCloseBtn.BorderSizePixel = 1
buttonCloseBtn.Parent = buttonHeader

buttonCloseBtn.MouseButton1Click:Connect(function()
    buttonPanel.Visible = not buttonPanel.Visible
end)

-- Button header drag setup
buttonHeader.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        buttonDragging = true
        buttonDragStart = input.Position
        buttonFrameStart = buttonPanel.Position
    end
end)

UserInputService.InputChanged:Connect(function(input, gp)
    if buttonDragging and input.UserInputType == Enum.UserInputType.Mouse then
        local delta = input.Position - buttonDragStart
        buttonPanel.Position = buttonFrameStart + UDim2.new(0, delta.X, 0, delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input, gp)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        buttonDragging = false
    end
end)

local buttonDivider = Instance.new("Frame")
buttonDivider.Size = UDim2.new(1, 0, 0, 2)
buttonDivider.Position = UDim2.new(0, 0, 0, 40)
buttonDivider.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
buttonDivider.BorderSizePixel = 0
buttonDivider.Parent = buttonPanel

-- ============ WORKING FUNCTIONS ============

local function dropBrainrot()
    if gameState.dropBrainrotActive then
        local args = {
            [1] = "DropBrainrot"
        }
        pcall(function()
            game:GetService("ReplicatedStorage"):FindFirstChild("ClientEvents"):FindFirstChild("DropBrainrot"):FireServer(unpack(args))
        end)
    end
end

local function botLock()
    if gameState.botLockActive then
        local closestPlayer = nil
        local closestDistance = 100
        
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= plr and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local distance = (p.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
                if distance < closestDistance then
                    closestDistance = distance
                    closestPlayer = p
                end
            end
        end
        
        if closestPlayer and closestPlayer.Character then
            local targetHRP = closestPlayer.Character:FindFirstChild("HumanoidRootPart")
            if targetHRP then
                hrp.CFrame = CFrame.new(hrp.Position, targetHRP.Position)
            end
        end
    end
end

-- Button Grid
local buttons = {
    {text = "TP\nDOWN", row = 0, col = 0, color = Color3.fromRGB(50, 30, 30)},
    {text = "RESET", row = 0, col = 1, color = Color3.fromRGB(30, 30, 50)},
    {text = "AUTO\nPLAY", row = 1, col = 0, color = Color3.fromRGB(30, 50, 30)},
    {text = "AUTO\nRIGHT", row = 1, col = 1, color = Color3.fromRGB(30, 50, 30)},
    {text = "DROP\nBRAINROT", row = 2, col = 0, color = Color3.fromRGB(50, 40, 20)},
    {text = "LAGGER", row = 2, col = 1, color = Color3.fromRGB(50, 30, 50)},
    {text = "BOT\nLOCK", row = 3, col = 0, color = Color3.fromRGB(40, 30, 50)},
    {text = "STEAL", row = 3, col = 1, color = Color3.fromRGB(50, 30, 20)},
}

local activeButtons = {}

for _, btnData in ipairs(buttons) do
    local btn = Instance.new("TextButton")
    btn.Name = "Btn_" .. btnData.text
    btn.Size = UDim2.new(0.42, 0, 0, 75)
    btn.Position = UDim2.new(0.05 + btnData.col * 0.5, 0, 0, 48 + btnData.row * 80)
    btn.BackgroundColor3 = btnData.color
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamBold
    btn.Text = btnData.text
    btn.BorderColor3 = Color3.fromRGB(150, 150, 150)
    btn.BorderSizePixel = 1
    btn.Parent = buttonPanel
    
    activeButtons[btnData.text] = false
    
    btn.MouseButton1Click:Connect(function()
        if btnData.text == "TP\nDOWN" then
            hrp.CFrame = CFrame.new(hrp.Position - Vector3.new(0, 50, 0))
            
        elseif btnData.text == "RESET" then
            hrp.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 10, 0))
            
        elseif btnData.text == "AUTO\nPLAY" then
            gameState.autoPlayActive = not gameState.autoPlayActive
            activeButtons[btnData.text] = gameState.autoPlayActive
            btn.BackgroundColor3 = gameState.autoPlayActive and Color3.fromRGB(50, 100, 50) or Color3.fromRGB(30, 50, 30)
            btn.TextColor3 = gameState.autoPlayActive and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(200, 200, 200)
            
        elseif btnData.text == "AUTO\nRIGHT" then
            gameState.autoRightActive = not gameState.autoRightActive
            activeButtons[btnData.text] = gameState.autoRightActive
            btn.BackgroundColor3 = gameState.autoRightActive and Color3.fromRGB(50, 100, 50) or Color3.fromRGB(30, 50, 30)
            btn.TextColor3 = gameState.autoRightActive and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(200, 200, 200)
            
        elseif btnData.text == "DROP\nBRAINROT" then
            gameState.dropBrainrotActive = not gameState.dropBrainrotActive
            activeButtons[btnData.text] = gameState.dropBrainrotActive
            btn.BackgroundColor3 = gameState.dropBrainrotActive and Color3.fromRGB(100, 80, 30) or Color3.fromRGB(50, 40, 20)
            btn.TextColor3 = gameState.dropBrainrotActive and Color3.fromRGB(255, 200, 100) or Color3.fromRGB(200, 200, 200)
            
        elseif btnData.text == "LAGGER" then
            gameState.lagEnabled = not gameState.lagEnabled
            activeButtons[btnData.text] = gameState.lagEnabled
            btn.BackgroundColor3 = gameState.lagEnabled and Color3.fromRGB(100, 50, 100) or Color3.fromRGB(50, 30, 50)
            btn.TextColor3 = gameState.lagEnabled and Color3.fromRGB(255, 100, 255) or Color3.fromRGB(200, 200, 200)
            
        elseif btnData.text == "BOT\nLOCK" then
            gameState.botLockActive = not gameState.botLockActive
            activeButtons[btnData.text] = gameState.botLockActive
            btn.BackgroundColor3 = gameState.botLockActive and Color3.fromRGB(50, 100, 100) or Color3.fromRGB(30, 50, 50)
            btn.TextColor3 = gameState.botLockActive and Color3.fromRGB(100, 255, 200) or Color3.fromRGB(200, 200, 200)
        end
    end)
end

-- ============ MAIN LOOP ============

RunService.RenderStepped:Connect(function()
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    -- Auto Play
    if gameState.autoPlayActive then
        hrp.CFrame = hrp.CFrame + hrp.CFrame.LookVector * 0.6
    end
    
    -- Auto Right
    if gameState.autoRightActive then
        hrp.CFrame = hrp.CFrame + hrp.CFrame.RightVector * 0.5
    end
    
    -- Lagger
    if gameState.lagEnabled and tick() - lastLagTime > 0.1 then
        for i = 1, 3 do
            hrp.CFrame = hrp.CFrame + Vector3.new(math.random(-1, 1), 0, math.random(-1, 1))
        end
        lastLagTime = tick()
    end
    
    -- Drop Brainrot
    dropBrainrot()
    
    -- Bot Lock
    botLock()
end)

print("✅ Premium Delta Script FULLY Loaded!")
print("🎮 Drag menus by headers | Click × to close | Click − to minimize")
