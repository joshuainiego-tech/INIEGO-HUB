local HubConfig = {}

HubConfig.MaxCollectDistance = 20
HubConfig.HatchDurationSeconds = 30

-- Replace these example positions with destinations in YOUR experience.
HubConfig.Destinations = {
    { Name = "Spawn", Position = Vector3.new(0, 5, 0) },
    { Name = "Farm Area", Position = Vector3.new(100, 5, 0) },
}

return HubConfig
