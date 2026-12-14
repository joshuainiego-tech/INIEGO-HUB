-- INIEGO HUB
-- Player Information Module

local Players = game:GetService("Players")

local PlayerInfo = {}

function PlayerInfo.GetPlayer()
    return Players.LocalPlayer
end

function PlayerInfo.GetPlayerName()
    local player = PlayerInfo.GetPlayer()
    return player and player.Name or "Player not found"
end

function PlayerInfo.GetDisplayName()
    local player = PlayerInfo.GetPlayer()
    return player and player.DisplayName or "Player not found"
end

function PlayerInfo.GetAccountAge()
    local player = PlayerInfo.GetPlayer()
    return player and player.AccountAge or 0
end

return PlayerInfo
