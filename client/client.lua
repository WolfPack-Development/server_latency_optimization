-- WolfPack Development - Latency Optimization Script
-- Client-Side Script to Reduce Client Resource Usage


local latencyThreshold = 100 -- Define acceptable latency threshold in milliseconds

-- Function to notify client of high ping
RegisterNetEvent("WOLF:NotifyHighPing")
AddEventHandler("WOLF:NotifyHighPing", function(playerPing)
    -- Display a notification to the player (using chat message, or another method)
    TriggerEvent("chat:addMessage", {
        args = {"[WolfPack]", "Your ping is high: " .. playerPing .. "ms. Consider reducing your resource usage."}
    })
end)

-- Function to regularly check server connection
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(10000) -- Check every 10 seconds
        TriggerServerEvent("WOLF:CheckPlayerPing") -- Ask server for ping
    end
end)
-- Function to clean up empty parked vehicles
function cleanupEmptyVehicles()
    for vehicle in EnumerateVehicles() do
        -- Check if the vehicle is not occupied
        if IsVehicleDriveable(vehicle, false) and GetPedInVehicleSeat(vehicle, -1) == 0 then
            DeleteEntity(vehicle) -- Delete the vehicle
            print("[WolfPack] Deleted empty parked vehicle: " .. vehicle)
        end
    end
end

-- Periodic vehicle cleanup every 2 minutes
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(300000) --  for 2 minutes (120,000 milliseconds)
        cleanupEmptyVehicles() -- Call the vehicle cleanup function
    end
end)

-- Function to enumerate all vehicles (used for cleanup)
function EnumerateVehicles()
    return coroutine.wrap(function()
        local handle, vehicle = FindFirstVehicle()
        local success

        repeat
            coroutine.yield(vehicle)
            success, vehicle = FindNextVehicle(handle)
        until not success

        EndFindVehicle(handle)
    end)
end

--[[ 
Copyright (c) 2024 WolfPack Development
This software is licensed under the MIT License.
]]
