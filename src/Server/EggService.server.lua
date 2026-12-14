local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local HubConfig = require(script.Parent:WaitForChild("HubConfig"))

local hub = ReplicatedStorage:FindFirstChild("INIEGO_HUB") or Instance.new("Folder")
hub.Name = "INIEGO_HUB"
hub.Parent = ReplicatedStorage

local shared = hub:FindFirstChild("Shared")
if not shared then
    shared = Instance.new("Folder")
    shared.Name = "Shared"
    shared.Parent = hub
end

local remotes = hub:FindFirstChild("Remotes") or Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = hub

local remote = remotes:FindFirstChild("HubAction") or Instance.new("RemoteFunction")
remote.Name = "HubAction"
remote.Parent = remotes

local activeHatches = {}
local collectedEggs = {}
local inventories = {}

local function getRoot(player)
    local character = player.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function getEggPosition(egg)
    if egg:IsA("BasePart") then
        return egg.Position
    elseif egg:IsA("Model") then
        local part = egg.PrimaryPart or egg:FindFirstChildWhichIsA("BasePart", true)
        return part and part.Position
    end
    return nil
end

local function getNewestEgg(player)
    local root = getRoot(player)
    if not root then return nil, 0 end

    local candidates = {}
    for _, egg in ipairs(CollectionService:GetTagged("CollectibleEgg")) do
        local available = egg:GetAttribute("IsAvailable")
        local order = egg:GetAttribute("ReleaseOrder")
        local position = getEggPosition(egg)

        if egg:IsDescendantOf(workspace)
            and position
            and (available == nil or available == true)
            and typeof(order) == "number" then
            local distance = (position - root.Position).Magnitude
            if distance <= HubConfig.MaxCollectDistance then
                table.insert(candidates, {
                    Instance = egg,
                    Order = order,
                    Distance = distance,
                    Name = egg:GetAttribute("DisplayName") or egg.Name,
                })
            end
        end
    end

    table.sort(candidates, function(a, b)
        if a.Order == b.Order then
            return a.Distance < b.Distance
        end
        return a.Order > b.Order
    end)

    return candidates[1], #candidates
end

local function getStatus(player)
    local target, count = getNewestEgg(player)
    local hatch = activeHatches[player]
    return {
        AvailableEggs = count or 0,
        TargetName = target and target.Name or "NONE",
        HatchRemaining = hatch and math.max(0, math.ceil(hatch.FinishAt - os.clock())) or 0,
        HasCollectedEgg = collectedEggs[player] ~= nil,
        PetCount = #(inventories[player] or {}),
    }
end

remote.OnServerInvoke = function(player, action, payload)
    if action == "GetStatus" then
        return { Ok = true, Data = getStatus(player) }

    elseif action == "CollectNewest" then
        if collectedEggs[player] then
            return { Ok = false, Message = "You already have an egg ready to hatch." }
        end
        if activeHatches[player] then
            return { Ok = false, Message = "A hatch is already in progress." }
        end

        local target = getNewestEgg(player)
        if not target then
            return { Ok = false, Message = "No available egg nearby." }
        end

        target.Instance:SetAttribute("IsAvailable", false)
        collectedEggs[player] = {
            Instance = target.Instance,
            Name = target.Name,
        }
        return { Ok = true, Message = "Collected newest egg: " .. target.Name .. ". Start the hatch timer." }

    elseif action == "StartHatch" then
        if activeHatches[player] then
            return { Ok = false, Message = "A hatch is already in progress." }
        end
        local egg = collectedEggs[player]
        if not egg then
            return { Ok = false, Message = "Collect an egg first." }
        end

        activeHatches[player] = {
            FinishAt = os.clock() + HubConfig.HatchDurationSeconds,
            EggName = egg.Name,
        }
        collectedEggs[player] = nil
        return { Ok = true, Message = "Hatch started. Wait for the timer to finish." }

    elseif action == "ClaimHatch" then
        local hatch = activeHatches[player]
        if not hatch then
            return { Ok = false, Message = "No hatch is active." }
        end
        if os.clock() < hatch.FinishAt then
            return { Ok = false, Message = "The hatch timer has not finished." }
        end

        local petName = "Starter Pet"
        inventories[player] = inventories[player] or {}
        table.insert(inventories[player], {
            Id = HttpService:GenerateGUID(false),
            Name = petName,
            SourceEgg = hatch.EggName,
        })
        activeHatches[player] = nil
        return { Ok = true, Message = "You hatched " .. petName .. "!", Data = getStatus(player) }

    elseif action == "Teleport" then
        local index = tonumber(payload)
        local destination = index and HubConfig.Destinations[index]
        local root = getRoot(player)
        if not destination or not root then
            return { Ok = false, Message = "Destination unavailable." }
        end
        root.CFrame = CFrame.new(destination.Position)
        return { Ok = true, Message = "Teleported to " .. destination.Name .. "." }

    elseif action == "GetPets" then
        return { Ok = true, Data = inventories[player] or {} }
    end

    return { Ok = false, Message = "Unknown action." }
end

Players.PlayerRemoving:Connect(function(player)
    activeHatches[player] = nil
    collectedEggs[player] = nil
    inventories[player] = nil
end)
