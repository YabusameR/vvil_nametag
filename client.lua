local KVP = 'vvil_nametag:off'
local enabled = GetResourceKvpString(KVP) ~= '1'
local nearby = {}

local SELF = 'vvil_nametag:self'
local saved = GetResourceKvpString(SELF)
local showSelf = Config.ShowSelf
if saved then showSelf = saved == '1' end

-- One text component holds 99 bytes, so the font, live mark, prefix and name are passed separately
AddTextEntry('VVIL_NAMETAG', '~a~~a~~a~~a~')

local function names()
    local me = PlayerPedId()
    local myId = PlayerId()
    local mine = GetEntityCoords(me)
    local list = {}
    for _, pid in ipairs(GetActivePlayers()) do
        local own = pid == myId
        if not own or (showSelf and GetFollowPedCamViewMode() ~= 4) then   -- 4 = first person
            local ped = GetPlayerPed(pid)
            local state = Player(GetPlayerServerId(pid)).state
            local name = state.vvil_name
            if name and ped ~= 0 and IsEntityVisible(ped) then
                local pos = GetEntityCoords(ped)
                if #(pos - mine) <= Config.Distance
                    and (own or not Config.NeedSight or HasEntityClearLosToEntity(me, ped, 17)) then
                    local live, mark, title = '', '', nil
                    local prefix = Config.PrefixState and state[Config.PrefixState]
                    if type(prefix) == 'table' and prefix.mark and prefix.color then
                        mark = ("<FONT COLOR='%s'>%s</FONT> "):format(prefix.color, prefix.mark)
                    end
                    if Config.LiveState and state[Config.LiveState] == true then
                        live = ("<FONT COLOR='%s'>%s</FONT> "):format(Config.LiveColor, T('live'))
                    end
                    local t = Config.TitleState and state[Config.TitleState]
                    if type(t) == 'table' and t.label and t.color then
                        title = ("<FONT COLOR='%s'>%s</FONT>"):format(t.color, T('title', t.label))
                    end
                    list[#list + 1] = { ped = ped, live = live, mark = mark, name = name, title = title }
                end
            end
        end
    end
    return list
end

local function draw(x, y, z, up, live, mark, text)
    SetDrawOrigin(x, y, z, 0)
    SetTextScale(0.0, Config.Scale)
    SetTextFont(4)
    SetTextCentre(true)
    SetTextOutline()
    SetTextColour(255, 255, 255, 230)
    BeginTextCommandDisplayText('VVIL_NAMETAG')
    AddTextComponentSubstringPlayerName(Config.Font and ("<FONT FACE='%s'>"):format(Config.Font) or '')
    AddTextComponentSubstringPlayerName(live)
    AddTextComponentSubstringPlayerName(mark)
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(0.0, up)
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
                    draw(c.x, c.y, c.z + Config.Height, 0.0, n.live, n.mark, n.name)
                    if n.title then draw(c.x, c.y, c.z + Config.Height, -0.022, '', '', n.title) end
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

RegisterCommand('myname', function()
    showSelf = not showSelf
    SetResourceKvp(SELF, showSelf and '1' or '0')
    TriggerEvent('chat:addMessage', { args = { (showSelf and T('self_on') or T('self_off')) .. (showSelf and not enabled and T('self_hidden') or '') } })
end, false)
TriggerEvent('chat:addSuggestion', '/myname', T('self_help'))
