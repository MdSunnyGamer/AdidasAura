-- // Aura Neural Animation Engine // --
-- // Edition: Adidas Aura Loadout //

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

-- ========================================================
-- // CUSTOM LOADOUT: ADIDAS AURA //
-- ========================================================
local customLoadout = {
    walk = "rbxassetid://83842218823011",
    run  = "rbxassetid://118320322718866", 
    jump = "rbxassetid://109996626521204", 
    fall = "rbxassetid://95603166884636",    
    climb = "rbxassetid://97824616490448",   
    swim = "rbxassetid://134530128383903",    
    swimIdle = "rbxassetid://94922130551805" 
}

local idleAnims = {
    "rbxassetid://110211186840347", -- Anim 1
    "rbxassetid://114191137265065", -- Anim 2
    "rbxassetid://99129837931148"   -- StylishPose
}
-- ========================================================

-- // Create GUI Environment //
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AuraNeuralAnimHub"
ScreenGui.ResetOnSpawn = false

local success = pcall(function() ScreenGui.Parent = CoreGui end)
if not success then ScreenGui.Parent = player:WaitForChild("PlayerGui") end

-- // Main UI Window //
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 180)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -90)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 10, 15) -- Deep Neural Blue/Black
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

-- AI Glowing Stroke
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 255, 170) -- Cybernetic Cyan
UIStroke.Thickness = 2
UIStroke.Parent = MainFrame

-- ========================================================
-- // AI ANIMATED BACKGROUND SYSTEM //
-- ========================================================
local BGContainer = Instance.new("Frame")
BGContainer.Size = UDim2.new(1, 0, 1, 0)
BGContainer.BackgroundTransparency = 1
BGContainer.ZIndex = 0
BGContainer.Parent = MainFrame

task.spawn(function()
    while MainFrame.Parent do
        local node = Instance.new("Frame")
        local size = math.random(2, 5)
        node.Size = UDim2.new(0, size, 0, size)
        node.Position = UDim2.new(math.random(), 0, math.random(), 0)
        node.BackgroundColor3 = Color3.fromRGB(0, 255, 170)
        node.BackgroundTransparency = 0.3
        node.ZIndex = 0
        Instance.new("UICorner", node).CornerRadius = UDim.new(1, 0)
        node.Parent = BGContainer

        local targetX = node.Position.X.Scale + (math.random(-20, 20) / 100)
        local targetY = node.Position.Y.Scale - (math.random(10, 30) / 100)
        local driftInfo = TweenInfo.new(math.random(4, 8), Enum.EasingStyle.Linear)
        
        local tween = TweenService:Create(node, driftInfo, {
            Position = UDim2.new(targetX, 0, targetY, 0),
            BackgroundTransparency = 1
        })
        
        tween:Play()
        tween.Completed:Connect(function() node:Destroy() end)
        task.wait(0.2) 
    end
end)

-- // Header & AI Title //
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 40)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "AURA ANIMATION ENGINE"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 2
Title.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Position = UDim2.new(1, -35, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.ZIndex = 3
CloseBtn.Parent = MainFrame
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- // Custom Keybind Input //
local KeybindFrame = Instance.new("Frame")
KeybindFrame.Size = UDim2.new(1, -30, 0, 30)
KeybindFrame.Position = UDim2.new(0, 15, 0, 45)
KeybindFrame.BackgroundTransparency = 1
KeybindFrame.ZIndex = 2
KeybindFrame.Parent = MainFrame

local KeybindLabel = Instance.new("TextLabel")
KeybindLabel.Size = UDim2.new(0.6, 0, 1, 0)
KeybindLabel.BackgroundTransparency = 1
KeybindLabel.Text = "Toggle Keybind:"
KeybindLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
KeybindLabel.Font = Enum.Font.GothamSemibold
KeybindLabel.TextSize = 13
KeybindLabel.TextXAlignment = Enum.TextXAlignment.Left
KeybindLabel.ZIndex = 2
KeybindLabel.Parent = KeybindFrame

local KeybindBox = Instance.new("TextBox")
KeybindBox.Size = UDim2.new(0.4, 0, 1, 0)
KeybindBox.Position = UDim2.new(0.6, 0, 0, 0)
KeybindBox.BackgroundColor3 = Color3.fromRGB(15, 20, 25)
KeybindBox.Text = "RightControl" 
KeybindBox.TextColor3 = Color3.fromRGB(0, 255, 170)
KeybindBox.Font = Enum.Font.GothamBold
KeybindBox.TextSize = 12
KeybindBox.ZIndex = 3
KeybindBox.Parent = KeybindFrame
Instance.new("UICorner", KeybindBox).CornerRadius = UDim.new(0, 4)

-- // AI Status Monitor //
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -30, 0, 20)
StatusLabel.Position = UDim2.new(0, 15, 0, 85)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "SYSTEM: AWAITING INJECTION..."
StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex = 2
StatusLabel.Parent = MainFrame

-- // Inject Button //
local InjectBtn = Instance.new("TextButton")
InjectBtn.Size = UDim2.new(1, -30, 0, 45)
InjectBtn.Position = UDim2.new(0, 15, 1, -60)
InjectBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 150)
InjectBtn.Text = "INITIALIZE AURA ENGINE"
InjectBtn.TextColor3 = Color3.fromRGB(10, 15, 20)
InjectBtn.Font = Enum.Font.GothamBlack
InjectBtn.TextSize = 16
InjectBtn.ZIndex = 3
InjectBtn.Parent = MainFrame
Instance.new("UICorner", InjectBtn).CornerRadius = UDim.new(0, 6)

-- // Global Logic Variables //
local isSubscribed = false
local currentToggleKey = Enum.KeyCode.RightControl

-- ========================================================
-- // CORE INJECTION FUNCTION //
-- ========================================================
local function ApplyCustomAnimations(character)
    local animate = character:WaitForChild("Animate", 5)
    local humanoid = character:WaitForChild("Humanoid", 5)
    if not animate or not humanoid then return end

    -- 1. Apply Standard Movement
    for name, id in pairs(customLoadout) do
        local animFolder = animate:FindFirstChild(name)
        if animFolder then
            for _, obj in ipairs(animFolder:GetChildren()) do
                if obj:IsA("Animation") then obj.AnimationId = id end
            end
        end
    end

    -- 2. Apply Complex Idles
    local idleFolder = animate:FindFirstChild("idle")
    if idleFolder then
        for _, obj in ipairs(idleFolder:GetChildren()) do
            if obj:IsA("Animation") then obj:Destroy() end
        end
        for i, id in ipairs(idleAnims) do
            local newAnim = Instance.new("Animation")
            newAnim.Name = "Animation" .. i
            newAnim.AnimationId = id
            local weight = Instance.new("NumberValue")
            weight.Name = "Weight"
            weight.Value = (i == 1) and 9 or 1 
            weight.Parent = newAnim
            newAnim.Parent = idleFolder
        end
    end

    -- 3. Restart Tracks
    for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
        track:Stop() 
    end
end

-- ========================================================
-- // INTERACTION LOGIC //
-- ========================================================

InjectBtn.MouseEnter:Connect(function()
    TweenService:Create(InjectBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(0, 255, 170), TextSize = 17}):Play()
end)
InjectBtn.MouseLeave:Connect(function()
    TweenService:Create(InjectBtn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(0, 200, 150), TextSize = 16}):Play()
end)

-- Main Inject Button
InjectBtn.MouseButton1Click:Connect(function()
    if not isSubscribed then
        isSubscribed = true
        InjectBtn.Text = "AURA ENGINE ACTIVE"
        TweenService:Create(InjectBtn, TweenInfo.new(0.5), {BackgroundColor3 = Color3.fromRGB(0, 255, 170)}):Play()
        
        if player.Character then ApplyCustomAnimations(player.Character) end
        
        StatusLabel.Text = "SYSTEM: AUTO-INJECT ENABLED (RESPAWN SAFE)"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 170)
    end
end)

-- Auto-Reapply on Respawn/Death
player.CharacterAdded:Connect(function(newCharacter)
    if isSubscribed then
        task.wait(0.5) 
        ApplyCustomAnimations(newCharacter)
    end
end)

-- Custom Keybind Parser
KeybindBox.FocusLost:Connect(function()
    local inputStr = KeybindBox.Text
    local success, keyEnum = pcall(function() return Enum.KeyCode[inputStr] end)
    
    if success and keyEnum then
        currentToggleKey = keyEnum
        KeybindBox.TextColor3 = Color3.fromRGB(0, 255, 170)
    else
        KeybindBox.Text = "INVALID KEY"
        KeybindBox.TextColor3 = Color3.fromRGB(255, 50, 50)
        task.wait(1)
        KeybindBox.Text = currentToggleKey.Name
        KeybindBox.TextColor3 = Color3.fromRGB(0, 255, 170)
    end
end)

-- Minimize/Maximize Toggle
local minimized = false
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == currentToggleKey then
        minimized = not minimized
        if minimized then
            TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, -160, 1.5, 0)}):Play()
        else
            TweenService:Create(MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, -160, 0.5, -90)}):Play()
        end
    end
end)

-- Draggable Functionality
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; dragStart = input.Position; startPos = MainFrame.Position end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

-- Close Button
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
