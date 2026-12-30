-- RareFinder: the minimap button. Point: the rares of the zone you are in; click: the sound on
-- or off; right-click: the page; drag: round the minimap, the angle saved. AutoLazy's tray
-- takes it in like any other minimap button.
local _, R = ...
local db = R.db
local RADIUS = 80 -- UNVERIFIED with a square minimap (Tweaks): there the tray holds it
local ROWS = 25   -- the game's tooltip has 30 lines (GameTooltipTemplate.xml:539)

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

-- "12 min ago", by this computer's clock.
local function Ago(at)
    local minutes = math.floor((time() - at) / 60)
    if minutes < 1 then return "just now" end
    if minutes < 60 then return minutes .. " min ago" end
    if minutes < 1440 then return math.floor(minutes / 60) .. " h ago" end
    local days = math.floor(minutes / 1440)
    return days == 1 and "yesterday" or days .. " days ago"
end
-- A record in words. The spot is on this zone's map; one you saw from another zone names that.
local function Words(r, zone)
    if r.killed then return "killed " .. Ago(r.at) end
    local where = r.zone ~= zone and C_Map.GetAreaInfo(r.zone)
    return "seen " .. Ago(r.at) .. (where and " in " .. where or r.x and " at " .. r.x .. ", " .. r.y or "")
end

-- The zone's rares: those you have met, the latest first, then the rest by name.
local function Tip()
    R.Places(true) -- one in view was seen just now
    local zone, seen = C_Map.GetBestMapForUnit("player"), R.Seen()
    local rows = R.Names(zone)
    table.sort(rows, function(a, b)
        local at, bt = seen[a] and seen[a].at or 0, seen[b] and seen[b].at or 0
        if at ~= bt then return at > bt end
        return a < b
    end)
    GameTooltip:SetOwner(button, "ANCHOR_LEFT")
    if db.sound then
        GameTooltip:AddDoubleLine("RareFinder", "sound on", 1, 0.82, 0, 0.35, 1, 0.45)
    else
        GameTooltip:AddDoubleLine("RareFinder", "sound off", 1, 0.82, 0, 0.6, 0.6, 0.6)
    end
    GameTooltip:AddLine(GetRealZoneText(), 1, 0.62, 0.22)
    for i = 1, math.min(#rows, ROWS) do
        local r = seen[rows[i]]
        if r then
            GameTooltip:AddDoubleLine(rows[i], Words(r, zone), 1, 1, 1, 1, 0.82, 0)
        else
            GameTooltip:AddDoubleLine(rows[i], "not seen yet", 0.62, 0.62, 0.62, 0.5, 0.5, 0.5)
        end
    end
    if #rows > ROWS then
        GameTooltip:AddLine("and " .. #rows - ROWS .. " more", 0.62, 0.62, 0.62)
    elseif #rows == 0 then
        GameTooltip:AddLine("No rares known here.", 0.62, 0.62, 0.62)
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
