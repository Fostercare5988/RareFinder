-- RareFinder: the cards, flat and see-through, one under the other with the nearest on top. A
-- silver edge is a rare, a gold one a rare elite, a violet one an ordinary creature with a quest
-- drop. A card stands while its creature is in view; grey, it points to where that was last seen
-- or killed. The last line is how long it takes to come back.
local _, R = ...
local db = R.db
local SILVER, GOLD, VIOLET = { 0.84, 0.87, 0.91 }, { 1, 0.82, 0 }, { 0.78, 0.67, 1 }
local WHITE, SOFT, GREY = { 1, 1, 1 }, { 0.72, 0.72, 0.72 }, { 0.6, 0.6, 0.6 }
-- The edge, a shade darker than the name.
local EDGE = { [SILVER] = { 0.78, 0.82, 0.85 }, [GOLD] = { 0.9, 0.7, 0.16 }, [VIOLET] = { 0.63, 0.47, 0.88 },
    [GREY] = GREY }
local CLOSE, FAR = { 0.35, 1, 0.45 }, { 1, 0.47, 0.2 } -- the yards: to 30 green, to 60 gold, beyond orange
local MOST = 5 -- cards at once: from the middle of the screen they still fit above or below
local HEIGHT = 58
local STEP = HEIGHT + 8 -- a card and the space under it
-- Before a drop you want, the mark of the game's own quest lists (GossipFrame.lua:75, :99): "!"
-- starts a quest, "?" is for one you are on.
local MARK = {
    start = "|TInterface\\GossipFrame\\AvailableQuestIcon:14:9:0:0:16:16:4:14:0:16|t ",
    need = "|TInterface\\GossipFrame\\ActiveQuestIcon:14:9:0:0:16:16:4:14:0:16|t ",
}

-- The place of the first card, 240 x 58, top centre: AutoPVP's stealth card is as wide and ends
-- at -224, so 8 clear below it. It carries the others, and shows while there is one.
local stack = CreateFrame("Frame", "RareFinder_Cards", UIParent)
stack:SetSize(240, HEIGHT)
stack:SetFrameStrata("HIGH")
stack:Hide()

local SAMPLE = { name = "Timber", level = 10, rare = true, display = 11422, visible = true, sample = true }
local cards, list = {}, {} -- the cards made so far; the creatures on them, from the top
local preview = false      -- whether the sample stands while there is no other
local moving = false       -- while one of them is dragged
local sortAt = 0           -- when the order is looked at again

-- While you point at a card none changes its place: a click hits the one you aimed at.
local function Pointed()
    for i = 1, #list do
        if cards[i]:IsMouseOver() then return true end
    end
    return false
end

local function Yards(card, n)
    if n == card.yards then return end
    card.yards = n
    card.distance:SetFormattedText("%d yd", n)
    card.distance:SetTextColor(unpack(not card.of.visible and GREY or n <= 30 and CLOSE or n <= 60 and GOLD or FAR))
end
local function Turn(card, a)
    if a == card.angle then return end
    card.angle = a
    card.arrow:SetRotation(a) -- counter-clockwise, as the facing (### GetPlayerFacing())
end
-- The way there, over the ground. An animation: each frame, and only while a card stands. The
-- order is looked at twice a second.
local function Way()
    if list[1].sample then return end
    R.Measure()
    local now = GetTime()
    if now >= sortAt and not Pointed() then
        sortAt = now + 0.5
        if R.Sort() then return R.Draw() end
    end
    local facing = GetPlayerFacing()
    if not facing then return end -- nil at a loading screen
    for i = 1, #list do
        local e = list[i]
        if e.yards then
            Turn(cards[i], e.bearing - facing)
            Yards(cards[i], math.round(e.yards))
        end
    end
end
stack:SetScript("OnUpdate", Way)

-- Under the first card, or above it when that was dragged to the lower half of the screen.
local function Arrange()
    local step = HEIGHT / 2 - (db.y or -232) > UIParent:GetHeight() / 2 and STEP or -STEP
    for i, card in ipairs(cards) do
        card:ClearAllPoints()
        card:SetPoint("TOP", stack, "TOP", 0, (i - 1) * step)
    end
end
-- Dragging one moves them all; the place is kept here, not by the client
-- (### frame:SetDontSavePosition).
local function Put()
    stack:ClearAllPoints()
    if db.x and db.y then
        stack:SetPoint("TOPLEFT", UIParent, "TOPLEFT", db.x, db.y)
    else
        stack:SetPoint("TOP", UIParent, "TOP", 0, -232)
    end
    Arrange()
end
local function Drop()
    if not moving then return end
    moving = false
    stack:StopMovingOrSizing()
    local left, top = stack:GetLeft(), stack:GetTop()
    if left then db.x, db.y = left, top - UIParent:GetTop() end
    Put()
end
stack:SetMovable(true)
stack:SetClampedToScreen(true)
stack:SetDontSavePosition(true)

-- Right, or the x, closes a card.
local function Close(card)
    if card.of.sample then R.Preview(false) else R.Close(card.of) end
end

local function New()
    local card = CreateFrame("Button", nil, stack)
    card:SetSize(240, HEIGHT)
    local function Texture(layer, width, height, point, x, y)
        local t = card:CreateTexture(nil, layer)
        t:SetSize(width, height)
        t:SetPoint(point, card, point, x, y)
        return t
    end
    local function Text(size, point, x, y, width)
        local fs = card:CreateFontString(nil, "OVERLAY")
        fs:SetFont("Fonts\\ARIALN.TTF", size, "OUTLINE")
        fs:SetPoint(point, card, point, x, y)
        if width then -- one line, cut where it ends
            fs:SetSize(width, size + 2)
            fs:SetWordWrap(false)
            fs:SetJustifyH("LEFT")
        end
        return fs
    end
    Texture("BACKGROUND", 240, HEIGHT, "CENTER", 0, 0):SetColorTexture(0, 0, 0, 0.75)
    card.edge = Texture("ARTWORK", 3, HEIGHT, "LEFT", 0, 0)
    -- The face over the addon's paw, which shows until the game has drawn the face, and stays for
    -- a creature that has none. The game's portraits are round; this is the square inside.
    card.paw = Texture("BORDER", 50, 50, "LEFT", 7, 0)
    card.paw:SetTexture("Interface\\AddOns\\RareFinder\\media\\RareFinder-Icon")
    card.face = Texture("ARTWORK", 50, 50, "LEFT", 7, 0)
    card.face:SetTexCoord(0.15, 0.85, 0.15, 0.85)
    -- Three lines, 13, 30 and 46 down: the name up to the x, the others up to 8 before the arrow
    -- and the yards. Those two are one column, 219 across: the yards ("195 yd" is 29 wide) beside
    -- the last line, the arrow (a circle of 18, whichever way it points) midway up to the x.
    card.name = Text(15, "TOPLEFT", 64, -5, 157)
    card.line = Text(12, "TOPLEFT", 64, -23, 138)
    card.back = Text(12, "TOPLEFT", 64, -39, 132)
    card.distance = Text(12, "CENTER", 99, -17)
    card.arrow = Texture("ARTWORK", 30, 30, "CENTER", 99, 2)
    card.arrow:SetTexture("Interface\\Minimap\\MinimapArrow") -- points up

    -- A click with no action of its own comes without arguments (### frame:SetAttribute, Click
    -- actions), so the button is asked for.
    card:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    card:SetScript("OnClick", function()
        if GetMouseButtonClicked() == "RightButton" then Close(card) end
    end)
    card:RegisterForDrag("LeftButton")
    card:SetScript("OnDragStart", function() moving = card; stack:StartMoving() end)
    card:SetScript("OnDragStop", Drop)
    card:SetScript("OnHide", function() if moving == card then Drop() end end) -- its time was up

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
    x:SetScript("OnClick", function() Close(card) end)
    return card
end

-- The line under the name, and its colour: the drop you want comes before rank and level.
local function About(e)
    if not e.visible then return e.killed and "Killed" or "Last seen here", GREY end
    local drop, item = R.Drop(e.name)
    if item then return MARK[drop] .. (C_Item.GetItemNameByID(item) or "Quest item"), WHITE end
    if e.rare then
        return (e.elite and "Rare elite" or "Rare") .. ", level " .. (e.level > 0 and e.level or "??"), WHITE
    end
    return drop == "done" and "Quest done" or "You have its drop", SOFT
end
-- The last line: by the list, so "~", AutoPVP's sign for a guess. A dungeon has it back when it
-- is made anew.
local function Return(e)
    if not R.open then return e.killed and "Back after a reset" or "Respawn after a reset" end
    local seconds = R.RESPAWN[e.name]
    if not seconds then return "Respawn unknown" end
    return (e.killed and "Back in ~" or "Respawn ~") .. R.Time(seconds)
end

local function Fill(card, e)
    local live = e.visible
    local color = live and (e.elite and GOLD or e.rare and SILVER or VIOLET) or GREY
    card.of = e
    card.edge:SetColorTexture(unpack(EDGE[color]))
    card.name:SetFontHeight(15)
    card.name:SetText(e.name)
    -- The few names too wide at 15 are smaller; one of the lists' is cut even so.
    if card.name:GetUnboundedStringWidth() > 157 then card.name:SetFontHeight(13) end
    card.name:SetTextColor(unpack(color))
    local about, shade = About(e)
    card.line:SetText(about)
    card.line:SetTextColor(unpack(shade))
    card.back:SetText(Return(e))
    card.back:SetTextColor(unpack(e.killed and WHITE or SOFT))
    if card.display ~= e.display then
        card.display = e.display
        card.face:SetTexture(nil)
        if e.display then SetPortraitTextureFromCreatureDisplayID(card.face, e.display) end
    end
    local light = live and 1 or 0.75
    for _, t in ipairs({ card.paw, card.face, card.arrow }) do
        t:SetDesaturated(not live)
        t:SetVertexColor(light, light, light)
    end
    -- Left targets it, and pointing at the card points at it; one out of view cannot be targeted.
    local guid = live and e.guid or nil
    card:SetAttribute("unit", guid)
    card:SetAttribute("type1", guid and "target" or nil)
    card.yards, card.angle = nil, nil
    card.distance:SetText("")
    if e.sample then Turn(card, math.rad(-38)); Yards(card, 64) end
    card:Show()
end

-- Draws those followed. Called on every change of them, and when their order changes.
function R.Draw()
    R.Measure()
    if not Pointed() then R.Sort() end
    R.Shown(list, MOST)
    if preview and not list[1] then list[1] = SAMPLE end
    for i = 1, #list do
        if not cards[i] then cards[i] = New(); Arrange() end
        Fill(cards[i], list[i])
    end
    for i = #list + 1, #cards do cards[i]:Hide() end
    stack:SetShown(list[1] ~= nil)
    if list[1] then Way() end
end

-- The page's Preview: a sample to drag, over the Settings window (HIGH, and toplevel).
function R.Preview(on)
    if on == nil then on = not preview end
    if on == preview then return end
    preview = on
    stack:SetFrameStrata(on and "DIALOG" or "HIGH")
    R.Draw()
    if on then R.Horn() end
end

Put()
