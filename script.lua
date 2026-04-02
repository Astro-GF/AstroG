-- Astro G🇧🇷 Menu Loadstring para Delta Executor
print("🔄 Iniciando Astro G🇧🇷...")

for i = 1, 3 do
    print(".")
    wait(0.3)
end

print("✅ Astro G carregado!")

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

wait(2)
print("⭐ Botão carregando...")

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AstroGMenu"
screenGui.Parent = playerGui
screenGui.ResetOnSpawn = false

-- Main Button ⭐
local mainButton = Instance.new("TextButton")
mainButton.Name = "MainButton"
mainButton.Parent = screenGui
mainButton.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
mainButton.Position = UDim2.new(0, 50, 0, 50)
mainButton.Size = UDim2.new(0, 60, 0, 60)
mainButton.Font = Enum.Font.GothamBold
mainButton.Text = "⭐"
mainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
mainButton.TextScaled = true
mainButton.Active = true
mainButton.Draggable = true

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 15)
mainCorner.Parent = mainButton

-- Menu Frame
local menuFrame = Instance.new("Frame")
menuFrame.Parent = screenGui
menuFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menuFrame.Position = UDim2.new(0, 120, 0, 50)
menuFrame.Size = UDim2.new(0, 200, 0, 150)
menuFrame.Visible = false
menuFrame.Active = true

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 12)
menuCorner.Parent = menuFrame

-- Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Parent = menuFrame
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 10, 0, 10)
titleLabel.Size = UDim2.new(1, -70, 0, 30)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "Astro G🇧🇷"
titleLabel.TextColor3 = Color3.fromRGB(0, 162, 255)
titleLabel.TextScaled = true

-- Speed 5x
local speedButton = Instance.new("TextButton")
speedButton.Parent = menuFrame
speedButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
speedButton.Position = UDim2.new(0, 10, 0, 50)
speedButton.Size = UDim2.new(1, -20, 0, 35)
speedButton.Font = Enum.Font.Gotham
speedButton.Text = "Speed 5x"
speedButton.TextColor3 = Color3.fromRGB(255, 255, 255)
speedButton.TextScaled = true

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 8)
speedCorner.Parent = speedButton

-- Infinite Jump
local jumpButton = Instance.new("TextButton")
jumpButton.Parent = menuFrame
jumpButton.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
jumpButton.Position = UDim2.new(0, 10, 0, 95)
jumpButton.Size = UDim2.new(1, -20, 0, 35)
jumpButton.Font = Enum.Font.Gotham
jumpButton.Text = "Infinite Jump"
jumpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpButton.TextScaled = true

local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(0, 8)
jumpCorner.Parent = jumpButton

-- Close X
local closeButton = Instance.new("TextButton")
closeButton.Parent = menuFrame
closeButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeButton.Position = UDim2.new(1, -35, 0, 8)
closeButton.Size = UDim2.new(0, 25, 0, 25)
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

-- Variables
local speedEnabled = false
local jumpEnabled = false
local speedConn, jumpConn

-- Functions
local function toggleSpeed()
    speedEnabled = not speedEnabled
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    
    if speedEnabled and hum then
        speedButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        hum.WalkSpeed = 100
        speedConn = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            if speedEnabled then hum.WalkSpeed = 100 end
        end)
    else
        speedButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        if hum then hum.WalkSpeed = 16 end
        if speedConn then speedConn:Disconnect() end
    end
end

local function toggleJump()
    jumpEnabled = not jumpEnabled
    if jumpEnabled then
        jumpButton.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
        jumpConn = UserInputService.JumpRequest:Connect(function()
            if player.Character then
                player.Character.Humanoid:ChangeState("Jumping")
            end
        end)
    else
        jumpButton.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        if jumpConn then jumpConn:Disconnect() end
    end
end

-- Events
mainButton.MouseButton1Click:Connect(function() menuFrame.Visible = not menuFrame.Visible end)
closeButton.MouseButton1Click:Connect(function() menuFrame.Visible = false end)
speedButton.MouseButton1Click:Connect(toggleSpeed)
jumpButton.MouseButton1Click:Connect(toggleJump)

player.CharacterAdded:Connect(function()
    if speedEnabled then
        wait(1)
        player.Character:WaitForChild("Humanoid").WalkSpeed = 100
    end
end)

-- Hover
local function hover(btn, hColor, nColor)
    btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = hColor}):Play() end)
    btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = nColor}):Play() end)
end

hover(mainButton, Color3.fromRGB(0,140,220), Color3.fromRGB(0,162,255))
hover(speedButton, Color3.fromRGB(0,180,0), Color3.fromRGB(0,200,0))
hover(jumpButton, Color3.fromRGB(255,150,0), Color3.fromRGB(255,165,0))
hover(closeButton, Color3.fromRGB(220,40,40), Color3.fromRGB(255,50,50))

print("🎉 Astro G🇧🇷 LOADED!⭐")
