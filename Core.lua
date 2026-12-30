-- RareFinder: a card for every rare around you, with the way to it. Core: the saved table and
-- the horn. Doc headings are ClassicAPI's docs/api; NamPower's are its EVENTS.md and
-- UNIT_FIELDS.md.
if not CLASSIC_API_VERSION then error("RareFinder needs ClassicAPI.", 0) end
if not GetNampowerVersion then error("RareFinder needs NamPower.", 0) end

local _, R = ...
RareFinderDB = RareFinderDB or {} -- restored first: LoadSavedVariablesFirst
local db = RareFinderDB
R.db = db

-- The button's angle is where it was dragged to; 180, the left, lies midway between the nearest
-- buttons of our other addons. realms: each realm's rares by name, where and when you last saw
-- them (Find.lua).
local DEFAULTS = { sound = true, minimap = true, minimapAngle = 180, realms = {} }
-- Where the card was dragged to, from the screen's top left; nil until then (Card.lua).
local PLACE = { x = true, y = true }
-- One sweep clears every key nothing owns (KNOWN_PATTERNS KP-64).
for key in pairs(db) do
    if DEFAULTS[key] == nil and not PLACE[key] then db[key] = nil end
end
for key, value in pairs(DEFAULTS) do
    if type(db[key]) ~= type(value) then db[key] = value end
end

-- A hunting horn of 3.4 s. At 0.65 it is as loud as the raid warning (measured in the two
-- files; SoundEntries 7034 and 8959 have the same volume). Never two at once (### C_Sound.PlaySound).
local HORN = 7034
function R.Horn()
    if db.sound then C_Sound.PlaySound(HORN, "SFX", true, nil, nil, 0.65) end
end
