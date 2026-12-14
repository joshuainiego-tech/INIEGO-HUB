local Config = {}

Config.HubName = "INIEGO HUB"
Config.Version = "1.2.0"

Config.Theme = {
    Background = Color3.fromRGB(7, 12, 24),
    Panel = Color3.fromRGB(15, 27, 45),
    Button = Color3.fromRGB(21, 39, 60),
    Accent = Color3.fromRGB(55, 195, 255),
    Text = Color3.fromRGB(235, 245, 255),
    Muted = Color3.fromRGB(140, 165, 190),
}

Config.Features = {
    EggCollector = true,
    Teleport = true,
    PetSystem = true,
    AutoFarm = true,
}

return Config
