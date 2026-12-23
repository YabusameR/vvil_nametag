fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'vvil_nametag'
description 'Show only the character name above nearby players (no server id, no account name). /names to toggle'
author 'Virtual Village'
version '1.1.0'
repository 'https://github.com/YabusameR/vvil_nametag'

shared_scripts { 'config.lua', 'locales.lua' }
client_script 'client.lua'
server_scripts { 'bridge.lua', 'server.lua' }
