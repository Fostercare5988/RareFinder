-- The RareFinder page in ClassicAPI's Settings window (AddOn Options): the sound, a sample of
-- the card to drag, and the minimap button's switch. /rares opens it.
local _, R = ...

local category
function R.OpenPage()
    if category then Settings.OpenToCategory(category:GetID()) end
end

SettingsRegistrar:AddRegistrant(function()
    local layout
    category, layout = Settings.RegisterVerticalLayoutCategory("RareFinder")
    local sound = Settings.RegisterAddOnSetting(category, "RareFinder_sound", "sound", RareFinderDB,
        Settings.VarType.Boolean, "Sound", true)
    Settings.CreateCheckbox(category, sound,
        "A horn when a rare comes into view. The same rare is silent for five minutes after it left your view. "
        .. "A click on the minimap button does this too.")
    layout:AddInitializer(CreateSettingsButtonInitializer("The card", "Preview", function() R.Preview() end,
        "Shows the card with a sample, to drag where you want it, and plays the sound. It ends when this window closes.",
        true))
    local minimap = Settings.RegisterAddOnSetting(category, "RareFinder_minimap", "minimap", RareFinderDB,
        Settings.VarType.Boolean, "Minimap button", true)
    minimap:SetValueChangedCallback(R.MinimapButton)
    Settings.CreateCheckbox(category, minimap,
        "A button on the minimap: point at it for the rares of the zone you are in, click it for the sound, "
        .. "right-click it for this page.")
    Settings.RegisterAddOnCategory(category)
end)
SettingsPanel:HookScript("OnHide", function() R.Preview(false) end)

SLASH_RAREFINDER1 = "/rares"
SlashCmdList.RAREFINDER = R.OpenPage
