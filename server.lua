-- Shares each character's name with other players (player state bag vvil_name)
-- and posts join/leave messages with the character name
local sent = {}   -- src -> last shared name (false if none)

if Config.HideQbxJoinQuit then
    SetConvar('qbx_chat:joinMessage', '')
    SetConvar('qbx_chat:quitMessage', '')
end

local function announce(text, color)
    if not Config.Announce then return end
    TriggerClientEvent('chat:addMessage', -1, { color = color, args = { text } })
end

local function sync(src)
    local name = Bridge.CharName(src)
    local before = sent[src]
    if before == (name or false) then return end
    sent[src] = name or false
    Player(src).state:set('vvil_name', name, true)
    -- Only when a character is picked, not when the name changes
    if name and not before then announce(T('joined', name), { 120, 220, 120 }) end
end

-- Catches name changes and character switches within a few seconds
CreateThread(function()
    while true do
        for _, id in ipairs(GetPlayers()) do sync(tonumber(id)) end
        Wait(3000)
    end
end)

AddEventHandler('playerDropped', function()
    local name = sent[source]
    sent[source] = nil
    if name then announce(T('left', name), { 230, 110, 110 }) end
end)
