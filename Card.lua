-- RareFinder: the card, flat and see-through. A silver edge is a rare, a gold one a rare elite.
-- It stands while the rare is in view; grey, it points to where it was last seen.
local _, R = ...
local db = R.db
local SILVER, GOLD, GREY, WHITE = { 0.84, 0.87, 0.91 }, { 1, 0.82, 0 }, { 0.6, 0.6, 0.6 }, { 1, 1, 1 }
-- The edge, a shade darker than the name.
local EDGE = { [SILVER] = { 0.78, 0.82, 0.85 }, [GOLD] = { 0.9, 0.7, 0.16 }, [GREY] = GREY }
local CLOSE, FAR = { 0.35, 1, 0.45 }, { 1, 0.47, 0.2 } -- the yards: to 30 green, to 60 gold, beyond orange

-- 240 x 44, top centre: AutoPVP's stealth card is as wide and ends at -224, so 8 clear below it.
local card = CreateFrame("Button", "RareFinder_Card", UIParent)
card:SetSize(240, 44)
card:SetFrameStrata("HIGH")
card:Hide()
local function Texture(layer, width, height, point, x, y)
    local t = card:CreateTexture(nil, layer)
    t:SetSize(width, height)
    t:SetPoint(point, card, point, x, y)
    return t
end
local function Text(size, point, x, y)
    local fs = card:CreateFontString(nil, "OVERLAY")
    fs:SetFont("Fonts\\ARIALN.TTF", size, "OUTLINE")
    fs:SetPoint(point, card, point, x, y)
    return fs
end
Texture("BACKGROUND", 240, 44, "CENTER", 0, 0):SetColorTexture(0, 0, 0, 0.75)
local edge = Texture("ARTWORK", 3, 44, "LEFT", 0, 0)
-- The face over the addon's paw, which shows until the game has drawn the face, and stays for
-- a creature that has none. The game's portraits are round; this is the square inside.
local paw = Texture("BORDER", 36, 36, "LEFT", 7, 0)
paw:SetTexture("Interface\\AddOns\\RareFinder\\media\\RareFinder-Icon")
local face = Texture("ARTWORK", 36, 36, "LEFT", 7, 0)
face:SetTexCoord(0.15, 0.85, 0.15, 0.85)
local name = Text(15, "TOPLEFT", 49, -6)
name:SetSize(172, 16) -- up to the x; all 443 names but one fit, and that one is cut
name:SetWordWrap(false)
name:SetJustifyH("LEFT")
local line = Text(12, "BOTTOMLEFT", 49, 6)
local distance = Text(12, "BOTTOMRIGHT", -37, 6)
local arrow = Texture("ARTWORK", 30, 30, "RIGHT", -6, -8)
arrow:SetTexture("Interface\\Minimap\\MinimapArrow") -- points up

local SAMPLE = { name = "Timber", level = 10, display = 11422, visible = true, sample = true }
local shown, preview = nil, false -- the rare on the card; whether the sample stands while there is none
local yards, angle -- as drawn

local function Yards(n)
    if n == yards then return end
    yards = n
    distance:SetFormattedText("%d yd", n)
    distance:SetTextColor(unpack(not shown.visible and GREY or n <= 30 and CLOSE or n <= 60 and GOLD or FAR))
end
local function Turn(a)
    if a == angle then return end
    angle = a
    arrow:SetRotation(a) -- counter-clockwise, as the facing (### GetPlayerFacing())
end
-- The way there, over the ground. An animation: each frame, and only while the card stands.
local function Way()
    if shown.sample then return end
    R.Places()
    local north, west = C_PlayerInfo.UnitPosition("player")
    local facing = GetPlayerFacing()
    if not (north and facing and shown.north) then return end -- nil at a loading screen
    local up, left = shown.north - north, shown.west - west
    Turn(math.atan2(left, up) - facing)
    Yards(math.round(math.sqrt(up * up + left * left)))
end
card:SetScript("OnUpdate", Way)

-- Draws what R.Pick gives. Called on every change of the rares followed.
function R.Draw()
    shown = R.Pick() or preview and SAMPLE or nil
    if not shown then return card:Hide() end
    local e, live = shown, shown.visible
    local color = live and (e.elite and GOLD or SILVER) or GREY
    edge:SetColorTexture(unpack(EDGE[color]))
    name:SetText(e.name)
    name:SetTextColor(unpack(color))
    line:SetFormattedText(live and "%s, level %s" or "Last seen here", e.elite and "Rare elite" or "Rare",
        e.level > 0 and e.level or "??")
    line:SetTextColor(unpack(live and WHITE or GREY))
    face:SetTexture(nil)
    if e.display then SetPortraitTextureFromCreatureDisplayID(face, e.display) end
    local shade = live and 1 or 0.75
    for _, t in ipairs({ paw, face, arrow }) do
        t:SetDesaturated(not live)
        t:SetVertexColor(shade, shade, shade)
    end
    -- Left targets it, and pointing at the card points at it; one out of view cannot be targeted.
    local guid = live and e.guid or nil
    card:SetAttribute("unit", guid)
    card:SetAttribute("type1", guid and "target" or nil)
    yards, angle = nil, nil
    if e.sample then Turn(math.rad(-38)); Yards(64) end
    card:Show()
    Way()
end

-- The page's Preview: a sample to drag, over the Settings window (HIGH, and toplevel).
function R.Preview(on)
    if on == nil then on = not preview end
    if on == preview then return end
    preview = on
    card:SetFrameStrata(on and "DIALOG" or "HIGH")
    R.Draw()
    if on then R.Horn() end
end

-- Right, or the x, closes it. A click with no action of its own comes without arguments
-- (### frame:SetAttribute, Click actions), so the button is asked for.
local function Close()
    if shown.sample then R.Preview(false) else R.Close(shown) end
end
card:RegisterForClicks("LeftButtonUp", "RightButtonUp")
card:SetScript("OnClick", function()
    if GetMouseButtonClicked() == "RightButton" then Close() end
end)
local x = CreateFrame("Button", nil, card)
x:SetSize(16, 16)
x:SetPoint("TOPRIGHT", card, "TOPRIGHT", -1, -1)
x.text = x:CreateFontString(nil, "OVERLAY")
x.text:SetFont("Fonts\\ARIALN.TTF", 12, "OUTLINE")
x.text:SetPoint("CENTER", x, "CENTER", 0, 0)
x.text:SetText("x")
x.text:SetTextColor(0.8, 0.8, 0.8)
x:SetScript("OnEnter", function() x.text:SetTextColor(1, 1, 1) end)
x:SetScript("OnLeave", function() x.text:SetTextColor(0.8, 0.8, 0.8) end)
x:SetScript("OnClick", Close)

-- Dragging moves it; the place is kept here, not by the client (### frame:SetDontSavePosition).
local function Put()
    card:ClearAllPoints()
    if db.x and db.y then
        card:SetPoint("TOPLEFT", UIParent, "TOPLEFT", db.x, db.y)
    else
        card:SetPoint("TOP", UIParent, "TOP", 0, -232)
    end
end
card:SetMovable(true)
card:SetClampedToScreen(true)
card:SetDontSavePosition(true)
card:RegisterForDrag("LeftButton")
card:SetScript("OnDragStart", function() card:StartMoving() end)
card:SetScript("OnDragStop", function()
    card:StopMovingOrSizing()
    local left, top = card:GetLeft(), card:GetTop()
    if left then db.x, db.y = left, top - UIParent:GetTop() end
    Put()
end)
Put()
