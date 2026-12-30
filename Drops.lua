-- RareFinder: creatures that drop something for a quest (Quests.lua). Only those worth looking
-- for, out in the world: the few who drop it stand on 5 spots at most, and it drops at least one
-- time in 5. Common creatures are left out. From a quest database for the server (2026-12-30).
local _, R = ...

-- The drop starts a quest: by zone, then the creature. Without a side, race or class the quest is
-- for everyone. The client knew all of these items by then (itemcache.wdb), and each starts the
-- quest named here.
R.STARTS = {
    [331] = { -- Ashenvale
        ["Shadumbra"] = { item = 16304, quest = 24, side = "Horde" }, -- Shadumbra's Head
        ["Sharptalon"] = { item = 16305, quest = 2, side = "Horde" }, -- Sharptalon's Claw
        ["Tideress"] = { item = 16408, quest = 1918, side = "Horde" }, -- Befouled Water Globe
        ["Ursangous"] = { item = 16303, quest = 23, side = "Horde" }, -- Ursangous's Paw
    },
    [3] = { -- Badlands
        ["Zaricotl"] = { item = 4613, quest = 708, side = "Alliance" }, -- Corroded Black Box
    },
    [17] = { -- The Barrens
        ["Aean Swiftriver"] = { item = 10621, quest = 3513, side = "Horde" }, -- Runed Scroll
        ["Galak Messenger"] = { item = 12564, quest = 4881, side = "Horde" }, -- Assassination Note
        ["Lakota'mani"] = { item = 5099, quest = 883, side = "Horde" }, -- Hoof of Lakota'mani
        ["Owatanka"] = { item = 5102, quest = 884, side = "Horde" }, -- Owatanka's Tailspike
        ["Silithid Harvester"] = { item = 5138, quest = 897, side = "Horde" }, -- Harvester's Head
        ["Washte Pawne"] = { item = 5103, quest = 885, side = "Horde" }, -- Washte Pawne's Feather
    },
    [25] = { -- Blackrock Mountain
        ["Scarshield Quartermaster"] = { item = 18987, quest = 7761 }, -- Blackhand's Command
    },
    [46] = { -- Burning Steppes
        ["Scarshield Quartermaster"] = { item = 18987, quest = 7761 }, -- Blackhand's Command
    },
    [148] = { -- Darkshore
        ["Xavaric"] = { item = 11668, quest = 939, side = "Alliance" }, -- Flute of Xavaric
    },
    [14] = { -- Durotar
        ["Death's Head Cultist"] = { item = 60520, quest = 40388, side = "Horde" }, -- Razormane Orders
        ["Gazz'uz"] = { item = 4903, quest = 832, side = "Horde" }, -- Eye of Burning Shadow
        ["Warlord Kolkanis"] = { item = 60521, quest = 40390, side = "Horde" }, -- Warlord Kolkanis' Head
    },
    [10] = { -- Duskwood
        ["Farad Wrightsow"] = { item = 60767, quest = 40529, side = "Alliance" }, -- Letter from Maltimor
    },
    [139] = { -- Eastern Plaguelands
        ["Veloren Brightstar"] = { item = 41122, quest = 41194, side = "Alliance" }, -- Feltouched Letter
    },
    [12] = { -- Elwynn Forest
        ["Gruff Swiftbite"] = { item = 1307, quest = 123, side = "Alliance" }, -- Gold Pickup Schedule
    },
    [361] = { -- Felwood
        ["Xavaric"] = { item = 11668, quest = 939, side = "Alliance" }, -- Flute of Xavaric
    },
    [5642] = { -- Moonwhisper Coast
        ["Zandaxxius"] = { item = 42385, quest = 42079, race = "Tauren", class = "PRIEST" }, -- Half-Burnt Scroll
    },
    [215] = { -- Mulgore
        ["Ghost Howl"] = { item = 4854, quest = 770, side = "Horde" }, -- Demon Scarred Cloak
    },
    [51] = { -- Searing Gorge
        ["Margol the Rager"] = { item = 10000, quest = 3181, side = "Alliance" }, -- Margol's Horn
        ["Scarshield Quartermaster"] = { item = 18987, quest = 7761 }, -- Blackhand's Command
    },
    [406] = { -- Stonetalon Mountains
        ["Razorgust"] = { item = 42206, quest = 41938, side = "Horde", class = "SHAMAN" }, -- Windtorn Crest Stone
        ["Tideress"] = { item = 16408, quest = 1918, side = "Horde" }, -- Befouled Water Globe
        ["Ursangous"] = { item = 16303, quest = 23, side = "Horde" }, -- Ursangous's Paw
    },
    [33] = { -- Stranglethorn Vale
        ["Mok'rash"] = { item = 3985, quest = 8552 }, -- Monogrammed Sash
    },
    [141] = { -- Teldrassil
        ["Blackmoss the Fetid"] = { item = 5179, quest = 927, side = "Alliance" }, -- Moss-twined Heart
    },
    [5225] = { -- Thalassian Highlands
        ["Veloren Brightstar"] = { item = 41122, quest = 41194, side = "Alliance" }, -- Feltouched Letter
    },
    [400] = { -- Thousand Needles
        ["Galak Messenger"] = { item = 12564, quest = 4881, side = "Horde" }, -- Assassination Note
    },
    [618] = { -- Winterspring
        ["High Chief Winterfall"] = { item = 12842, quest = 5123 }, -- Crudely-written Log
    },
}

-- A quest asks for the drop: by quest, then the item, the creatures that drop it.
R.DROPS = {
    [6] = { [182] = { "Garrick Padfoot" } }, -- Garrick's Head
    [17] = { [8047] = { "Highvale Silverback" } }, -- Magenta Fungus Cap
    [19] = { [1260] = { "Tharil'zun" } }, -- Tharil'zun's Head
    [34] = { [3631] = { "Bellygrub" } }, -- Bellygrub's Tusk
    [51] = { [742] = { "Cursed Sycamore" } }, -- A Sycamore Branch
    [63] = { [7812] = { "Corrupt Minor Manifestation of Water" } }, -- Corrupt Manifestation's Bracers
    [87] = { [981] = { "Goldtooth" } }, -- Bernice's Necklace
    [88] = { [1006] = { "Princess" } }, -- Brass Collar
    [98] = { [3629] = { "Stalvan Mistmantle" } }, -- Mistmantle Family Ring
    [104] = { [3636] = { "Old Murk-Eye" } }, -- Scale of Old Murk-Eye
    [126] = { [3614] = { "Yowler" } }, -- Yowler's Paw
    [142] = { [1381] = { "Defias Messenger" } }, -- A Mysterious Message
    [147] = { [2239] = { "Morgan the Collector" } }, -- The Collector's Ring
    [167] = { [1875] = { "Foreman Thistlenettle" } }, -- Thistlenettle's Badge
    [169] = { [3633] = { "Gath'Ilzogg" } }, -- Head of Gath'Ilzogg
    [176] = { [1931] = { "Hogger" } }, -- Huge Gnoll Claw
    [177] = { [1946] = { "Insane Ghoul" } }, -- Mary's Looking Glass
    [180] = { [3632] = { "Lieutenant Fangore" } }, -- Fangore's Paw
    [181] = { [1968] = { "Zzarc' Vul" } }, -- Ogre's Monocle
    [188] = { [3879] = { "Sin'Dall" } }, -- Paw of Sin'Dall
    [193] = { [3876] = { "Bhag'thera" } }, -- Fang of Bhag'thera
    [197] = { [3877] = { "Tethis" } }, -- Talon of Tethis
    [202] = { [3615] = { "Colonel Kurzen" } }, -- Kurzen's Head
    [206] = { [3616] = { "Mai'Zoth" } }, -- Mind's Eye
    [208] = { [3880] = { "King Bangalash" } }, -- Head of Bangalash
    [218] = { [2004] = { "Grik'nir the Cold" } }, -- Grelin Whitebeard's Journal
    [228] = { [3514] = { "Mor'Ladim" } }, -- Mor'Ladim's Skull
    [249] = { [3617] = { "Morganth" } }, -- Pendant of Shadow
    [256] = { [2561] = { "Chok'sul" } }, -- Chok'sul's Head
    [271] = { [2713] = { "Ol' Sooty" } }, -- Ol' Sooty's Head
    [279] = { [3618] = { "Gobbler" } }, -- Gobbler's Head
    [288] = { [2594] = { "Malgin Barleybrew" } }, -- Flagon of Mead
    [289] = { [3619] = { "First Mate Snellig" } }, -- Snellig's Snuffbox
    [290] = { [2629] = { "Captain Halyndor" } }, -- Intrepid Strongbox Key
    [296] = { [3638] = { "Sarltooth" } }, -- Sarltooth's Talon
    [304] = { [3639] = { "Balgaras the Foul" } }, -- Ear of Balgaras
    [314] = { [3627] = { "Vagash" } }, -- Fang of Vagash
    [348] = { [2797] = { "Mokk the Savage" } }, -- Heart of Mokk
    [354] = {
        [2828] = { "Nissa Agamand" }, -- Nissa's Remains
        [2829] = { "Gregor Agamand" }, -- Gregor's Remains
        [2830] = { "Thurman Agamand" }, -- Thurman's Remains
    },
    [362] = { [2831] = { "Devlin Agamand" } }, -- Devlin's Remains
    [382] = { [2885] = { "Meven Korgal" } }, -- Scarlet Crusade Documents
    [398] = { [3635] = { "Maggot Eye" } }, -- Maggot Eye's Paw
    [408] = { [3082] = { "Captain Dargol" } }, -- Dargol's Skull
    [417] = { [3183] = { "Mangeclaw" } }, -- Mangy Claw
    [424] = { [3634] = { "Grimson the Pale" } }, -- Head of Grimson
    [425] = { [3621] = { "Ivar the Foul" } }, -- Ivar's Head
    [437] = { [3622] = { "Nightlash" } }, -- Essence of Nightlash
    [442] = { [3623] = { "Thule Ravenclaw" } }, -- Thule's Head
    [474] = { [3625] = { "Chieftain Nek'rosh" } }, -- Nek'rosh's Head
    [480] = { [3515] = { "Archmage Ataeric" } }, -- Ataeric's Staff
    [498] = {
        [3467] = { "Jailor Eston" }, -- Dull Iron Key
        [3499] = { "Jailor Marlgen" }, -- Burnished Gold Key
    },
    [503] = { [3704] = { "Jailor Borhuin" } }, -- Rusted Iron Key
    [519] = {
        [3550] = { "Targ" }, -- Targ's Head
        [3551] = { "Muckrake" }, -- Muckrake's Head
        [3552] = { "Glommus" }, -- Glommus's Head
    },
    [520] = {
        [3553] = { "Mug'thol" }, -- Mug'thol's Head
        [3554] = { "Mug'thol" }, -- Crown of Will
    },
    [523] = { [3626] = { "Baron Vardus" } }, -- Head of Baron Vardus
    [530] = { [3613] = { "Valdred Moray" } }, -- Valdred's Hands
    [535] = { [3703] = { "Drunken Footpad" } }, -- Southshore Stout
    [537] = { [3672] = { "Nagaz" } }, -- Head of Nagaz
    [543] = { [3684] = { "Grel'borg the Miser" } }, -- Perenolde Tiara
    [544] = {
        [3688] = { "Kegan Darkmar" }, -- Bloodstone Oval
        [3689] = { "Ricter" }, -- Bloodstone Marble
        [3690] = { "Alina" }, -- Bloodstone Shard
        [3691] = { "Dermot" }, -- Bloodstone Wedge
    },
    [566] = { [3626] = { "Baron Vardus" } }, -- Head of Baron Vardus
    [584] = {
        [3904] = { "Gan'zulah" }, -- Gan'zulah's Head
        [3905] = { "Nezzliok the Dire" }, -- Nezzliok's Head
    },
    [586] = { [3909] = { "Ana'thek the Cruel" } }, -- Broken Armor of Ana'thek
    [591] = { [3616] = { "Mai'Zoth" } }, -- Mind's Eye
    [609] = {
        [3924] = { "Maury \"Club Foot\" Wilkins" }, -- Maury's Clubbed Foot
        [3925] = { "Jon-Jon the Crow" }, -- Jon-Jon's Golden Spyglass
        [3926] = { "Chucky \"Ten Thumbs\"" }, -- Chucky's Huge Ring
    },
    [610] = { [4027] = { "\"Pretty Boy\" Duncan" } }, -- Catelyn's Blade
    [611] = { [4034] = { "Gazban" } }, -- Stone of the Tides
    [614] = { [3932] = { "Gorlash" } }, -- Smotts' Chest
    [628] = { [4105] = { "Elder Saltwater Crocolisk" } }, -- Elder Crocolisk Skin
    [630] = { [4103] = { "King Mukla" } }, -- Shackle Key
    [643] = { [4458] = { "Lieutenant Valorcall" } }, -- Sigil of Arathor
    [644] = { [4466] = { "Prince Galen Trollbane" } }, -- Sigil of Trollbane
    [652] = { [4469] = { "Fozruk" } }, -- Rod of Order
    [656] = { [4473] = { "Myzrael" } }, -- Eldritch Shackles
    [658] = { [4482] = { "Forsaken Courier" } }, -- Sealed Folder
    [673] = { [4510] = { "Marez Cowl" } }, -- Befouled Bloodstone Orb
    [680] = { [4551] = { "Or'Kalar" } }, -- Or'Kalar's Head
    [684] = { [4515] = { "Marez Cowl" } }, -- Marez's Head
    [685] = {
        [4516] = { "Otto" }, -- Otto's Head
        [4517] = { "Lord Falconcrest" }, -- Falconcrest's Head
    },
    [693] = { [4525] = { "Kor'gresh Coldrage" } }, -- Trelane's Wand of Invocation
    [722] = { [4635] = { "Magregan Deepshadow" } }, -- Hammertoe's Amulet
    [732] = { [4640] = { "Boss Tho'grun" } }, -- Sign of the Earth
    [735] = {
        [4641] = { "Dagun the Ravenous" }, -- Hand of Dagun
        [4644] = { "Mogh the Undying" }, -- The Legacy Heart
        [4646] = { "Grel'borg the Miser" }, -- Star of Xil'yeh
    },
    [736] = {
        [4641] = { "Dagun the Ravenous" }, -- Hand of Dagun
        [4644] = { "Mogh the Undying" }, -- The Legacy Heart
        [4646] = { "Grel'borg the Miser" }, -- Star of Xil'yeh
    },
    [762] = { [4621] = { "Ambassador Infernus" } }, -- Ambassador Infernus' Bracer
    [765] = { [4819] = { "Supervisor Fizsprocket" } }, -- Fizsprocket's Clipboard
    [776] = { [4841] = { "Arra'chea" } }, -- Horn of Arra'chea
    [782] = { [4640] = { "Boss Tho'grun" } }, -- Sign of the Earth
    [790] = { [4905] = { "Sarkoth" } }, -- Sarkoth's Mangled Claw
    [794] = { [4859] = { "Yarrog Baneshadow" } }, -- Burning Blade Medallion
    [806] = { [4869] = { "Fizzle Darkstorm" } }, -- Fizzle's Claw
    [826] = { [4866] = { "Zalazane" } }, -- Zalazane's Head
    [843] = { [5006] = { "Prospector Khazgorm" } }, -- Khazgorm's Journal
    [850] = { [5022] = { "Barak Kodobane" } }, -- Barak's Head
    [851] = { [5023] = { "Verog the Dervish" } }, -- Verog's Head
    [852] = { [5025] = { "Hezrul Bloodmark" } }, -- Hezrul's Head
    [858] = { [5050] = { "Supervisor Lugwizzle" } }, -- Ignition Key
    [872] = { [5063] = { "Kreenig Snarlsnout" } }, -- Kreenig Snarlsnout's Tusk
    [873] = { [5104] = { "Isha Awak" } }, -- Heart of Isha Awak
    [876] = { [5067] = { "Serena Bloodfeather" } }, -- Serena's Head
    [879] = {
        [5072] = { "Lok Orcbane" }, -- Lok's Skull
        [5073] = { "Nak" }, -- Nak's Skull
        [5074] = { "Kuz" }, -- Kuz's Skull
    },
    [881] = { [5100] = { "Echeyakee" } }, -- Echeyakee's Hide
    [882] = { [5101] = { "Ishamuhale" } }, -- Ishamuhale's Fang
    [895] = { [5084] = { "Baron Longshore" } }, -- Baron Longshore's Head
    [901] = { [5089] = { "Tinkerer Sniggles" } }, -- Console Key
    [932] = { [5221] = { "Lord Melenas" } }, -- Melenas' Head
    [959] = { [5334] = { "Mad Magglish" } }, -- 99-Year-Old Port
    [963] = { [5382] = { "Anaya Dawnrunner" } }, -- Anaya's Pendant
    [973] = { [5533] = { "Ilkrud Magthrull" } }, -- Ilkrud Magthrull's Tome
    [1009] = { [5445] = { "Lady Vespia", "Ruuzel" } }, -- Ring of Zoram
    [1017] = { [5537] = { "Sarilus Foulborne" } }, -- Sarilus Foulborne's Head
    [1031] = { [5461] = { "Geltharis" } }, -- Branch of Cenarius
    [1035] = { [5508] = { "Shadethicket Oracle" } }, -- Fallen Moonstone
    [1045] = { [5388] = { "Ran Bloodtooth" } }, -- Ran Bloodtooth's Skull
    [1051] = { [5538] = { "Nancy Vishas" } }, -- Vorrel's Wedding Ring
    [1054] = { [5544] = { "Dal Bloodclaw" } }, -- Dal Bloodclaw's Skull
    [1058] = { [5583] = { "Fey Dragon", "Nal'taszar", "Wily Fey Dragon" } }, -- Fey Dragon Scale
    [1088] = { [5686] = { "Keeper Ordanus" } }, -- Ordanus' Head
    [1096] = { [5736] = { "Gerenzo Wrenchwhistle" } }, -- Gerenzo's Mechanical Arm
    [1131] = { [5837] = { "Steelsnap" } }, -- Steelsnap's Rib
    [1136] = { [5811] = { "Frostmaw" } }, -- Frostmaw's Mane
    [1143] = { [5383] = { "Athrikus Narassin" } }, -- Athrikus Narassin's Head
    [1151] = { [5844] = { "Rok'Alim the Pounder" } }, -- Fragments of Rok'Alim
    [1164] = {
        [5830] = { "Kenata Dabyrie" }, -- Kenata's Head
        [5831] = { "Fardel Dabyrie" }, -- Fardel's Head
        [5832] = { "Marcel Dabyrie" }, -- Marcel's Head
    },
    [1182] = { [5851] = { "Foreman Cozzle" } }, -- Cozzle's Key
    [1205] = { [5945] = { "Deadmire" } }, -- Deadmire's Tooth
    [1365] = { [6066] = { "Khan Dez'hepah" } }, -- Khan Dez'hepah's Head
    [1373] = { [6190] = { "Ongeku" } }, -- Draenethyst Shard
    [1374] = { [6072] = { "Khan Jehn" } }, -- Khan Jehn's Head
    [1375] = { [6073] = { "Khan Shaka" } }, -- Khan Shaka's Head
    [1380] = { [6077] = { "Khan Hratha" } }, -- Maraudine Key Fragment
    [1381] = { [6077] = { "Khan Hratha" } }, -- Maraudine Key Fragment
    [1383] = {
        [6081] = { "Mire Lord" }, -- Mire Lord Fungus
        [6082] = { "Deepstrider Giant", "Deepstrider Searcher" }, -- Deepstrider Tumor
    },
    [1439] = { [6767] = { "Tyranis Malem" } }, -- Tyranis' Pendant
    [1476] = {
        [6312] = { "Dalin Forgewright" }, -- Dalin's Heart
        [6313] = { "Comar Villard" }, -- Comar's Heart
    },
    [1525] = { [6652] = { "Burning Blade Cultist" } }, -- Reagent Pouch
    [1526] = { [6655] = { "Minor Manifestation of Fire" } }, -- Glowing Ember
    [1667] = { [6783] = { "Dead-Tooth Jack" } }, -- Dead-tooth's Key
    [1678] = { [6799] = { "Vejrek" } }, -- Vejrek's Head
    [1683] = { [6805] = { "Vorlus Vilehoof" } }, -- Horn of Vorlus
    [1686] = { [6809] = { "Shade of Elura" } }, -- Elura's Medallion
    [1688] = { [6810] = { "Surena Caledon" } }, -- Surena's Choker
    [1701] = { [6840] = { "Chimaera Matriarch" } }, -- Galvanized Horn
    [1705] = { [6845] = { "Gutspill" } }, -- Burning Rock
    [1844] = { [6840] = { "Chimaera Matriarch" } }, -- Galvanized Horn
    [1886] = { [7231] = { "Astor Hadren" } }, -- Astor's Letter of Introduction
    [1963] = { [7209] = { "Tazan" } }, -- Tazan's Satchel
    [1998] = { [7306] = { "Fenwick Thatros" } }, -- Fenwick's Head
    [2202] = { [8047] = { "Highvale Silverback" } }, -- Magenta Fungus Cap
    [2359] = { [7923] = { "Malformed Defias Drone" } }, -- Defias Tower Key
    [2381] = { [7968] = { "Polly" } }, -- Southsea Treasure
    [2459] = { [8049] = { "Ferocitas the Dream Eater" } }, -- Gnarlpine Necklace
    [2478] = {
        [8073] = { "Grand Foreman Puzik Gallywix" }, -- Cache of Zanzil's Altered Mixture
        [8074] = { "Grand Foreman Puzik Gallywix" }, -- Gallywix's Head
    },
    [2499] = { [8136] = { "Oakenscowl" } }, -- Gargantuan Tumor
    [2518] = { [8344] = { "Lady Sathrah" } }, -- Silvery Spinnerets
    [2623] = { [8463] = { "Swamp Talker" } }, -- Warchief's Orders
    [2781] = { [8723] = { "Caliph Scorpidsting" } }, -- Caliph Scorpidsting's Head
    [2870] = { [9248] = { "Lord Shalzaru" } }, -- Mysterious Relic
    [2875] = { [9246] = { "Andre Firebeard" } }, -- Firebeard's Head
    [2922] = { [9277] = { "Techbot" } }, -- Techbot's Memory Core
    [2937] = { [9324] = { "Shadra" } }, -- Shadra's Venom
    [2994] = { [9472] = { "Vile Priestess Hexx" } }, -- Hexx's Key
    [3062] = { [9528] = { "Edana Hatetalon" } }, -- Edana's Dark Heart
    [3128] = { [9590] = { "Wandering Forest Walker" } }, -- Splintered Log
    [3376] = { [10459] = { "Chief Sharptusk Thornmantle" } }, -- Chief Sharptusk Thornmantle's Head
    [3385] = { [10467] = { "Trade Master Kovic" } }, -- Trader's Satchel
    [3506] = { [10597] = { "Magus Rimtori" } }, -- Head of Magus Rimtori
    [3510] = {
        [10598] = { "Hetaera" }, -- Hetaera's Bloodied Head
        [10599] = { "Hetaera" }, -- Hetaera's Beaten Head
        [10600] = { "Hetaera" }, -- Hetaera's Bruised Head
    },
    [3566] = { [10446] = { "Obsidion" } }, -- Heart of Obsidion
    [3627] = {
        [10753] = { "Grol the Destroyer" }, -- Amulet of Grol
        [10754] = { "Lady Sevine" }, -- Amulet of Sevine
        [10755] = { "Archmage Allistarj" }, -- Amulet of Allistarj
    },
    [3628] = { [10759] = { "Razelikh the Defiler" } }, -- Severed Horn of the Defiler
    [3822] = { [11058] = { "Krom'Grul" } }, -- Sha'ni's Nose-Ring
    [3824] = { [11080] = { "Gor'tesh" } }, -- Gor'tesh's Lopped Off Head
    [3924] = { [11147] = { "Boss Copperplug" } }, -- Samophlange Manual Cover
    [4291] = { [11509] = { "Lar'korwi Mate" } }, -- Ravasaur Pheromone Gland
    [4292] = { [11510] = { "Lar'korwi" } }, -- Lar'korwi's Head
    [4301] = { [11476] = { "U'cha" } }, -- U'cha's Pelt
    [4450] = { [11723] = { "Jarquia" } }, -- Goodsteel's Balanced Flameberge
    [4507] = { [11835] = { "Gorishi Hive Queen" } }, -- Gorishi Queen Brain
    [5051] = { [12722] = { "Jabbering Ghoul" } }, -- Good Luck Other-Half-Charm
    [5059] = { [12738] = { "Wandering Skeleton" } }, -- Dalson Outhouse Key
    [5087] = { [12829] = { "Winterfall Runner" } }, -- Winterfall Crate
    [5147] = { [12884] = { "Arnak Grimtotem" } }, -- Arnak's Hoof
    [5151] = { [12946] = { "Enraged Panther" } }, -- Hypercapacitor Gizmo
    [5216] = { [13194] = { "Cauldron Lord Bilemaw" } }, -- Felstone Field Cauldron Key
    [5229] = { [13194] = { "Cauldron Lord Bilemaw" } }, -- Felstone Field Cauldron Key
    [5242] = { [13207] = { "Shadow Lord Fel'dan" } }, -- Shadow Lord Fel'dan's Head
    [5342] = { [13469] = { "Weldon Barov" } }, -- Head of Weldon Barov
    [5344] = { [13470] = { "Alexi Barov" } }, -- Head of Alexi Barov
    [5741] = { [15750] = { "Burning Blade Seer" } }, -- Sceptre of Light
    [5781] = { [14613] = { "Mercutio Filthgorger" } }, -- Taelan's Hammer
    [6021] = { [15785] = { "Zaeldarr the Outcast" } }, -- Zaeldarr's Head
    [6024] = { [15767] = { "Infiltrator Hameya" } }, -- Hameya's Key
    [6135] = { [15850] = { "Duskwing" } }, -- Patch of Duskwing's Fur
    [6145] = { [15868] = { "Crimson Courier" } }, -- The Grand Crusader's Command
    [6162] = { [15879] = { "Overlord Ror" } }, -- Overlord Ror's Claw
    [6283] = { [16190] = { "Bloodfury Ripper" } }, -- Bloodfury Ripper's Remains
    [6284] = { [16192] = { "Besseleth" } }, -- Besseleth's Fang
    [6395] = { [16333] = { "Samuel Fipps" } }, -- Samuel's Remains
    [6521] = { [17009] = { "Ambassador Malcin" } }, -- Ambassador Malcin's Head
    [6582] = { [16869] = { "Scryer" } }, -- The Skull of Scryer
    [6583] = { [16870] = { "Somnus" } }, -- The Skull of Somnus
    [6584] = { [16871] = { "Chronalis" } }, -- The Skull of Chronalis
    [6585] = { [16872] = { "Axtroz" } }, -- The Skull of Axtroz
    [6983] = { [17662] = { "The Abominable Greench" } }, -- Stolen Treats
    [7043] = { [17662] = { "The Abominable Greench" } }, -- Stolen Treats
    [7067] = { [17757] = { "The Nameless Prophet" } }, -- Amulet of Spirits
    [7603] = { [18625] = { "Kroshius" } }, -- Kroshius' Infernal Core
    [7624] = { [18719] = { "Ulathek" } }, -- The Traitor's Heart
    [7701] = { [18946] = { "Overseer Maltorius" } }, -- Head of Overseer Maltorius
    [7731] = { [18962] = { "Stinglasher" } }, -- Stinglasher's Glands
    [7816] = { [19023] = { "Gammerita" } }, -- Katoom's Best Lure
    [7830] = { [19025] = { "Razorbeak Skylord" } }, -- Skylord Plume
    [7846] = { [19064] = { "Hitah'ya the Keeper" } }, -- Shackle Key
    [8279] = {
        [20394] = { "Twilight Keeper Mayna" }, -- Twilight Lexicon - Chapter 1
        [20395] = { "Twilight Keeper Exeter" }, -- Twilight Lexicon - Chapter 2
        [20396] = { "Twilight Keeper Havunth" }, -- Twilight Lexicon - Chapter 3
    },
    [8283] = { [20385] = { "Deathclasp" } }, -- Deathclasp's Pincer
    [8321] = { [20466] = { "Vyral the Vile" } }, -- Vyral's Signet Ring
    [8481] = { [21145] = { "Xandivious" } }, -- Essence of Xandivious
    [8498] = { [20803] = { "Twilight Prophet" } }, -- Twilight Battle Orders
    [8551] = { [3932] = { "Gorlash" } }, -- Smotts' Chest
    [8585] = { [21027] = { "Lord Lakmaeran" } }, -- Lakmaeran's Carcass
    [8925] = { [21938] = { "Magma Lord Bokk" } }, -- Magma Core
    [9268] = { [3466] = { "Dalaran Miner" } }, -- Strong Flux
    [9362] = { [23250] = { "Warlord Krellian" } }, -- Prismatic Shell
    [40021] = { [60122] = { "Speaker Gan'to" } }, -- Head of Speaker Gan'to
    [40022] = { [60123] = { "Warleader Kintoza" } }, -- Skull of Kintoza
    [40030] = { [60130] = { "Noboru the Cudgel" } }, -- Noboru's Cudgel
    [40038] = { [60139] = { "Mmrmglul" } }, -- Head of Mmrmglul
    [40044] = { [60144] = { "Analyzor 53G" } }, -- Analyzation Chip
    [40057] = { [60151] = { "Laszan" } }, -- Tinkerspark Transponder
    [40061] = { [60157] = { "Tide Lord Naszharr" } }, -- Heart of Naszharr
    [40082] = {
        [60376] = { "Chief Rnarl" }, -- Paw of Chief Rnarl
        [60377] = { "Belgar" }, -- Paw of Belgar
    },
    [40084] = { [60378] = { "Magister Salorn" } }, -- Salorn's Ring
    [40088] = { [60172] = { "Pack Leader Sharn" } }, -- Sharn's Head
    [40094] = { [60186] = { "'Water Rat' Jorgy" } }, -- Head of Jorgy
    [40101] = { [60100] = { "Bannor" } }, -- Family Locket
    [40105] = { [60103] = { "Dietmar Onlooker" } }, -- Second Plate of Uldum
    [40106] = { [60103] = { "Dietmar Onlooker" } }, -- Second Plate of Uldum
    [40107] = { [60103] = { "Dietmar Onlooker" } }, -- Second Plate of Uldum
    [40109] = { [60104] = { "Naxiar" } }, -- Wolf Totem
    [40113] = { [60103] = { "Dietmar Onlooker" } }, -- Second Plate of Uldum
    [40114] = { [60103] = { "Dietmar Onlooker" } }, -- Second Plate of Uldum
    [40115] = { [60103] = { "Dietmar Onlooker" } }, -- Second Plate of Uldum
    [40121] = { [60111] = { "Ghoststalker" } }, -- Ghoststalker's Paw
    [40138] = { [60197] = { "Storn" } }, -- Storn's Head
    [40151] = { [60222] = { "Hargul the Hardy" } }, -- Aqua Stone
    [40156] = { [60227] = { "Tyrant King Brog'dosh" } }, -- Tyrant's Crown
    [40170] = { [60243] = { "Pethax Blackhorn" } }, -- Pethax's Horn
    [40175] = { [60246] = { "Nagzel Powdernose" } }, -- Oversized Lugnut Ring
    [40179] = { [60253] = { "Morgan the Storm" } }, -- Morgan's Severed Head
    [40183] = { [60255] = { "First Mate McCoy", "First Mate McGillicuddy" } }, -- McGillicuddy's Head
    [40192] = { [60262] = { "Thistlefur Recluse" } }, -- Furbolg Clue #2
    [40195] = {
        [60266] = { "Speaker Ujuwa" }, -- Skull of Ujuwa
        [60267] = { "Chief Imaz'ul" }, -- Skull of Imaz'ul
    },
    [40198] = { [2593] = { "Malgin Barleybrew" } }, -- Flask of Port
    [40200] = { [60273] = { "Tanglemoss" } }, -- Heart of Tanglemoss
    [40203] = { [60276] = { "Distorted Treant" } }, -- Withered Roots
    [40209] = { [60282] = { "Sorrowclaw" } }, -- Paw of Sorrowclaw
    [40218] = { [60298] = { "Glasseye" } }, -- The Glass Eye
    [40219] = { [60299] = { "Foreman Darkskull" } }, -- Star Emerald
    [40226] = { [60306] = { "Wally Wisecrack" } }, -- Large Looped Earring
    [40235] = { [60319] = { "Jacob Malwright" } }, -- Secrets of Darkforging
    [40245] = { [60327] = { "Najhaz the Raider" } }, -- Eldarath Harmonization Gem
    [40263] = { [60337] = { "Boltrus" } }, -- Boltrus's Head
    [40268] = { [60243] = { "Pethax Blackhorn" } }, -- Pethax's Horn
    [40303] = { [60450] = { "Arch Hydromancer Lapidis" } }, -- Head of Lapidis
    [40304] = { [60454] = { "Var'zhog" } }, -- Pendant of Ardan
    [40308] = {
        [60457] = { "Captain Rothynn" }, -- Mark of Karazhan
        [60458] = { "Groundskeeper Jacoby" }, -- Old Crypt Key
    },
    [40311] = { [60454] = { "Var'zhog" } }, -- Pendant of Ardan
    [40315] = {
        [60457] = { "Captain Rothynn" }, -- Mark of Karazhan
        [60458] = { "Groundskeeper Jacoby" }, -- Old Crypt Key
    },
    [40339] = { [60494] = { "Grash" } }, -- Grash's Staff
    [40355] = { [51895] = { "Ironpatch" } }, -- Ironpatch's Head
    [40360] = { [60511] = { "Fazgel Mechaflame" } }, -- Fazgel's Shrink Ray
    [40370] = { [60517] = { "Mournful Apparition" } }, -- Tarnished Necklace
    [40398] = { [60533] = { "Pustax" } }, -- Head of Pustax
    [40414] = { [60600] = { "Marglum Blood-eye" } }, -- Head of Marglum Blood-eye
    [40415] = {
        [60602] = { "Captain Wallace Cross" }, -- Sentry Point Report
        [60603] = { "Captain Harker" }, -- North Point Report
    },
    [40432] = {
        [60633] = { "Gorlush the Trampler" }, -- Claw of Gorlush
        [60634] = { "Kroshmak the Smasher" }, -- Claw of Kroshmak
    },
    [40466] = { [60670] = { "Jabbey" } }, -- Arcane Golem Core Information
    [40469] = { [60674] = { "Slaver Vilegrip" } }, -- Head of Vilegrip
    [40508] = { [60738] = { "Raz'gol Deadtusk" } }, -- The Deadtusk Blade
    [40513] = { [60744] = { "Kalman Azureborn" } }, -- Azureborn Ring
    [40518] = { [60756] = { "Grash" } }, -- Ramolus Gem
    [40549] = { [60810] = { "Chieftain Razortusk" } }, -- Quillboar Tablet
    [40565] = { [60817] = { "Sellick Voss" } }, -- Medallion of Voss
    [40573] = { [60810] = { "Chieftain Razortusk" } }, -- Quillboar Tablet
    [40602] = { [60840] = { "Carver Molsen" } }, -- Deed to Easton Fields
    [40614] = { [60851] = { "Almaudrak" } }, -- Almaudrak's Heart
    [40615] = { [60852] = { "Baelfyr" } }, -- Smouldering Infernal Head
    [40627] = { [60851] = { "Almaudrak" } }, -- Almaudrak's Heart
    [40628] = { [60858] = { "Fontenus" } }, -- Core of Fontenus
    [40641] = { [60871] = { "B-33 Shredder" } }, -- Auto Shrunken B-33 Shredder
    [40642] = { [60874] = { "Oilmaster Higgle Wirefuse" } }, -- Higgle Wirefuse's Head
    [40643] = { [60875] = { "Overseer Vermintooth" } }, -- Vermintooth's Candle
    [40647] = { [60878] = { "Blackened Ancient", "Charred Ancient" } }, -- Decaying Roots
    [40648] = { [60886] = { "Drathos Runebreaker" } }, -- Jewel of Draconic Guile
    [40653] = { [60893] = { "Borrin Gloombeard" } }, -- Pristine Relic
    [40663] = { [2593] = { "Malgin Barleybrew" } }, -- Flask of Port
    [40674] = { [60914] = { "Lieutenant Alverold" } }, -- Head of Alverold
    [40681] = { [60923] = { "Sagepaw" } }, -- Sagepaw's Paw
    [40688] = { [60926] = { "Targos Hatewind" } }, -- Targos Hatewind's Head
    [40692] = { [60930] = { "Scartusk" } }, -- Battlebeard Axe
    [40722] = { [60817] = { "Sellick Voss" } }, -- Medallion of Voss
    [40779] = { [61085] = { "Krampus" } }, -- Sack of Stolen Gifts
    [40785] = { [61090] = { "King Morogo Thunderfoot" } }, -- Morogo's 'Thunderfoot'
    [40787] = { [61094] = { "Faladar Starsplinter" } }, -- Darkwind Star
    [40847] = { [61351] = { "Greta Longpike" } }, -- Sealed Report to Livia
    [40853] = { [61381] = { "Shinban Four-Eyes" } }, -- Staff of Shinban
    [40855] = { [61382] = { "Chief Maulfist" } }, -- Crown of Maulfist
    [40865] = { [61397] = { "XV - 81" } }, -- Chemical Processing Membrane
    [40869] = { [61408] = { "Volatile Aqua Elemental" } }, -- Volatile Aqua
    [40924] = { [61466] = { "High Officer Osmark" } }, -- Signet of Silverlaine
    [40945] = { [61488] = { "Snarlclaw" } }, -- Snarlclaw's Mane
    [40949] = { [61494] = { "Guard Captain Marson" } }, -- Rust-Covered Key
    [40962] = { [61561] = { "Larannikus" } }, -- Charge of Ysera
    [40974] = { [61618] = { "Snarlclaw" } }, -- Paw of Snarlclaw
    [40981] = { [61632] = { "Captain Veller" } }, -- Blackheart Necklace
    [40988] = { [61643] = { "Xalthix" } }, -- Runestone Chunk
    [40990] = { [61644] = { "Enthelar Valebranch" } }, -- Runestone Scepter
    [40991] = { [61653] = { "Refrik" } }, -- Hand of Corthan
    [41015] = { [61697] = { "High Judicator Frensworth" } }, -- The Lower Binding of Xanthar
    [41041] = { [61742] = { "Marat Grimtotem" } }, -- Grim Mallet
    [41048] = { [61746] = { "Ancient Guardian" } }, -- Soulgem of Zalmos
    [41053] = { [61749] = { "Galak Messenger" } }, -- Centaur Missive
    [41085] = { [2593] = { "Malgin Barleybrew" } }, -- Flask of Port
    [41092] = { [61776] = { "Zafan" } }, -- Cipher Rune
    [41095] = { [61778] = { "Speaker Gan'hota" } }, -- Mojo of Dreams
    [41117] = { [61798] = { "Kazkaz the Unholy" } }, -- Tablet of Zef'ek
    [41121] = { [61800] = { "Overlord Grigor" } }, -- Dossier: Isiden Perenolde
    [41152] = { [41015] = { "DV-500" } }, -- Advanced Processing Unit
    [41173] = {
        [41052] = { "Gelwex Goldfingers" }, -- Gelwex' Head
        [41053] = { "Dex Lodespark" }, -- Dex' Head
    },
    [41182] = { [41068] = { "Hydrophus" } }, -- Hydrophus' Shackles
    [41186] = { [41073] = { "Grabb Mudhide" } }, -- Paw of Grabb Mudhide
    [41217] = { [41163] = { "Shar'lan" } }, -- Fang of Shar'lan
    [41252] = { [41199] = { "Eldin Sunstrider" } }, -- Sunstrider Family Signet
    [41267] = { [41209] = { "Aeltalor Flameshard" } }, -- Chunk of Felstone
    [41274] = { [41302] = { "Mor'Ladim" } }, -- Ladimore's Wedding Ring
    [41279] = { [41355] = { "Boreghast" } }, -- Lifeblood Gem
    [41297] = { [41361] = { "Portal Seeker", "Wretched Lost One" } }, -- Rummaged Chest
    [41298] = { [41362] = { "Mato'gar" } }, -- Head of Mato'gar
    [41304] = { [41365] = { "Suspicious Goblin" } }, -- Venture Co. Contract
    [41314] = { [41376] = { "Tharessa" } }, -- Xylem's Focus Orb
    [41341] = {
        [41387] = { "Dreamstalker" }, -- Bough of Cenarius
        [41389] = { "Venethas" }, -- Crystalline Ray of Moonlight
    },
    [41342] = { [41391] = { "Dissipating Spectre" } }, -- Malorne's Spirit Fragment
    [41391] = { [41428] = { "Blitzy Pouchcutter" } }, -- Order of Alchemical Compounds
    [41393] = { [41430] = { "Rholgast" } }, -- Searing Eye of Rholgast
    [41544] = { [41461] = { "Grommash Hellscream" } }, -- Jar of Dirt
    [41635] = { [41605] = { "Red Jenny" } }, -- Head of Red Jenny
    [41636] = { [41606] = { "Cutpurse Warren" } }, -- Crate of Donated Books
    [41640] = { [41686] = { "Hurl Cinderfist" } }, -- Durmir's Belongings
    [41642] = { [41687] = { "Mangled Corpse" } }, -- Broken Locket
    [41644] = { [41689] = { "Edward Paddley" } }, -- VanCleef's Orders
    [41645] = { [41690] = { "Overseer Bragordi" } }, -- Maltorius' Missive
    [41648] = { [41695] = { "Sara Flenning" } }, -- Sara's Comb
    [41658] = { [41712] = { "Commander Korlag Doomsong" } }, -- Head of Korlag Doomsong
    [41664] = { [41730] = { "The Dark Knight" } }, -- Damning Document
    [41668] = { [41737] = { "Marisa Arello" } }, -- Bundle of Apples
    [41671] = { [41741] = { "The Wailing Nun" } }, -- Northwind Necrology
    [41673] = { [41742] = { "Grrblga" } }, -- Amber Pearl
    [41684] = { [41747] = { "Stormreaver Tracker" } }, -- Tattered Missive
    [41693] = { [41753] = { "Jailor Bloodhand" } }, -- Stormreaver Cell Key
    [41694] = { [41754] = { "Shadowlord Ar'kor" } }, -- Stormreaver Scroll
    [41697] = { [41757] = { "Lady Harelyss" } }, -- Rune-carved Tablet
    [41700] = { [41758] = { "Helmsman Verix" } }, -- Verix' Spoils
    [41702] = {
        [41761] = { "Tidelord Makrani" }, -- Tidelord's Claw
        [41762] = { "Tidecaller Mrglrar" }, -- Tidecaller's Head
    },
    [41703] = {
        [41763] = { "Cook Snickerfang" }, -- Crate of Foodstuffs
        [41764] = { "Outlook Goro" }, -- Spare Sail Canvas
        [41765] = { "Markel Smythe" }, -- Zeppelin Motor
    },
    [41707] = { [41770] = { "Hyphaenus" } }, -- Writhing Mushroom Mycelia
    [41708] = { [41772] = { "Mother Mistbark" } }, -- Enormous Venom Sac
    [41710] = { [41775] = { "Crystalmaw" } }, -- Reflecting Crystal
    [41719] = { [41783] = { "Geshgan Blackhollow" } }, -- Head of Geshgan
    [41748] = { [41823] = { "Ralthas" } }, -- Necklace of Azora
    [41766] = { [41861] = { "Grexez Shrillfluke" } }, -- Shrillfluke's Logbook
    [41783] = { [41884] = { "Lighthouse Keeper Tremond" } }, -- Tremond's Journal
    [41790] = { [41897] = { "Arkod the White" } }, -- Head of Arkod the White
    [41805] = { [41907] = { "Cinder Scale Flamecaller" } }, -- Intact Fire Gland
    [41819] = { [41924] = { "Sea Herald" } }, -- Soaked Scroll
    [41836] = {
        [41928] = { "Lady Harelyss" }, -- Harelyss' Soul
        [41929] = { "Lady Harelyss" }, -- Rusty Sealed Lockbox
    },
    [41837] = { [41983] = { "Gro'tul Deathrattle" } }, -- Second Key Fragment
    [41884] = { [41712] = { "Commander Korlag Doomsong" } }, -- Head of Korlag Doomsong
    [41911] = { [42133] = { "Tooru" } }, -- Bloodred Crystal
    [41914] = { [42138] = { "Ambassador Eka'ghar" } }, -- Elder's Missive
    [41948] = { [42219] = { "Growlpaw" } }, -- Growlpaw's Paw
    [42017] = { [42304] = { "Matriarch Ohanzee" } }, -- Heart of Ohanzee
    [42018] = { [42304] = { "Matriarch Ohanzee" } }, -- Heart of Ohanzee
    [42019] = { [42305] = { "Moonwhisper Elekk" } }, -- Elekk Tusk
    [42053] = {
        [42346] = { "Starcaller" }, -- Jaw of Starcaller
        [42347] = { "Spellstriker" }, -- Jaw of Spellstriker
    },
    [50002] = { [50063] = { "Annoying Peasant" } }, -- Intact Human Head
    [50004] = { [50064] = { "Stupefied Orcish Peon" } }, -- Intact Orc Head
    [55018] = { [81327] = { "Lieutenant Azsalus" } }, -- Staff of Azsalus
    [55025] = {
        [2593] = { "Malgin Barleybrew" }, -- Flask of Port
        [2594] = { "Malgin Barleybrew" }, -- Flagon of Mead
        [2595] = { "Malgin Barleybrew" }, -- Jug of Bourbon
    },
    [55031] = { [81334] = { "Captain Salt Tooth" } }, -- Salt Tooth's Head
    [55041] = { [81343] = { "Archivist Landas" } }, -- Wisdom of the Sages
    [55042] = { [81344] = { "Foreman Klix" } }, -- Klix's Studded Ring
    [55210] = { [3466] = { "Dalaran Miner" } }, -- Strong Flux
    [60110] = { [51815] = { "Githyiss the Vile" } }, -- Githyiss's Venom Sac
    [60114] = { [51823] = { "Old Icebeard" } }, -- Old Icebeard's Beard
    [60115] = { [51826] = { "\"Squealer\" Thornmantle" } }, -- "Squealer" Thornmantle's Mane
    [60153] = { [51895] = { "Ironpatch" } }, -- Ironpatch's Head
    [70033] = { [70026] = { "Diathorus the Seeker" } }, -- Diathorus's Head
    [70054] = { [70035] = { "Grave Robber" } }, -- Rusty Shovel
    [80207] = { [80216] = { "Shadowforge Fire Priest" } }, -- Dark Key
    [80290] = { [81358] = { "Highborne Wraith" } }, -- Ancient Thalassian Tablet
    [80320] = { [80868] = { "Knobby Tinfault" } }, -- Knobby's Belt
    [80399] = {
        [59995] = { "Makasgar" }, -- Makasgar's Head
        [59996] = { "Makasgar" }, -- Zalazane's Mojo
    },
}
