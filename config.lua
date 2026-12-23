Config = {}

-- Language: 'ja' or 'en' (see locales.lua)
Config.Locale = 'en'

Config.Distance = 18.0     -- show names of players within this distance (meters)
Config.Scale = 0.32        -- text size
Config.Height = 0.42       -- height above the head
Config.NeedSight = true    -- hide names of players behind walls

-- Font tag put in front of the text. GTA's fonts have no Japanese, so for Japanese names
-- stream a font (for example a .gfx font resource) and set its name here, such as 'NotoSansMedium'. nil = game font
Config.Font = nil

-- Post "X joined" / "X left" in chat using the character name
Config.Announce = true
-- Clear qbx_chat_theme's own join/quit messages, which show the account name (Qbox only)
Config.HideQbxJoinQuit = true

--[[
Optional mark in front of the name. Another resource can set a player state bag (name below) to
{ mark = '◆', color = '#F2C230' } and it is drawn in that color before the name. nil turns it off.
]]
Config.PrefixState = 'vvil_tier'

--[[
Optional title drawn above the name. Another resource can set a player state bag (name below) to
{ label = 'King of the town', color = '#FFD24A' }. vvil_casinorank does this for monthly earnings. nil turns it off.
]]
Config.TitleState = 'vvil_title'

-- Mark players whose state bag (name below) is true as live, for example with vvil_streamer. nil turns it off
Config.LiveState = 'streamer'
Config.LiveColor = '#FF6B6B'

-- Show your own name above your head too, until the player changes it with /myname
Config.ShowSelf = true
