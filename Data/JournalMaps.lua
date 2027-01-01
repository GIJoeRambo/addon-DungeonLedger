local _, FDJ = ...
FDJ.DUNGEON_MAPS = {









    ["Hyjal Summit"] = {
        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\HyjalSummitMap.blp",                    texBottom = 683 / 1024, label = "Hyjal Summit" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\HyjalSummitUndergroveMap.blp",          texBottom = 683 / 1024, label = "The Undergrove" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\HyjalSummitEmeraldAntechamberMap.blp",  texBottom = 683 / 1024, label = "Emerald Antechamber" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\HyjalSummitDreamboundPinnacleMap.blp",  texBottom = 683 / 1024, label = "Dreambound Pinnacle" },
        },



        transitions = {
            { floor = 1, to = 2, x = 0.563379, y = 0.303527 },
        },
        bosses = {



            { name = "Bandalar", floor = 1, x = 0.411259, y = 0.503633 },



            { name = "Ancient of Decay", floor = 1, x = 0.605244, y = 0.502441 },


            { name = "Time-Lost Battalion", floor = 1, x = 0.757526, y = 0.502085 },



            { name = "Sylvestris Dusksong", floor = 1, x = 0.896348, y = 0.498222 },



            { name = "Old Gloomlurker", floor = 1, x = 0.507325, y = 0.254112 },


            { name = "Anara Chillwind", floor = 1, x = 0.332597, y = 0.701391 },



            { name = "Elder Minderel", floor = 1, x = 0.262191, y = 0.950462 },


            { name = "Tracker Stillwind", floor = 1, x = 0.172709, y = 0.889198 },



            { name = "Gharalis the Abyssal", floor = 2, x = 0.412421, y = 0.393988 },


            { name = "Kathris the Haunted", floor = 2, x = 0.787722, y = 0.758076 },



            { name = "Council of Thorns", floor = 3, x = 0.614808, y = 0.638466 },
            { name = "Nythus the Dreambound", floor = 3, x = 0.545883, y = 0.635841 },



            { name = "The Wild King", floor = 4, x = 0.515369, y = 0.494682 },
        },
    },





    ["Barrow Deeps"] = {
        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BarrowDeepsMap.blp",                 texBottom = 683 / 1024, label = "Barrow Deeps" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BarrowDeepsVordanaarPrisonMap.blp",  texBottom = 683 / 1024, label = "Vor'danaar Prison" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BarrowDeepsShadowExpanseMap.blp",    texBottom = 683 / 1024, label = "The Shadow Expanse" },
        },
        transitions = {
            { floor = 1, to = 2, x = 0.6443, y = 0.4825, tipLineKey = "MAP_BARROW_BROOCH" },
            { floor = 2, to = 3, x = 0.7099, y = 0.4380 },
        },



        bosses = {
            { name = "Chillhowl", floor = 1, x = 0.601276, y = 0.496715 },
            { name = "Khalith the Dreadspinner", floor = 1, x = 0.597533, y = 0.109472 },
            { name = "Amethrax", floor = 1, x = 0.751549, y = 0.477765 },
            { name = "Elder Tangleclaw", floor = 1, x = 0.762666, y = 0.786811 },
            { name = "Well of Sorrow", floor = 1, x = 0.428604, y = 0.293597 },




            { name = "Del'lynar Songwood", floor = 2, x = 0.379777, y = 0.270076 },
            { name = "Ravus and Darlissa", floor = 2, x = 0.370141, y = 0.841967 },




            { name = "Sonya Darkhallow", floor = 3, x = 0.490859, y = 0.591183 },
            { name = "Umbrinoth", floor = 3, x = 0.490929, y = 0.179628 },
        },
    },





    ["Onyxia's Lair"] = {
        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\OnyxiasLairMap.blp", texBottom = 683 / 1024, label = "Onyxia's Lair" },
        },
        entrance = { floor = 1, x = 0.339086, y = 0.203163, angle = 270, labelPos = "bottom" },
        bosses = {
            { name = "Onyxia", floor = 1, x = 0.672769, y = 0.308446 },
        },
    },
    ["Hall of Thanes"] = {
        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\HallOfThanesMap.blp", texBottom = 683 / 1024 } },
        entrance = { floor = 1, x = 0.51097, y = 0.94423, angle = 0 },
        bosses = {
            { name = "Faldrim Anvilmar",   x = 0.509938, y = 0.668222 },
            { name = "Magmatus",           x = 0.748187, y = 0.478138 },
            { name = "Plunder",            x = 0.510886, y = 0.515417 },
            { name = "Durgen Dirgehammer", x = 0.509285, y = 0.170268 },
        },
    },
    ["Ruins of Lordaeron"] = {
        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\RuinsOfLordaeronMap.blp", texBottom = 683 / 1024 } },
        entrance = { floor = 1, x = 0.61236, y = 0.21436, angle = 180 },


        turnins = {
            { npc = "Captain Truman", x = 0.61236, y = 0.27241 },
        },





        bosses = {
            { name = "Witherfang",        x = 0.704829, y = 0.368982 },
            { name = "The Baron",         x = 0.596838, y = 0.712291 },
            { name = "Viktor the Vile",   x = 0.376783, y = 0.665202 },
            { name = "The Abandoned",     x = 0.419389, y = 0.524849 },
            { name = "Bjork",             x = 0.345808, y = 0.220173 },
            { name = "Rath'mael",         x = 0.460353, y = 0.621515 },
            { name = "Lordaeron Captain", x = 0.500562, y = 0.300584 },
        },
    },

    ["City of Dalaran"] = {

        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\DalaranUnderbellyMap.blp", texBottom = 1365 / 2048 },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\DalaranCityMap.blp", texBottom = 1365 / 2048 },
        },

        entrance = { floor = 1, x = 0.19041, y = 0.83865, angle = 0 },
        transitions = {
            { floor = 1, to = 2, x = 0.731439, y = 0.537946 },
            { floor = 2, to = 1, x = 0.517455, y = 0.669036 },
        },

        bosses = {
            { name = "Atrexis the Grave Knight", floor = 1, x = 0.535689, y = 0.505915 },
            { name = "Lyn the Ignored",          floor = 1, x = 0.680595, y = 0.177479 },
            { name = "Mana Devourer",            floor = 2, x = 0.416329, y = 0.730945 },
            { name = "Fel Ancient",              floor = 2, x = 0.513979, y = 0.549342 },
            { name = "Unstable Sentinel",        floor = 2, x = 0.614808, y = 0.413118 },
            { name = "Arcanic Enigma",           floor = 2, x = 0.669341, y = 0.503565 },
            { name = "Arcane Anomaly",           floor = 2, x = 0.527445, y = 0.843839 },
            { name = "Shade of the Archmage",    floor = 2, x = 0.520145, y = 0.240417 },
        },
    },



    ["The Drowned City"] = {

        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\DrownedCityMap.blp", texBottom = 683 / 1024, label = "The Drowned City" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\DrownedCityAtalByzalMap.blp", texBottom = 683 / 1024, label = "Atal'Byzal" },
        },
        entrance = { floor = 1, x = 0.84654, y = 0.52138, angle = 0 },


        transitions = {
            { floor = 1, to = 2, x = 0.561767, y = 0.603615, tipKey = "MAP_SWIM_HERE" },
            { floor = 1, to = 2, x = 0.59015, y = 0.83767, tipKey = "MAP_SWIM_HERE" },


            { floor = 2, to = 1, x = 0.67931, y = 0.11357, labelKey = "MAP_SHARK_EXIT", color = { 1.00, 0.25, 0.20 } },
            { floor = 2, to = 1, x = 0.26214, y = 0.79213, labelKey = "MAP_SAFE_EXIT" },
        },
        bosses = {
            { name = "Zul'Alai",            floor = 1, x = 0.697819, y = 0.572627 },





            { name = "Primeval Elemental",  floor = 2, x = 0.667745, y = 0.550262 },
            { name = "Umbra",               floor = 1, x = 0.545655, y = 0.829822 },
            { name = "\"Pyromancer\" Braxton", floor = 1, x = 0.495953, y = 0.368626 },
            { name = "Var'Taka",            floor = 1, x = 0.514797, y = 0.689692 },
            { name = "Captain Dreadrise",   floor = 1, x = 0.546106, y = 0.344133 },
            { name = "Deathless Marrow",    floor = 1, x = 0.349434, y = 0.536683 },
            { name = "Min'loth the Serpent", floor = 1, x = 0.196965, y = 0.539502 },




            { name = "Gill",                floor = 1, x = 0.446545, y = 0.513436, walk = { 0.4463, 0.5131, 0.4461, 0.4842, 0.4484, 0.4525, 0.4643, 0.4325, 0.4819, 0.4188, 0.5021, 0.4192, 0.5191, 0.4194, 0.5353, 0.4194, 0.5523, 0.4190, 0.5701, 0.4243, 0.5865, 0.4379, 0.6000, 0.4582, 0.6061, 0.4854, 0.6086, 0.5130, 0.6091, 0.5406, 0.6078, 0.5690, 0.6045, 0.5995, 0.5916, 0.6233, 0.5733, 0.6369, 0.5529, 0.6369, 0.5355, 0.6367, 0.5191, 0.6343, 0.5029, 0.6310, 0.4848, 0.6279, 0.4678, 0.6158, 0.4551, 0.5946, 0.4475, 0.5685, 0.4463, 0.5404 } },
        },
    },


    ["Blackmaw Hold"] = {






        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BlackmawHoldGroveMap.blp",          texBottom = 683 / 1024, label = "Blackmaw Grove" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BlackmawHoldFesteringGrottoMap.blp", texBottom = 683 / 1024, label = "Festering Grotto" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BlackmawHoldGroveMap.blp",          texBottom = 683 / 1024, label = "Blackmaw Grove" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BlackmawHoldFallenGroveMap.blp",    texBottom = 683 / 1024, label = "Depths of the Fallen Grove" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BlackmawHoldEldersMap.blp",         texBottom = 683 / 1024, label = "Depths of the Elders" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BlackmawHoldBurrowMap.blp",         texBottom = 683 / 1024, label = "Depths of the Burrow" },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\BlackmawHoldForbiddenMagicMap.blp", texBottom = 683 / 1024, label = "Depths of Forbidden Magic" },
        },

        entrance = { floor = 1, x = 0.18393, y = 0.74077, angle = 90 },




        transitions = {
            { floor = 1, to = 2, x = 0.71074, y = 0.32827 },
            { floor = 1, to = 4, x = 0.777935, y = 0.532236 },
            { floor = 2, to = 3, x = 0.57896, y = 0.79182 },
            { floor = 3, to = 4, x = 0.78726, y = 0.51294 },
            { floor = 4, to = 5, x = 0.31349, y = 0.29876 },
            { floor = 5, to = 6, x = 0.65479, y = 0.67531 },
            { floor = 6, to = 7, x = 0.65174, y = 0.32966 },
        },





        links = {
            { floor = 2, x = 0.79182, y = 0.61407, angle = 107 },
            { floor = 3, x = 0.49312, y = 0.33504, angle = 207 },
            { floor = 4, x = 0.32071, y = 0.90628, angle = 85 },
            { floor = 5, x = 0.84951, y = 0.30171, angle = 127 },
            { floor = 6, x = 0.36349, y = 0.76518, angle = 357 },
        },
        bosses = {
            { name = "Impaan the Imprisoner",  floor = 1, x = 0.424176, y = 0.700679 },
            { name = "Moontouched Wanderer",   floor = 1, x = 0.743205, y = 0.906292 },
            { name = "Bonesnout the Unbroken", floor = 1, x = 0.711854, y = 0.773841 },
            { name = "Mopes",                  floor = 1, x = 0.388408, y = 0.689213 },


            { name = "Withermaw",              floor = 2, x = 0.715173, y = 0.269456 },
            { name = "Tunnelweb Matriarch",    floor = 2, x = 0.661791, y = 0.262891 },


            { name = "Unbound Spirit",         floor = 4, x = 0.585684, y = 0.350858 },


            { name = "Elder Shaman Bloodmane", floor = 5, x = 0.447802, y = 0.363167 },



            { name = "Blackmaw Behemoth",      floor = 6, x = 0.558661, y = 0.347525 },


            { name = "Gortek the Apprentice",  floor = 6, x = 0.545349, y = 0.547442 },


            { name = "Varrox Bleakhoof",       floor = 7, x = 0.638101, y = 0.586847 },
        },
    },


    ["Krol'dok Stronghold"] = {
        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\KroldokMap.blp", texBottom = 683 / 1024 } },
        entrance = { floor = 1, x = 0.20523, y = 0.80755, angle = 180 },


        transitions = {



            { floor = 1, x = 0.567199, y = 0.349007, note = true, icon = "Interface\\AddOns\\DungeonLedger\\Media\\MapGate", bossSize = 0.5, tipKey = "MAP_GATE", tipLineKey = "MAP_GATE_KROLDOK_KEY" },
        },
        bosses = {
            { name = "Slavecrusher Grox",          floor = 1, x = 0.259661, y = 0.769127 },
            { name = "Twilight Commander Zarmok",  floor = 1, x = 0.410507, y = 0.729288 },
            { name = "War Handler Ashka",          floor = 1, x = 0.621641, y = 0.527399 },




            { name = "Nar'gurk",                   floor = 1, x = 0.375316, y = 0.571385 },
            { name = "Bossman Toof",               floor = 1, x = 0.617241, y = 0.432417 },
            { name = "Overlord Mugg",              floor = 1, x = 0.684507, y = 0.204428 },



            { name = "Kroog",                      floor = 1, x = 0.506858, y = 0.386765 },







            { name = "Tunk",                       floor = 1, x = 0.691474, y = 0.493122, npcID = 259256, quest = { 94981, 94974 } },





            { name = "Zalfan Moonshadow",          floor = 1, x = 0.430974, y = 0.495575, npcID = 268423, quest = 96771 },
        },
    },
    ["Alcaz Prison"] = {

        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\AlcazPrisonMap.blp", texBottom = 683 / 1024 },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\AlcazPrisonMap2.blp", texBottom = 683 / 1024 },
        },


        entrance = { floor = 1, x = 0.35308, y = 0.16042, angle = 180, labelPos = "top" },


        transitions = {
            { floor = 1, to = 2, x = 0.33057, y = 0.55257, tipKey = "MAP_WREX_KEYRING" },
        },



        bosses = {
            { name = "Overseer Wrex",          floor = 1, x = 0.642512, y = 0.338681 },
            { name = "The Questioner",         floor = 1, x = 0.247116, y = 0.173262 },
            { name = "Tidemistress Ca'zass",   floor = 1, x = 0.355774, y = 0.714957 },
            { name = "Katerina the Cleaner",   floor = 2, x = 0.390484, y = 0.715281 },
            { name = "Blazeroar",              floor = 2, x = 0.661941, y = 0.714139 },
        },
    },
    ["Shaper's Terrace"] = {
        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\ShapersTerraceMap.blp", texBottom = 683 / 1024 } },




        entrance = { floor = 1, x = 0.23851, y = 0.69361, angle = 0, labelPos = "bottom" },


        bosses = {
            { name = "Titanosaur",            floor = 1, x = 0.083736, y = 0.404657 },
            { name = "Cinder",                floor = 1, x = 0.138986, y = 0.629501 },
            { name = "Vitrix",                floor = 1, x = 0.510561, y = 0.300649 },
            { name = "Izha'Rel and Tor'Rel",  floor = 1, x = 0.645565, y = 0.387238 },
            { name = "Direhorn Matriarch",    floor = 1, x = 0.846182, y = 0.602761 },
            { name = "Thunderhoof",           floor = 1, x = 0.628684, y = 0.736107 },
            { name = "Bolt",                  floor = 1, x = 0.426473, y = 0.702538 },
            { name = "Venomridge",            floor = 1, x = 0.373596, y = 0.624946 },
            { name = "Snowtalon",             floor = 1, x = 0.107501, y = 0.140945 },
            { name = "Nanaya",                floor = 1, x = 0.734309, y = 0.590523 },
        },
    },

    ["Gnomeregan"] = {


        floors = {




















            { uiMapID = 226, tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Gnomeregan1_s1", x0 = 0.7595, y0 = 0.6452, x1 = 0.7934, y1 = 0.6961 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Gnomeregan1_s2", x0 = 0.3333, y0 = 0.5838, x1 = 0.3863, y1 = 0.6872 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Gnomeregan1_s3", x0 = 0.3932, y0 = 0.7035, x1 = 0.4482, y1 = 0.7680 } } },
            { uiMapID = 227, tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan2_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Gnomeregan2_s1", x0 = 0.7435, y0 = 0.4431, x1 = 0.7774, y1 = 0.4940 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Gnomeregan2_s2", x0 = 0.2275, y0 = 0.6587, x1 = 0.2615, y1 = 0.7096 } } },
            { uiMapID = 228, tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan3_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Gnomeregan3_s1", x0 = 0.4172, y0 = 0.8578, x1 = 0.4511, y1 = 0.9087 } } },
            { uiMapID = 229, tiles = "Interface\\WorldMap\\Gnomeregan\\Gnomeregan4_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Gnomeregan4_s1", x0 = 0.2984, y0 = 0.2740, x1 = 0.3323, y1 = 0.3249 } } },
        },
        entrance = { floor = 1, x = 0.64254, y = 0.27836, angle = 0 },

        transitions = {
            { floor = 1, to = 2, x = 0.54559, y = 0.40973, labelKey = "MAP_JUMP_LEVEL" },
            { floor = 1, to = 2, x = 0.48742, y = 0.87788 },




            { floor = 1, to = 2, x = 0.437684, y = 0.752272 },
            { floor = 2, to = 3, x = 0.433767, y = 0.847876 },
            { floor = 3, to = 4, x = 0.492923, y = 0.707544, tipKey = "MAP_ELEVATOR_LEVEL" },
            { floor = 3, to = 4, x = 0.224495, y = 0.521042 },
            { floor = 4, to = 3, x = 0.722166, y = 0.763714, tipKey = "MAP_ELEVATOR_LEVEL" },
        },
        bosses = {
            { name = "Grubbis",               floor = 1, x = 0.776448, y = 0.671127 },
            { name = "Viscous Fallout",       floor = 2, x = 0.760165, y = 0.469604 },
            { name = "Electrocutioner 6000",  floor = 2, x = 0.245374, y = 0.684458 },
            { name = "Crowd Pummeler 9-60",   floor = 3, x = 0.434635, y = 0.883718 },
            { name = "Mekgineer Thermaplugg", floor = 4, x = 0.315125, y = 0.299351 },
        },
    },
    ["Razorfen Kraul"] = {
        floors = { { uiMapID = 301, tiles = "Interface\\WorldMap\\RazorfenKraul\\RazorfenKraul1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\RazorfenKraul1_s1", x0 = 0.2036, y0 = 0.2874, x1 = 0.2375, y1 = 0.3383 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\RazorfenKraul1_s2", x0 = 0.5589, y0 = 0.2874, x1 = 0.5928, y1 = 0.3383 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\RazorfenKraul1_s3", x0 = 0.8593, y0 = 0.3937, x1 = 0.8932, y1 = 0.4446 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\RazorfenKraul1_s4", x0 = 0.7914, y0 = 0.4955, x1 = 0.8253, y1 = 0.5464 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\RazorfenKraul1_s5", x0 = 0.0649, y0 = 0.6602, x1 = 0.0988, y1 = 0.7111 } } } },
        entrance = { floor = 1, x = 0.71487, y = 0.84063, angle = 180 },





        transitions = {
            { floor = 1, x = 0.62616, y = 0.56294, note = true, labelKey = "MAP_RFK_VINE" },
        },
        bosses = {




            { name = "Roogug",                 x = 0.434882, y = 0.580008 },
            { name = "Aggem Thorncurse",       x = 0.808941, y = 0.521645 },
            { name = "Death Speaker Jargba",   x = 0.876997, y = 0.419765 },
            { name = "Earthcaller Halmgar",    x = 0.498826, y = 0.473506 },
            { name = "Overlord Ramtusk",       x = 0.576257, y = 0.313388 },
            { name = "Charlga Razorflank",     x = 0.221799, y = 0.313207 },
            { name = "Agathelos the Raging",  x = 0.082993, y = 0.686818 },
            { name = "Blind Hunter",           x = 0.087099, y = 0.486887 },
        },
    },

    ["Scarlet Monastery: Library"] = {
        floors = { { uiMapID = 303, tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery2_" } },





        entrance = { floor = 1, x = 0.13034, y = 0.24595, angle = 180, labelPos = "bottomleft" },
        bosses = {
            { name = "Houndmaster Loksey", x = 0.302227, y = 0.846325 },
            { name = "Arcanist Doan",      x = 0.835886, y = 0.740838 },
        },
    },


    ["Scarlet Monastery: Armory"] = {
        floors = { { uiMapID = 304, tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery3_" } },
        entrance = { floor = 1, x = 0.61051, y = 0.94505, angle = 0 },
        bosses = {
            { name = "Herod", x = 0.785154, y = 0.118561 },
        },
    },
    ["Scarlet Monastery: Cathedral"] = {
        floors = { { uiMapID = 305, tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery4_" } },
        entrance = { floor = 1, x = 0.61888, y = 0.91512, angle = 0 },
        bosses = {
            { name = "High Inquisitor Fairbanks",  x = 0.555432, y = 0.250616 },
            { name = "Scarlet Commander Mograine", x = 0.490489, y = 0.285123 },
            { name = "High Inquisitor Whitemane",  x = 0.490624, y = 0.165649 },
        },
    },



    ["Razorfen Downs"] = {
        floors = { { uiMapID = 300, tiles = "Interface\\WorldMap\\RazorfenDowns\\RazorfenDowns1_" } },
        entrance = { floor = 1, x = 0.23499, y = 0.18558, angle = 90 },
        bosses = {
            { name = "Tuten'kash",               x = 0.589952, y = 0.342861 },
            { name = "Mordresh Fire Eye",        x = 0.860997, y = 0.467439 },
            { name = "Glutton",                  x = 0.345374, y = 0.664475 },
            { name = "Plaguemaw the Rotting",    x = 0.465480, y = 0.228370 },
            { name = "Amnennar the Coldbringer", x = 0.455229, y = 0.582558 },
        },
    },


    ["Blackrock Depths"] = {
        floors = {
            { uiMapID = 242, tiles = "Interface\\WorldMap\\BlackrockDepths\\BlackrockDepths1_" },


















            { uiMapID = 243, tiles = "Interface\\WorldMap\\BlackrockDepths\\BlackrockDepths2_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackrockDepths2_s1", x0 = 0.3483, y0 = 0.6213, x1 = 0.3822, y1 = 0.6751 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackrockDepths2_s2", x0 = 0.4770, y0 = 0.6033, x1 = 0.5160, y1 = 0.6677 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackrockDepths2_s3", x0 = 0.7834, y0 = 0.0883, x1 = 0.8194, y1 = 0.1467 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackrockDepths2_s4", x0 = 0.8952, y0 = 0.0883, x1 = 0.9311, y1 = 0.1482 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackrockDepths2_s5", x0 = 0.5749, y0 = 0.6228, x1 = 0.6118, y1 = 0.6856 } } },
        },


        entrance = { floor = 1, x = 0.32966, y = 0.79421, angle = 180 },



        spreadPins = true,
        bosses = {
            { name = "High Interrogator Gerstahn", floor = 1, x = 0.474489, y = 0.922211 },
            { name = "Lord Roccor",                floor = 1, x = 0.556679, y = 0.670103 },
            { name = "Houndmaster Grebmar",        floor = 1, x = 0.535839, y = 0.573298 },
            { name = "Bael'Gar",                   floor = 1, x = 0.251195, y = 0.534686 },
            { name = "Lord Incendius",             floor = 1, x = 0.564628, y = 0.311503 },
            { name = "Fineous Darkvire",           floor = 1, x = 0.635228, y = 0.211189 },


            { name = "Gorosh the Dervish",         floor = 1, x = 0.517563, y = 0.620609, group = "ring" },
            { name = "Grizzle",                    floor = 1, x = 0.534702, y = 0.634904, group = "ring" },
            { name = "Eviscerator",                floor = 1, x = 0.534686, y = 0.665378, group = "ring" },
            { name = "Ok'thor the Breaker",        floor = 1, x = 0.517889, y = 0.680074, group = "ring" },
            { name = "Anub'shiah",                 floor = 1, x = 0.501122, y = 0.665202, group = "ring" },
            { name = "Hedrum the Creeper",         floor = 1, x = 0.500754, y = 0.635544, group = "ring" },
            { name = "Pyromancer Loregrain",       floor = 2, x = 0.549868, y = 0.948451 },
            { name = "Warder Stilgiss",            floor = 2, x = 0.602454, y = 0.659797 },



            { name = "Lord Incendius",             floor = 2, x = 0.564061, y = 0.602133 },
            { name = "Fineous Darkvire",           floor = 2, x = 0.613217, y = 0.514293 },
            { name = "General Angerforge",         floor = 2, x = 0.363401, y = 0.823973 },
            { name = "Golem Lord Argelmach",       floor = 2, x = 0.364932, y = 0.651735 },




            { name = "Hurley Blackbreath",         floor = 2, x = 0.470067, y = 0.596843 },
            { name = "Ribbly Screwspigot",         floor = 2, x = 0.483411, y = 0.587388 },
            { name = "Plugger Spazzring",          floor = 2, x = 0.500171, y = 0.611161 },
            { name = "Phalanx",                    floor = 2, x = 0.522278, y = 0.629437 },
            { name = "Ambassador Flamelash",       floor = 2, x = 0.538144, y = 0.485894 },
            { name = "The Seven",                  floor = 2, x = 0.538551, y = 0.247795 },
            { name = "Magmus",                     floor = 2, x = 0.796865, y = 0.118374 },


            { name = "Princess Moira Bronzebeard", floor = 2, x = 0.948608, y = 0.118561 },



            { name = "Emperor Dagran Thaurissan",  floor = 2, x = 0.898672, y = 0.118561 },
        },
        groups = {




            ring = { floor = 1, x = 0.514667, y = 0.638466, nameKey = "MAP_RING_OF_LAW" },
        },
    },
    ["Uldaman"] = {
        floors = {
            { uiMapID = 230, tiles = "Interface\\WorldMap\\Uldaman\\Uldaman1_" },
            { uiMapID = 231, tiles = "Interface\\WorldMap\\Uldaman\\Uldaman2_" },
        },
        entrance = { floor = 1, x = 0.67931, y = 0.72501, angle = 0 },
        bosses = {
            { name = "The Lost Dwarves",     floor = 1, x = 0.584111, y = 0.920181 },
            { name = "Revelosh",             floor = 1, x = 0.534141, y = 0.725727 },
            { name = "Ironaya",              floor = 1, x = 0.372217, y = 0.739302 },




            { name = "Obsidian Sentinel",    floor = 1, x = 0.287132, y = 0.601696 },
            { name = "Ancient Stone Keeper", floor = 1, x = 0.475257, y = 0.440148 },
            { name = "Galgann Firehammer",   floor = 1, x = 0.267743, y = 0.327688 },
            { name = "Grimlok",              floor = 1, x = 0.219479, y = 0.256984 },
            { name = "Archaedas",            floor = 2, x = 0.553397, y = 0.504216 },
        },
    },
    ["Zul'Farrak"] = {

        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\ZulFarrakMap.blp", texBottom = 683 / 1024 } },


        entrance = { floor = 1, x = 0.565036, y = 0.901549, angle = 0 },





        spreadPins = true,
        bosses = {
            { name = "Antu'sul",              x = 0.646172, y = 0.276388 },
            { name = "Witch Doctor Zum'rah",  x = 0.442557, y = 0.176148 },
            { name = "Shadowpriest Sezz'ziz", x = 0.296794, y = 0.174182 },
            { name = "Sergeant Bly",          x = 0.310181, y = 0.160318 },
            { name = "Theka the Martyr",      x = 0.528395, y = 0.269456 },
            { name = "Hydromancer Velratha",  x = 0.289212, y = 0.366304 },
            { name = "Gahz'rilla",            x = 0.312247, y = 0.414725 },
            { name = "Zerillis",              x = 0.548908, y = 0.401235 },
            { name = "Sandarr Dunereaver",    x = 0.524371, y = 0.428604 },
            { name = "Chief Ukorz Sandscalp", x = 0.422246, y = 0.329916 },
            { name = "Ruuzlu",                x = 0.423419, y = 0.329748 },
        },
    },
    ["Scarlet Monastery: Graveyard"] = {
        floors = { { uiMapID = 302, tiles = "Interface\\WorldMap\\ScarletMonastery\\ScarletMonastery1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\ScarletMonastery1_s1", x0 = 0.2285, y0 = 0.5404, x1 = 0.2625, y1 = 0.5913 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\ScarletMonastery1_s2", x0 = 0.7066, y0 = 0.5749, x1 = 0.7405, y1 = 0.6257 } } } },
        entrance = { floor = 1, x = 0.84165, y = 0.83195, angle = 180 },
        bosses = {
            { name = "Interrogator Vishas", x = 0.724529, y = 0.600655 },
            { name = "Bloodmage Thalnos",   x = 0.246923, y = 0.566975 },
            { name = "Azshir the Sleepless", x = 0.279861, y = 0.472194 },
            { name = "Fallen Champion",      x = 0.393122, y = 0.479192 },
            { name = "Ironspine",            x = 0.318824, y = 0.681477 },
        },
    },
    ["Excavation Site: Wetlands"] = {
        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\ExcavationSiteMap.blp", texBottom = 683 / 1024 } },
        entrance = { floor = 1, x = 0.88881, y = 0.25825, angle = 180, labelPos = "top" },




        turnins = {
            { npc = "Ardin Grassman", x = 0.304487, y = 0.675186 },
            { npc = "Daewyn Songblade", x = 0.07486, y = 0.49721 },
        },






        bosses = {
            { name = "Saltspine",       x = 0.550262, y = 0.361568 },
            { name = "Shadetooth",      x = 0.298879, y = 0.494181 },
            { name = "Relic Guardian",  x = 0.357215, y = 0.684877 },
            { name = "Highland Horror", x = 0.082416, y = 0.405895, npcID = 260808, quest = 95646 },
        },
    },
    ["Ragefire Chasm"] = {
        floors = { { uiMapID = 213, tiles = "Interface\\WorldMap\\Ragefire\\Ragefire1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Ragefire1_s1", x0 = 0.510978, y0 = 0.250000, x1 = 0.574850, y1 = 0.345808 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Ragefire1_s2", x0 = 0.364271, y0 = 0.534431, x1 = 0.428144, y1 = 0.630240 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Ragefire1_s3", x0 = 0.670659, y0 = 0.597305, x1 = 0.734531, y1 = 0.693114 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Ragefire1_s4", x0 = 0.308383, y0 = 0.784431, x1 = 0.372255, y1 = 0.880240 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Ragefire1_1.blp", x0 = 0.0150, y0 = 0.0120, x1 = 0.5948, y1 = 0.1497 } } } },
        entrance = { floor = 1, x = 0.61051, y = 0.07557, angle = 200 },
        bosses = {
            { name = "Oggleflint",             x = 0.561173, y = 0.378132 },
            { name = "Taragaman the Hungerer", x = 0.405588, y = 0.570318 },
            { name = "Jergosh the Invoker",    x = 0.340125, y = 0.815564 },
            { name = "Bazzalan",               x = 0.422973, y = 0.842208 },
        },
    },
    ["The Deadmines"] = {















        transitions = {
            { floor = 1, to = 2, x = 0.651423, y = 0.686215 },
        },
        floors = {
            { uiMapID = 291, tiles = "Interface\\WorldMap\\TheDeadmines\\TheDeadmines1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\TheDeadmines1_s1", x0 = 0.3313, y0 = 0.5898, x1 = 0.3653, y1 = 0.6407 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\TheDeadmines1_s2", x0 = 0.4671, y0 = 0.8323, x1 = 0.5230, y1 = 0.8982 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\TheDeadmines1_1.blp", x0 = 0.3194, y0 = 0.0150, x1 = 0.6996, y1 = 0.1347 } } },
            { uiMapID = 292, tiles = "Interface\\WorldMap\\TheDeadmines\\TheDeadmines2_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\TheDeadmines2_s1", x0 = 0.1088, y0 = 0.7365, x1 = 0.1427, y1 = 0.7874 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\TheDeadmines2_s2", x0 = 0.5908, y0 = 0.3428, x1 = 0.6248, y1 = 0.3937 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\TheDeadmines2_s3", x0 = 0.530938, y0 = 0.359281, x1 = 0.658683, y1 = 0.550898, alpha = 1.0 } } },
        },
        entrance = { floor = 1, x = 0.29555, y = 0.13524, angle = -15 },
        spreadSome = true,
        bosses = {
            { name = "Rhahk'Zor",         floor = 1, x = 0.365989, y = 0.610182 },


            { name = "Miner Johnson",     floor = 1, x = 0.523742, y = 0.502311 },
            { name = "Sneed's Shredder",  floor = 1, x = 0.475559, y = 0.865646, spread = true },
            { name = "Sneed",             floor = 1, x = 0.488559, y = 0.865869, spread = true },
            { name = "Gilnid",            floor = 2, x = 0.122334, y = 0.755835 },
            { name = "Mr. Smite",         floor = 2, x = 0.515981, y = 0.170755 },
            { name = "Captain Greenskin", floor = 2, x = 0.575205, y = 0.350486 },
            { name = "Edwin VanCleef",    floor = 2, x = 0.604291, y = 0.455838 },
            { name = "Cookie",            floor = 2, x = 0.665792, y = 0.430508 },
        },
    },
    ["Wailing Caverns"] = {






        floors = { { uiMapID = 279, tiles = "Interface\\WorldMap\\WailingCaverns\\WailingCaverns1_",
            texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\WailingCavernsFull.blp", texRight = 1002 / 1024, texBottom = 668 / 1024 } },
        entrance = { floor = 1, x = 0.46592, y = 0.59015, angle = 200 },







        bosses = {
            { name = "Lady Anacondra",        x = 0.310598, y = 0.430248 },



            { name = "Lady Anacondra",        x = 0.279795, y = 0.328638, alt = true },
            { name = "Lady Anacondra",        x = 0.433373, y = 0.322698, alt = true },
            { name = "Lady Anacondra",        x = 0.471761, y = 0.455825, alt = true },
            { name = "Kresh",                 x = 0.385647, y = 0.350486 },
            { name = "Lord Cobrahn",          x = 0.155649, y = 0.570975 },
            { name = "Lord Pythas",           x = 0.856895, y = 0.289102 },
            { name = "Skum",                  x = 0.927766, y = 0.792928 },
            { name = "Deviate Faerie Dragon", x = 0.580326, y = 0.600776 },
            { name = "Lord Serpentis",        x = 0.615832, y = 0.535412 },
            { name = "Verdan the Everliving", x = 0.545507, y = 0.460105 },
            { name = "Mutanus the Devourer",  x = 0.345464, y = 0.130951 },
        },
    },
    ["Shadowfang Keep"] = {


















        transitions = {
            { floor = 1, to = 2, x = 0.35823, y = 0.67531, dir = "up" },
            { floor = 2, to = 3, x = 0.43029, y = 0.35718, dir = "up" },
            { floor = 3, to = 4, x = 0.43259, y = 0.74484, dir = "up" },
        },
        floors = {
            { uiMapID = 310, tiles = "Interface\\WorldMap\\ShadowfangKeep\\ShadowfangKeep1_",
                texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\ShadowfangKeep1Fresh", texRight = 1002 / 1024, texBottom = 668 / 1024 },








            { uiMapID = 316, tiles = "Interface\\WorldMap\\ShadowfangKeep\\ShadowfangKeep7_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\ShadowfangKeep7_s1", x0 = 0.5539, y0 = 0.7859, x1 = 0.6228, y1 = 0.8937 } } },
            { uiMapID = 313, texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\ShadowfangKeep313Fresh", texRight = 1002 / 1024, texBottom = 668 / 1024 },






            { uiMapID = 315, tiles = "Interface\\WorldMap\\ShadowfangKeep\\ShadowfangKeep6_",
                texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\ShadowfangKeep6Fresh", texRight = 1002 / 1024, texBottom = 668 / 1024 },
        },
        entrance = { floor = 1, x = 0.70596, y = 0.60575, angle = 0 },



        turnins = {
            { npc = "Deathstalker Vincent", floor = 1, x = 0.573036, y = 0.586447 },
        },


        bosses = {
            { name = "Rethilgore",                 floor = 1, x = 0.670258, y = 0.715498 },
            { name = "Fel Steed / Shadow Charger", floor = 1, x = 0.322328, y = 0.595242 },
            { name = "Commander Springvale",       floor = 1, x = 0.279853, y = 0.600776 },
            { name = "Razorclaw the Butcher",      floor = 1, x = 0.327571, y = 0.447566 },
            { name = "Baron Silverlaine",          floor = 1, x = 0.162205, y = 0.807306 },
            { name = "Deathsworn Captain",         floor = 2, x = 0.630524, y = 0.525129 },
            { name = "Odo the Blindwatcher",       floor = 2, x = 0.583902, y = 0.828232 },
            { name = "Fenrus the Devourer",        floor = 3, x = 0.543309, y = 0.538213 },
            { name = "Arugal's Voidwalker",        floor = 3, x = 0.593391, y = 0.538662 },
            { name = "Wolf Master Nandos",         floor = 4, x = 0.590617, y = 0.533316 },
            { name = "Archmage Arugal",            floor = 4, x = 0.625313, y = 0.191509 },
        },
    },
    ["The Stockade"] = {
        floors = { { uiMapID = 225, tiles = "Interface\\WorldMap\\TheStockade\\TheStockade1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\TheStockade1_s1", x0 = 0.7685, y0 = 0.4311, x1 = 0.8024, y1 = 0.4820 } } } },
        entrance = { floor = 1, x = 0.50053, y = 0.81582, angle = 0 },
        bosses = {



            { name = "Targorr the Dread",   x = 0.440389, y = 0.445737 },

            { name = "Targorr the Dread",   x = 0.499519, y = 0.205694, alt = true },
            { name = "Targorr the Dread",   x = 0.310598, y = 0.413986, alt = true },
            { name = "Targorr the Dread",   x = 0.569147, y = 0.544988, alt = true },
            { name = "Kam Deepfury",        x = 0.692154, y = 0.288371 },
            { name = "Hamhock",             x = 0.780567, y = 0.457596 },
            { name = "Bazil Thredd",        x = 0.864106, y = 0.527215 },
            { name = "Dextren Ward",        x = 0.215896, y = 0.261966 },
            { name = "Bruegal Ironknuckle", x = 0.291765, y = 0.444101 },
        },
    },
    ["Blackfathom Deeps"] = {
        transitions = {
            { floor = 1, to = 2, x = 0.61591, y = 0.70006 },



            { floor = 2, to = 3, x = 0.466703, y = 0.774496, labelKey = "MAP_SWIM_LEVEL" },
        },
        floors = {
            { uiMapID = 221, tiles = "Interface\\WorldMap\\BlackFathomDeeps\\BlackFathomDeeps1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps1_s1", x0 = 0.0818, y0 = 0.3728, x1 = 0.1158, y1 = 0.4237 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps1_s2", x0 = 0.3114, y0 = 0.5793, x1 = 0.3453, y1 = 0.6302 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps1_s3", x0 = 0.5289, y0 = 0.5479, x1 = 0.5629, y1 = 0.5988 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps1_1.blp", x0 = 0.2146, y0 = 0.0075, x1 = 0.4391, y1 = 0.1093 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps1_2.blp", x0 = 0.4691, y0 = 0.0075, x1 = 0.8044, y1 = 0.1093 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps1_3.blp", x0 = 0.4242, y0 = 0.0075, x1 = 0.4890, y1 = 0.0719 } } },
            { uiMapID = 222, tiles = "Interface\\WorldMap\\BlackFathomDeeps\\BlackFathomDeeps2_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps2_s1", x0 = 0.5090, y0 = 0.7934, x1 = 0.5429, y1 = 0.8443 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps2_s2", x0 = 0.8263, y0 = 0.8398, x1 = 0.8603, y1 = 0.8907 } } },
            { uiMapID = 223, tiles = "Interface\\WorldMap\\BlackFathomDeeps\\BlackFathomDeeps3_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\BlackFathomDeeps3_s1", x0 = 0.5569, y0 = 0.2799, x1 = 0.5908, y1 = 0.3308 } } },
        },
        entrance = { floor = 1, x = 0.45529, y = 0.08516, angle = -20 },






        bosses = {
            { name = "Ghamoo-ra",            floor = 1, x = 0.325102, y = 0.605119 },
            { name = "Lady Sarevess",        floor = 1, x = 0.110337, y = 0.385565 },
            { name = "Gelihast",             floor = 1, x = 0.540831, y = 0.575703 },
            { name = "Lorgus Jett",          floor = 2, x = 0.325624, y = 0.700121 },


            { name = "Lorgus Jett",          floor = 2, x = 0.385492, y = 0.194853, alt = true },
            { name = "Lorgus Jett",          floor = 2, x = 0.442274, y = 0.231275, alt = true },
            { name = "Baron Aquanis",        floor = 2, x = 0.420724, y = 0.720643, npcID = 12876 },
            { name = "Twilight Lord Kelris", floor = 2, x = 0.525281, y = 0.810465 },
            { name = "Aku'mai",              floor = 2, x = 0.855929, y = 0.860185 },
            { name = "Old Serra'kis",        floor = 3, x = 0.585492, y = 0.290867 },
        },
    },



    ["Dire Maul: North"] = {
        entrance = { floor = 1, x = 0.71762, y = 0.92426, angle = 0 },




        floors = { { uiMapID = 235, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\DireMaul1_s1", x0 = 0.5968, y0 = 0.6586, x1 = 0.6208, y1 = 0.7066 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\DireMaul1_s2", x0 = 0.286427, y0 = 0.215569, x1 = 0.350299, y1 = 0.311377 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\DireMaul1_s3", x0 = 0.286427, y0 = 0.452096, x1 = 0.350299, y1 = 0.547904 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\DireMaul1_s4", x0 = 0.231537, y0 = 0.523952, x1 = 0.295409, y1 = 0.619760 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\DireMaul1_s5", x0 = 0.464072, y0 = 0.733533, x1 = 0.527944, y1 = 0.829341 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\DireMaul1_s6", x0 = 0.661677, y0 = 0.709581, x1 = 0.725549, y1 = 0.805389 } } } },
        bosses = {
            { name = "Guard Mol'dar",          x = 0.695216, y = 0.760259 },
            { name = "Stomper Kreeg",          x = 0.622367, y = 0.647825 },
            { name = "Guard Fengus",           x = 0.494844, y = 0.780676 },
            { name = "Guard Slip'kik",         x = 0.266592, y = 0.571574 },
            { name = "Captain Kromcrush",      x = 0.318265, y = 0.506319 },
            { name = "Cho'Rush the Observer",  x = 0.300704, y = 0.290674 },
            { name = "King Gordok",            x = 0.319706, y = 0.229685 },
        },
    },
    ["Dire Maul: West"] = {
        entrance = { floor = 1, x = 0.93542, y = 0.50703, angle = 180, labelPos = "top" },
        floors = {
            { uiMapID = 236, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul2_" },
            { uiMapID = 237, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul3_" },
            { uiMapID = 238, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul4_" },
        },
        bosses = {
            { name = "Tendris Warpwood",   floor = 1, x = 0.336935, y = 0.536683 },
            { name = "Illyanna Ravenoak",  floor = 1, x = 0.203452, y = 0.776219 },
            { name = "Magister Kalendris", floor = 2, x = 0.338681, y = 0.450331 },
            { name = "Tsu'zee",            floor = 2, x = 0.322539, y = 0.143163 },
            { name = "Immol'thar",         floor = 3, x = 0.349991, y = 0.575589 },
            { name = "Prince Tortheldrin", floor = 3, x = 0.622718, y = 0.231335 },
        },
    },
    ["Dire Maul: East"] = {






        entrance = { floor = 1, x = 0.06941, y = 0.39323, angle = 0 },
        floors = {
            { uiMapID = 239, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul5_" },
            { uiMapID = 240, tiles = "Interface\\WorldMap\\DireMaul\\DireMaul6_" },
        },
        bosses = {
            { name = "Pusillin",              floor = 1, x = 0.761415, y = 0.445408 },
            { name = "Lethtendris",           floor = 1, x = 0.438635, y = 0.481692 },
            { name = "Zevrim Thornhoof",      floor = 2, x = 0.575703, y = 0.743943 },
            { name = "Hydrospawn",            floor = 2, x = 0.536453, y = 0.715281 },
            { name = "Alzzin the Wildshaper", floor = 2, x = 0.566153, y = 0.288821 },
        },
    },
    ["Maraudon"] = {

        entrance = { floor = 1, x = 0.61888, y = 0.28106, angle = 0 },
        entrances = {
            { floor = 1, x = 0.61888, y = 0.28106, angle = 0, labelKey = "MAP_ENTRANCE_ORANGE", color = { 1.00, 0.55, 0.10 } },
            { floor = 1, x = 0.76438, y = 0.65947, angle = 0, labelKey = "MAP_ENTRANCE_PURPLE", color = { 0.78, 0.45, 1.00 } },
        },


        turnins = {
            { npc = "Celebras the Redeemed", floor = 2, x = 0.24595, y = 0.14321 },
        },




        floors = {
            { uiMapID = 280, tiles = "Interface\\WorldMap\\Maraudon\\Maraudon1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Maraudon1_s1", x0 = 0.4740, y0 = 0.4565, x1 = 0.5460, y1 = 0.6093 } } },
            { uiMapID = 281, tiles = "Interface\\WorldMap\\Maraudon\\Maraudon2_" },
        },
        bosses = {
            { name = "Noxxion",               floor = 1, x = 0.362527, y = 0.098353 },
            { name = "Razorlash",             floor = 1, x = 0.166149, y = 0.344534 },
            { name = "Lord Vyletongue",       floor = 1, x = 0.378711, y = 0.704661 },
            { name = "Meshlok the Harvester", floor = 1, x = 0.246699, y = 0.874436 },
            { name = "Celebras the Cursed",   floor = 2, x = 0.245905, y = 0.143276 },
            { name = "Landslide",             floor = 2, x = 0.408574, y = 0.487338 },
            { name = "Tinkerer Gizlock",      floor = 2, x = 0.484591, y = 0.686332 },
            { name = "Rotgrip",               floor = 2, x = 0.413631, y = 0.817353 },
            { name = "Princess Theradras",    floor = 2, x = 0.258893, y = 0.788317 },
        },
    },
    ["Stratholme: Living"] = {
        entrance = { floor = 1, x = 0.67531, y = 0.87788, angle = 0 },
















        floors = { { uiMapID = 317, tiles = "Interface\\WorldMap\\Stratholme\\Stratholme1_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme1_s1", x0 = 0.2664, y0 = 0.3832, x1 = 0.3154, y1 = 0.4506 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme1_s2", x0 = 0.2425, y0 = 0.7260, x1 = 0.2895, y1 = 0.7980 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme1_s3", x0 = 0.4740, y0 = 0.1467, x1 = 0.5170, y1 = 0.2186 } } } },
        bosses = {
            { name = "Skul",                   x = 0.574555, y = 0.652491 },
            { name = "Hearthsinger Forresten", x = 0.605811, y = 0.327688 },
            { name = "The Unforgiven",         x = 0.734656, y = 0.204513 },
            { name = "Timmy the Cruel",        x = 0.386629, y = 0.359388 },
            { name = "Ezra Grimm",             x = 0.558155, y = 0.684252 },
            { name = "Malor the Zealous",      x = 0.297561, y = 0.408768 },
            { name = "Crimson Hammersmith",    x = 0.127027, y = 0.483411 },
            { name = "Cannon Master Willey",   x = 0.042712, y = 0.510561 },
            { name = "Archivist Galford",      x = 0.272982, y = 0.750129 },
            { name = "Balnazzar",              x = 0.204262, y = 0.818903 },
        },
    },
    ["Stratholme: Undead"] = {
        entrance = { floor = 1, x = 0.65857, y = 0.90255, angle = 0 },







        floors = { { uiMapID = 318, tiles = "Interface\\WorldMap\\Stratholme\\Stratholme2_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme2_s1", x0 = 0.3752, y0 = 0.1766, x1 = 0.4072, y1 = 0.2290 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme2_s2", x0 = 0.4381, y0 = 0.1707, x1 = 0.4691, y1 = 0.2246 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme2_s3", x0 = 0.5519, y0 = 0.1272, x1 = 0.5848, y1 = 0.1841 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme2_s4", x0 = 0.6597, y0 = 0.1901, x1 = 0.6916, y1 = 0.2440 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme2_s5", x0 = 0.5569, y0 = 0.4356, x1 = 0.5888, y1 = 0.4895 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Stratholme2_s6", x0 = 0.7275, y0 = 0.4356, x1 = 0.7585, y1 = 0.4910 } } } },
        bosses = {
            { name = "Magistrate Barthilas", x = 0.566364, y = 0.161533 },
            { name = "Stonespine",           x = 0.649789, y = 0.489622 },
            { name = "Nerub'enkan",          x = 0.572763, y = 0.461689 },
            { name = "Baroness Anastari",    x = 0.745571, y = 0.469158 },
            { name = "Black Guard Swordsmith", x = 0.750868, y = 0.516666 },
            { name = "Maleki the Pallid",    x = 0.682238, y = 0.202321 },
            { name = "Ramstein the Gorger",  x = 0.456102, y = 0.198334 },
            { name = "Baron Rivendare",      x = 0.372307, y = 0.199161 },
        },
    },













    ["Scholomance"] = {
        entrance = { floor = 1, x = 0.39091, y = 0.65205, angle = 0 },
        transitions = {
            { floor = 2, to = 3, x = 0.283422, y = 0.327688, tipKey = "MAP_JANDICE" },
            { floor = 2, to = 4, x = 0.399074, y = 0.881267, tipKey = "MAP_RAS_FROSTWHISPER" },
        },
        floors = {
            { uiMapID = 306, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD1_" },
            { uiMapID = 307, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD2_",















                grafts = { { floor = 3, scale = 0.85, from = { 0.6494, 0.4724 }, to = { 0.6467, 0.5399 }, crops = {
                    { 0.6494, 0.3597, 0.7949, 0.5772 }, { 0.7921, 0.3722, 0.9740, 0.5437 },
                    { 0.8424, 0.5521, 0.9292, 0.6023 }, { 0.6858, 0.5688, 0.7697, 0.8448 },
                    { 0.6634, 0.0920, 0.7781, 0.3680 }, { 0.7473, 0.0711, 0.8061, 0.1171 } } },
                    { floor = 3, scale = 0.85, from = { 0.6270, 0.6859 }, to = { 0.7552, 0.7160 }, crops = {
                    { 0.6270, 0.6859, 0.6774, 0.7403 } } },
                    { floor = 2, scale = 1, from = { 0.6352, 0.5198 }, to = { 0.6415, 0.5198 }, crops = {
                    { 0.6352, 0.5198, 0.6407, 0.5599 } } } },



                watermark = { x = 0.603724, y = 0.433243, size = 0.027, alpha = 0.14 } },







            { uiMapID = 308, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD3_",
                grafts = { { floor = 2, scale = 1, from = { 0.645, 0.06 }, to = { 0.645, 0.06 }, crops = {
                    { 0.645, 0.06, 0.995, 0.44 }, { 0.662, 0.44, 0.995, 0.85 } } },
                    { floor = 3, scale = 1, from = { 0.423, 0.358 }, to = { 0.553, 0.318 }, crops = {
                    { 0.423, 0.358, 0.515, 0.418 } } },
                    { floor = 3, scale = 1, from = { 0.42, 0.458 }, to = { 0.575, 0.378 }, crops = {
                    { 0.42, 0.458, 0.49, 0.52 }, { 0.42, 0.52, 0.507, 0.748 } } },
                    { floor = 3, scale = 1, from = { 0.582, 0.683 }, to = { 0.622, 0.683 }, crops = {
                    { 0.582, 0.683, 0.622, 0.742 } } } } },




            { uiMapID = 309, tiles = "Interface\\WorldMap\\ScholomanceOLD\\ScholomanceOLD4_", patches = { { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Scholomance4_s1", x0 = 0.6493, y0 = 0.1155, x1 = 0.6932, y1 = 0.1933 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Scholomance4_s2", x0 = 0.7681, y0 = 0.2604, x1 = 0.8121, y1 = 0.3382 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Scholomance4_s3", x0 = 0.6505, y0 = 0.4453, x1 = 0.6944, y1 = 0.5231 }, { tex = "Interface\\AddOns\\DungeonLedger\\Media\\MapPatches\\Scholomance4_s4", x0 = 0.3807, y0 = 0.7715, x1 = 0.4246, y1 = 0.8494 } } },
        },
        bosses = {
            { name = "Kirtonos the Herald",      floor = 2, x = 0.495287, y = 0.043744 },
            { name = "Marduk Blackpool",         floor = 2, x = 0.444101, y = 0.639847 },
            { name = "Vectus",                   floor = 2, x = 0.482528, y = 0.662531 },
            { name = "Jandice Barov",            floor = 3, x = 0.543035, y = 0.146426 },
            { name = "Rattlegore",               floor = 3, x = 0.313388, y = 0.646471 },
            { name = "Instructor Malicia",       floor = 2, x = 0.707922, y = 0.739276 },
            { name = "Doctor Theolen Krastinov", floor = 2, x = 0.851299, y = 0.531931 },
            { name = "Lorekeeper Polkelt",       floor = 2, x = 0.706996, y = 0.330375 },
            { name = "Ras Frostwhisper",         floor = 4, x = 0.406937, y = 0.884401 },
            { name = "The Ravenian",             floor = 4, x = 0.675541, y = 0.521205 },
            { name = "Lord Alexei Barov",        floor = 4, x = 0.844816, y = 0.308943 },
            { name = "Lady Illucia Barov",       floor = 4, x = 0.670937, y = 0.061587 },
            { name = "Darkmaster Gandling",      floor = 4, x = 0.682908, y = 0.302712 },
        },
    },
    ["Lower Blackrock Spire"] = {


















































        floors = {
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\LowerBlackrockSpireEntrance.blp", texRight = 1002 / 1024, texBottom = 668 / 1024 },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\LowerBlackrockSpire3", texRight = 1002 / 1024, texBottom = 668 / 1024 },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\LowerBlackrockSpire4", texRight = 1002 / 1024, texBottom = 668 / 1024 },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\LowerBlackrockSpireUrok.blp", texRight = 1002 / 1024, texBottom = 668 / 1024 },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\LowerBlackrockSpire5", texRight = 1002 / 1024, texBottom = 668 / 1024 },
            { texture = "Interface\\AddOns\\DungeonLedger\\Media\\Maps\\LowerBlackrockSpire6", texRight = 1002 / 1024, texBottom = 668 / 1024 },
        },
        bosses = {



            { name = "Spirestone Butcher",       floor = 1, x = 0.499317, y = 0.582381 },
            { name = "Spirestone Battle Lord",   floor = 1, x = 0.356029, y = 0.576434 },
            { name = "Spirestone Lord Magus",    floor = 1, x = 0.378363, y = 0.632344 },
            { name = "Highlord Omokk",           floor = 1, x = 0.386629, y = 0.590617 },
            { name = "Shadow Hunter Vosh'gajin", floor = 2, x = 0.553575, y = 0.692944 },
            { name = "War Master Voone",         floor = 3, x = 0.524849, y = 0.545465 },
            { name = "Mor Grayhoof",             floor = 3, x = 0.525029, y = 0.600488 },
            { name = "Mother Smolderweb",        floor = 2, x = 0.621093, y = 0.741758 },
            { name = "Crystal Fang",             floor = 2, x = 0.665202, y = 0.712429 },
            { name = "Urok Doomhowl",            floor = 4, x = 0.454946, y = 0.557899 },
            { name = "Bannok Grimaxe",           floor = 2, x = 0.525357, y = 0.752035 },
            { name = "Burning Felguard",         floor = 1, x = 0.538922, y = 0.407186 },
            { name = "Quartermaster Zigris",     floor = 5, x = 0.539988, y = 0.844724 },
            { name = "Halycon",                  floor = 5, x = 0.379805, y = 0.840669 },
            { name = "Gizrul the Slavener",      floor = 5, x = 0.395112, y = 0.793057 },
            { name = "Ghok Bashguud",            floor = 6, x = 0.358221, y = 0.600039 },
            { name = "Overlord Wyrmthalak",      floor = 6, x = 0.575115, y = 0.600776 },
        },
    },
    ["Upper Blackrock Spire"] = {












        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\UpperBlackrockSpireMap.blp", texBottom = 683 / 1024,
            watermark = { x = 0.532076, y = 0.273166, size = 0.027, alpha = 0.14 } } },
        entrance = { floor = 1, x = 0.18657, y = 0.85541, angle = 0 },






        links = {
            { x = 0.10496, y = 0.60575, to = 2, angle = 90 },



            { x = 0.13574, y = 0.21669, to = 1, angle = 270 },
            { x = 0.12802, y = 0.50657, to = 4, angle = 270, color = { 0.30, 0.60, 1.00 } },
            { x = 0.38874, y = 0.60105, to = 3, angle = 118, color = { 0.30, 0.60, 1.00 } },
        },
        bosses = {
            { name = "Pyroguard Emberseer",     x = 0.131193, y = 0.289621 },
            { name = "Solakar Flamewreath",     x = 0.226704, y = 0.416644 },
            { name = "Jed Runewatcher",         x = 0.479862, y = 0.438287 },
            { name = "Goraluk Anvilcrack",      x = 0.389866, y = 0.447865 },
            { name = "Gyth",                    x = 0.615955, y = 0.394491 },
            { name = "Warchief Rend Blackhand", x = 0.615629, y = 0.433996 },
            { name = "The Beast",               x = 0.794356, y = 0.506141 },


            { name = "Lord Valthalak",          x = 0.765196, y = 0.661514 },
            { name = "General Drakkisath",      x = 0.440776, y = 0.674028 },
        },
    },
    ["Sunken Temple"] = {








        floors = { { texture = "Interface\\AddOns\\DungeonLedger\\Media\\SunkenTempleMap.blp", texBottom = 683 / 1024 } },
        entrance = { floor = 1, x = 0.49957, y = 0.13034, angle = 0 },
        bosses = {
            { name = "Atal'alarion",           x = 0.499465, y = 0.455483 },
            { name = "Avatar of Hakkar",       x = 0.240896, y = 0.453127 },
            { name = "Jammal'an the Prophet",  x = 0.760963, y = 0.454354 },
            { name = "Ogom the Wretched",      x = 0.790427, y = 0.395504 },
            { name = "Dreamscythe & Weaver",   x = 0.500916, y = 0.383169 },
            { name = "Morphaz & Hazzas",       x = 0.498692, y = 0.865869 },
            { name = "Shade of Eranikus",      x = 0.666939, y = 0.873421 },
        },










        markers = {
            { n = 1, x = 0.498524, y = 0.590808, statue = true, titleKey = "ST_STATUE", dirKey = "ST_DIR_S", tipKey = "ST_STATUE_TIP", tipBoss = "Atal'alarion" },
            { n = 2, x = 0.498524, y = 0.309475, statue = true, titleKey = "ST_STATUE", dirKey = "ST_DIR_N", tipKey = "ST_STATUE_TIP", tipBoss = "Atal'alarion" },
            { n = 3, x = 0.420724, y = 0.523414, statue = true, flip = true, titleKey = "ST_STATUE", dirKey = "ST_DIR_SW", tipKey = "ST_STATUE_TIP", tipBoss = "Atal'alarion" },
            { n = 4, x = 0.576338, y = 0.523414, statue = true, titleKey = "ST_STATUE", dirKey = "ST_DIR_SE", tipKey = "ST_STATUE_TIP", tipBoss = "Atal'alarion" },
            { n = 5, x = 0.420724, y = 0.388757, statue = true, flip = true, titleKey = "ST_STATUE", dirKey = "ST_DIR_NW", tipKey = "ST_STATUE_TIP", tipBoss = "Atal'alarion" },
            { n = 6, x = 0.576338, y = 0.388757, statue = true, titleKey = "ST_STATUE", dirKey = "ST_DIR_NE", tipKey = "ST_STATUE_TIP", tipBoss = "Atal'alarion" },
        },
    },
}
