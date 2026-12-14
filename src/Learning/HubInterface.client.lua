-- INIEGO HUB
-- Main Interface v1.0.0

local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove old interface if it exists
local oldGui = playerGui:FindFirstChild("INIEGO_HUB")

if oldGui then
    oldGui:Destroy()
end

-- Colors
local navy = Color3.fromRGB(12, 18, 32)
local panelColor = Color3.fromRGB(20, 29, 48)
local cyan = Color3.fromRGB(0, 220, 255)
local white = Color3.fromRGB(240, 245, 255)

-- Screen GUI
local gui = Instance.new("ScreenGui")
gui.Name = "INIEGO_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- Main window
local main = Instance.new("Frame")
main.Name = "MainWindow"
main.Size = UDim2.new(0.85, 0, 0, 360)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.BackgroundColor3 = navy
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = cyan
stroke.Thickness = 1.5
stroke.Parent = main

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 50)
title.Position = UDim2.new(0, 15, 0, 5)
title.BackgroundTransparency = 1
title.Text = "INIEGO HUB"
title.TextColor3 = cyan
title.TextSize = 25
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

-- Minimize button
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 35, 0, 35)
minimize.Position = UDim2.new(1, -45, 0, 10)
minimize.BackgroundColor3 = panelColor
minimize.Text = "—"
minimize.TextColor3 = white
minimize.TextSize = 20
minimize.Font = Enum.Font.GothamBold
minimize.Parent = main

local miniCorner = Instance.new("UICorner")
miniCorner.CornerRadius = UDim.new(0, 8)
miniCorner.Parent = minimize

-- Tab container
local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(1, -20, 0, 45)
tabs.Position = UDim2.new(0, 10, 0, 60)
tabs.BackgroundTransparency = 1
tabs.Parent = main

local tabNames = {"Home", "Player", "Settings"}
local tabButtons = {}

for index, name in ipairs(tabNames) do
    local button = Instance.new("TextButton")
    button.Name = name .. "Tab"
    button.Size = UDim2.new(1/3, -5, 1, 0)
    button.Position = UDim2.new((index-1)/3, 0, 0, 0)
    button.BackgroundColor3 = panelColor
    button.Text = name
    button.TextColor3 = white
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = tabs

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button

    tabButtons[name] = button
end

-- Content panel
local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -20, 1, -120)
content.Position = UDim2.new(0, 10, 0, 115)
content.BackgroundColor3 = panelColor
content.BorderSizePixel = 0
content.Parent = main

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 10)
contentCorner.Parent = content

local message = Instance.new("TextLabel")
message.Name = "Message"
message.Size = UDim2.new(1, -20, 1, -20)
message.Position = UDim2.new(0, 10, 0, 10)
message.BackgroundTransparency = 1
message.Text = "Welcome to INIEGO HUB!\n\nYour custom hub is ready."
message.TextColor3 = white
message.TextSize = 17
message.Font = Enum.Font.Gotham
message.TextWrapped = true
message.Parent = content

-- Tab functionality
local pages = {
    Home = "Welcome to INIEGO HUB!\n\nYour custom hub is ready.",
    Player = "Player Information\n\nUsername: " .. player.Name ..
        "\nDisplay Name: " .. player.DisplayName,
    Settings = "Settings\n\nMore options coming soon."
}

local function selectTab(tabName)
    message.Text = pages[tabName]

    for name, button in pairs(tabButtons) do
        button.BackgroundColor3 =
            name == tabName and Color3.fromRGB(0, 85, 110)
            or panelColor
    end
end

for name, button in pairs(tabButtons) do
    button.Activated:Connect(function()
        selectTab(name)
    end)
end

-- Minimize functionality
local minimized = false

minimize.Activated:Connect(function()
    minimized = not minimized

    tabs.Visible = not minimized
    content.Visible = not minimized

    main.Size = minimized
        and UDim2.new(0.85, 0, 0, 55)
        or UDim2.new(0.85, 0, 0, 360)

    minimize.Text = minimized and "+" or "—"
end)

selectTab("Home")

print("INIEGO HUB interface loaded!")
