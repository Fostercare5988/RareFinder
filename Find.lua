-- RareFinder: finding. A creature is checked when it comes into view; a rare, or one with a quest
-- drop (Quests.lua), is then followed until it dies or has been out of view for a while.
local _, R = ...
local db = R.db
local KEEP = 30   -- seconds the card stays, grey, after its creature left your view or died
local QUIET = 300 -- seconds out of view before the same one sounds again, or returns once closed
-- Rare by rank, but quest givers and city people: some can be attacked by the other faction.
local PEOPLE = {
    [15185] = true, -- Brood of Nozdormu
    [15197] = true, -- Darkcaller Yanka
    [16033] = true, -- Bodley
    [50677] = true, -- Mavel Brightwood
    [60569] = true, -- Dave "Ozy" Norton
    [61586] = true, -- Cenerron
    [61587] = true, -- Bethelon Wildwhisper
    [61772] = true, -- Tenris Mirkblood
    [80202] = true, -- Kathy Wake
}
local CLOSER = 5  -- yards nearer before one passes the one above it, so two cards never flicker

local near, byGUID = {}, {} -- those followed, in the order of the cards, and each by its GUID
local away, closed = {}, {} -- GUID -> when it left your view; GUID -> true once you closed its card
local names, namesOf = {}, nil -- the names Look asks for, and the zone they are of
local hub = CreateFrame("Frame")

-- This realm's creatures by name: { zone, x, y, at, killed, quest }. quest: no rare, only a drop.
function R.Seen()
    local realm = GetRealmName()
    db.realms[realm] = db.realms[realm] or {}
    return db.realms[realm]
end
-- The rares of a zone: the list's, and those you met there that it lacks.
function R.Names(zone)
    local all, listed = {}, {}
    for _, name in ipairs(R.RARES[zone] or {}) do
        all[#all + 1], listed[name] = name, true
    end
    for name, r in pairs(R.Seen()) do
        if r.zone == zone and not r.quest and not listed[name] then all[#all + 1] = name end
    end
    return all
end
-- The record, one per name: the latest sight, or the kill. The spot is on the map of the zone
-- you saw it from (### C_Map.GetMapPosFromWorldPos); inside a dungeon there is none. One that only
-- matters for a quest in your log is in no list, so nothing is kept of it.
local function Note(e, killed)
    if not (e.rare or R.Starts(e.name)) then return end
    local seen = R.Seen()
    if not seen[e.name] then namesOf = nil end
    local spot = e.north and select(2, C_Map.GetMapPosFromWorldPos(e.map, { x = e.north, y = e.west }, e.zone))
    seen[e.name] = { zone = e.zone, at = time(), killed = killed, quest = not e.rare or nil,
        x = spot and math.round(spot.x * 100), y = spot and math.round(spot.y * 100) }
end

-- Where the ones in view stand now (north first; SuperWoW's global UnitPosition answers
-- differently, this one is always ClassicAPI's). The last read stays once one is gone.
local function Place(e)
    local north, west, _, map = C_PlayerInfo.UnitPosition(e.guid)
    if north then e.north, e.west, e.map = north, west, map end
end
-- For the cards' arrows on each frame; note: into the records too, for the minimap button's list.
function R.Places(note)
    for i = 1, #near do
        local e = near[i]
        if e.visible then
            Place(e)
            if note then Note(e) end
        end
    end
end
-- How far each is, over the ground, and which way (counter-clockwise from north).
function R.Measure()
    R.Places()
    local north, west = C_PlayerInfo.UnitPosition("player")
    if not north then return end -- a loading screen
    for i = 1, #near do
        local e = near[i]
        if e.north then
            local up, left = e.north - north, e.west - west
            e.yards, e.bearing = math.sqrt(up * up + left * left), math.atan2(left, up)
        end
    end
end
-- Those in view first, the nearest on top. True when the order changed.
local function Before(a, b)
    if a.visible ~= b.visible then return a.visible end
    return (a.yards or 9999) < (b.yards or 9999) - CLOSER
end
function R.Sort()
    local moved = false
    for i = 2, #near do
        local e, j = near[i], i
        while j > 1 and Before(e, near[j - 1]) do
            near[j], j, moved = near[j - 1], j - 1, true
        end
        near[j] = e
    end
    return moved
end
-- The first `most` you did not close, into `list`.
function R.Shown(list, most)
    table.wipe(list)
    for i = 1, #near do
        if not near[i].closed and #list < most then list[#list + 1] = near[i] end
    end
end

-- Their view and their health, by GUID: no token names them (### frame:RegisterGUIDEvent).
local guids = {}
local function Follow()
    for i = 1, math.max(#near, #guids) do guids[i] = near[i] and near[i].guid end
    for _, event in ipairs({ "UNIT_VISIBILITY_CHANGED", "UNIT_HEALTH" }) do
        if near[1] then hub:RegisterGUIDEvent(event, unpack(guids)) else hub:UnregisterGUIDEvent(event) end
    end
end
local function Drop(e)
    if e.timer then e.timer:Cancel() end
    byGUID[e.guid] = nil
    for i = 1, #near do
        if near[i] == e then
            for j = i, #near do near[j] = near[j + 1] end
            break
        end
    end
    Follow()
    R.Draw()
end
-- Its card stays grey for a while, unless you closed it.
local function Fade(e)
    if e.closed then return Drop(e) end
    if e.timer then e.timer:Cancel() end
    e.timer = C_Timer.NewTimer(KEEP, function() e.timer = nil; Drop(e) end)
    R.Draw()
end
-- Dead: the next one to stand there is news again.
local function Died(e)
    away[e.guid], closed[e.guid] = nil, nil
    Place(e)
    Note(e, true)
    e.visible, e.killed = false, true
    Fade(e)
end
local function Left(e)
    e.visible = false
    away[e.guid] = GetTime()
    Note(e)
    Fade(e)
end
local function Back(e)
    e.visible = true
    if e.timer then e.timer:Cancel(); e.timer = nil end
    if UnitIsDead(e.guid) then return Died(e) end
    R.Draw()
end
-- Closed by you: followed in silence while it is in view.
function R.Close(e)
    e.closed, closed[e.guid] = true, true
    if not e.visible then return Drop(e) end
    R.Draw()
end

-- A hunter's pet that was a rare reads normal: the rank of a pet is 0 (WoW.exe, 0x605620). A pet
-- or a player can have the name of one with a quest drop, too.
local function Check(guid)
    local rank, name = UnitClassification(guid), UnitName(guid)
    local rare, drop = rank == "rare" or rank == "rareelite", R.Drop(name)
    if not (rare or drop) then return end
    guid = UnitGUID(guid) -- one spelling for both DLLs
    local last = byGUID[guid]
    if last and not last.killed or UnitIsDead(guid) or not UnitCanAttack("player", guid)
        or UnitPlayerControlled(guid) or PEOPLE[C_CreatureInfo.GetCreatureID(guid)] then return end
    if last then Drop(last) end -- alive again before its grey card went
    local known = away[guid] and GetTime() - away[guid] <= QUIET
    if not known then closed[guid] = nil end
    local e = { guid = guid, name = name, level = UnitLevel(guid), rare = rare, elite = rank == "rareelite",
        display = GetUnitField(guid, "displayId"), zone = C_Map.GetBestMapForUnit("player"),
        visible = true, closed = closed[guid] }
    byGUID[guid], near[#near + 1] = e, e
    Place(e)
    Note(e)
    Follow()
    R.Draw()
    -- One you have nothing to get from is silent. So is a drop that starts a quest until the list
    -- of finished quests is here, a moment after a login: you may have done that one.
    if not known and (rare or drop == "need" or drop == "start" and C_QuestLog.GetAllCompletedQuestIDs()[1]) then
        R.Horn()
        FlashClientIcon() -- only while another window is in front (### FlashClientIcon)
    end
end

-- GAP: C_VignetteInfo.GetVignettes and VIGNETTES_UPDATED, which tell of a rare near you
-- wherever the camera points. Here a creature the client already knows raises its first event
-- when the camera first sees it (WoW.exe, 0x5FB880 and 0x683340), so one that comes in beside
-- or behind you is asked for by name: 2 s after a creature event, so never while nothing
-- moves around you, and once after a loading screen or a /reload.
local waiting
local Look = C_FunctionContainers.CreateCallback(function()
    waiting = false
    local zone = C_Map.GetBestMapForUnit("player")
    if zone ~= namesOf then
        names, namesOf = R.Names(zone), zone
        for _, name in ipairs(R.Droppers(zone, true)) do names[#names + 1] = name end
    end
    for i = 1, #names do
        local unit = UnitTokenFromName(names[i], true)
        if unit then Check(unit) end
    end
end)
local function LookSoon()
    if waiting then return end
    waiting = true
    C_Timer.After(2, Look)
end
-- What creatures drop for you may have changed (Quests.lua, or the page's switch): the cards of
-- those that drop nothing any more go, the others say it. look: so has who is looked for.
function R.Recheck(look)
    for i = #near, 1, -1 do
        local e = near[i]
        if not e.rare and not R.Drop(e.name) then Drop(e) end
    end
    if near[1] then R.Draw() end
    if look then namesOf = nil end
    if look and R.open then LookSoon() end
end

-- A loading screen tells nothing of the units it leaves behind (### UNIT_VISIBILITY_CHANGED
-- event): start over. Battlegrounds and arenas (both "pvp", Map.dbc) have no rares and a crowd
-- that changes shape all the time, so nothing is listened to there.
local function Enter()
    R.Places(true)
    local _, kind = GetInstanceInfo()
    R.open = kind == "none" -- out in the world: only there creatures come back by themselves
    for i = #near, 1, -1 do
        local e = near[i]
        if e.timer then e.timer:Cancel() end
        if e.visible then away[e.guid] = GetTime() end
        byGUID[e.guid], near[i] = nil, nil
    end
    Follow()
    R.Draw()
    for _, event in ipairs({ "UNIT_MODEL_CHANGED_GUID", "UNIT_NAME_UPDATE_GUID" }) do
        if kind == "pvp" then hub:UnregisterEvent(event) else hub:RegisterEvent(event) end
    end
    R.ReadLog()
    namesOf = nil -- R.open decides who is looked for
    if kind ~= "pvp" then LookSoon() end
end

-- NamPower's two come once for each creature: its model is ready (known to the client, in the
-- camera's view), or its name and rank arrived from the server (never met before).
hub:SetScript("OnEvent", function(_, event, guid, visible)
    if event == "UNIT_MODEL_CHANGED_GUID" or event == "UNIT_NAME_UPDATE_GUID" then
        Check(guid)
        LookSoon()
    elseif event == "PLAYER_ENTERING_WORLD" then
        Enter()
    elseif byGUID[guid] then
        local e = byGUID[guid]
        if e.killed then return end -- its corpse
        if event == "UNIT_HEALTH" then
            if UnitIsDead(guid) then Died(e) end
        elseif visible ~= e.visible then
            if visible then Back(e) else Left(e) end
        end
    end
end)
hub:RegisterEvent("PLAYER_ENTERING_WORLD")
