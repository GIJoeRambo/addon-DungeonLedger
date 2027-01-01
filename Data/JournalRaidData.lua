-- Data-only extraction from supplied Systems/Raids.lua.
local _, FDJ = ...
local RAIDS = {


    { key = "BARROW", page = "Barrow Deeps", size = 10, art = "Interface\\AddOns\\ForeverDungeonJournal\\Media\\BarrowDeepsHome.blp", bosses = { "Chillhowl", "Khalith the Dreadspinner", "Amethrax", "Ravus and Darlissa", "Elder Tangleclaw",
        "Well of Sorrow", "Del'lynar Songwood", "Sonya Darkhallow",




        "Umbrinoth" } },
    { key = "HYJAL", page = "Hyjal Summit", size = 20, art = "Interface\\AddOns\\ForeverDungeonJournal\\Media\\HyjalSummitHome.blp", bosses = { "Bandalar", "Time-Lost Battalion", "Old Gloomlurker", "Kathris the Haunted", "Elder Minderel",
        "Council of Thorns", "The Wild King", "Ancient of Decay", "Sylvestris Dusksong", "Gharalis the Abyssal", "Anara Chillwind",
        "Tracker Stillwind", "Nythus the Dreambound" } },
    { key = "ONYXIA", page = "Onyxia's Lair", size = 40, art = "Interface\\AddOns\\ForeverDungeonJournal\\Media\\OnyxiasLairHome.blp", bosses = { "Onyxia" } },
}

local LOOT = {
        ["Bandalar"] = {
            {278209, "Bandalar's Grasp", "One-Hand, Fist Weapon", 4},
            {278205, "Longwatch Handguards", "Hands, Mail", 4},
            {278215, "Drape of the Black Thorn", "Back", 4},
            {278204, "Wildkeeper's Cord", "Waist, Leather", 4},
            {278208, "Seed of Eternity", "Trinket", 4},
            {278519, "Votive Ring", "Finger", 4},
            {278202, "Dreampiercer", "Two-Hand, Polearm", 4},
            {278213, "Stormroot Bindings", "Wrist, Mail", 4},
            {278496, "Starbreaker Gauntlets", "Hands, Mail", 4},
            {278509, "Vest of the Lightless Sky", "Chest, Leather", 4},
            {278513, "Belt of Fallen Kingdoms", "Waist, Plate", 4},
            {278203, "Moonwoven Leggings", "Legs, Cloth", 4},

            {18202, "Eskhandar's Left Claw", "Off Hand, Fist Weapon", 4},
            {278210, "Moonwake Bands", "Wrist, Cloth", 4},
            {278212, "Mantle of the Greatstag", "Shoulder, Leather", 4},
            {278211, "Grovewalker Treads", "Feet, Leather", 4},
            {278206, "Dreamcaller's Visage", "Head, Mail", 4},
            {278207, "Ironoak Breastplate", "Chest, Plate", 4},
            {278214, "Rootbreaker Boots", "Feet, Plate", 4},
        },
        ["Old Gloomlurker"] = {
            {278508, "Last Seer's Handwraps", "Hands, Cloth", 4},
            {278227, "Dreadmire Hatchet", "One-Hand, Axe", 4},
            {278419, "Old Gloomlurker Eye", "Trinket", 4},
            {278416, "Belt of Faded Steps", "Waist, Mail", 4},

            {278426, "Gloomrunner's Ring", "Finger", 4},
            {278417, "Helm of the Murkwatch", "Head, Mail", 4},

            {278226, "Wand of Forgotten Wails", "Ranged, Wand", 4},
            {278514, "Shroud of Bygone Thrones", "Back", 4},
            {278420, "Robe of Unseen Whispers", "Chest, Cloth", 4},
            {278413, "Mirewoven Mitts", "Hands, Cloth", 4},
            {278421, "Spaulders of Lost Paths", "Shoulder, Leather", 4},
            {278414, "Miststalker Leggings", "Legs, Leather", 4},
            {278503, "Boots of Hidden Tracks", "Feet, Leather", 4},
            {278422, "Gloomhide Chestguard", "Chest, Mail", 4},
            {278510, "Thunderwake Handguards", "Hands, Mail", 4},
            {278425, "Patient Terror Pauldrons", "Shoulder, Plate", 4},
            {278418, "Suffocating Gauntlets", "Hands, Plate", 4},
            {278424, "Girdle of the Drowned", "Waist, Plate", 4},
        },
        ["Elder Minderel"] = {
            {278319, "Leggings of the White Summit", "Legs, Leather", 4},
            {278313, "Cowl of Winter's Grace", "Head, Leather", 4},
            {278541, "Vest of Unshackled Beasts", "Chest, Cloth", 4},
            {278317, "Shroud of Vitality", "Back", 4},
            {278312, "Frozen Shoulderpads", "Shoulder, Cloth", 4},
            {278480, "Foreststalker Treads", "Feet, Leather", 4},
            {278318, "Headdress of Enduring Faith", "Head, Cloth", 4},
            {278542, "Dreamsap Wristguards", "Wrist, Leather", 4},
            {278320, "Waistband of Ala'ro", "Waist, Mail", 4},

            {278222, "Beastbreaker", "One-Hand, Mace", 4},
            {278315, "Helm of the Unbreakable", "Head, Plate", 4},
            {278322, "Bearclaw Bracers", "Wrist, Plate", 4},
            {278501, "Blackthorne Boots", "Feet, Cloth", 4},
            {278323, "Great Bear's Mark", "Neck", 4},

            {278314, "Chain of the Dark Elder", "Chest, Mail", 4},
            {278321, "Snowdrift Bindings", "Wrist, Mail", 4},
            {278544, "Wildfang Chainmail", "Chest, Mail", 4},

            {278316, "Froststride Sabatons", "Feet, Plate", 4},

            {278223, "Fang of the Forlorn", "Main Hand, Dagger", 4},
        },
        ["Council of Thorns"] = {



            {278456, "Rootbinder's Boots", "Feet, Leather", 4},
            {278443, "Leggings of Ancient Council", "Legs, Mail", 4},


            {278407, "Gloves of Flourishing Grace", "Hands, Cloth", 4},

            {278457, "Starsong Circlet", "Head, Leather", 4},
            {279488, "Nightsaber Leggings", "Legs, Leather", 4},
            {278454, "Astralthorn Dagger", "Main Hand, Dagger", 4},
            {278409, "Ashleaf Treads", "Feet, Leather", 4},
            {278447, "Sacred Glade Talwar", "One-Hand, Sword", 4},

            {278506, "Ring of Root and Star", "Finger", 4},

            {278455, "Footwraps of Serenity", "Feet, Cloth", 4},
            {279490, "Vanguard Greathelm", "Head, Plate", 4},


            {278459, "Direclaw Greaves", "Feet, Plate", 4},


            {278458, "Bracers of Natural Order", "Wrist, Mail", 4},
            {278460, "Idol of the Wild Court", "Relic, Idol", 4},

            {278392, "Grovemender's Cinch", "Waist, Mail", 4},
            {278446, "Cloak of the Verdant Conclave", "Back", 4},
            {278522, "Footpads of the Sisterhood", "Feet, Leather", 4},
            {278411, "Legplates of Predatory Instinct", "Legs, Plate", 4},
        },
        ["Anara Chillwind"] = {
            {278302, "Crown of the Crescent Hunt", "Head, Mail", 4},
            {278305, "Wand of Pale Light", "Ranged, Wand", 4},


            {278300, "Astral Bindings", "Wrist, Leather", 4},
            {278538, "Oath of Elune", "", 4},
            {278299, "Robe of Veiled Stars", "Chest, Cloth", 4},
            {278306, "Moonstep Slippers", "Feet, Cloth", 4},
            {278221, "Eventide Blade", "Main Hand, Sword", 4},
            {278500, "Convergence Plate", "Chest, Plate", 4},


            {278304, "Prism of Duality", "Trinket", 4},
            {278311, "Ring of Last Light", "Finger", 4},
            {278307, "Starshaper Vestments", "Chest, Leather", 4},
            {278524, "Moon Guard Warhelm", "Head, Mail", 4},
            {278309, "Starfall Leggings", "Legs, Mail", 4},
            {278301, "Phasewalkers", "Feet, Mail", 4},
            {278310, "Gauntlets of Lunar Resolve", "Hands, Plate", 4},
            {278303, "Shattering Star Girdle", "Waist, Plate", 4},

            {279487, "Shoulders of the First Priestess", "Shoulder, Cloth", 4},

            {278308, "Moonsplitter Cord", "Waist, Leather", 4},

            {278540, "Starlight Throwing Knives", "Thrown", 4},
        },
        ["Tracker Stillwind"] = {
            {279042, "Corrupted Boots of the Harbinger", "", 4},
            {279040, "Corrupted Boots of the Warden", "", 4},
            {278410, "Spaulders of the King's Hunt", "Shoulder", 4},
            {278412, "Cloak of the Unerring", "Back", 4},
            {16665, "Tome of Tranquilizing Shot", "Spell", 2},
            {279041, "Corrupted Boots of the Sentinel", "", 4},
            {278390, "Godhunter Grips", "Hands, Leather", 4},
            {278389, "Wildweave Pants", "Legs, Cloth", 4},

            {278502, "Stillwind's Bindings", "Wrist, Leather", 4},

            {278224, "Yjn'raathma, Sword of the Still Wind", "One-Hand, Sword", 4},
            {278451, "Crown of Vigilance", "Head, Plate", 4},

            {278393, "Primeval Beast Girdle", "Waist, Plate", 4},
        },
        ["Nythus the Dreambound"] = {
            {278405, "Despair's End", "Held In Off-hand", 4},
            {278475, "Gorget of Remorse", "Neck", 4},
            {278429, "Dreambound Husk", "Chest, Leather", 4},
            {278473, "Sky-Shorn Bracers", "Wrist, Mail", 4},





            {278464, "Gloves of Bitter Service", "Hands, Leather", 4},
            {278394, "Drake Root Pauldrons", "Shoulder, Plate", 4},
            {266151, "Twisted Bough of the World Tree", "Two-Hand, Staff", 4},

            {278507, "Dream Prison Shackles", "Wrist, Plate", 4},

            {278461, "Secare'alas, Edge of Shattering Skies", "One-Hand, Dagger", 4},
            {278395, "Band of the Bound Wyrm", "Finger", 4},


            {278444, "Boots of Emerald Lightning", "Feet, Mail", 4},
            {278476, "Bark of the Scale", "Trinket", 4},
            {278441, "Dreamless Sky Epaulets", "Shoulder, Cloth", 4},

            {278448, "Lucid Slumber Leggings", "Legs, Cloth", 4},
            {278452, "Warplate of Burden", "Chest, Plate", 4},
            {278408, "Chaps of Faded Reverie", "Legs, Leather", 4},
        },
        ["The Wild King"] = {
            {278477, "Sorlandris, Branch of a Thousand Shapes", "Two-Hand, Staff", 4},
            {280213, "Darkened Apotheosis Signet", "Finger", 4},

            {279024, "Corrupted Chestguard of the Warden", "", 4},
            {279025, "Corrupted Chestguard of the Sentinel", "", 4},
            {279026, "Corrupted Chestguard of the Harbinger", "", 4},

            {278427, "Worldspine Maul", "Two-Hand, Mace", 4},
            {278481, "Final Bloom Spaulders", "Shoulder, Mail", 4},
            {279482, "Mantle of Malignant Ascension", "Shoulder, Leather", 4},
            {280207, "Amalgamation Splitter", "One-Hand, Axe", 4},
            {278487, "Wild God's Favor", "Trinket", 4},
            {291869, "Wild God's Blessing", "Trinket", 4},

            {278488, "Thaloruun, Crown of the Wild King", "Head, Leather", 4},
            {280603, "Gray Druid Moose Mount", "Mount", 4},


            {280205, "Cloak of Wild Majesty", "Back", 4},


            {278478, "Temerabor, Greatsword of Reckoning", "Two-Hand, Sword", 4},
            {278495, "King's Covenant", "Neck", 4},
            {280208, "Bracers of the Unmade King", "Wrist, Cloth", 4},
            {280210, "Ritualforged Breastplate", "Chest, Mail", 4},

            {278486, "Mortal King Legguards", "Legs, Plate", 4},
            {280209, "Gloves of Stolen Divinity", "Hands, Leather", 4},
            {280211, "Bracers of Borrowed Power", "Wrist, Plate", 4},
            {280212, "Band of Fallen Ambition", "Finger", 4},
        },

        ["Chillhowl"] = {
            {277172, "Corrupted Chillhowl Shard", "", 3},
            {18204, "Eskhandar's Pelt", "Back", 4},
            {278616, "Winterhide Cinch", "Waist, Leather", 4},
            {278666, "Crystalstring Hornbow", "Ranged, Bow", 4},
            {278611, "Legguards of Bitter Cold", "Legs, Mail", 4},
            {278656, "Snowrunners", "Feet, Mail", 4},
            {278657, "Deepwell Armguards", "Wrist, Plate", 4},
            {278607, "Auroral Epaulets", "Shoulder, Leather", 4},
            {278615, "Crown of the Hollow Queen", "Head, Cloth", 4},
            {278555, "Deepscar Knucklebreaker", "One-Hand, Mace", 4},
            {279493, "Chillhowl's Dominion", "Hands, Plate", 4},
        },
        ["Khalith the Dreadspinner"] = {
            {277174, "Corrupted Dreadspinner Shard", "", 3},
            {278664, "Gallowsbough", "Two-Hand, Staff", 4},
            {278934, "Dreadspun Legwraps", "Legs, Cloth", 4},
            {278938, "Venomclasp Gauntlets", "Hands, Plate", 4},
            {279496, "Broodweaver's Sabatons", "Feet, Plate", 4},
            {278660, "Twin Fang Mantle", "Shoulder, Leather", 4},
            {278659, "Webwoven Sash", "Waist, Cloth", 4},

            {278939, "The Hanging Thread", "Trinket", 4},
            {278935, "Scarletfang Vest", "Chest, Leather", 4},
            {278942, "Gravesilk Mantle", "Shoulder, Mail", 4},

            {278936, "Mask of the Dreadmother", "Head, Leather", 4},
        },
        ["Well of Sorrow"] = {
            {277178, "Corrupted Sorrowful Shard", "", 3},
            {278932, "Undertow Legplates", "Legs, Plate", 4},
            {278928, "Manaflow Bracers", "Wrist, Cloth", 4},
            {278931, "Breastplate of the Drowned Moon", "Chest, Mail", 4},

            {278661, "Hexcalibur", "Two-Hand, Sword", 4},
            {278933, "Riptide Pendant", "Neck", 4},

            {278927, "Purified Loop", "Finger", 4},
            {278930, "Stillwater Striders", "Feet, Leather", 4},
            {278929, "Moonmist Mask", "Head, Leather", 4},
            {278667, "Sorrow's Reflection", "Ranged, Wand", 4},
            {279495, "Leggings of Overwhelming Power", "Legs, Cloth", 4},
        },
        ["Elder Tangleclaw"] = {
            {277175, "Corrupted Tangleclaw Shard", "", 3},
            {278669, "Blackmaw Chopper", "Two-Hand, Axe", 4},
            {278668, "The Tangleclaw", "Main Hand, Fist Weapon", 4},
            {278963, "Totem of Elders", "Relic, Totem", 4},
            {278962, "Omenfur Pelt", "Back", 4},
            {278947, "Hands of the Ancestors", "Hands, Leather", 4},
            {278961, "Earthshaker Sabatons", "Feet, Plate", 4},

            {278958, "Greatbear Legguards", "Legs, Leather", 4},
            {279497, "Warbelt of the Wildlord", "Waist, Mail", 4},
            {278960, "Crown of the Blackmaw", "Head, Plate", 4},

            {278959, "Skyhowl Spaulder", "Shoulder, Mail", 4},
        },
        ["Amethrax"] = {
            {277179, "Corrupted Amethrax Shard", "", 3},
            {278920, "Talusguard Legplates", "Legs, Plate", 4},
            {278919, "Pulsewalker Boots", "Feet, Mail", 4},
            {278614, "Strataspike", "Two-Hand, Polearm", 4},

            {278658, "Crystalline Rampart", "Off Hand, Shield", 4},
            {278921, "Ring of Violet Diamonds", "Finger", 4},
            {278662, "Garb of Endless Gleam", "Chest, Cloth", 4},
            {278918, "Gemcutter's Grips", "Hands, Mail", 4},

            {278663, "Cabochon-Stitched Leggings", "Legs, Leather", 4},
            {278914, "Crystalheart Skullcap", "Head, Mail", 4},
            {279494, "Vambraces of Echoing Stone", "Wrist, Mail", 4},
        },




        ["Del'lynar Songwood"] = {
            {278943, "Bracers of Elsewhere", "Wrist, Mail", 4},
            {278937, "Flickerstep Treads", "Feet, Mail", 4},
            {278975, "Inverted Stopwatch", "Trinket", 4},
            {278941, "Songwood Grasps", "Hands, Leather", 4},
            {278671, "Parallax", "Two-Hand, Staff", 4},
            {278940, "Circlet of Preserved Moments", "Head, Cloth", 4},
            {278945, "The Uncertain Circle", "Finger", 4},
            {278665, "Riftbite", "One-Hand, Axe", 4},
            {279499, "Paradox Band", "Finger", 4},
            {278971, "Gloves of Distant Self", "Hands, Cloth", 4},
        },





        ["Ravus and Darlissa"] = {
            {278969, "Idol of Primal Attraction", "Relic, Idol", 4},
            {278670, "Edge of Obsession", "One-Hand, Dagger", 4},
            {278964, "Darlissa's Embrace", "Chest, Cloth", 4},
            {278916, "Waistguard of Hidden Splendor", "Waist, Plate", 4},
            {278967, "Kilt of Eternal Devotion", "Legs, Mail", 4},
            {278965, "Lover's Guile", "Waist, Leather", 4},
            {279498, "Locket of Forbidden Love", "Neck", 4},
            {278556, "Sayaadstep Sandals", "Feet, Cloth", 4},

            {278966, "Footpads of Secret Trysts", "Feet, Leather", 4},
            {278968, "Mantle of Desire", "Shoulder, Plate", 4},
            {279034, "Corrupted Gloves of the Warden", "", 4},
            {279035, "Corrupted Gloves of the Sentinel", "", 4},
            {279036, "Corrupted Gloves of the Harbinger", "", 4},
        },




        ["Sonya Darkhallow"] = {
            {278977, "Nightwarden Bindings", "Wrist, Leather", 4},
            {279037, "Corrupted Leggings of the Warden", "", 4},
            {279038, "Corrupted Leggings of the Sentinel", "", 4},
            {279039, "Corrupted Leggings of the Harbinger", "", 4},
            {278957, "Buriza-Do Kyanon", "Ranged, Crossbow", 4},
            {278981, "Signet of Darkhallow", "Finger", 4},
            {278976, "Footpads of Final Judgment", "Feet, Cloth", 4},
            {278944, "Waistguard of the Inexorable", "Waist, Plate", 4},


            {269027, "Sonya's Darkened Glaive", "One-Hand, Sword", 4},


            {278979, "Warden's Resolve", "Chest, Plate", 4},
            {278980, "Hunter's Trophy", "Neck", 4},


            {278978, "Bracers of Unending Watch", "Wrist, Mail", 4},
            {279503, "Talons of the Iron Raven", "Hands, Leather", 4},

            {278987, "Doomwarden Spaulders", "Shoulder, Leather", 4},
        },


        ["Umbrinoth"] = {
            {278946, "Deepburn Mantle", "Shoulder, Cloth", 4},
            {278988, "Legionmaster's Handgrips", "Hands, Mail", 4},
            {278913, "Umbrinoth's Heart", "Neck", 4},



            {278985, "Felbrand", "Main Hand, Sword", 4},
            {278951, "Darklash Girdle", "Waist, Mail", 4},
            {278924, "Mooncrusher Handguards", "Hands, Leather", 4},



            {278923, "Grips of Tortured Worlds", "Hands, Cloth", 4},
            {278608, "Demonhide Harness", "Chest, Leather", 4},


            {278926, "Fallen World Girdle", "Waist, Plate", 4},
            {278989, "Worldbreaker Belt", "Waist, Plate", 4},
            {278685, "Armplates of Dominion", "Wrist, Plate", 4},
            {278915, "Pauldrons of Shattered Summits", "Shoulder, Plate", 4},


            {278970, "Legwraps of Gathering Flame", "Legs, Cloth", 4},
            {278986, "Defiance Waistcord", "Waist, Cloth", 4},



            {278973, "Warhide Vest", "Chest, Mail", 4},


            {278922, "Legion Commander Mantle", "Shoulder, Cloth", 4},
            {278613, "Pit Lord Pauldrons", "Shoulder, Plate", 4},
            {278925, "Skullforged Pauldrons", "Shoulder, Mail", 4},
            {278917, "Drape of the Black March", "Back", 4},
            {278956, "Doomseer Breastplate", "Chest, Plate", 4},
            {278655, "Felclaw Gauntlets", "Hands, Mail", 4},
            {278990, "Left Tusk of Umbrinoth", "Trinket", 4},
            {280573, "Right Tusk of Umbrinoth", "Trinket", 4},
            {278678, "Drazhuul, Harvester of Empires", "Two-Hand, Polearm", 4},

            {278948, "Destructive Bindings", "Wrist, Leather", 4},
            {278972, "Hood of Fractured Halls", "Head, Leather", 4},
            {278974, "Dreadbound Sabatons", "Feet, Plate", 4},
        },
        ["Sylvestris Dusksong"] = {
            {278219, "Featherstorm Longbow", "Ranged, Bow", 4},
            {278280, "Tempestwing Circlet", "Head, Cloth", 4},








            {18203, "Eskhandar's Right Claw", "Main Hand, Fist Weapon", 4},
            {278220, "Stormwraith's Talon", "One-Hand, Fist Weapon", 4},
            {278278, "Libram of the Wild Sky", "Relic, Libram", 4},
            {278546, "Shockseed Amulet", "Neck", 4},
            {278272, "Belt of Restorative Gales", "Waist, Cloth", 4},
            {278273, "Roostkeeper's Visage", "Head, Leather", 4},
            {278294, "Dusksong Dungarees", "Legs, Leather", 4},
            {278275, "Cuirass of the Broken Oath", "Chest, Mail", 4},

            {278274, "Summitrider Footpads", "Feet, Leather", 4},
            {278277, "Huntmaster's Gauntlets", "Hands, Plate", 4},
            {278295, "Girdle of Soothing Winds", "Waist, Mail", 4},
            {278296, "Aerieguard Breastplate", "Chest, Plate", 4},
            {278297, "Thundercrest Pauldrons", "Shoulder, Plate", 4},
            {278298, "Skywarden Pendant", "Neck", 4},
            {278537, "Great-Horn Gauntlets", "Hands, Plate", 4},
            {278547, "Nighthunt Signet", "Finger", 4},

            {278499, "Kindred Bands", "Wrist, Mail", 4},
        },
        ["Ancient of Decay"] = {
            {278216, "Bulwark of Lost Seasons", "Off Hand, Shield", 4},
            {278511, "Kaldorei Resistance Leggings", "Legs, Mail", 4},
            {278238, "Thornrot Treads", "Feet, Mail", 4},
            {278271, "Seed of Unreason", "Neck", 4},
            {278270, "Decayer's Drape", "Back", 4},
            {279486, "Dynastic Breastplate", "Chest, Plate", 4},
            {279485, "Gloves of Unbound Thought", "Hands, Leather", 4},
            {278240, "Rootbound Girdle", "Waist, Plate", 4},
            {278253, "Fallen Grove Sabatons", "Feet, Plate", 4},
            {278251, "Blightbark Hauberk", "Chest, Mail", 4},
            {279484, "Shawl of the Seventh Vision", "Head, Cloth", 4},
            {278217, "Wyr'raendor, the Rotcleaver", "Two-Hand, Axe", 4},



            {278247, "Hood of Twisted Renewal", "Head, Cloth", 4},
            {278236, "Robe of Withered Boughs", "Chest, Cloth", 4},
            {278237, "Mask of Festering Madness", "Head, Leather", 4},
            {278250, "Sporebloom Bracers", "Wrist, Leather", 4},
            {278248, "Leggings of Forgotten Duty", "Legs, Leather", 4},
            {278239, "Grips of Fading Life", "Hands, Plate", 4},



            {278497, "Cord of Ancient Burden", "Waist, Leather", 4},
        },
        ["Time-Lost Battalion"] = {
            {278259, "Phantom Commander Cloak", "Back", 4},
            {278539, "Astral Veil", "Back", 4},
            {278264, "Vaelorian's Clutches", "Hands, Leather", 4},
            {278260, "Wraithfang Knives", "Thrown", 4},
            {278218, "Rumination", "One-Hand, Sword", 4},
            {278267, "Legguards of the Last Stand", "Legs, Plate", 4},
            {278266, "Legionstriders", "Feet, Mail", 4},
            {278254, "Footwraps of the Fallen Watch", "Feet, Cloth", 4},

            {278269, "Basaltus' Seal", "Finger", 4},
            {278520, "Moonscribe Trousers", "Legs, Cloth", 4},
            {278257, "Spiritbound Wristguards", "Wrist, Mail", 4},
            {278256, "Belt of Endless Marches", "Waist, Mail", 4},
            {279489, "Starcaller Cord", "Waist, Mail", 4},
            {278526, "Pauldrons of Zin-Azshari", "Shoulder, Plate", 4},

            {278255, "Echoesworn Brigandine", "Chest, Leather", 4},
            {278258, "Greathelm of the Colossus", "Head, Plate", 4},
            {278263, "Spritewing Mantle", "Shoulder, Cloth", 4},
            {278268, "Girdle of Living Granite", "Waist, Plate", 4},

            {278498, "Astraea's Promise", "Finger", 4},
        },
        ["Kathris the Haunted"] = {
            {279030, "Corrupted Pauldrons of the Harbinger", "", 4},
            {279029, "Corrupted Pauldrons of the Sentinel", "", 4},
            {279028, "Corrupted Pauldrons of the Warden", "", 4},
            {278229, "Soulrip Staff", "Two-Hand, Staff", 4},
            {278474, "Legplates of Mourning", "Legs", 4},
            {278463, "Shriekstep Slippers", "Feet", 4},
            {278449, "Tunic of the Restless", "Chest, Leather", 4},
            {278450, "Phantomspeaker Mask", "Head, Mail", 4},
            {278445, "Vambraces of Bound Spirit", "Wrist, Plate", 4},
            {278453, "Whisperchain Amulet", "Neck", 4},

            {278505, "Shackles of Lost Sisters", "Wrist, Cloth", 4},
        },
        ["Gharalis the Abyssal"] = {
            {280206, "Abysswalker Greathammer", "Two-Hand, Mace", 4},
            {278228, "Halberd of Regret", "Two-Hand, Polearm", 4},
            {278434, "Specterskin Bracers", "Wrist, Cloth", 4},
            {278432, "Helm of the Empty Vessel", "Head, Plate", 4},
            {278545, "Dawnbloom Bracers", "Wrist, Plate", 4},
            {278431, "Pauldrons of the Hollow God", "Shoulder, Mail", 4},
            {279491, "Stagspeaker Sash", "Waist, Cloth", 4},
            {278440, "Totem of The Undergrove", "Relic, Totem", 4},
            {278504, "Gharalis' Nightmare", "Neck", 4},



            {278428, "Cincture of Possession", "Waist, Cloth", 4},
            {278442, "Sunken Spaulders", "Shoulder, Leather", 4},
            {278439, "Monolith Sabatons", "Feet, Plate", 4},
            {278435, "Bands of the Abyss", "Wrist, Leather", 4},
            {278436, "Leggings of Borrowed Flesh", "Legs, Mail", 4},
            {279492, "Boots of Gentle Rain", "Feet, Mail", 4},

            {278430, "Rothide Handguards", "Hands, Leather", 4},
            {278433, "Loop of Lingering Echoes", "Finger", 4},
            {278438, "Soulwake Gauntlets", "Hands, Mail", 4},
        },


        ["Onyxia"] = {
            {278548, "Sash of the Broodmother", "Waist, Cloth", 4},
            {278550, "Regent's Veil", "Back", 4},
            {278551, "Matron's Call", "Main Hand, Mace", 4},
            {278553, "Prestor's Stride", "Legs, Mail", 4},






            {17067, "Ancient Cornerstone Grimoire", "Held In Off-hand", 4},
            {279032, "Corrupted Helm of the Sentinel", "", 4},
            {279033, "Corrupted Helm of the Harbinger", "", 4},
            {279031, "Corrupted Helm of the Warden", "", 4},
            {18423, "Head of Onyxia", "Quest Item", 4, byFaction = { Alliance = 18423, Horde = 18422 }},
            {17966, "Onyxia Hide Backpack", "Bag", 2},
            {17064, "Shard of the Scale", "Trinket", 4},
            {17075, "Vis'kag the Bloodletter", "One-Hand, Sword", 4},
            {17068, "Deathbringer", "One-Hand, Axe", 4},
            {17078, "Sapphiron Drape", "Back", 4},
            {228162, "Deceit", "Main Hand, Dagger", 4},


            {18705, "Mature Black Dragon Sinew", "Quest Item", 4},
            {228165, "Dragonslayer's Javelin", "Thrown", 4},
            {18205, "Eskhandar's Collar", "Neck", 4},
            {278549, "Bracers of Royal Authority", "Wrist, Plate", 4},
            {228166, "Key to the Kingdom", "Two-Hand, Staff", 4},
            {278552, "Grips of Influence", "Hands, Leather", 4},
            {279047, "Black Court Bindings", "Wrist, Cloth", 4},
            {18813, "Ring of Binding", "Finger", 4},
            {21106, "Draconic for Dummies", "", 4},
            {21108, "Draconic for Dummies", "", 4},
        },
    }

local RAID_NPCS = {




        ["Well of Sorrow"] = 259866,
        ["Sonya Darkhallow"] = 278397,
        ["Umbrinoth"] = 259913,
        ["Anara Chillwind"] = 249787,
        ["Nythus the Dreambound"] = 250078,
        ["Ancient of Decay"] = 250076,
        ["Sylvestris Dusksong"] = 257638,
        ["Bandalar"] = 249790,
        ["Old Gloomlurker"] = 250070,
        ["Gharalis the Abyssal"] = 250075,
        ["Kathris the Haunted"] = 250077,
        ["Elder Minderel"] = 253861,
        ["Tracker Stillwind"] = 250074,
        ["The Wild King"] = 256409,
        ["Time-Lost Battalion"] = 250081,
        ["Onyxia"] = 10184,



        ["Chillhowl"] = 259867,
        ["Khalith the Dreadspinner"] = 259902,
        ["Elder Tangleclaw"] = 259904,
        ["Ravus and Darlissa"] = 259905,
        ["Amethrax"] = 259907,
        ["Del'lynar Songwood"] = 259911,
    }

local RAID_TRASH = {
        ["Barrow Deeps"] = {
            {275985, "Unsullied Owl Statuette", "Quest Item", 3, nil, "OWL_REP_ONCE"},
            {279511, "Rootsilk Cuffs", "Wrist, Cloth", 4},
            {279302, "Pattern: Outlaw's Collar", "Recipe, Leatherworking", 4},
            {279304, "Pattern: Eternity Pauldrons", "Recipe, Leatherworking", 4},
            {279321, "Schematic: SAF-T Ultra Precision Scope", "Recipe, Engineering", 4},
            {279314, "Plans: Azerothium Legplates", "Recipe, Blacksmithing", 4},

            {279295, "Formula: Torch of Light", "Recipe, Enchanting", 4},
            {279298, "Formula: Totem of Urgency", "Recipe, Enchanting", 4},
            {279301, "Pattern: Elderwild Waistcord", "Recipe, Leatherworking", 4},
            {279307, "Pattern: Wild Leather Armor Kit", "Recipe, Leatherworking", 4},
            {279308, "Plans: Ironwood Blade", "Recipe, Blacksmithing", 4},
            {279309, "Plans: Forest Defender's Axe", "Recipe, Blacksmithing", 4},
            {279310, "Plans: Greenhammer", "Recipe, Blacksmithing", 4},
            {279311, "Plans: Evergreen Shield", "Recipe, Blacksmithing", 4},
            {279319, "Pattern: Cloak of Earth and Sky", "Recipe, Tailoring", 4},
            {279322, "Schematic: Hyper Deluxe Sniper Rifle Mk XVII", "Recipe, Engineering", 4},

            {279300, "Formula: Idol of the Ursine Twins", "Recipe, Enchanting", 4},
            {279297, "Formula: Libram of Infusion", "Recipe, Enchanting", 4},
            {279317, "Pattern: Rime-encrusted Boots", "Recipe, Tailoring", 4},
            {279305, "Pattern: Tranquil Wristguards", "Recipe, Leatherworking", 4},
            {279303, "Pattern: Elderwild Pants", "Recipe, Leatherworking", 4},
            {279316, "Pattern: Mana-infused Cord", "Recipe, Tailoring", 4},
            {279318, "Pattern: Fel Cape", "Recipe, Tailoring", 4},



            {279306, "Pattern: Mourning Handguards", "Recipe, Leatherworking", 4},
            {279315, "Pattern: Robes of Fiery Devastation", "Recipe, Tailoring", 4},
            {279296, "Formula: Steadfast Libram", "Recipe, Enchanting", 4},
            {279299, "Formula: Idol of Swiftness", "Recipe, Enchanting", 4},
            {279312, "Plans: Depleted Thorium Sabatons", "Recipe, Blacksmithing", 4},
            {279313, "Plans: Heavy Thorium Gauntlets", "Recipe, Blacksmithing", 4},
            {279320, "Pattern: Felblood Soul Bag", "Recipe, Tailoring", 4},
            {18291, "Schematic: Force Reactive Disk", "Recipe, Engineering", 3},
            {278992, "Barrow Bastion", "Off Hand, Shield", 4},
            {279512, "Ring of Feral Hunger", "Finger", 4},
            {278991, "Ancient Verdict", "Two-Hand, Mace", 4},
        },
        ["Hyjal Summit"] = {
            {279516, "Overgrowth Leggings", "Legs", 4},
            {279515, "Howling Peak Helm", "Head, Mail", 4},

            {279513, "Dream's Divide", "Main Hand, Dagger", 4},
            {279514, "Springtide Sash", "Waist, Leather", 4},
            {279517, "Frost Giant Belt", "Waist, Plate", 4},
            {279518, "Nordrassil's Ward", "Finger", 4},
            {279519, "Gift of Cenarius", "Toy", 4},

            {279315, "Pattern: Robes of Fiery Devastation", "Recipe, Tailoring", 4},
            {279300, "Formula: Idol of the Ursine Twins", "Recipe, Enchanting", 4},
            {279297, "Formula: Libram of Infusion", "Recipe, Enchanting", 4},
            {279317, "Pattern: Rime-encrusted Boots", "Recipe, Tailoring", 4},
            {279305, "Pattern: Tranquil Wristguards", "Recipe, Leatherworking", 4},
            {279306, "Pattern: Mourning Handguards", "Recipe, Leatherworking", 4},
            {279316, "Pattern: Mana-infused Cord", "Recipe, Tailoring", 4},
            {279318, "Pattern: Fel Cape", "Recipe, Tailoring", 4},
            {279302, "Pattern: Outlaw's Collar", "Recipe, Leatherworking", 4},



            {279295, "Formula: Torch of Light", "Recipe, Enchanting", 4},
            {279298, "Formula: Totem of Urgency", "Recipe, Enchanting", 4},
            {279301, "Pattern: Elderwild Waistcord", "Recipe, Leatherworking", 4},
            {279304, "Pattern: Eternity Pauldrons", "Recipe, Leatherworking", 4},
            {279307, "Pattern: Wild Leather Armor Kit", "Recipe, Leatherworking", 4},
            {279308, "Plans: Ironwood Blade", "Recipe, Blacksmithing", 4},
            {279309, "Plans: Forest Defender's Axe", "Recipe, Blacksmithing", 4},
            {279310, "Plans: Greenhammer", "Recipe, Blacksmithing", 4},
            {279311, "Plans: Evergreen Shield", "Recipe, Blacksmithing", 4},
            {279314, "Plans: Azerothium Legplates", "Recipe, Blacksmithing", 4},
            {279319, "Pattern: Cloak of Earth and Sky", "Recipe, Tailoring", 4},
            {279321, "Schematic: SAF-T Ultra Precision Scope", "Recipe, Engineering", 4},
            {279322, "Schematic: Hyper Deluxe Sniper Rifle Mk XVII", "Recipe, Engineering", 4},
            {279296, "Formula: Steadfast Libram", "Recipe, Enchanting", 4},
            {279299, "Formula: Idol of Swiftness", "Recipe, Enchanting", 4},
            {279312, "Plans: Depleted Thorium Sabatons", "Recipe, Blacksmithing", 4},
            {279313, "Plans: Heavy Thorium Gauntlets", "Recipe, Blacksmithing", 4},
            {279320, "Pattern: Felblood Soul Bag", "Recipe, Tailoring", 4},
        },
    }

local QUESTS = {










        ["Onyxia's Lair"] = {
            {
                id = 7495,
                name = "Victory for the Alliance",
                level = 60,
                requires = 60,
                faction = "Alliance",
                startsInDungeon = true,
                pickup = "Item start: Head of Onyxia, from Onyxia",
                startItem = {18423, "Head of Onyxia", 1},
                objective = "Take the Head of Onyxia to Highlord Bolvar Fordragon in Stormwind.",
                turnin = "Highlord Bolvar Fordragon, Stormwind Keep, Stormwind",
                turninMap = { mapID = 1453, x = 0.802, y = 0.384, label = "Highlord Bolvar Fordragon \226\128\148 Stormwind Keep, Stormwind", targetName = "Highlord Bolvar Fordragon" },
                rewardItems = {{18406, "Onyxia Blood Talisman", 4}, {18403, "Dragonslayer's Signet", 4}, {18404, "Onyxia Tooth Pendant", 4}},
                rewardChoice = true,
                rewards = "Stormwind +200",
                rewardSummary = "Stormwind +200",
            },
            {
                id = 7490,
                name = "Victory for the Horde",
                level = 60,
                requires = 60,
                faction = "Horde",
                startsInDungeon = true,
                pickup = "Item start: Head of Onyxia, from Onyxia",
                startItem = {18422, "Head of Onyxia", 1},
                objective = "Take the Head of Onyxia to Thrall in Orgrimmar.",
                turnin = "Thrall, Grommash Hold, Orgrimmar",
                turninMap = { mapID = 1454, x = 0.317, y = 0.378, label = "Thrall \226\128\148 Orgrimmar", targetName = "Thrall" },
                rewardItems = {{18406, "Onyxia Blood Talisman", 4}, {18403, "Dragonslayer's Signet", 4}, {18404, "Onyxia Tooth Pendant", 4}},
                rewardChoice = true,
                rewards = "Orgrimmar +200",
                rewardSummary = "Orgrimmar +200",
            },







            {
                id = 7509,
                name = "The Forging of Quel'Serrar",
                level = 60,
                requires = 60,
                faction = "Both",
                classOnly = { "WARRIOR", "PALADIN" },
                pickup = "Lorekeeper Lydros, Athenaeum, Dire Maul",
                objective = "You must get Onyxia to breathe fire on the Unfired Ancient Blade. Once this is done, pick up the now Heated Ancient Blade. Be warned, a Heated Ancient Blade will not remain heated forever - time is of the essence. The last step before returning to me is to slay the beast and drive the Heated Ancient Blade into her corpse. Do this and Quel\'Serrar will be yours.",
                providedItem = {18489, "Unfired Ancient Blade", 1, "Given by Lorekeeper Lydros when you accept the quest"},
                requiredItems = { {18492, "Treated Ancient Blade", 1, "The Heated Ancient Blade, driven into Onyxia's corpse"} },
                turnin = "Lorekeeper Lydros, Athenaeum, Dire Maul",
                note = "Plant the blade near the main tank when Onyxia is at about 10-15% health (tell your raid first): from then you have 25 minutes to drive it into her corpse. After that, return to Lydros at your own pace.",
                rewardItems = {{18348, "Quel'Serrar", 4}},
                rewards = "Quel'Serrar\nShen'dralar +200",
                rewardSummary = "Shen'dralar +200",
                liveXPFallback = 9950,
            },
        },










        ["Hyjal Summit"] = {
            {
                id = 99602,
                name = "The Wild King Must Die",
                level = 60,
                requires = 60,
                faction = "Both",
                startsInDungeon = true,
                pickup = "Jereman, beside Nythus the Dreambound",
                objective = "Kill the Wild King.",




                turnin = "Jereman, beside Nythus the Dreambound",
                turninInDungeon = true,
                rewards = "Big Bauble Bag\nGuardians of Hyjal +200",




                rewardItems = {{294110, "Big Bauble Bag", 4}},
                rewardSummary = "Guardians of Hyjal +200",
            },
        },




        ["Barrow Deeps"] = {




            {
                id = 97252,
                name = "Secret of the Barrow Deeps",
                level = 60,
                requires = 60,
                faction = "Both",
                pickup = "Thera Duskwhisper, Winterspring",
                startMap = { mapID = 1452, x = 0.529, y = 0.404, label = "Thera Duskwhisper — Winterspring", targetName = "Thera Duskwhisper" },
                objective = "Return to Thera Duskwhisper in Winterspring for the Brooch of the Wardens.",
                turnin = "Thera Duskwhisper, Winterspring",
                turninMap = { mapID = 1452, x = 0.529, y = 0.404, label = "Thera Duskwhisper — Winterspring", targetName = "Thera Duskwhisper" },
                rewards = "Brooch of the Wardens",
                rewardItems = {{277136, "Brooch of the Wardens", 2}},
                rewardSummary = "90s",
            },









            {
                id = 97273,
                name = "The Darkened Glaive",
                level = 60,
                requires = 60,
                faction = "Both",
                pickup = "Maerion Thaelemaches, Dae'gun, Mount Hyjal",
                startMap = { mapID = 2482, x = 0.633, y = 0.259, label = "Maerion Thaelemaches — Mount Hyjal", targetName = "Maerion Thaelemaches" },
                objective = "Return to the Barrow Deeps and kill Umbrinoth while wielding the glaive, letting it drink in his power.",
                turnin = "Not known yet",
                note = "Kill Sonya Darkhallow, then resurrect her with a normal Resurrection spell: she opens the way to Umbrinoth. Keep the glaive equipped for the whole fight, his minions too, until the blade tells you it's time.",
                rewards = "Quel'Shalla, the Perfect Darkness",
                rewardItems = {{276786, "Quel'Shalla, the Perfect Darkness", 4}},
            },
            {
                id = 92545,
                name = "Ravenlock's Quest",
                level = 60,
                requires = 60,
                faction = "Both",
                pickup = "Loren Ravenlock, Mount Hyjal",
                startMap = { mapID = 2482, x = 0.685, y = 0.476, label = "Loren Ravenlock \226\128\148 Mount Hyjal", targetName = "Loren Ravenlock" },
                objective = "Step closer to the fire with Loren Ravenlock.",
                turnin = "Loren Ravenlock, Mount Hyjal",
                turninMap = { mapID = 2482, x = 0.685, y = 0.476, label = "Loren Ravenlock \226\128\148 Mount Hyjal", targetName = "Loren Ravenlock" },
                warning = "You need full Tier 1 to activate this quest.",
                rewards = "Ravenlock's War Horn",
                rewardItems = {{286014, "Ravenlock's War Horn", 4}},
            },
            {
                id = 97267,
                name = "Unsullied Owl Statuette",
                level = 60,
                requires = 60,
                faction = "Both",
                startsInDungeon = true,
                pickup = "Item start: Unsullied Owl Statuette, trash in Barrow Deeps",
                startItem = {275985, "Unsullied Owl Statuette", 1},
                objective = "Bring the Unsullied Owl Statuette to someone interested.",
                turnin = "Thera Duskwhisper, Winterspring",
                turninMap = { mapID = 1452, x = 0.529, y = 0.404, label = "Thera Duskwhisper — Winterspring", targetName = "Thera Duskwhisper" },
                rewards = "The Watchers +1500",
                rewardSummary = "The Watchers +1500",
            },








            {
                id = 97235,
                name = "A Ring of Gems",
                level = 60,
                requires = 60,
                faction = "Both",
                pickup = "Nelanna Keeneye, Winterspring",
                startMap = { mapID = 1452, x = 0.528, y = 0.404, label = "Nelanna Keeneye — Winterspring", targetName = "Nelanna Keeneye" },
                objective = "Acquire 8 Enchanted Thorium Bars for Nelanna Keeneye in Winterspring.",
                turnin = "Nelanna Keeneye, Winterspring",
                turninMap = { mapID = 1452, x = 0.528, y = 0.404, label = "Nelanna Keeneye — Winterspring", targetName = "Nelanna Keeneye" },
                warning = "Requires The Watchers - Friendly",
                rewards = "Choose: Initiate's Signet of Ferocity, Initiate's Signet of Brilliance, Initiate's Signet of Resolve or Initiate's Signet of Vigilance",
                rewardItems = {{275968, "Initiate's Signet of Ferocity", 3}, {275969, "Initiate's Signet of Brilliance", 3}, {275970, "Initiate's Signet of Resolve", 3}, {275971, "Initiate's Signet of Vigilance", 3}},
                rewardChoice = true,


                rewardSummary = "",
            },
        },
    }

local ENCOUNTER_ORDER = {
    HYJAL = { "Bandalar", "Old Gloomlurker", "Time-Lost Battalion", "Sylvestris Dusksong", "Anara Chillwind",
        "Elder Minderel", "Tracker Stillwind", "Ancient of Decay", "Gharalis the Abyssal", "Kathris the Haunted",
        "Council of Thorns", "Nythus the Dreambound", "The Wild King" },


    BARROW = { "Chillhowl", "Well of Sorrow", "Amethrax", "Khalith the Dreadspinner", "Elder Tangleclaw",
        "Ravus and Darlissa", "Del'lynar Songwood", "Sonya Darkhallow" },
    ONYXIA = { "Onyxia" },
}
for _, raid in ipairs(RAIDS) do
    local bosses, seen = {}, {}
    local function add(name)
        if seen[name] then return end
        seen[name] = true
        bosses[#bosses+1] = {name=name,npcID=RAID_NPCS[name],loot=LOOT[name] or {}}
    end
    for _, name in ipairs(ENCOUNTER_ORDER[raid.key] or {}) do add(name) end
    for _, name in ipairs(raid.bosses) do add(name) end
    if RAID_TRASH[raid.page] then bosses[#bosses+1]={name="Trash Drops",trash=true,loot=RAID_TRASH[raid.page]} end
    FDJ.DB[raid.page]={level="60",raidPage=true,bosses=bosses,quests=QUESTS[raid.page] or {}}
    FDJ.ORDER[#FDJ.ORDER+1]=raid.page
end
