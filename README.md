# RareFinder

Shows every rare creature around you, and those with a quest drop, with the way to each and how long it takes to come back.

For **World of Warcraft 1.12.1** with [ClassicAPI](https://github.com/brues-code/ClassicAPI) and [NamPower](https://github.com/brues-code/nampower).

- **A card for each rare and rare elite you can attack**, in dungeons too, as soon as your game sees it: its face, name and level, the distance in yards, and an arrow that points to it. A silver edge is a rare, a gold one a rare elite.
- **Creatures with a quest drop.** Out in the world, a violet edge marks an ordinary creature that drops something for a quest: an item that starts one (!), or one that a quest in your log still needs (?). The card names the item, or says that you did that quest already. Only the few worth looking for, no common creatures, and you can switch it off.
- **Respawn times.** The last line of the card says how long the creature takes to come back. Kill it, and the card stays for 30 seconds with that time; from then on the paw on the minimap counts it down.
- **Several at once.** Up to five cards stand under each other, the nearest on top. The order never changes while you point at a card.
- **A horn you can switch off**, about as loud as a raid warning. The taskbar button flashes too when you are in another window. The same creature is silent for five minutes after it left your view.
- **Out of sight, not lost.** The card turns grey and points to where the creature was last seen, for 30 seconds.
- **The rares of your zone.** Point at the paw on the minimap: each rare of the zone you are in, with when and where you last saw it, when the one that died in front of you is back, or "not seen yet". Below them stand the creatures whose drop starts a quest for you. A rare the list does not know is added when you meet it.

World bosses, quest givers and city people are left out, and battlegrounds and arenas are left alone.

## Install

[Download RareFinder](https://github.com/Fostercare5988/RareFinder/releases/latest/download/RareFinder.zip) and extract it into `Interface/AddOns/`. The folder should be `Interface/AddOns/RareFinder/`.

## Use

**The card:** **click** it to target the creature, **right-click** it (or click the x) to close it, **drag** it where you want it: they all move together, and in the lower half of the screen they stack upwards. One you closed stays away until it has been out of your view for five minutes.

**The paw on the minimap:** **point** at it for the zone's rares and their times, **click** it to turn the sound on or off, **right-click** it for the settings, **drag** it to move it.

**The settings:** type **`/rares`**, or open **Game Menu > AddOn Options > RareFinder**. Quest drops, the sound, a preview of the card to place it, and the minimap button.

## Good to know

- A creature is found once the server shows it to your game, so not from across the zone.
- One that comes up behind you can show a few seconds late.
- The respawn times come from a quest database for the server, so they carry a "~". In a dungeon nothing comes back before its reset.
- The zone lists are made for OctoWoW. Every rare you can attack gets its card, on the list or not.

## What it calls

ClassicAPI: `RegisterGUIDEvent` with `UNIT_VISIBILITY_CHANGED` and `UNIT_HEALTH`, `UnitTokenFromName`, `C_PlayerInfo.UnitPosition`, `GetPlayerFacing`, `C_Map.GetBestMapForUnit`, `C_Map.GetMapPosFromWorldPos`, `C_Map.GetAreaInfo`, `C_CreatureInfo.GetCreatureID`, `SetPortraitTextureFromCreatureDisplayID`, `C_Sound.PlaySound`, `FlashClientIcon`, `GetInstanceInfo`, `C_QuestLog` (`GetQuestIDForLogIndex`, `IsOnQuest`, `IsQuestFlaggedCompleted`, `GetAllCompletedQuestIDs`), `GetQuestLogLeaderBoardID`, `C_Item` (`GetItemCount`, `GetItemNameByID`, `RequestLoadItemDataByID`), `UnitRaceBase`, `UnitClassBase`, `BAG_UPDATE_DELAYED`, `QUEST_QUERY_COMPLETE`, `C_StringUtil.CreateSecondsFormatter`, `C_Timer`, the click actions of a frame and the Settings window.

NamPower: the `UNIT_MODEL_CHANGED_GUID` and `UNIT_NAME_UPDATE_GUID` events and `GetUnitField`.

Nothing runs while nothing changes around you, in your bags or in your quest log; the arrow is drawn only while a card is up.
