# RareFinder

Shows every rare creature around you, with the way to it.

For **World of Warcraft 1.12.1** with [ClassicAPI](https://github.com/brues-code/ClassicAPI) and [NamPower](https://github.com/brues-code/nampower).

- **A card for each rare and rare elite you can attack**, in dungeons too, as soon as your game sees it: its face, name and level, the distance in yards, and an arrow that points to it. A silver edge is a rare, a gold one a rare elite.
- **Several at once.** Up to five cards stand under each other, the nearest rare on top. The order never changes while you point at a card.
- **A horn you can switch off**, about as loud as a raid warning. The taskbar button flashes too when you are in another window. The same rare is silent for five minutes after it left your view.
- **Out of sight, not lost.** The card turns grey and points to where the rare was last seen, for 30 seconds. When the rare dies, the card goes.
- **The rares of your zone.** Point at the paw on the minimap: each rare of the zone you are in, and when and where you last saw it, when it was killed in front of you, or "not seen yet". A rare the list does not know is added when you meet it.

World bosses, quest givers and city people are left out, and battlegrounds and arenas are left alone.

## Install

[Download RareFinder](https://github.com/Fostercare5988/RareFinder/releases/latest/download/RareFinder.zip) and extract it into `Interface/AddOns/`. The folder should be `Interface/AddOns/RareFinder/`.

## Use

**The card:** **click** it to target the rare, **right-click** it (or click the x) to close it, **drag** it where you want it: they all move together, and in the lower half of the screen they stack upwards. A rare you closed stays away until it has been out of your view for five minutes.

**The paw on the minimap:** **point** at it for the zone's rares, **click** it to turn the sound on or off, **right-click** it for the settings, **drag** it to move it.

**The settings:** type **`/rares`**, or open **Game Menu > AddOn Options > RareFinder**. The sound, a preview of the card to place it, and the minimap button.

## Good to know

- A rare is found once the server shows it to your game, so not from across the zone.
- One that comes up behind you can show a few seconds late.
- The zone lists are made for OctoWoW. Every rare you can attack gets its card, on the list or not.

## What it calls

ClassicAPI: `RegisterGUIDEvent` with `UNIT_VISIBILITY_CHANGED` and `UNIT_HEALTH`, `UnitTokenFromName`, `C_PlayerInfo.UnitPosition`, `GetPlayerFacing`, `C_Map.GetBestMapForUnit`, `C_Map.GetMapPosFromWorldPos`, `C_Map.GetAreaInfo`, `C_CreatureInfo.GetCreatureID`, `SetPortraitTextureFromCreatureDisplayID`, `C_Sound.PlaySound`, `FlashClientIcon`, `GetInstanceInfo`, `C_Timer`, the click actions of a frame and the Settings window.

NamPower: the `UNIT_MODEL_CHANGED_GUID` and `UNIT_NAME_UPDATE_GUID` events and `GetUnitField`.

Nothing runs while nothing moves around you; the arrow is drawn only while a card is up.
