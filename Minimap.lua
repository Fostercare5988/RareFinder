-- RareFinder: the minimap button. Point: the rares of the zone you are in, when the killed ones
-- are back, and the creatures whose drop starts a quest; click: the sound on or off; right-click:
-- the page; drag: round the minimap, the angle saved. AutoLazy's tray takes it in like any other
-- minimap button.
local _, R = ...
local db = R.db
local RADIUS = 80 -- UNVERIFIED with a square minimap (Tweaks): there the tray holds it
local ROWS = 26   -- the game's tooltip has 30 lines (GameTooltipTemplate.xml:539), four not for names
local WHITE, GOLD, GREEN = { 1, 1, 1 }, { 1, 0.82, 0 }, { 0.35, 1, 0.45 }
local GREY, DARK = { 0.62, 0.62, 0.62 }, { 0.5, 0.5, 0.5 }

local button = CreateFrame("Button", "RareFinder_Minimap", Minimap)

local function Place()
    local angle = math.rad(db.minimapAngle)
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", RADIUS * math.cos(angle), RADIUS * math.sin(angle))
end

-- While dragged only: the angle from the minimap's centre to the pointer.
local function Drag()
    local x, y = GetCursorPosition()
    local scale, cx, cy = Minimap:GetEffectiveScale(), Minimap:GetCenter()
    db.minimapAngle = math.round(math.deg(math.atan2(y / scale - cy, x / scale - cx)))
    Place()
end

-- "12 m ago", by this computer's clock.
local function Ago(at)
    local seconds = time() - at
    return seconds < 60 and "just now" or R.Time(seconds) .. " ago"
end
-- What you know of a creature, its colour, and that of the name. When a killed one is back is by
-- the list (Respawn.lua), so "~", and only out in the world. The spot is on this zone's map; one
-- you saw from another zone names that.
local function Words(name, zone)
    local r = R.Seen()[name]
    if not r then return "not seen yet", DARK, GREY end
    if r.killed then
        local back = R.open and R.RESPAWN[name]
        if not back then return "killed " .. Ago(r.at), GOLD, WHITE end
        local left = r.at + back - time()
        if left > 0 then return "back in ~" .. R.Time(left), GREY, WHITE end
        return "can be back now", GREEN, WHITE
    end
    local where = r.zone ~= zone and C_Map.GetAreaInfo(r.zone)
    where = where and " in " .. where or r.x and " at " .. r.x .. ", " .. r.y or ""
    return "seen " .. Ago(r.at) .. where, GOLD, WHITE
end
local function Row(name, words, color, nameColor)
    GameTooltip:AddDoubleLine(name, words, nameColor[1], nameColor[2], nameColor[3], unpack(color))
end

-- The zone's rares: those you have met, the latest first, then the rest by name. In the same
-- order below them the others whose drop starts a quest.
local function Tip()
    R.Places(true) -- one in view was seen just now
    local zone, seen = C_Map.GetBestMapForUnit("player"), R.Seen()
    local function Latest(a, b)
        local at, bt = seen[a] and seen[a].at or 0, seen[b] and seen[b].at or 0
        if at ~= bt then return at > bt end
        return a < b
    end
    local rares, others = R.Names(zone), {}
    for _, name in ipairs(R.Droppers(zone)) do
        if not tContains(rares, name) then others[#others + 1] = name end
    end
    table.sort(rares, Latest)
    table.sort(others, Latest)
    local rows = ROWS - (others[1] and #others + 1 or 0)
    GameTooltip:SetOwner(button, "ANCHOR_LEFT")
    if db.sound then
        GameTooltip:AddDoubleLine("RareFinder", "sound on", 1, 0.82, 0, 0.35, 1, 0.45)
    else
        GameTooltip:AddDoubleLine("RareFinder", "sound off", 1, 0.82, 0, 0.6, 0.6, 0.6)
    end
    GameTooltip:AddLine(GetRealZoneText(), 1, 0.62, 0.22)
    for i = 1, math.min(#rares, rows) do Row(rares[i], Words(rares[i], zone)) end
    if #rares > rows then
        GameTooltip:AddLine("and " .. #rares - rows .. " more", unpack(GREY))
    elseif #rares == 0 then
        GameTooltip:AddLine("No rares known here.", unpack(GREY))
    end
    if others[1] then GameTooltip:AddLine("Quest drops", 1, 0.62, 0.22) end
    for _, name in ipairs(others) do
        local drop = R.Drop(name)
        if drop == "done" then
            Row(name, "quest done", DARK, GREY)
        elseif drop == "have" then
            Row(name, "you have its drop", DARK, GREY)
        else
            Row(name, Words(name, zone))
        end
    end
    GameTooltip:AddLine("Click: sound on or off. Right-click: settings. Drag: move.", 1, 1, 1)
    GameTooltip:Show()
end

button:SetSize(32, 32)
button:SetFrameStrata("MEDIUM")
button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
button:RegisterForDrag("LeftButton")
local icon = button:CreateTexture(nil, "BACKGROUND")
icon:SetSize(20, 20)
icon:SetPoint("CENTER", button, "CENTER", 0, 1)
icon:SetTexture("Interface\\AddOns\\RareFinder\\media\\RareFinder-Icon") -- a beast's paw, its claws lit
local border = button:CreateTexture(nil, "OVERLAY")
border:SetSize(54, 54)
border:SetPoint("TOPLEFT", button, "TOPLEFT", 0, 0)
border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
-- The sound goes through the page's setting, so the page shows it too.
button:SetScript("OnClick", function(_, click)
    if click == "RightButton" then
        GameTooltip:Hide()
        R.OpenPage()
    else
        Settings.SetValue("RareFinder_sound", not db.sound)
        Tip() -- the tooltip says the new state at once
    end
end)
button:SetScript("OnEnter", Tip)
button:SetScript("OnLeave", function() GameTooltip:Hide() end)
button:SetScript("OnDragStart", function(self) GameTooltip:Hide(); self:SetScript("OnUpdate", Drag) end)
button:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
button:SetScript("OnHide", function(self) self:SetScript("OnUpdate", nil) end)
Place()

-- The page's switch.
function R.MinimapButton() button:SetShown(db.minimap) end
R.MinimapButton()
