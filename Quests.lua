-- RareFinder: creatures that drop something for a quest (Drops.lua says which). Either the drop
-- starts a quest: those count whether you did that quest or not, and the card says which. Or a
-- quest in your log asks for the drop: those count until you have it.
local _, R = ...
local db = R.db

local starts, needed = {}, {} -- by the creature's name: its row of R.STARTS; the item you still need

-- Only quests for your side, race and class (### UnitFactionGroup("player") while addons load).
-- The items' names are asked for here, so they are there when a card wants one.
local side, race, class = UnitFactionGroup("player"), UnitRaceBase("player"), UnitClassBase("player")
for _, mobs in pairs(R.STARTS) do
    for name, row in pairs(mobs) do
        if (row.side or side) == side and (row.race or race) == race and (row.class or class) == class then
            starts[name] = row
            C_Item.RequestLoadItemDataByID(row.item)
        end
    end
end
function R.Starts(name) return starts[name] ~= nil end

-- What a creature drops for you: "start" or "need", and the item; "have" once you carry it or are
-- on its quest; "done" after that; nil for nothing, and everywhere but out in the world.
function R.Drop(name)
    if not (db.quests and R.open) then return end
    if needed[name] then return "need", needed[name] end
    local row = starts[name]
    if not row then return end
    if C_QuestLog.IsQuestFlaggedCompleted(row.quest) then return "done" end
    if C_QuestLog.IsOnQuest(row.quest) or C_Item.GetItemCount(row.item, true) > 0 then return "have" end
    return "start", row.item
end
-- Those of a zone whose drop starts a quest; with `log` also whoever has what your log asks for,
-- wherever that is.
function R.Droppers(zone, log)
    local all = {}
    if not (db.quests and R.open) then return all end
    for name in pairs(R.STARTS[zone] or {}) do
        if starts[name] then all[#all + 1] = name end
    end
    if log then
        for name in pairs(needed) do all[#all + 1] = name end
    end
    return all
end

-- Whether row i of your log still wants the item. Its own line for it says so (GetQuestLogLeaderBoard,
-- counted in your bags); a quest without one wants something made of it, so then: while you have none.
local function Wants(i, item)
    for line = 1, GetNumQuestLeaderBoards(i) do
        local id, kind = GetQuestLogLeaderBoardID(line, i)
        if id == item and kind == "item" then return not select(3, GetQuestLogLeaderBoard(line, i)) end
    end
    return C_Item.GetItemCount(item, true) == 0
end
-- Your log against the list; true when that changed what you need. The rows go on past
-- GetNumQuestLogEntries, with the quests under a zone you folded up (WoW.exe, 0x4DE510); nil ends
-- them. One finished or failed (the title's sixth value) wants nothing more.
local function Read()
    local now, changed, i = {}, false, 1
    local quest = C_QuestLog.GetQuestIDForLogIndex(i)
    while quest do
        local drops = R.DROPS[quest]
        if drops and not select(6, GetQuestLogTitle(i)) then
            for item, names in pairs(drops) do
                if Wants(i, item) then
                    for _, name in ipairs(names) do now[name] = item end
                end
            end
        end
        i = i + 1
        quest = C_QuestLog.GetQuestIDForLogIndex(i)
    end
    for name, item in pairs(now) do
        if needed[name] ~= item then
            changed = true
            C_Item.RequestLoadItemDataByID(item)
        end
    end
    for name in pairs(needed) do changed = changed or not now[name] end
    needed = now
    return changed
end
-- At each loading screen (Find.lua's Enter), by the page's switch and on the events below.
function R.ReadLog()
    if db.quests and R.open then R.Recheck(Read()) end
end

-- QUEST_LOG_UPDATE comes for every quest taken, lost or furthered. QUEST_QUERY_COMPLETE: the list
-- of finished quests is here, a moment after a login and again after each turn-in.
local hub = CreateFrame("Frame")
hub:RegisterEvent("QUEST_LOG_UPDATE")
hub:RegisterEvent("BAG_UPDATE_DELAYED")
hub:RegisterEvent("QUEST_QUERY_COMPLETE")
hub:SetScript("OnEvent", R.ReadLog)
