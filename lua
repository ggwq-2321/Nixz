-- === JUST REPLACE YOUR OLD SCRIPT WITH THIS ONE ===
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CoolKeySystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Main Frame (same beautiful design)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 420, 0, 260)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -130)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
mainFrame.BorderSizePixel = 0
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 16)
uiCorner.Parent = mainFrame

local uiGradient = Instance.new("UIGradient")
uiGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 20))
}
uiGradient.Rotation = 90
uiGradient.Parent = mainFrame

local glow = Instance.new("ImageLabel")
glow.Name = "Glow"
glow.Size = UDim2.new(1, 50, 1, 50)
glow.Position = UDim2.new(0, -25, 0, -25)
glow.BackgroundTransparency = 1
glow.Image = "rbxassetid://4996891970"
glow.ImageColor3 = Color3.fromRGB(100, 50, 255)
glow.ImageTransparency = 0.7
glow.Parent = mainFrame

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "Nixxoz"
title.TextColor3 = Color3.fromRGB(200, 200, 255)
title.TextSize = 28
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Key Input Box
local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0, 360, 0, 50)
keyBox.Position = UDim2.new(0.5, -180, 0, 80)
keyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
keyBox.PlaceholderText = "Enter your key here..."
keyBox.Text = ""
keyBox.TextColor3 = Color3.new(1,1,1)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 20
keyBox.ClearTextOnFocus = false
keyBox.Parent = mainFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 12)

-- Buttons
local buttonFrame = Instance.new("Frame")
buttonFrame.Size = UDim2.new(0, 360, 0, 100)
buttonFrame.Position = UDim2.new(0.5, -180, 1, -110)
buttonFrame.BackgroundTransparency = 1
buttonFrame.Parent = mainFrame

local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0, 170, 0, 50)
getKeyBtn.BackgroundColor3 = Color3.fromRGB(80, 50, 200)
getKeyBtn.Text = "Get Key"
getKeyBtn.TextColor3 = Color3.new(1,1,1)
getKeyBtn.Font = Enum.Font.GothamBold
getKeyBtn.TextSize = 22
getKeyBtn.Parent = buttonFrame
Instance.new("UICorner", getKeyBtn).CornerRadius = UDim.new(0, 12)

local checkKeyBtn = Instance.new("TextButton")
checkKeyBtn.Size = UDim2.new(0, 170, 0, 50)
checkKeyBtn.Position = UDim2.new(0, 190, 0, 0)
checkKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
checkKeyBtn.Text = "Check Key"
checkKeyBtn.TextColor3 = Color3.new(1,1,1)
checkKeyBtn.Font = Enum.Font.GothamBold
checkKeyBtn.TextSize = 22
checkKeyBtn.Parent = buttonFrame
Instance.new("UICorner", checkKeyBtn).CornerRadius = UDim.new(0, 12)

-- Topbar buttons (Exit & Minimize)
local exitBtn = Instance.new("TextButton")
exitBtn.Size = UDim2.new(0, 40, 0, 40)
exitBtn.Position = UDim2.new(1, -50, 0, 10)
exitBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
exitBtn.Text = "X"
exitBtn.TextColor3 = Color3.new(1,1,1)
exitBtn.Font = Enum.Font.GothamBold
exitBtn.Parent = mainFrame
Instance.new("UICorner", exitBtn)

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 40, 0, 40)
minimizeBtn.Position = UDim2.new(1, -100, 0, 10)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
minimizeBtn.Text = "−"
minimizeBtn.TextColor3 = Color3.new(1,1,1)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = mainFrame
Instance.new("UICorner", minimizeBtn)

-- Draggable (same as before)
local dragging = false
local dragInput, mousePos, framePos
mainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        mousePos = input.Position
        framePos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
mainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
        local delta = input.Position - mousePos
        mainFrame.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
    end
end)

-- === YOUR LOOT-LINK INTEGRATION ===
local KEY_LINK = "https://loot-link.com/s?HymZuIth"   -- ← Your link here

getKeyBtn.MouseButton1Click:Connect(function()
    setclipboard(KEY_LINK)
    StarterGui:SetCore("SendNotification", {
        Title = "Key System";
        Text = "LootLabs link copied to clipboard!";
        Duration = 6;
    })
end)

-- === KEY CHECKING (add your real keys below) ===
local VALID_KEYS = {
    "Helloboiz123",
    "wspfriendgg",
    "haveanicedaylol123",
    "freeccess456",
    "nixxozrocks789"
    -- Put the actual keys people get from your LootLabs link here
}

checkKeyBtn.MouseButton1Click:Connect(function()
    local entered = keyBox.Text:gsub("%s+", "")
    if entered == "" then
        StarterGui:SetCore("SendNotification",{Title="Error",Text="Type a key first!",Duration=4})
        return
    end

    local correct = false
    for _, v in pairs(VALID_KEYS) do
        if entered == v then correct = true break end
    end

    if correct then
        checkKeyBtn.BackgroundColor3 = Color3.fromRGB(0,255,0)
        checkKeyBtn.Text = "Success!"
        TweenService:Create(mainFrame, TweenInfo.new(0.8), {BackgroundTransparency = 1}):Play()
        TweenService:Create(glow, TweenInfo.new(0.8), {ImageTransparency = 1}):Play()
        wait(1)
        screenGui:Destroy()

        -- === PUT YOUR MAIN SCRIPT HERE AFTER SUCCESS ===
        loadstring(game:HttpGet('https://raw.githubusercontent.com/NooVster/404/main/Source'))()
        
    else
        checkKeyBtn.BackgroundColor3 = Color3.fromRGB(255,0,0)
        checkKeyBtn.Text = "Wrong!"
        TweenService:Create(checkKeyBtn, TweenInfo.new(0.2, Enum.EasingStyle.Bounce), {Size = UDim2.new(0,180,0,55)}):Play()
        wait(0.2)
        TweenService:Create(checkKeyBtn, TweenInfo.new(0.2), {Size = UDim2.new(0,170,0,50)}):Play()
        wait(0.6)
        checkKeyBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)
        checkKeyBtn.Text = "Check Key"
    end
end)

-- Exit & Minimize
exitBtn.MouseButton1Click:Connect(function() screenGui:Destroy() end)

local min = false
minimizeBtn.MouseButton1Click:Connect(function()
    min = not min
    mainFrame.Visible = not min
    minimizeBtn.Text = min and "+" or "−"
end)

StarterGui:SetCore("SendNotification", {Title="Key System", Text="Click Get Key → Paste key → Check Key", Duration=8})
