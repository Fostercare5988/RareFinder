-- RareFinder: the rares of each zone, by the zone's area ID (C_Map.GetBestMapForUnit).
-- Only names to look for (Find.lua) and to list at the minimap button: a card always comes
-- from the living creature, and a rare that is missing here is learned when you meet it.
-- 443 names in 63 zones, from a quest database for the server (2026-12-30). The zones are the
-- server's own (AreaTable.dbc). The 102 of these rares that the client had met by then
-- (creaturecache.wdb) all match in name and rank; the others are UNVERIFIED until met.
local _, R = ...
R.RARES = {
    [36] = { "Araga", "Cranky Benj", "Gravis Slipknot", "Jimmy the Bleeder", "Lo'Grosh", "Narillasanz",
        "Skhowl", "Stone Fury" }, -- Alterac Mountains
    [45] = { "Darbel Montrose", "Foulbelly", "Geomancer Flintdagger", "Kovork", "Lady Zephris",
        "Molok the Crusher", "Nimar the Slayer", "Prince Nazjak", "Ruul Onestone", "Singer", "Tamra Stormpike",
        "Witch Doctor Tan'zo", "Zalas Witherbark" }, -- Arathi Highlands
    [331] = { "Akkrilus", "Alshirr Banebreath", "Apothecary Falthis", "Branch Snapper", "Eck'alom",
        "Lady Vespia", "Mist Howler", "Mugglefin", "Oakpaw", "Prince Raze", "Rorgish Jowl",
        "Terrowulf Packlord", "Ursol'lok", "Varo'then's Ghost" }, -- Ashenvale
    [16] = { "Antilos", "Gatekeeper Rageroar", "General Fangferror", "Lady Sesspira", "Magister Hawkhelm",
        "Master Feardred", "Monnos the Elder", "Scalebeard", "Tarangos", "The Evalcharr", "Varo'then's Ghost" }, -- Azshara
    [3] = { "7:XT", "Anathemus", "Barnabus", "Broken Tooth", "Rumbler", "Shadowforge Commander", "Siege Golem",
        "War Golem", "Zaricotl" }, -- Badlands
    [5561] = { "Gnaws", "Mutated Croaker", "Snugg", "Songstress Asha", "Swiftbreeze", "Ziatajie" }, -- Balor
    [17] = { "Aean Swiftriver", "Ambassador Bloodrage", "Azzere the Skyblade", "Boahn", "Brokespear",
        "Brontus", "Burgle Eye", "Captain Gerogg Hammertoe", "Darkmist Widow", "Digger Flameforge", "Dishu",
        "Elder Mystic Razorsnout", "Engineer Whirleygig", "Foreman Grills", "Geopriest Gukk'rok", "Gesharahan",
        "Hagg Taurenbane", "Hannah Bladeleaf", "Harb Foulmountain", "Heggin Stonewhisker",
        "Humar the Pridelord", "Malgin Barleybrew", "Marcus Bel", "Oozeworm", "Rathorian", "Rocklance",
        "Silithid Harvester", "Sister Rathtalon", "Sludge Beast", "Snort the Heckler", "Stonearm", "Swiftmane",
        "Swinegart Spearhide", "Takk the Leaper", "Thora Feathermoon", "Thunderstomp", "Trigore the Lasher",
        "Zebrian the Mad" }, -- The Barrens
    [1584] = { "Lord Roccor", "Panzor the Invincible", "Pyromancer Loregrain", "Verek", "Warder Stilgiss" }, -- Blackrock Depths
    [25] = { "Gruklash", "Scarshield Quartermaster", "The Behemoth" }, -- Blackrock Mountain
    [1583] = { "Crystal Fang", "Ghok Bashguud", "Goraluk Anvilcrack", "Jed Runewatcher",
        "Spirestone Battle Lord", "Spirestone Butcher", "Spirestone Lord Magus" }, -- Blackrock Spire
    [5536] = { "Dysfunctional Shreddertron 1200", "The Snipper", "Vanessa Moneybutton" }, -- Blackstone Island
    [4] = { "Akubar the Seer", "Clack the Reaver", "Deatheye", "Dreadscorn", "Fading Apparition", "Fingat",
        "Grunter", "Magronos the Unyielding", "Mojo the Twisted", "Ravage", "Spiteflayer",
        "Zareth Terrorblade" }, -- Blasted Lands
    [46] = { "Blademaster Kargron", "Deathmaw", "Gorgon'och", "Gruklash", "Hahk'Zor", "Hematos", "Kazon",
        "Malfunctioning Reaver", "Scarshield Quartermaster", "Terrorspark", "Thauris Balgarr", "Volchan",
        "Whitestripe Tiger" }, -- Burning Steppes
    [148] = { "Carnivous the Breaker", "Firecaller Radison", "Flagglemurk the Cruel", "Lady Moongazer",
        "Lady Vespia", "Lady Vespira", "Licillin", "Lord Sinslayer", "Shadowclaw", "Strider Clutchmother" }, -- Darkshore
    [405] = { "Accursed Slitherblade", "Cursed Centaur", "Giggler", "Gozzo", "Hissperak", "Jabiry", "Kaskk",
        "Liang", "Prince Kellen" }, -- Desolace
    [2557] = { "Mushgog", "Skarr the Unbreakable", "The Razza", "Tsu'zee" }, -- Dire Maul
    [1] = { "Bao Mao", "Bjarn", "Edan the Howler", "Friar Montero", "Gibblewilt", "Great Father Arctikus",
        "Hammerspine", "Timber" }, -- Dun Morogh
    [14] = { "Bao Mao", "Captain Flat Tusk", "Death Flayer", "Felweaver Scornn", "Geolord Mottle",
        "The Snipper", "Warlord Kolkanis", "Watch Commander Zalaphil" }, -- Durotar
    [10] = { "Commander Felstrom", "Fenros", "Lord Malathrom", "Lupos", "Naraxis", "Nefaru" }, -- Duskwood
    [15] = { "Brimgore", "Burgle Eye", "Captain Gerogg Hammertoe", "Darkmist Widow", "Dart",
        "Drogoth the Roamer", "Hayoc", "Lord Angler", "Malgin Barleybrew", "Oozeworm", "Ripscale", "The Rot" }, -- Dustwallow Marsh
    [139] = { "Baron Bloodbane", "Crusader Larsarius", "Deathspeaker Selendre", "Duggan Wildhammer",
        "Gish the Unmoving", "Hed'mush the Rotting", "High General Abbendis", "Lord Darkscythe",
        "Professor Lysander", "Ranger Lord Hawkspear", "Warlord Thresh'jin", "Zul'Brin Warpbranch" }, -- Eastern Plaguelands
    [12] = { "Bao Mao", "Fedfennel", "Gruff Swiftbite", "Morgaine the Sly", "Mother Fang",
        "Narg the Taskmaster", "Thuros Lightfingers" }, -- Elwynn Forest
    [361] = { "Alshirr Banebreath", "Death Howl", "Dessecus", "Immolatus", "Lord Sinslayer", "Mongress",
        "Olm the Wise", "Ragepaw", "The Ongar", "Xalvic Blackclaw" }, -- Felwood
    [357] = { "Antilus the Soarer", "Arash-ethis", "Bloodroar the Stalker", "Diamond Head",
        "Gnarl Leafbrother", "Grug'thok the Seer", "Lady Szallah", "Mushgog", "Old Grizzlegut", "Qirot",
        "Skarr the Unbreakable", "Snarler", "The Razza" }, -- Feralas
    [3478] = { "Lapress" }, -- Gates of Ahn'Qiraj
    [408] = { "Aquitus", "Embereye" }, -- Gillijim's Isle
    [5179] = { "Baron Perenolde", "Bonecruncher", "Creepthess", "Dawnhowl", "Duskskitterer",
        "Firstborn of Arugal", "Maltimor's Prototype", "Scargil", "Widow of the Woods" }, -- Gilneas
    [5602] = { "Arashna", "Bagalosh", "Boss Galgosh", "Broken Tooth", "Bruhm Cinderfist",
        "Dark Iron Surveillance Bot", "Dorosh Headsplitter", "Dragonmaw Battlemaster", "Emastrasz",
        "Emogg the Crusher", "Grizlak", "Large Loch Crocolisk", "Leech Widow", "Lord Condar",
        "Ma'ruk Wyrmscale", "Magosh", "Razormaw Matriarch", "Razorscale", "Shadowforge Commander",
        "Shanda the Spinner", "War Golem" }, -- Grim Reaches
    [267] = { "Araga", "Big Samras", "Creepthess", "Dalaran Spellscribe", "Jimmy the Bleeder", "Lady Zephris",
        "Narillasanz", "Old Cliff Jumper", "Ro'Bark", "Scargil", "Skhowl", "Tamra Stormpike" }, -- Hillsbrad Foothills
    [47] = { "Grimungous", "Ironback", "Jal'akar", "Jalinde Summerdrake", "Mith'rethis the Enchanter",
        "Old Cliff Jumper", "Razortalon", "Retherokk the Berserker", "The Reak", "Witch Doctor Tan'zo",
        "Witherheart the Stalker", "Zul'arek Hatefowler" }, -- The Hinterlands
    [616] = { "Azurebeak", "Barkskin Fisher", "Death Howl", "Olm the Wise", "Shadeflayer Goliath",
        "Xalvic Blackclaw" }, -- Hyjal
    [5024] = { "M-0L1Y" }, -- Icepoint Rock
    [409] = { "Ripjaw", "Ruk'thok the Pyromancer" }, -- Lapidis Isle
    [38] = { "Boss Galgosh", "Emogg the Crusher", "Grizlak", "Large Loch Crocolisk", "Lord Condar", "Magosh",
        "Shanda the Spinner" }, -- Loch Modan
    [2100] = { "Cursed Centaur", "Meshlok the Harvester" }, -- Maraudon
    [215] = { "Bao Mao", "Enforcer Emilgund", "Ghost Howl", "Gozzo", "Jabiry", "Liang", "Mazzranache",
        "Sister Hatelash", "Snagglespear", "The Rake" }, -- Mulgore
    [5581] = { "Bruno", "Friar Montero", "Goldtusk", "Grimmen Thresher", "Hematos", "Highlord Mastrogonde",
        "Lieutenant Grimefang", "Quistis the Malign", "Smoldar" }, -- Northwind
    [722] = { "Ragglesnout" }, -- Razorfen Downs
    [491] = { "Blind Hunter", "Earthcaller Halmgar", "Razorfen Spearhide" }, -- Razorfen Kraul
    [44] = { "Boulderheart", "Chatter", "Kazon", "Ribchaser", "Rohh the Silent", "Seeker Aqualon",
        "Snarlflare", "Squiddic" }, -- Redridge Mountains
    [4012] = { "Deathspeaker Selendre", "Gish the Unmoving", "Hed'mush the Rotting", "High General Abbendis",
        "Scarlet Smith" }, -- Scarlet Enclave
    [51] = { "Explorer Ashbeard", "Faulty War Golem", "Highlord Mastrogonde", "Rekk'tilac", "Scald",
        "Scarshield Quartermaster", "Shleipnarr", "Slave Master Blackheart", "Smoldar", "The Behemoth" }, -- Searing Gorge
    [1377] = { "Aluntir", "Arakis", "Gretheer", "Grubthor", "Huricanian", "Krellack", "Lapress", "Rex Ashil",
        "Setis", "Twilight Lord Everun", "Xil'xix", "Zora" }, -- Silithus
    [130] = { "Cranky Benj", "Dalaran Spellscribe", "Dawnhowl", "Gorefang", "Old Vicejaw", "Ravenclaw Regent",
        "Rot Hide Bruiser", "Snarlmane" }, -- Silverpine Forest
    [717] = { "Bruegal Ironknuckle" }, -- The Stockade
    [406] = { "Akkrilus", "Blazespark", "Brother Ravenoak", "Earthcaller Rezengal", "Foreman Rigger",
        "Nal'taszar", "Pridewing Patriarch", "Prince Kellen", "Sentinel Amarassan", "Sister Riven",
        "Sorrow Wing", "Taskmaster Whipfang", "Vengeful Ancient" }, -- Stonetalon Mountains
    [1519] = { "Sewer Beast" }, -- Stormwind City
    [33] = { "Gluggle", "Kin'Tozo", "Kurmokk", "Lord Sakrasis", "Mosh'Ogg Butcher", "Rippa", "Roloch",
        "Scale Belly", "Verifonix" }, -- Stranglethorn Vale
    [2017] = { "Hearthsinger Forresten", "Skul", "Stonespine" }, -- Stratholme
    [8] = { "Fingat", "Gilmorian", "Jade", "Lord Captain Wyrmak", "Lost One Chieftain", "Lost One Cook",
        "Molt Thorn", "Veyzhak the Cannibal", "Zekkis" }, -- Swamp of Sorrows
    [440] = { "Cyclok the Mad", "Greater Firebird", "Haarka the Ravenous", "Jin'Zallah the Sandbringer",
        "Kregg Keelhaul", "Murderous Blisterpaw", "Omgorn the Lost", "Rooti Flamebeard", "Soriid the Devourer",
        "Warleader Krazzilak" }, -- Tanaris
    [5121] = { "Highvale Silverback", "Kregg Keelhaul", "Stoneshell" }, -- Tel'Abim
    [141] = { "Bao Mao", "Blackmoss the Fetid", "Duskstalker", "Fury Shelda", "Grimmaw", "Threggil", "Uruson" }, -- Teldrassil
    [5225] = { "Arcandir", "Foreman Jerris", "Kal'mantir the Mad", "Lord Darkscythe", "Moonfeather",
        "Scarlet Interrogator", "Scarlet Smith" }, -- Thalassian Highlands
    [400] = { "Achellios the Banished", "Gibblesnik", "Harb Foulmountain", "Heartrazor",
        "Ironeye the Invincible", "Silithid Ravager", "Vile Sting" }, -- Thousand Needles
    [85] = { "Bao Mao", "Bayne", "Deeb", "Farmer Solliden", "Fellicent's Shade", "Graypaw Alpha",
        "Krethis Shadowspinner", "Lost Soul", "Muad", "Ressan the Needler", "Shade Mage", "Sri'skulk",
        "Tormented Spirit" }, -- Tirisfal Glades
    [490] = { "Clutchmother Zavas", "Gruff", "King Mosh", "Ravasaur Matriarch", "Uhk'loc" }, -- Un'Goro Crater
    [718] = { "Boahn", "Deviate Faerie Dragon" }, -- Wailing Caverns
    [28] = { "Foreman Jerris", "Foreman Marcrid", "Foulmane", "Lord Maldazzar", "Professor Lysander",
        "Putridius", "Scarlet Executioner", "Scarlet High Clerist", "Scarlet Interrogator", "Scarlet Judge",
        "Scarlet Smith", "Stone Fury", "The Husk", "The Wandering Knight" }, -- Western Plaguelands
    [40] = { "Brack", "Foe Reaper 4000", "Leprithus", "Master Digger", "Sergeant Brashclaw", "Slark",
        "Vultros" }, -- Westfall
    [11] = { "Dorosh Headsplitter", "Dragonmaw Battlemaster", "Garneg Charskull", "Gnawbone", "Leech Widow",
        "Ma'ruk Wyrmscale", "Mirelow", "Prince Nazjak", "Razormaw Matriarch", "Sludginn" }, -- Wetlands
    [618] = { "Azurous", "General Colbatann", "Grizzle Snowpaw", "Kashoch the Reaver", "Lady Hederine",
        "Mallon The Moontouched", "Mezzir the Howler", "Rak'shiri", "Spirit Fox" }, -- Winterspring
    [1176] = { "Sandarr Dunereaver", "Zerillis" }, -- Zul'Farrak
}
