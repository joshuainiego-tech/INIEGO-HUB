local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local HubConfig = require(script.Parent.HubConfig)

local hub = ReplicatedStorage:FindFirstChild("INIEGO_HUB") or Instance.new("Folder")
hub.Name = "INIEGO_HUB"
hub.Parent = ReplicatedStorage

local remotes = hub:FindFirstChild("Remotes") or Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = hub

local remote = remotes:FindFirstChild("HubAction") or Instance.new("RemoteFunction")
remote.Name = "HubAction"
remote.Parent = remotes

local activeHatches = {}
local inventories = {}

local function getRoot(player)
    local character = player.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function getEggPosition(egg)
    if egg:IsA("BasePart") then return egg.Position end
    if egg:IsA("Model") then
        local part = egg.PrimaryPart or egg:FindFirstChildWhichIsA("BasePart", true)
        return part and part.Position
    end
    return nil
end

local function getNewestEgg(player)
    local root = getRoot(player)
    if not root then return nil end

    local candidates = {}
    for _, egg in ipairs(CollectionService:GetTagged("CollectibleEgg")) do
        local available = egg:GetAttribute("IsAvailable")
        local order = egg:GetAttribute("ReleaseOrder")
        local pos = getEggPosition(egg)
        if egg:IsDescendantOf(workspace)
            and pos
            and (available == nil or available == true)
            and typeof(order) == "number"
            and (pos - root.Position).Magnitude <= HubConfig.MaxCollectDistance then
            table.insert(candidates, {
                Instance = egg,
                Order = order,
                Distance = (pos - root.Position).Magnitude,
                Name = egg:GetAttribute("DisplayName") or egg.Name,
            })
        end
    end

    table.sort(candidates, function(a, b)
        if a.Order == b.Order then return a.Distance < b.Distance end
        return a.Order > b.Order
    end)
    return candidates[1], #candidates
end

local function status(player)
    local target, count = getNewestEgg(player)
    local hatch = activeHatches[player]
    return {
        AvailableEggs = count or 0,
        TargetName = target and target.Name or "NONE",
        HatchRemaining = hatch and math.max(0, math.ceil(hatch.FinishAt - os.clock())) or 0,
        PetCount = #(inventories[player] or {}),
    }
end

remote.OnServerInvoke = function(player, action, payload)
    if action == "GetStatus" then
        return { Ok = true, Data = status(player) }
    elseif action == "CollectNewest" then
        local target = getNewestEgg(player)
        if not target then
            return { Ok = false, Message = "No available egg nearby." }
        end
        local egg = target.Instance
        egg:SetAttribute("IsAvailable", false)
        return { Ok = true, Message = "Collected " .. target.Name .. "." }
    elseif action == "StartHatch" then
        if activeHatches[player] then
            return { Ok = false, Message = "A hatch is already in progress." }
        end
        local target = getNewestEgg(player)
        if not target then
            return { Ok = false, Message = "No available egg nearby." }
        end
        activeHatches[player] = {
            FinishAt = os.clock() + HubConfig.HatchDurationSeconds,
            EggName = target.Name,
        }
        return { Ok = true, Message = "Hatch started. Please wait for the timer." }
    elseif action == "ClaimHatch" then
        local hatch = activeHatches[player]
        if not hatch then return { Ok = false, Message = "No hatch is active." } end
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
        return { Ok = true, Message = "You hatched " .. petName .. "!", Data = status(player) }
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
    inventories[player] = nil
end)
