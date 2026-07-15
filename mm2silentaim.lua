-- Murder Mystery 2 ESP System
-- Displays player information through walls

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local ESP_ENABLED = true
local ESP_SETTINGS = {
    ShowNames = true,
    ShowHealth = true,
    ShowDistance = true,
    ShowRoles = true,
    MaxDistance = 1000,
    TextSize = 16,
    UpdateInterval = 0.1
}

-- Table to store ESP labels for each player
local espLabels = {}

-- Function to create or update ESP label
local function updateESP(player, character)
    if not character or not character:FindFirstChild("HumanoidRootPart") then
        return
    end
    
    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return end
    
    -- Create or get label
    if not espLabels[player.UserId] then
        local label = Instance.new("BillboardGui")
        label.Name = "ESP_" .. player.Name
        label.MaxDistance = ESP_SETTINGS.MaxDistance
        label.StudsOffset = Vector3.new(0, 3, 0)
        label.Size = UDim2.new(4, 0, 2, 0)
        
        local textLabel = Instance.new("TextLabel")
        textLabel.BackgroundTransparency = 1
        textLabel.TextScaled = true
        textLabel.TextSize = ESP_SETTINGS.TextSize
        textLabel.Parent = label
        
        label.Parent = character:FindFirstChild("Head")
        espLabels[player.UserId] = label
    end
    
    -- Update label content
    local label = espLabels[player.UserId]
    if label and label.Parent then
        local textLabel = label:FindFirstChild("TextLabel")
        if textLabel then
            local info = player.Name
            
            if ESP_SETTINGS.ShowHealth then
                info = info .. "\nHP: " .. math.floor(humanoid.Health) .. "/" .. math.floor(humanoid.MaxHealth)
            end
            
            if ESP_SETTINGS.ShowDistance then
                local distance = (character.HumanoidRootPart.Position - Camera.Focus.Position).Magnitude
                info = info .. "\nDist: " .. math.floor(distance)
            end
            
            -- You can add role detection here based on MM2 game logic
            if ESP_SETTINGS.ShowRoles then
                info = info .. "\n[Player]"
            end
            
            textLabel.Text = info
            
            -- Color based on team/role
            if player.Team and player.Team.Name == "Murderers" then
                textLabel.TextColor3 = Color3.fromRGB(255, 0, 0) -- Red for murderer
            elseif player.Team and player.Team.Name == "Sheriffs" then
                textLabel.TextColor3 = Color3.fromRGB(0, 0, 255) -- Blue for sheriff
            else
                textLabel.TextColor3 = Color3.fromRGB(0, 255, 0) -- Green for innocent
            end
        end
    end
end

-- Remove ESP when player leaves
local function removeESP(player)
    if espLabels[player.UserId] then
        espLabels[player.UserId]:Destroy()
        espLabels[player.UserId] = nil
    end
end

-- Connect to player added/removed
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        updateESP(player, character)
    end)
    
    if player.Character then
        updateESP(player, player.Character)
    end
end)

Players.PlayerRemoving:Connect(removeESP)

-- Update ESP regularly
RunService.RenderStepped:Connect(function()
    if not ESP_ENABLED then return end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer and player.Character then
            updateESP(player, player.Character)
        end
    end
end)

-- Toggle ESP with key (optional)
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.E then
        ESP_ENABLED = not ESP_ENABLED
        print("ESP: " .. (ESP_ENABLED and "ENABLED" or "DISABLED"))
    end
end)