--[[
    INIEGO HUB
    Version: 1.0.0
    Developer: INIEGO
    Platform: Roblox Studio
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Theme = {
    Background = Color3.fromRGB(8, 13, 25),
    Panel = Color3.fromRGB(16, 29, 48),
    Accent = Color3.fromRGB(65, 200, 255),
    Text = Color3.fromRGB(235, 247, 255),
    Muted = Color3.fromRGB(135, 165, 190)
}

local gui = Instance.new("ScreenGui")
gui.Name = "INIEGO_HUB"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0.88, 0, 0.65, 0)
main.Position = UDim2.new(0.06, 0, 0.17, 0)
main.BackgroundColor3 = Theme.Background
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Theme.Accent
stroke.Transparency = 0.45
stroke.Thickness = 1.3
stroke.Parent = main

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -20, 0, 48)
header.Position = UDim2.new(0, 10, 0, 5)
header.BackgroundTransparency = 1
header.Text = "INIEGO HUB  |  v1.0.0"
header.TextColor3 = Theme.Accent
header.Font = Enum.Font.GothamBold
header.TextSize = 18
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = main

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.new(0, 10, 0, 58)
sidebar.Size = UDim2.new(0.32, -10, 1, -68)
sidebar.BackgroundColor3 = Theme.Panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main

Instance.new("UICorner", sidebar).CornerRadius =
    UDim.new(0, 10)

local content = Instance.new("Frame")
content.Position = UDim2.new(0.34, 0, 0, 58)
content.Size = UDim2.new(0.64, -10, 1, -68)
content.BackgroundColor3 = Theme.Panel
content.BorderSizePixel = 0
content.Parent = main

Instance.new("UICorner", content).CornerRadius =
    UDim.new(0, 10)

local pageTitle = Instance.new("TextLabel")
pageTitle.Size = UDim2.new(1, -20, 0, 42)
pageTitle.Position = UDim2.new(0, 10, 0, 5)
pageTitle.BackgroundTransparency = 1
pageTitle.Text = "DASHBOARD"
pageTitle.TextColor3 = Theme.Accent
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextSize = 16
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

local description = Instance.new("TextLabel")
description.Size = UDim2.new(1, -20, 0, 70)
description.Position = UDim2.new(0, 10, 0, 52)
description.BackgroundTransparency = 1
description.Text = "Welcome to INIEGO HUB.\nYour custom Ride a Pet interface."
description.TextColor3 = Theme.Text
description.Font = Enum.Font.Gotham
description.TextSize = 13
description.TextWrapped = true
description.TextXAlignment = Enum.TextXAlignment.Left
description.TextYAlignment = Enum.TextYAlignment.Top
description.Parent = content

local pages = {
    "Dashboard",
    "Egg Collector",
    "Teleport",
    "Pet System",
    "Auto Farm",
    "Settings"
}

local function showPage(name)
    pageTitle.Text = string.upper(name)

    if name == "Dashboard" then
        description.Text =
            "Welcome to INIEGO HUB.\nVersion 1.0.0 | Android-ready UI."
    elseif name == "Egg Collector" then
        description.Text =
            "Egg detection and collection module.\nGame-specific integration pending."
    elseif name == "Teleport" then
        description.Text =
            "Island and event destination manager.\nVerified destinations pending."
    elseif name == "Pet System" then
        description.Text =
            "Pet management interface.\nSupported interactions pending."
    elseif name == "Auto Farm" then
        description.Text =
            "Automation settings.\nAuthorized game integration pending."
    elseif name == "Settings" then
        description.Text =
            "INIEGO HUB v1.0.0\nTheme: Dark futuristic\nAccent: Neon cyan"
    end

    TweenService:Create(
        content,
        TweenInfo.new(0.18),
        {BackgroundTransparency = 0.12}
    ):Play()
end

for index, name in ipairs(pages) do
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, -12, 0, 38)
    button.Position = UDim2.new(0, 6, 0, 8 + (index - 1) * 44)
    button.BackgroundColor3 = Theme.Background
    button.Text = name
    button.TextColor3 = Theme.Text
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 11
    button.TextWrapped = true
    button.BorderSizePixel = 0
    button.Parent = sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    button.Activated:Connect(function()
        showPage(name)
    end)
end

-- Draggable window for mouse and touch
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

print("[INIEGO HUB] Interface initialized successfully.")
