-- The RareFinder page in ClassicAPI's Settings window (AddOn Options): the switch for quest drops,
-- the sound, a sample of the card to drag, and the minimap button's switch. /rares opens it.
local _, R = ...

local category
function R.OpenPage()
    if category then Settings.OpenToCategory(category:GetID()) end
end

SettingsRegistrar:AddRegistrant(function()
    local layout
    category, layout = Settings.RegisterVerticalLayoutCategory("RareFinder")
    local quests = Settings.RegisterAddOnSetting(category, "RareFinder_quests", "quests", RareFinderDB,
        Settings.VarType.Boolean, "Quest drops", true)
    quests:SetValueChangedCallback(function() R.ReadLog(); R.Recheck(true) end)
    Settings.CreateCheckbox(category, quests,
        "Also a card, with a violet edge, for a creature that drops something for a quest: an item that starts one (!), "
        .. "or one a quest in your log still needs (?). Only for the few that are hard to find, not for common ones.")
    local sound = Settings.RegisterAddOnSetting(category, "RareFinder_sound", "sound", RareFinderDB,
        Settings.VarType.Boolean, "Sound", true)
    Settings.CreateCheckbox(category, sound,
        "A horn when a rare, or a quest drop you still want, comes into view. The same creature is silent for five "
        .. "minutes after it left your view. A click on the minimap button does this too.")
    layout:AddInitializer(CreateSettingsButtonInitializer("The card", "Preview", function() R.Preview() end,
        "Shows the card with a sample, to drag where you want it, and plays the sound. It ends when this window closes.",
        true))
    local minimap = Settings.RegisterAddOnSetting(category, "RareFinder_minimap", "minimap", RareFinderDB,
        Settings.VarType.Boolean, "Minimap button", true)
    minimap:SetValueChangedCallback(R.MinimapButton)
    Settings.CreateCheckbox(category, minimap,
        "A button on the minimap: point at it for the rares of the zone you are in and when the ones you killed are "
        .. "back, click it for the sound, right-click it for this page.")
    Settings.RegisterAddOnCategory(category)
end)
SettingsPanel:HookScript("OnHide", function() R.Preview(false) end)

SLASH_RAREFINDER1 = "/rares"
SlashCmdList.RAREFINDER = R.OpenPage
