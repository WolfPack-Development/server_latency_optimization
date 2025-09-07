-- WolfPack Development - Latency Optimization Script
-- Server-Side Script to Reduce Server Resource Usage

-- Keep track of connected players to limit excessive interactions
local connectedPlayers = {}

-- Event to register when a player joins the server
RegisterNetEvent("WOLF:PlayerConnected")
AddEventHandler("WOLF:PlayerConnected", function()
    local playerId = source
    connectedPlayers[playerId] = true
    print("[WolfPack] Player connected: " .. playerId)
end)

-- Event to register when a player leaves the server
RegisterNetEvent("WOLF:PlayerDisconnected")
AddEventHandler("WOLF:PlayerDisconnected", function()
    local playerId = source
    connectedPlayers[playerId] = nil
    print("[WolfPack] Player disconnected: " .. playerId)
end)

-- Periodic cleanup to ensure resources are freed when players disconnect
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(300000) -- Every 300 seconds
        collectgarbage("collect") -- Run garbage collection to clean unused resources
        print("[WolfPack] Garbage collected to optimize server performance.")
    end
end)

--[[ 
Copyright (c) 2024 WolfPack Development
This software is licensed under the MIT License.
]]
