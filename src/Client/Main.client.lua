local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local hubFolder = ReplicatedStorage:WaitForChild("INIEGO_HUB")
local Config = require(hubFolder:WaitForChild("Shared"):WaitForChild("Config"))
local remote = hubFolder:WaitForChild("Remotes"):WaitForChild("HubAction")

local old = playerGui:FindFirstChild("INIEGO_HUB_GUI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "INIEGO_HUB_GUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(310, 390)
frame.Position = UDim2.new(0.5, -155, 0.5, -195)
frame.BackgroundColor3 = Config.Theme.Background
frame.BorderSizePixel = 0
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = Config.Theme.Accent
stroke.Thickness = 1.5
stroke.Parent = frame

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -50, 0, 48)
header.Position = UDim2.fromOffset(14, 0)
header.BackgroundTransparency = 1
header.Text = Config.Name .. "  v" .. Config.Version
header.TextColor3 = Config.Theme.Text
header.Font = Enum.Font.GothamBold
header.TextSize = 16
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 30)
close.Position = UDim2.new(1, -42, 0, 9)
close.Text = "×"
close.TextSize = 22
close.TextColor3 = Config.Theme.Text
close.BackgroundColor3 = Config.Theme.Button
close.Parent = frame
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
close.MouseButton1Click:Connect(function() gui.Enabled = false end)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -28, 0, 66)
status.Position = UDim2.fromOffset(14, 52)
status.BackgroundColor3 = Config.Theme.Panel
status.TextColor3 = Config.Theme.Muted
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.TextWrapped = true
status.Text = "Connecting to INIEGO HUB server..."
status.Parent = frame
Instance.new("UICorner", status).CornerRadius = UDim.new(0, 9)

local function makeButton(label, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -28, 0, 42)
    button.Position = UDim2.fromOffset(14, y)
    button.BackgroundColor3 = Config.Theme.Button
    button.TextColor3 = Config.Theme.Text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Text = label
    button.Parent = frame
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)
    button.MouseButton1Click:Connect(callback)
    return button
end

local function call(action, payload)
    local ok, result = pcall(function()
        return remote:InvokeServer(action, payload)
    end)
    if not ok then
        status.Text = "Server connection error: " .. tostring(result)
        return nil
    end
    if result and result.Message then status.Text = result.Message end
    return result
end

makeButton("SCAN NEWEST EGG", 130, function()
    local result = call("GetStatus")
    if result and result.Data then
        status.Text = string.format("Available eggs: %d\nNewest egg: %s",
            result.Data.AvailableEggs, result.Data.TargetName)
    end
end)

makeButton("COLLECT NEWEST EGG", 180, function()
    call("CollectNewest")
end)

makeButton("START HATCH TIMER", 230, function()
    call("StartHatch")
end)

makeButton("CLAIM HATCH (WHEN READY)", 280, function()
    call("ClaimHatch")
end)

makeButton("TELEPORT: SPAWN", 330, function()
    call("Teleport", 1)
end)

-- Drag support for mouse and touch.
local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)
header.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

task.spawn(function()
    while gui.Parent do
        local result = call("GetStatus")
        if result and result.Data then
            status.Text = string.format(
                "Eggs nearby: %d | Newest: %s\nHatch timer: %ds | Pets: %d",
                result.Data.AvailableEggs, result.Data.TargetName,
                result.Data.HatchRemaining, result.Data.PetCount)
        end
        task.wait(3)
    end
end)
