
--[[
    INIEGO HUB
    Teleport Manager v1.0

    For Roblox experiences you own
    or have permission to modify.
]]

local Players = game:GetService("Players")

local Teleport = {}

local destinations = {}
local currentDestination = nil

function Teleport.Register(name, position)
    assert(type(name) == "string", "Destination name must be a string")
    assert(typeof(position) == "Vector3", "Position must be a Vector3")

    destinations[name] = position
end

function Teleport.GetDestinations()
    local result = {}

    for name in pairs(destinations) do
        table.insert(result, name)
    end

    table.sort(result)

    return result
end

function Teleport.GetCurrentDestination()
    return currentDestination
end

function Teleport.MoveTo(name)
    local position = destinations[name]

    if not position then
        return false, "Destination not registered"
    end

    local player = Players.LocalPlayer
    local character = player and player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if not root then
        return false, "Character is not ready"
    end

    root.CFrame = CFrame.new(position)
    currentDestination = name

    return true, "Teleported to " .. name
end

function Teleport.Clear()
    table.clear(destinations)
    currentDestination = nil
end

return Teleport
