local KVP = 'vvil_nametag:off'
local enabled = GetResourceKvpString(KVP) ~= '1'
local nearby = {}

local function names()
    local me = PlayerPedId()
    local myId = PlayerId()
    local mine = GetEntityCoords(me)
    local list = {}
    for _, pid in ipairs(GetActivePlayers()) do
        if pid ~= myId then
            local ped = GetPlayerPed(pid)
            local state = Player(GetPlayerServerId(pid)).state
            local name = state.vvil_name
            if name and ped ~= 0 and IsEntityVisible(ped) then
                local pos = GetEntityCoords(ped)
                if #(pos - mine) <= Config.Distance
                    and (not Config.NeedSight or HasEntityClearLosToEntity(me, ped, 17)) then
                    local prefix = Config.PrefixState and state[Config.PrefixState]
                    if type(prefix) == 'table' and prefix.mark and prefix.color then
                        name = ("<FONT COLOR='%s'>%s</FONT> %s"):format(prefix.color, prefix.mark, name)
                    end
                    list[#list + 1] = { ped = ped, name = name }
                end
            end
        end
    end
    return list
end

local function draw(x, y, z, text)
    SetDrawOrigin(x, y, z, 0)
    SetTextScale(0.0, Config.Scale)
    SetTextFont(4)
    SetTextCentre(true)
    SetTextOutline()
    SetTextColour(255, 255, 255, 230)
    BeginTextCommandDisplayText('STRING')
    if Config.Font then text = ("<FONT FACE='%s'>"):format(Config.Font) .. text end
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(0.0, 0.0)
    ClearDrawOrigin()
end

CreateThread(function()
    while true do
        nearby = enabled and names() or {}
        Wait(300)
    end
end)

CreateThread(function()
    while true do
        if #nearby == 0 then
            Wait(250)
        else
            for _, n in ipairs(nearby) do
                if DoesEntityExist(n.ped) then
                    local c = GetPedBoneCoords(n.ped, 0x796E, 0.0, 0.0, 0.0)
                    draw(c.x, c.y, c.z + Config.Height, n.name)
                end
            end
            Wait(0)
        end
    end
end)

RegisterCommand('names', function()
    enabled = not enabled
    SetResourceKvp(KVP, enabled and '0' or '1')
    TriggerEvent('chat:addMessage', { args = { enabled and T('on') or T('off') } })
end, false)
TriggerEvent('chat:addSuggestion', '/names', T('help'))
