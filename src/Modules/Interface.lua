
--[[
    INIEGO HUB
    Interface Module v1.0
]]

local Interface = {}

function Interface.SetText(label, message)
    if label and label:IsA("TextLabel") then
        label.Text = tostring(message)
    end
end

function Interface.Notify(playerGui, title, message, duration)
    if not playerGui then
        return
    end

    local notification = Instance.new("ScreenGui")
    notification.Name = "INIEGO_Notification"
    notification.ResetOnSpawn = false
    notification.DisplayOrder = 20
    notification.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.85, 0, 0, 75)
    frame.Position = UDim2.new(0.075, 0, 0.04, 0)
    frame.BackgroundColor3 = Color3.fromRGB(15, 27, 45)
    frame.BorderSizePixel = 0
    frame.Parent = notification

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1, -20, 0, 25)
    heading.Position = UDim2.fromOffset(10, 7)
    heading.BackgroundTransparency = 1
    heading.Text = tostring(title)
    heading.TextColor3 = Color3.fromRGB(55, 195, 255)
    heading.TextSize = 14
    heading.Font = Enum.Font.GothamBold
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = frame

    local body = Instance.new("TextLabel")
    body.Size = UDim2.new(1, -20, 0, 30)
    body.Position = UDim2.fromOffset(10, 35)
    body.BackgroundTransparency = 1
    body.Text = tostring(message)
    body.TextColor3 = Color3.fromRGB(235, 245, 255)
    body.TextSize = 12
    body.Font = Enum.Font.Gotham
    body.TextWrapped = true
    body.TextXAlignment = Enum.TextXAlignment.Left
    body.Parent = frame

    task.delay(duration or 3, function()
        if notification.Parent then
            notification:Destroy()
        end
    end)
end

return Interface
