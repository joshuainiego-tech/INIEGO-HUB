--[[
    INIEGO HUB
    Version: 1.1.0
    Mobile Interface
    Roblox Studio LocalScript
]]

local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove previous copy when reloading
local previous = playerGui:FindFirstChild("INIEGO_HUB")
if previous then
    previous:Destroy()
end

local Theme = {
    Background = Color3.fromRGB(7, 12, 24),
    Panel = Color3.fromRGB(15, 27, 45),
    Button = Color3.fromRGB(21, 39, 60),
    Accent = Color3.fromRGB(55, 195, 255),
    Text = Color3.fromRGB(235, 245, 255),
    Muted = Color3.fromRGB(140, 165, 190),
}

local gui = Instance.new("ScreenGui")
gui.Name = "INIEGO_HUB"
gui.ResetOnSpawn = false
gui.DisplayOrder = 10
gui.Parent = playerGui

local function create(class, properties, parent)
    local object = Instance.new(class)

    for property, value in pairs(properties) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

local main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromScale(0.94, 0.72),
    Position = UDim2.fromScale(0.03, 0.14),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
}, gui)

create("UISizeConstraint", {
    MinSize = Vector2.new(290, 280),
    MaxSize = Vector2.new(700, 650),
}, main)

create("UICorner", {
    CornerRadius = UDim.new(0, 14),
}, main)

create("UIStroke", {
    Color = Theme.Accent,
    Transparency = 0.35,
    Thickness = 1.5,
}, main)

-- Header
local header = create("Frame", {
    Size = UDim2.new(1, -16, 0, 48),
    Position = UDim2.new(0, 8, 0, 5),
    BackgroundTransparency = 1,
}, main)

local logo = create("TextLabel", {
    Size = UDim2.new(1, -55, 1, 0),
    BackgroundTransparency = 1,
    Text = "INIEGO HUB  |  v1.1.0",
    TextColor3 = Theme.Accent,
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local minimize = create("TextButton", {
    Size = UDim2.fromOffset(42, 36),
    Position = UDim2.new(1, -42, 0, 5),
    BackgroundColor3 = Theme.Button,
    Text = "—",
    TextColor3 = Theme.Text,
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    BorderSizePixel = 0,
}, header)

create("UICorner", {
    CornerRadius = UDim.new(0, 8),
}, minimize)

-- Main body
local body = create("Frame", {
    Size = UDim2.new(1, -16, 1, -62),
    Position = UDim2.new(0, 8, 0, 57),
    BackgroundTransparency = 1,
}, main)

-- Navigation
local sidebar = create("ScrollingFrame", {
    Name = "Navigation",
    Size = UDim2.new(0.34, -5, 1, 0),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.Accent,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, body)

create("UICorner", {
    CornerRadius = UDim.new(0, 10),
}, sidebar)

create("UIPadding", {
    PaddingTop = UDim.new(0, 8),
    PaddingLeft = UDim.new(0, 6),
    PaddingRight = UDim.new(0, 6),
    PaddingBottom = UDim.new(0, 8),
}, sidebar)

local navigationLayout = create("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, sidebar)

-- Content
local content = create("ScrollingFrame", {
    Name = "Content",
    Position = UDim2.new(0.34, 5, 0, 0),
    Size = UDim2.new(0.66, -5, 1, 0),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.Accent,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
}, body)

create("UICorner", {
    CornerRadius = UDim.new(0, 10),
}, content)

create("UIPadding", {
    PaddingTop = UDim.new(0, 12),
    PaddingLeft = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 12),
    PaddingBottom = UDim.new(0, 12),
}, content)

create("UIListLayout", {
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, content)

local pageTitle = create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 35),
    BackgroundTransparency = 1,
    Text = "DASHBOARD",
    TextColor3 = Theme.Accent,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = 1,
}, content)

local description = create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 95),
    BackgroundTransparency = 1,
    Text = "Welcome to INIEGO HUB.\n\nYour custom mobile-friendly Roblox interface.",
    TextColor3 = Theme.Text,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    LayoutOrder = 2,
}, content)

local status = create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 45),
    BackgroundColor3 = Theme.Button,
    Text = "SYSTEM STATUS: INTERFACE READY",
    TextColor3 = Theme.Accent,
    Font = Enum.Font.GothamMedium,
    TextSize = 11,
    TextWrapped = true,
    LayoutOrder = 3,
}, content)

create("UICorner", {
    CornerRadius = UDim.new(0, 8),
}, status)

local pages = {
    {
        name = "Dashboard",
        info = "Welcome to INIEGO HUB!\n\nVersion: 1.1.0\nInterface: Ready\nPlatform: Mobile-friendly",
    },
    {
        name = "Egg Collector",
        info = "EGG COLLECTOR\n\nEgg detection: Pending\nAuto collection: Pending\nLatest egg priority: Pending\n\nRequires verified game integration.",
    },
    {
        name = "Teleport",
        info = "TELEPORT MANAGER\n\nIsland destinations: Pending\nEvent destinations: Pending\nSecret locations: Pending\n\nOnly verified destinations will be added.",
    },
    {
        name = "Pet System",
        info = "PET SYSTEM\n\nPet management: Pending\nPet information: Pending\nPet inventory: Pending",
    },
    {
        name = "Auto Farm",
        info = "AUTO FARM\n\nFarm settings: Pending\nCollection settings: Pending\n\nAuthorized functionality only.",
    },
    {
        name = "Settings",
        info = "INIEGO HUB SETTINGS\n\nVersion: 1.1.0\nTheme: Dark futuristic\nAccent: Neon cyan\nInterface: Mobile-friendly",
    },
}

local function showPage(page)
    pageTitle.Text = string.upper(page.name)
    description.Text = page.info

    status.Text = "MODULE STATUS: " .. string.upper(page.name)

    for _, child in ipairs(sidebar:GetChildren()) do
        if child:IsA("TextButton") then
            child.BackgroundColor3 =
                child.Name == page.name
                and Theme.Accent
                or Theme.Button

            child.TextColor3 =
                child.Name == page.name
                and Theme.Background
                or Theme.Text
        end
    end

    content.CanvasPosition = Vector2.new(0, 0)
end

for index, page in ipairs(pages) do
    local button = create("TextButton", {
        Name = page.name,
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Theme.Button,
        Text = page.name,
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextWrapped = true,
        BorderSizePixel = 0,
        LayoutOrder = index,
        AutoButtonColor = true,
    }, sidebar)

    create("UICorner", {
        CornerRadius = UDim.new(0, 8),
    }, button)

    button.Activated:Connect(function()
        showPage(page)
    end)
end

-- Minimize and restore
local minimized = false

minimize.Activated:Connect(function()
    minimized = not minimized

    body.Visible = not minimized
    main.Size = minimized
        and UDim2.new(0.94, 0, 0, 58)
        or UDim2.fromScale(0.94, 0.72)

    minimize.Text = minimized and "+" or "—"
end)

-- Initial page
showPage(pages[1])

print("[INIEGO HUB] Version 1.1.0 loaded.")
