fx_version "bodacious"
game "gta5"

author "WolfPack Development"

description "Latency Optimization Script to improve server and client performance."

-- Specify Lua version
lua54 'yes'

client_scripts {
    'client/client.lua',
}

server_scripts {
    'server/server.lua',
}

shared_script 'config.lua'

--[[ 
Copyright (c) 2024 WolfPack Development
This software is licensed under the MIT License.
]]