-- Roblox Script Template
-- Created: 2026-05-16

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Function to initialize the script
local function init()
    print("Script initialized!")
end

-- Function called on player joining
local function onPlayerAdded(player)
    print(player.Name .. " joined the game")
    
    player.CharacterAdded:Connect(function(character)
        print(player.Name .. "'s character loaded")
    end)
end

-- Function called on player leaving
local function onPlayerRemoving(player)
    print(player.Name .. " left the game")
end

-- Connect events
Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)

-- Initialize script
init()
