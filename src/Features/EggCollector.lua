--[[
    INIEGO HUB
    Egg Collector v1.0
    Newest Egg Priority

    Designed for Roblox experiences you own
    or have permission to modify.

    Required egg setup:
    CollectionService tag: CollectibleEgg
    Attribute: ReleaseOrder (number)
    Attribute: IsAvailable (boolean)
]]

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local EggCollector = {}

local CONFIG = {
    EggTag = "CollectibleEgg",
    ScanInterval = 1,
    HighlightColor = Color3.fromRGB(55, 195, 255),
    TargetColor = Color3.fromRGB(0, 255, 140),
}

local running = false
local currentTarget = nil
local highlights = {}

local function getPosition(object)
    if object:IsA("BasePart") then
        return object.Position
    end

    if object:IsA("Model") then
        return object:GetPivot().Position
    end

    return nil
end

local function isAvailable(egg)
    if not egg or not egg.Parent then
        return false
    end

    if egg:GetAttribute("IsAvailable") == false then
        return false
    end

    return getPosition(egg) ~= nil
end

local function getReleaseOrder(egg)
    local order = egg:GetAttribute("ReleaseOrder")

    if typeof(order) == "number" then
        return order
    end

    return 0
end

local function getDistance(egg)
    local player = Players.LocalPlayer
    local character = player.Character

    if not character then
        return math.huge
    end

    local root = character:FindFirstChild("HumanoidRootPart")
    local position = getPosition(egg)

    if not root or not position then
        return math.huge
    end

    return (root.Position - position).Magnitude
end

local function getHighlight(egg)
    if highlights[egg] then
        return highlights[egg]
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = "INIEGO_EggESP"
    highlight.Adornee = egg
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillTransparency = 0.75
    highlight.OutlineTransparency = 0
    highlight.OutlineColor = CONFIG.HighlightColor
    highlight.Parent = egg

    highlights[egg] = highlight

    return highlight
end

local function removeHighlight(egg)
    local highlight = highlights[egg]

    if highlight then
        highlight:Destroy()
        highlights[egg] = nil
    end
end

-- Select highest ReleaseOrder first.
-- Use distance only when ReleaseOrder is equal.
function EggCollector.FindNewestEgg()
    local bestEgg = nil
    local bestOrder = -math.huge
    local bestDistance = math.huge

    for _, egg in ipairs(
        CollectionService:GetTagged(CONFIG.EggTag)
    ) do
        if isAvailable(egg) then
            local order = getReleaseOrder(egg)
            local distance = getDistance(egg)

            if order > bestOrder then
                bestEgg = egg
                bestOrder = order
                bestDistance = distance

            elseif order == bestOrder and distance < bestDistance then
                bestEgg = egg
                bestDistance = distance
            end
        end
    end

    return bestEgg
end

function EggCollector.GetTarget()
    return currentTarget
end

function EggCollector.GetStatus()
    local count = 0

    for _, egg in ipairs(
        CollectionService:GetTagged(CONFIG.EggTag)
    ) do
        if isAvailable(egg) then
            count = count + 1
        end
    end

    return {
        running = running,
        availableEggs = count,
        target = currentTarget,
    }
end

function EggCollector.Start(onTargetChanged, onStatusChanged)
    if running then
        return
    end

    running = true

    task.spawn(function()
        while running do
            local newTarget = EggCollector.FindNewestEgg()

            for egg in pairs(highlights) do
                if egg ~= newTarget then
                    removeHighlight(egg)
                end
            end

            if newTarget then
                local highlight = getHighlight(newTarget)
                highlight.OutlineColor = CONFIG.TargetColor
                highlight.FillColor = CONFIG.TargetColor
            end

            if newTarget ~= currentTarget then
                currentTarget = newTarget

                if onTargetChanged then
                    onTargetChanged(newTarget)
                end
            end

            if onStatusChanged then
                onStatusChanged(EggCollector.GetStatus())
            end

            task.wait(CONFIG.ScanInterval)
        end
    end)
end

function EggCollector.Stop()
    running = false
    currentTarget = nil

    for egg in pairs(highlights) do
        removeHighlight(egg)
    end
end

return EggCollector
