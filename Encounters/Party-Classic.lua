-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Party-Classic", kind = "PARTY",
  name = ru and "Подземелья (Classic)" or "Dungeons (Classic)",
  mapId = {874, 881, 883, 887, 926, 880, 876, 885, 681, 888, 889, 890, 937, 939, 940, 941, 891, 892, 875, 893, 688, 877, 750, 938, 872},
  zone = ru and {"Непроглядная Пучина", "Глубины Черной горы", "Нижняя часть пика Черной горы", "Верхняя часть пика Черной горы", "Мертвые копи", "Забытый город", "Гномреган", "Мародон", "Огненная Пропасть", "Курганы Иглошкурых", "Лабиринты Иглошкурых", "Монастырь Алого ордена", "Некроситет", "Крепость Темного Клыка", "Тюрьма Штормграда", "Стратхольм", "Затонувший храм", "Ульдаман", "Пещеры Стенаний", "Зул'Фаррак", "Пик Черной горы", "Тюрьма", "Храм Атал'Хаккара"} or {"Blackfathom Deeps", "Blackrock Depths", "Lower Blackrock Spire", "Upper Blackrock Spire", "The Deadmines", "Dire Maul", "Gnomeregan", "Maraudon", "Ragefire Chasm", "Razorfen Downs", "Razorfen Kraul", "Scarlet Monastery", "Scholomance", "Shadowfang Keep", "Stormwind Stockade", "Stratholme", "Sunken Temple", "Uldaman", "Wailing Caverns", "Zul'Farrak", "Blackrock Spire", "The Stockade", "The Temple of Atal'Hakkar"},
  subTabs = ru and {"Непроглядная Пучина", "Глубины Черной горы", "Нижняя часть пика Черной горы", "Верхняя часть пика Черной горы", "Мертвые копи", "Забытый город", "Гномреган", "Мародон", "Огненная Пропасть", "Курганы Иглошкурых", "Лабиринты Иглошкурых", "Монастырь Алого ордена", "Некроситет", "Крепость Темного Клыка", "Тюрьма Штормграда", "Стратхольм", "Затонувший храм", "Ульдаман", "Пещеры Стенаний", "Зул'Фаррак"} or {"Blackfathom Deeps", "Blackrock Depths", "Lower Blackrock Spire", "Upper Blackrock Spire", "The Deadmines", "Dire Maul", "Gnomeregan", "Maraudon", "Ragefire Chasm", "Razorfen Downs", "Razorfen Kraul", "Scarlet Monastery", "Scholomance", "Shadowfang Keep", "Stormwind Stockade", "Stratholme", "Sunken Temple", "Uldaman", "Wailing Caverns", "Zul'Farrak"},
  zonesEN = {"Blackfathom Deeps", "Blackrock Depths", "Lower Blackrock Spire", "Upper Blackrock Spire", "The Deadmines", "Dire Maul", "Gnomeregan", "Maraudon", "Ragefire Chasm", "Razorfen Downs", "Razorfen Kraul", "Scarlet Monastery", "Scholomance", "Shadowfang Keep", "Stormwind Stockade", "Stratholme", "Sunken Temple", "Uldaman", "Wailing Caverns", "Zul'Farrak", "Blackrock Spire", "The Stockade", "The Temple of Atal'Hakkar"}, zonesRU = {"Непроглядная Пучина", "Глубины Черной горы", "Нижняя часть пика Черной горы", "Верхняя часть пика Черной горы", "Мертвые копи", "Забытый город", "Гномреган", "Мародон", "Огненная Пропасть", "Курганы Иглошкурых", "Лабиринты Иглошкурых", "Монастырь Алого ордена", "Некроситет", "Крепость Темного Клыка", "Тюрьма Штормграда", "Стратхольм", "Затонувший храм", "Ульдаман", "Пещеры Стенаний", "Зул'Фаррак", "Пик Черной горы", "Тюрьма", "Храм Атал'Хаккара"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("GhamooRa")

L:SetGeneralLocalization({
	name 		= "Ghamoo-Ra"
})

L = DBM:GetModLocalization("LadySerevess")

L:SetGeneralLocalization({
	name 		= "Lady Sarevess"
})

L = DBM:GetModLocalization("Gelihast")

L:SetGeneralLocalization({
	name 		= "Gelihast"
})

L = DBM:GetModLocalization("OldSerrakis")

L:SetGeneralLocalization({
	name 		= "Old Serra'kis"
})

L = DBM:GetModLocalization("TwilightLordKelris")

L:SetGeneralLocalization({
	name 		= "Twilight Lord Kelris"
})

L = DBM:GetModLocalization("Akumai")

L:SetGeneralLocalization({
	name 		= "Aku'mai"
})

L = DBM:GetModLocalization(369)

L:SetGeneralLocalization({
	name 		= "High Interrogator Gerstahn"
})

L = DBM:GetModLocalization(370)

L:SetGeneralLocalization({
	name 		= "Lord Roccor"
})

L = DBM:GetModLocalization(371)

L:SetGeneralLocalization({
	name 		= "Houndmaster Grebmar"
})

L = DBM:GetModLocalization(372)

L:SetGeneralLocalization({
	name 		= "Ring of Law"
})

L = DBM:GetModLocalization(373)

L:SetGeneralLocalization({
	name 		= "Pyromancer Loregrain"
})

L = DBM:GetModLocalization(374)

L:SetGeneralLocalization({
	name 		= "Lord Incendius"
})

L = DBM:GetModLocalization(375)

L:SetGeneralLocalization({
	name 		= "Warden Stilgiss"
})

L = DBM:GetModLocalization(376)

L:SetGeneralLocalization({
	name 		= "Fineous Darkvire"
})

L = DBM:GetModLocalization(377)

L:SetGeneralLocalization({
	name 		= "Bael'Gar"
})

L = DBM:GetModLocalization(378)

L:SetGeneralLocalization({
	name 		= "General Angerforge"
})

L = DBM:GetModLocalization(379)

L:SetGeneralLocalization({
	name 		= "Golem Lord Argelmach"
})

L = DBM:GetModLocalization(380)

L:SetGeneralLocalization({
	name 		= "Hurley Blackbreath"
})

L = DBM:GetModLocalization(381)

L:SetGeneralLocalization({
	name 		= "Phalanx"
})

L = DBM:GetModLocalization(383)

L:SetGeneralLocalization({
	name 		= "Plugger Spazzring"
})

L = DBM:GetModLocalization(384)

L:SetGeneralLocalization({
	name 		= "Ambassador Flamelash"
})

L = DBM:GetModLocalization(385)

L:SetGeneralLocalization({
	name 		= "The Seven"
})

L = DBM:GetModLocalization(386)

L:SetGeneralLocalization({
	name 		= "Magmus"
})

L = DBM:GetModLocalization(387)

L:SetGeneralLocalization({
	name 		= "Emperor Dagran Thaurissan"
})

L = DBM:GetModLocalization(388)

L:SetGeneralLocalization({
	name 		= "Highlord Omokk"
})

L = DBM:GetModLocalization(389)

L:SetGeneralLocalization({
	name 		= "Shadow Hunter Vosh'gajin"
})

L = DBM:GetModLocalization(390)

L:SetGeneralLocalization({
	name 		= "War Master Voone"
})

L = DBM:GetModLocalization(391)

L:SetGeneralLocalization({
	name 		= "Mother Smolderweb"
})

L = DBM:GetModLocalization(392)

L:SetGeneralLocalization({
	name 		= "Urok Doomhowl"
})

L = DBM:GetModLocalization(393)

L:SetGeneralLocalization({
	name 		= "Quartermaster Zigris"
})

L = DBM:GetModLocalization(394)

L:SetGeneralLocalization({
	name 		= "Halycon"
})

L = DBM:GetModLocalization(395)

L:SetGeneralLocalization({
	name 		= "Gizrul"
})

L = DBM:GetModLocalization(396)

L:SetGeneralLocalization({
	name 		= "Overlord Wyrmthalak"
})

L = DBM:GetModLocalization("PyroguardEmberseer")

L:SetGeneralLocalization({
	name 		= "Pyroguard Emberseer"
})

L:SetMiscLocalization({
	Pull		= "%s begins to regain its strength!"
})

L = DBM:GetModLocalization("SolakarFlamewreath")

L:SetGeneralLocalization({
	name 		= "Solakar Flamewreath"
})

L = DBM:GetModLocalization("GoralukAnvilcrack")

L:SetGeneralLocalization({
	name 		= "Goraluk Anvilcrack"
})

L = DBM:GetModLocalization("JedRunewatcher")

L:SetGeneralLocalization({
	name 		= "Jed Runewatcher"
})

L = DBM:GetModLocalization("WarchiefRendBlackhand")

L:SetGeneralLocalization({
	name 		= "Warchief Rend Blackhand"
})

L = DBM:GetModLocalization("TheBeast")

L:SetGeneralLocalization({
	name 		= "The Beast"
})

L = DBM:GetModLocalization("GeneralDrakkisath")

L:SetGeneralLocalization({
	name 		= "General Drakkisath"
})

L = DBM:GetModLocalization("RhahkZor")

L:SetGeneralLocalization({
	name 		= "Rhahk'Zor"
})

L = DBM:GetModLocalization("MinerJohnson")

L:SetGeneralLocalization({
	name 		= "Miner Johnson"
})

L = DBM:GetModLocalization("SneedsShredder")

L:SetGeneralLocalization({
	name 		= "Sneed's Shredder"
})

L = DBM:GetModLocalization("Gilnid")

L:SetGeneralLocalization({
	name 		= "Gilnid"
})

L = DBM:GetModLocalization("MrSmite")

L:SetGeneralLocalization({
	name 		= "Mr. Smite"
})

L = DBM:GetModLocalization("CaptainGreenskin")

L:SetGeneralLocalization({
	name 		= "Captain Greenskin"
})

L = DBM:GetModLocalization("EdwinVanCleef")

L:SetGeneralLocalization({
	name 		= "Edwin Van Cleef"
})

L = DBM:GetModLocalization("Cookie")

L:SetGeneralLocalization({
	name 		= "Cookie"
})

L = DBM:GetModLocalization(402)

L:SetGeneralLocalization({
	name 		= "Zevrim Thornhoof"
})

L = DBM:GetModLocalization(403)

L:SetGeneralLocalization({
	name 		= "Hydrospawn"
})

L = DBM:GetModLocalization(404)

L:SetGeneralLocalization({
	name 		= "Lethtendris"
})

L = DBM:GetModLocalization(405)

L:SetGeneralLocalization({
	name 		= "Alzzin the Wildshaper"
})

L = DBM:GetModLocalization(406)

L:SetGeneralLocalization({
	name 		= "Tendris Warpwood"
})

L = DBM:GetModLocalization(407)

L:SetGeneralLocalization({
	name 		= "Illyanna Ravensoak"
})

L = DBM:GetModLocalization(408)

L:SetGeneralLocalization({
	name 		= "Magister Kalendris"
})

L = DBM:GetModLocalization(409)

L:SetGeneralLocalization({
	name 		= "Immol'thar"
})

L = DBM:GetModLocalization(410)

L:SetGeneralLocalization({
	name 		= "Prince Tortheldrin"
})

L = DBM:GetModLocalization(411)

L:SetGeneralLocalization({
	name 		= "Guard Mol'dar"
})

L = DBM:GetModLocalization(412)

L:SetGeneralLocalization({
	name 		= "Stomper Kreeg"
})

L = DBM:GetModLocalization(413)

L:SetGeneralLocalization({
	name 		= "Guard Fengus"
})

L = DBM:GetModLocalization(414)

L:SetGeneralLocalization({
	name 		= "Guard Slip'kik"
})

L = DBM:GetModLocalization(415)

L:SetGeneralLocalization({
	name 		= "Captain Kromcrush"
})

L = DBM:GetModLocalization(416)

L:SetGeneralLocalization({
	name 		= "Cho'Rush the Observer"
})

L:SetMiscLocalization({
    Defeat	= "The king is dead - OH NOES!  Summon Mizzle da Crafty!  He knows what to do next!"
})

L = DBM:GetModLocalization(417)

L:SetGeneralLocalization({
	name 		= "King Gordok"
})

L = DBM:GetModLocalization(419)

L:SetGeneralLocalization({
	name 		= "Grubbis"
})

L = DBM:GetModLocalization(420)

L:SetGeneralLocalization({
	name 		= "Viscous Fallout"
})

L = DBM:GetModLocalization(421)

L:SetGeneralLocalization({
	name 		= "Electrocutioner 6000"
})

L = DBM:GetModLocalization(418)

L:SetGeneralLocalization({
	name 		= "Crowd Pummeler 9-60"
})

L = DBM:GetModLocalization(422)

L:SetGeneralLocalization({
	name 		= "Mekgineer Thermaplugg"
})

L:SetMiscLocalization({
	YellBomb	= "Explosions! MORE explosions! I got to have more explosions!"
})

L = DBM:GetModLocalization(423)

L:SetGeneralLocalization({
	name 		= "Noxxion"
})

L = DBM:GetModLocalization(424)

L:SetGeneralLocalization({
	name 		= "Razorlash"
})

L = DBM:GetModLocalization(425)

L:SetGeneralLocalization({
	name 		= "Tinkerer Gizlock"
})

L = DBM:GetModLocalization(427)

L:SetGeneralLocalization({
	name 		= "Lord Vyletongue"
})

L = DBM:GetModLocalization(428)

L:SetGeneralLocalization({
	name 		= "Celebras the Cursed"
})

L = DBM:GetModLocalization(429)

L:SetGeneralLocalization({
	name 		= "Landslide"
})

L = DBM:GetModLocalization(430)

L:SetGeneralLocalization({
	name 		= "Rotgrip"
})

L = DBM:GetModLocalization(431)

L:SetGeneralLocalization({
	name 		= "Princess Theradras"
})

L = DBM:GetModLocalization("Oggleflint")

L:SetGeneralLocalization({
	name 		= "Oggleflint"
})

L = DBM:GetModLocalization("Taragaman")

L:SetGeneralLocalization({
	name 		= "Taragaman the Hungerer"
})

L = DBM:GetModLocalization("Jergosh")

L:SetGeneralLocalization({
	name 		= "Jergosh the Invoker"
})

L = DBM:GetModLocalization("Bazzalan")

L:SetGeneralLocalization({
	name 		= "Bazzalan"
})

L = DBM:GetModLocalization("Tutenkash")

L:SetGeneralLocalization({
	name 		= "Tuten'kash"
})

L = DBM:GetModLocalization("MordreshFireEye")

L:SetGeneralLocalization({
	name 		= "Mordress Fire Eye"
})

L = DBM:GetModLocalization("Glutton")

L:SetGeneralLocalization({
	name 		= "Glutton"
})

L = DBM:GetModLocalization("Ragglesnout")

L:SetGeneralLocalization({
	name 		= "Ragglesnout"
})

L = DBM:GetModLocalization("AmnennartheColdbringer")

L:SetGeneralLocalization({
	name 		= "Amnenar the Coldbringer"
})

L = DBM:GetModLocalization("PlaguemawtheRotting")

L:SetGeneralLocalization({
	name 		= "Plaguemaw the Rotting"
})

L = DBM:GetModLocalization("Roogug")

L:SetGeneralLocalization({
	name 		= "Roogug"
})

L = DBM:GetModLocalization("AggemThorncurse")

L:SetGeneralLocalization({
	name 		= "Aggem Thorncurse"
})

L = DBM:GetModLocalization("DeathSpeakerJargba")

L:SetGeneralLocalization({
	name 		= "Death Speaker Jargba"
})

L = DBM:GetModLocalization("OverlordRamtusk")

L:SetGeneralLocalization({
	name 		= "Overload Ramtusk"
})

L = DBM:GetModLocalization("AgathelostheRaging")

L:SetGeneralLocalization({
	name 		= "Agathelos the Raging"
})

L = DBM:GetModLocalization("BlindHunter")

L:SetGeneralLocalization({
	name 		= "Blind Hunter"
})

L = DBM:GetModLocalization("EarthcallerHalmgar")

L:SetGeneralLocalization({
	name 		= "Earthcaller Halmgar"
})

L = DBM:GetModLocalization("CharlgaRazorflank")

L:SetGeneralLocalization({
	name 		= "Charlga Razorflank"
})

L = DBM:GetModLocalization("InterrogatorVishas")

L:SetGeneralLocalization({
	name 		= "Interrogator Vishas"
})

L = DBM:GetModLocalization("BloodmageThalnos")

L:SetGeneralLocalization({
	name 		= "Bloodmage Thalnos"
})

L = DBM:GetModLocalization("HoundmasterLoksey")

L:SetGeneralLocalization({
	name 		= "Houndmaster Loksey"
})

L = DBM:GetModLocalization("ArcanistDoan")

L:SetGeneralLocalization({
	name 		= "Arcanist Doan"
})

L = DBM:GetModLocalization("Herod")

L:SetGeneralLocalization({
	name 		= "Herod"
})

L = DBM:GetModLocalization("Mograine_and_Whitemane")

L:SetGeneralLocalization({
	name 		= "Mograine & Whitemane"
})

L = DBM:GetModLocalization("Fairbanks")

L:SetGeneralLocalization({
	name 		= "High Inquisitor Fairbanks"
})

L = DBM:GetModLocalization("KirtonostheHerald")

L:SetGeneralLocalization({
	name 		= "Kirtonos the Herald"
})

L = DBM:GetModLocalization("JandiceBarov")

L:SetGeneralLocalization({
	name 		= "Jandice Barov"
})

L = DBM:GetModLocalization("Rattlegore")

L:SetGeneralLocalization({
	name 		= "Rattlegore"
})

L = DBM:GetModLocalization("MardukBlackpool")

L:SetGeneralLocalization({
	name 		= "Marduk Blackpool"
})

L = DBM:GetModLocalization("Vectus")

L:SetGeneralLocalization({
	name 		= "Vectus"
})

L = DBM:GetModLocalization("RasFrostwhisper")

L:SetGeneralLocalization({
	name 		= "Ras Frostwhisper"
})

L = DBM:GetModLocalization("InstructorMalicia")

L:SetGeneralLocalization({
	name 		= "Instructor Malicia"
})

L = DBM:GetModLocalization("DoctorTheolenKrastinov")

L:SetGeneralLocalization({
	name 		= "Doctor Theolen Krastinov"
})

L = DBM:GetModLocalization("LorekeeperPolkelt")

L:SetGeneralLocalization({
	name 		= "Lorekeeper Polkelt"
})

L = DBM:GetModLocalization("TheRavenian")

L:SetGeneralLocalization({
	name 		= "The Ravenian"
})

L = DBM:GetModLocalization("LordAlexeiBarov")

L:SetGeneralLocalization({
	name 		= "Lord Alexei Barov"
})

L = DBM:GetModLocalization("LadyIlluciaBarov")

L:SetGeneralLocalization({
	name 		= "Lady Illucia Barov"
})

L = DBM:GetModLocalization("DarkmasterGandling")

L:SetGeneralLocalization({
	name 		= "Darkmaster Gandling"
})

L = DBM:GetModLocalization("Rethilgore")

L:SetGeneralLocalization({
	name 		= "Rethilgore"
})

L = DBM:GetModLocalization("RazorclawtheButcher")

L:SetGeneralLocalization({
	name 		= "Razorclaw the Butcher"
})

L = DBM:GetModLocalization("BaronSilverlaine")

L:SetGeneralLocalization({
	name 		= "Baron Silverlaine"
})

L = DBM:GetModLocalization("CommanderSpringvale")

L:SetGeneralLocalization({
	name 		= "Commander Springvale"
})

L = DBM:GetModLocalization("OdotheBlindwatcher")

L:SetGeneralLocalization({
	name 		= "Odo the Blindwatcher"
})

L = DBM:GetModLocalization("DeathswornCaptain")

L:SetGeneralLocalization({
	name 		= "Deathsworn Captain"
})

L = DBM:GetModLocalization("FenrustheDevourer")

L:SetGeneralLocalization({
	name 		= "Fenrus the Devourer"
})

L = DBM:GetModLocalization("WolfMasterNandos")

L:SetGeneralLocalization({
	name 		= "Wolf Master Nandos"
})

L = DBM:GetModLocalization("ArchmageArugal")

L:SetGeneralLocalization({
	name 		= "Archmage Arugal"
})

L = DBM:GetModLocalization("Targorr")

L:SetGeneralLocalization({
	name 		= "Targorr the Dread"
})

L = DBM:GetModLocalization("KamDeepfury")

L:SetGeneralLocalization({
	name 		= "Kam Deepfury"
})

L = DBM:GetModLocalization("Hamhock")

L:SetGeneralLocalization({
	name 		= "Hamhock"
})

L = DBM:GetModLocalization("BazilThredd")

L:SetGeneralLocalization({
	name 		= "Bazil Thredd"
})

L = DBM:GetModLocalization("DextrenWard")

L:SetGeneralLocalization({
	name 		= "Dextren Ward"
})

L = DBM:GetModLocalization("BruegalIronknuckle")

L:SetGeneralLocalization({
	name 		= "Bruegal Ironknuckle"
})

L = DBM:GetModLocalization(443)

L:SetGeneralLocalization({
	name 		= "Hearthsinger Forresten"
})

L = DBM:GetModLocalization(445)

L:SetGeneralLocalization({
	name 		= "Timmy the Cruel"
})

L = DBM:GetModLocalization(749)

L:SetGeneralLocalization({
	name 		= "Malor the Zealous"
})

L = DBM:GetModLocalization(446)

L:SetGeneralLocalization({
	name 		= "Cannon Master Willey"
})

L = DBM:GetModLocalization(448)

L:SetGeneralLocalization({
	name 		= "Archivist Galford"
})

L = DBM:GetModLocalization(449)

L:SetGeneralLocalization({
	name 		= "Balnazzar"
})

L = DBM:GetModLocalization(450)

L:SetGeneralLocalization({
	name 		= "The Unforgiven"
})

L = DBM:GetModLocalization(451)

L:SetGeneralLocalization({
	name 		= "Baroness Anastari"
})

L = DBM:GetModLocalization(452)

L:SetGeneralLocalization({
	name 		= "Narub'enkan"
})

L = DBM:GetModLocalization(453)

L:SetGeneralLocalization({
	name 		= "Maleki the Pallid"
})

L = DBM:GetModLocalization(454)

L:SetGeneralLocalization({
	name 		= "Magistrate Barthilas"
})

L = DBM:GetModLocalization(455)

L:SetGeneralLocalization({
	name 		= "Ramstein the Gorger"
})

L:SetTimerLocalization({
	TimerGuards	= "Sentries Spawn"
})

L:SetOptionLocalization({
	TimerGuards	= "Upon defeat of boss, show timer for the arrival of Black Guard Sentries"
})

L = DBM:GetModLocalization(456)

L:SetGeneralLocalization({
	name 		= "Baron Rivendare"
})

L = DBM:GetModLocalization(457)

L:SetGeneralLocalization({
	name 		= "Avatar of Hakkar"
})

L = DBM:GetModLocalization(458)

L:SetGeneralLocalization({
	name 		= "Jammal'an the Prophet"
})

L = DBM:GetModLocalization("Dreamscythe")

L:SetGeneralLocalization({
	name 		= "Dreamscythe"
})

L = DBM:GetModLocalization("Weaver")

L:SetGeneralLocalization({
	name 		= "Weaver"
})

L = DBM:GetModLocalization("Morphaz")

L:SetGeneralLocalization({
	name 		= "Morphaz"
})

L = DBM:GetModLocalization("Hazzas")

L:SetGeneralLocalization({
	name 		= "Hazzas"
})

L = DBM:GetModLocalization(463)

L:SetGeneralLocalization({
	name 		= "Shade of Eranikus"
})

L = DBM:GetModLocalization(467)

L:SetGeneralLocalization({
	name 		= "Revelosh"
})

L = DBM:GetModLocalization(468)

L:SetGeneralLocalization({
	name 		= "The Lost Dwarves"
})

L = DBM:GetModLocalization(469)

L:SetGeneralLocalization({
	name 		= "Ironaya"
})

L = DBM:GetModLocalization(748)

L:SetGeneralLocalization({
	name 		= "Obsidian Sentinel"
})

L = DBM:GetModLocalization(470)

L:SetGeneralLocalization({
	name 		= "Ancient Stone Keeper"
})

L = DBM:GetModLocalization(471)

L:SetGeneralLocalization({
	name 		= "Galgann Firehammer"
})

L = DBM:GetModLocalization(472)

L:SetGeneralLocalization({
	name 		= "Grimlok"
})

L = DBM:GetModLocalization(473)

L:SetGeneralLocalization({
	name 		= "Archaedas"
})

L = DBM:GetModLocalization(474)

L:SetGeneralLocalization({
	name 		= "Lady Anacondra"
})

L = DBM:GetModLocalization(476)

L:SetGeneralLocalization({
	name 		= "Lord Pythas"
})

L = DBM:GetModLocalization(475)

L:SetGeneralLocalization({
	name 		= "Lord Cobrahn"
})

L = DBM:GetModLocalization(477)

L:SetGeneralLocalization({
	name 		= "Kresh"
})

L = DBM:GetModLocalization(478)

L:SetGeneralLocalization({
	name 		= "Skum"
})

L = DBM:GetModLocalization(479)

L:SetGeneralLocalization({
	name 		= "Lord Serpentis"
})

L = DBM:GetModLocalization(480)

L:SetGeneralLocalization({
	name 		= "Verdan the Everliving"
})

L = DBM:GetModLocalization(481)

L:SetGeneralLocalization({
	name 		= "Mutanus the Devourer"
})

L = DBM:GetModLocalization("DeviateFaerie")

L:SetGeneralLocalization({
	name 		= "Deviate Faerie Dragon"
})

L = DBM:GetModLocalization(483)

L:SetGeneralLocalization({
	name 		= "Gahz'rilla"
})

L = DBM:GetModLocalization(484)

L:SetGeneralLocalization({
	name 		= "Antu'sul"
})

L = DBM:GetModLocalization(485)

L:SetGeneralLocalization({
	name 		= "Theka the Martyr"
})

L = DBM:GetModLocalization(486)

L:SetGeneralLocalization({
	name 		= "Witch Doctor Zum'rah"
})

L = DBM:GetModLocalization("HydromancerVelrath")

L:SetGeneralLocalization({
	name 		= "Hydromancer Velrath"
})

L = DBM:GetModLocalization(487)

L:SetGeneralLocalization({
	name 		= "Nekrum & Sezz'ziz"
})

L = DBM:GetModLocalization(489)

L:SetGeneralLocalization({
	name 		= "Chief Ukorz Sandscalp"
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end
local L

L = DBM:GetModLocalization("GhamooRa")

L:SetGeneralLocalization({
	name 		= "Гхаму-ра"
})

L = DBM:GetModLocalization("LadySerevess")

L:SetGeneralLocalization({
	name 		= "Леди Саревесс"
})

L = DBM:GetModLocalization("Gelihast")

L:SetGeneralLocalization({
	name 		= "Гелихаст"
})

L = DBM:GetModLocalization("OldSerrakis")

L:SetGeneralLocalization({
	name 		= "Старина Серракис"
})

L = DBM:GetModLocalization("TwilightLordKelris")

L:SetGeneralLocalization({
	name 		= "Повелитель сумрака Келрис"
})

L = DBM:GetModLocalization("Akumai")

L:SetGeneralLocalization({
	name 		= "Аку'май"
})

L = DBM:GetModLocalization(369)

L:SetGeneralLocalization({
	name 		= "Верховный дознаватель Герштан"
})

L = DBM:GetModLocalization(370)

L:SetGeneralLocalization({
	name 		= "Лорд Роккор"
})

L = DBM:GetModLocalization(371)

L:SetGeneralLocalization({
	name 		= "Псарь Гребмар"
})

L = DBM:GetModLocalization(372)

L:SetGeneralLocalization({
	name 		= "Зал Правосудия"
})

L = DBM:GetModLocalization(373)

L:SetGeneralLocalization({
	name 		= "Пироман Зерно Мудрости"
})

L = DBM:GetModLocalization(374)

L:SetGeneralLocalization({
	name 		= "Лорд Опалитель"
})

L = DBM:GetModLocalization(375)

L:SetGeneralLocalization({
	name 		= "Тюремщик Стилгисс"
})

L = DBM:GetModLocalization(376)

L:SetGeneralLocalization({
	name 		= "Точень Темнострой"
})

L = DBM:GetModLocalization(377)

L:SetGeneralLocalization({
	name 		= "Бейл'Гор"
})

L = DBM:GetModLocalization(378)

L:SetGeneralLocalization({
	name 		= "Генерал Кузня Гнева"
})

L = DBM:GetModLocalization(379)

L:SetGeneralLocalization({
	name 		= "Повелитель големов Аргелмах"
})

L = DBM:GetModLocalization(380)

L:SetGeneralLocalization({
	name 		= "Харли Пьянодых"
})

L = DBM:GetModLocalization(381)

L:SetGeneralLocalization({
	name 		= "Фаланкс"
})

L = DBM:GetModLocalization(383)

L:SetGeneralLocalization({
	name 		= "Штоппор Наливалс"
})

L = DBM:GetModLocalization(384)

L:SetGeneralLocalization({
	name 		= "Посол Огнехлыст"
})

L = DBM:GetModLocalization(385)

L:SetGeneralLocalization({
	name 		= "Гробница Семерых"
})

L = DBM:GetModLocalization(386)

L:SetGeneralLocalization({
	name 		= "Магмус"
})

L = DBM:GetModLocalization(387)

L:SetGeneralLocalization({
	name 		= "Император Дагран Тауриссан"
})

L = DBM:GetModLocalization(388)

L:SetGeneralLocalization({
	name 		= "Вождь Омокк"
})

L = DBM:GetModLocalization(389)

L:SetGeneralLocalization({
	name 		= "Темная охотница Вос'гаджин"
})

L = DBM:GetModLocalization(390)

L:SetGeneralLocalization({
	name 		= "Воевода Вун"
})

L = DBM:GetModLocalization(391)

L:SetGeneralLocalization({
	name 		= "Мать Дымная Паутина"
})

L = DBM:GetModLocalization(392)

L:SetGeneralLocalization({
	name 		= "Аррок Смертный Вопль"
})

L = DBM:GetModLocalization(393)

L:SetGeneralLocalization({
	name 		= "Интендант Зигрис"
})

L = DBM:GetModLocalization(394)

L:SetGeneralLocalization({
	name 		= "Халикон"
})

L = DBM:GetModLocalization(395)

L:SetGeneralLocalization({
	name 		= "Гизрул Поработитель"
})

L = DBM:GetModLocalization(396)

L:SetGeneralLocalization({
	name 		= "Властитель Змейталак"
})

L = DBM:GetModLocalization("PyroguardEmberseer")

L:SetGeneralLocalization({
	name 		= "Пиростраж Углевзор"
})

L:SetMiscLocalization({
	Pull		= "%s начинает восстанавливать прежнюю силу!"
})

L = DBM:GetModLocalization("SolakarFlamewreath")

L:SetGeneralLocalization({
	name 		= "Солакар Пламя Гнева"
})

L = DBM:GetModLocalization("GoralukAnvilcrack")

L:SetGeneralLocalization({
	name 		= "Горалук Треснувшая Наковальня"
})

L = DBM:GetModLocalization("JedRunewatcher")

L:SetGeneralLocalization({
	name 		= "Джед Руновед"
})

L = DBM:GetModLocalization("WarchiefRendBlackhand")

L:SetGeneralLocalization({
	name 		= "Вождь Ренд Чернорук"
})

L = DBM:GetModLocalization("TheBeast")

L:SetGeneralLocalization({
	name 		= "Зверь"
})

L = DBM:GetModLocalization("GeneralDrakkisath")

L:SetGeneralLocalization({
	name 		= "Генерал Драккисат"
})

L = DBM:GetModLocalization("RhahkZor")

L:SetGeneralLocalization({
	name 		= "Рак'Зор"
})

L = DBM:GetModLocalization("MinerJohnson")

L:SetGeneralLocalization({
	name 		= "Шахтер Джонсон"
})

L = DBM:GetModLocalization("SneedsShredder")

L:SetGeneralLocalization({
	name 		= "Крошшер Снида"
})

L = DBM:GetModLocalization("Gilnid")

L:SetGeneralLocalization({
	name 		= "Гилнид"
})

L = DBM:GetModLocalization("MrSmite")

L:SetGeneralLocalization({
	name 		= "Мистер Каюк"
})

L = DBM:GetModLocalization("CaptainGreenskin")

L:SetGeneralLocalization({
	name 		= "Капитан Зеленямс"
})

L = DBM:GetModLocalization("EdwinVanCleef")

L:SetGeneralLocalization({
	name 		= "Эдвин ван Клиф"
})

L = DBM:GetModLocalization("Cookie")

L:SetGeneralLocalization({
	name 		= "Пирожок"
})

L = DBM:GetModLocalization(402)

L:SetGeneralLocalization({
	name 		= "Зеврим Терновое Копыто"
})

L = DBM:GetModLocalization(403)

L:SetGeneralLocalization({
	name 		= "Гидротварь"
})

L = DBM:GetModLocalization(404)

L:SetGeneralLocalization({
	name 		= "Лефтендрис"
})

L = DBM:GetModLocalization(405)

L:SetGeneralLocalization({
	name 		= "Алззин Перевертень"
})

L = DBM:GetModLocalization(406)

L:SetGeneralLocalization({
	name 		= "Тендрис Криводрев"
})

L = DBM:GetModLocalization(407)

L:SetGeneralLocalization({
	name 		= "Иллиана Воронья Ольха"
})

L = DBM:GetModLocalization(408)

L:SetGeneralLocalization({
	name 		= "Магистр Календрис"
})

L = DBM:GetModLocalization(409)

L:SetGeneralLocalization({
	name 		= "Бессмер'тер"
})

L = DBM:GetModLocalization(410)

L:SetGeneralLocalization({
	name 		= "Принц Тортелдрин"
})

L = DBM:GetModLocalization(411)

L:SetGeneralLocalization({
	name 		= "Стражник Мол'дар"
})

L = DBM:GetModLocalization(412)

L:SetGeneralLocalization({
	name 		= "Топотун Криг"
})

L = DBM:GetModLocalization(413)

L:SetGeneralLocalization({
	name 		= "Стражник Фенгус"
})

L = DBM:GetModLocalization(414)

L:SetGeneralLocalization({
	name 		= "Стражник Слип'кик"
})

L = DBM:GetModLocalization(415)

L:SetGeneralLocalization({
	name 		= "Капитан Давигром"
})

L = DBM:GetModLocalization(416)

L:SetGeneralLocalization({
	name 		= "Чо'Раш Наблюдатель"
})

L:SetMiscLocalization({
    Defeat	= "Король мертв – О НЕТ! Зови Миззла Хитрюгу! Он знает, что делать!"
})

L = DBM:GetModLocalization(417)

L:SetGeneralLocalization({
	name 		= "Король Гордок"
})

L = DBM:GetModLocalization(419)

L:SetGeneralLocalization({
	name 		= "Грязнюк"
})

L = DBM:GetModLocalization(420)

L:SetGeneralLocalization({
	name 		= "Липкая муть"
})

L = DBM:GetModLocalization(421)

L:SetGeneralLocalization({
	name 		= "Электрошокер 6000"
})

L = DBM:GetModLocalization(418)

L:SetGeneralLocalization({
	name 		= "Толпогон 9-60"
})

L = DBM:GetModLocalization(422)

L:SetGeneralLocalization({
	name 		= "Мекжинер Термоштепсель"
})

L:SetMiscLocalization({
	YellBomb	= "Взрывы! Больше взрывов! Еще больше взрывов!"
})

L = DBM:GetModLocalization(423)

L:SetGeneralLocalization({
	name 		= "Ноксион"
})

L = DBM:GetModLocalization(424)

L:SetGeneralLocalization({
	name 		= "Бритвохлест"
})

L = DBM:GetModLocalization(425)

L:SetGeneralLocalization({
	name 		= "Ремонтник Гизлок"
})

L = DBM:GetModLocalization(427)

L:SetGeneralLocalization({
	name 		= "Лорд Злоязыкий"
})

L = DBM:GetModLocalization(428)

L:SetGeneralLocalization({
	name 		= "Келебрас Проклятый"
})

L = DBM:GetModLocalization(429)

L:SetGeneralLocalization({
	name 		= "Сель"
})

L = DBM:GetModLocalization(430)

L:SetGeneralLocalization({
	name 		= "Гнилопасть"
})

L = DBM:GetModLocalization(431)

L:SetGeneralLocalization({
	name 		= "Принцесса Терадрас"
})

L = DBM:GetModLocalization("Oggleflint")

L:SetGeneralLocalization({
	name 		= "Огглфлинт"
})

L = DBM:GetModLocalization("Taragaman")

L:SetGeneralLocalization({
	name 		= "Тарагаман Ненасытный"
})

L = DBM:GetModLocalization("Jergosh")

L:SetGeneralLocalization({
	name 		= "Жергош Призыватель Духов"
})

L = DBM:GetModLocalization("Bazzalan")

L:SetGeneralLocalization({
	name 		= "Баззалан"
})

L = DBM:GetModLocalization("Tutenkash")

L:SetGeneralLocalization({
	name 		= "Тутен'каш"
})

L = DBM:GetModLocalization("MordreshFireEye")

L:SetGeneralLocalization({
	name 		= "Мордреш Огненный Глаз"
})

L = DBM:GetModLocalization("Glutton")

L:SetGeneralLocalization({
	name 		= "Обжора"
})

L = DBM:GetModLocalization("Ragglesnout")

L:SetGeneralLocalization({
	name 		= "Круглорыл"
})

L = DBM:GetModLocalization("AmnennartheColdbringer")

L:SetGeneralLocalization({
	name 		= "Амненнар Хладовей"
})

L = DBM:GetModLocalization("PlaguemawtheRotting")

L:SetGeneralLocalization({
	name 		= "Чумобрюх Гнилой"
})

L = DBM:GetModLocalization("Roogug")

L:SetGeneralLocalization({
	name 		= "Ругуг"
})

L = DBM:GetModLocalization("AggemThorncurse")

L:SetGeneralLocalization({
	name 		= "Аггем Терновое Проклятие"
})

L = DBM:GetModLocalization("DeathSpeakerJargba")

L:SetGeneralLocalization({
	name 		= "Вестник смерти Джаргба"
})

L = DBM:GetModLocalization("OverlordRamtusk")

L:SetGeneralLocalization({
	name 		= "Властитель Таранный Клык"
})

L = DBM:GetModLocalization("AgathelostheRaging")

L:SetGeneralLocalization({
	name 		= "Агателос Свирепый"
})

L = DBM:GetModLocalization("BlindHunter")

L:SetGeneralLocalization({
	name 		= "Слепой охотник"
})

L = DBM:GetModLocalization("EarthcallerHalmgar")

L:SetGeneralLocalization({
	name 		= "Заклинательница земли Халмгар"
})

L = DBM:GetModLocalization("CharlgaRazorflank")

L:SetGeneralLocalization({
	name 		= "Чарлга Остробок"
})

L = DBM:GetModLocalization("InterrogatorVishas")

L:SetGeneralLocalization({
	name 		= "Дознаватель Вишас"
})

L = DBM:GetModLocalization("BloodmageThalnos")

L:SetGeneralLocalization({
	name 		= "Волшебник Крови Талнос"
})

L = DBM:GetModLocalization("HoundmasterLoksey")

L:SetGeneralLocalization({
	name 		= "Псарь Локси"
})

L = DBM:GetModLocalization("ArcanistDoan")

L:SetGeneralLocalization({
	name 		= "Чародей Доан"
})

L = DBM:GetModLocalization("Herod")

L:SetGeneralLocalization({
	name 		= "Герод"
})

L = DBM:GetModLocalization("Mograine_and_Whitemane")

L:SetGeneralLocalization({
	name 		= "Могрейн и Вайтмейн"
})

L = DBM:GetModLocalization("Fairbanks")

L:SetGeneralLocalization({
	name 		= "Верховный инквизитор Фэйрбанкс"
})

L = DBM:GetModLocalization("KirtonostheHerald")

L:SetGeneralLocalization({
	name 		= "Киртонос Глашатай"
})

L = DBM:GetModLocalization("JandiceBarov")

L:SetGeneralLocalization({
	name 		= "Джандис Барова"
})

L = DBM:GetModLocalization("Rattlegore")

L:SetGeneralLocalization({
	name 		= "Громоклин"
})

L = DBM:GetModLocalization("MardukBlackpool")

L:SetGeneralLocalization({
	name 		= "Мардук Блэкпул"
})

L = DBM:GetModLocalization("Vectus")

L:SetGeneralLocalization({
	name 		= "Вектус"
})

L = DBM:GetModLocalization("RasFrostwhisper")

L:SetGeneralLocalization({
	name 		= "Рас Ледяной Шепот"
})

L = DBM:GetModLocalization("InstructorMalicia")

L:SetGeneralLocalization({
	name 		= "Инструктор Коварница"
})

L = DBM:GetModLocalization("DoctorTheolenKrastinov")

L:SetGeneralLocalization({
	name 		= "Доктор Теолен Крастинов"
})

L = DBM:GetModLocalization("LorekeeperPolkelt")

L:SetGeneralLocalization({
	name 		= "Сказитель Полкелт"
})

L = DBM:GetModLocalization("TheRavenian")

L:SetGeneralLocalization({
	name 		= "Равениан"
})

L = DBM:GetModLocalization("LordAlexeiBarov")

L:SetGeneralLocalization({
	name 		= "Лорд Алексей Баров"
})

L = DBM:GetModLocalization("LadyIlluciaBarov")

L:SetGeneralLocalization({
	name 		= "Леди Иллюсия Барова"
})

L = DBM:GetModLocalization("DarkmasterGandling")

L:SetGeneralLocalization({
	name 		= "Темный магистр Гандлинг"
})

L = DBM:GetModLocalization("Rethilgore")

L:SetGeneralLocalization({
	name 		= "Ретилгор"
})

L = DBM:GetModLocalization("RazorclawtheButcher")

L:SetGeneralLocalization({
	name 		= "Остроклык Мясник"
})

L = DBM:GetModLocalization("BaronSilverlaine")

L:SetGeneralLocalization({
	name 		= "Барон Сребролен"
})

L = DBM:GetModLocalization("CommanderSpringvale")

L:SetGeneralLocalization({
	name 		= "Командир Ручьедол"
})

L = DBM:GetModLocalization("OdotheBlindwatcher")

L:SetGeneralLocalization({
	name 		= "Одо Слепой Страж"
})

L = DBM:GetModLocalization("DeathswornCaptain")

L:SetGeneralLocalization({
	name 		= "Капитан служителей Смерти"
})

L = DBM:GetModLocalization("FenrustheDevourer")

L:SetGeneralLocalization({
	name 		= "Фенрус Пожиратель"
})

L = DBM:GetModLocalization("WolfMasterNandos")

L:SetGeneralLocalization({
	name 		= "Командир воргенов Нандос"
})

L = DBM:GetModLocalization("ArchmageArugal")

L:SetGeneralLocalization({
	name 		= "Верховный маг Аругал"
})

L = DBM:GetModLocalization("Targorr")

L:SetGeneralLocalization({
	name 		= "Таргорр Ужасный"
})

L = DBM:GetModLocalization("KamDeepfury")

L:SetGeneralLocalization({
	name 		= "Кам Гневливый"
})

L = DBM:GetModLocalization("Hamhock")

L:SetGeneralLocalization({
	name 		= "Хрупконог"
})

L = DBM:GetModLocalization("BazilThredd")

L:SetGeneralLocalization({
	name 		= "Базиль Тредд"
})

L = DBM:GetModLocalization("DextrenWard")

L:SetGeneralLocalization({
	name 		= "Декстрен Вард"
})

L = DBM:GetModLocalization("BruegalIronknuckle")

L:SetGeneralLocalization({
	name 		= "Бругал Железный Кулак"
})

L = DBM:GetModLocalization(443)

L:SetGeneralLocalization({
	name 		= "Певчий Форрестен"
})

L = DBM:GetModLocalization(445)

L:SetGeneralLocalization({
	name 		= "Тимми Жестокий"
})

L = DBM:GetModLocalization(749)

L:SetGeneralLocalization({
	name 		= "Малор Ревностный"
})

L = DBM:GetModLocalization(446)

L:SetGeneralLocalization({
	name 		= "Мастер-канонир Вилли"
})

L = DBM:GetModLocalization(448)

L:SetGeneralLocalization({
	name 		= "Архивариус Галфорд"
})

L = DBM:GetModLocalization(449)

L:SetGeneralLocalization({
	name 		= "Балназзар"
})

L = DBM:GetModLocalization(450)

L:SetGeneralLocalization({
	name 		= "Непрощенный"
})

L = DBM:GetModLocalization(451)

L:SetGeneralLocalization({
	name 		= "Баронесса Анастари"
})

L = DBM:GetModLocalization(452)

L:SetGeneralLocalization({
	name 		= "Неруб'энкан"
})

L = DBM:GetModLocalization(453)

L:SetGeneralLocalization({
	name 		= "Малекай Бледный"
})

L = DBM:GetModLocalization(454)

L:SetGeneralLocalization({
	name 		= "Мировой судья Бартилас"
})

L = DBM:GetModLocalization(455)

L:SetGeneralLocalization({
	name 		= "Рамштайн Ненасытный"
})

L:SetTimerLocalization({
	TimerGuards	= "Появление Караульных"
})

L:SetOptionLocalization({
	TimerGuards	= "Показывать таймер до прибытия Караульных Черной Стражи после победы над боссом"
})

L = DBM:GetModLocalization(456)

L:SetGeneralLocalization({
	name 		= "Барон Ривендер"
})

L = DBM:GetModLocalization(457)

L:SetGeneralLocalization({
	name 		= "Аватара Хаккара"
})

L = DBM:GetModLocalization(458)

L:SetGeneralLocalization({
	name 		= "Джаммал'ан Пророк"
})

L = DBM:GetModLocalization("Dreamscythe")

L:SetGeneralLocalization({
	name 		= "Жнец Снов"
})

L = DBM:GetModLocalization("Weaver")

L:SetGeneralLocalization({
	name 		= "Ткачик"
})

L = DBM:GetModLocalization("Morphaz")

L:SetGeneralLocalization({
	name 		= "Морфаз"
})

L = DBM:GetModLocalization("Hazzas")

L:SetGeneralLocalization({
	name 		= "Хаззас"
})

L = DBM:GetModLocalization(463)

L:SetGeneralLocalization({
	name 		= "Тень Эраникуса"
})

L = DBM:GetModLocalization(467)

L:SetGeneralLocalization({
	name 		= "Ревелош"
})

L = DBM:GetModLocalization(468)

L:SetGeneralLocalization({
	name 		= "Потерянные дворфы"
})

L = DBM:GetModLocalization(469)

L:SetGeneralLocalization({
	name 		= "Иронайя"
})

L = DBM:GetModLocalization(748)

L:SetGeneralLocalization({
	name 		= "Обсидиановый часовой"
})

L = DBM:GetModLocalization(470)

L:SetGeneralLocalization({
	name 		= "Древний Хранитель Камня"
})

L = DBM:GetModLocalization(471)

L:SetGeneralLocalization({
	name 		= "Галганн Огнемолот"
})

L = DBM:GetModLocalization(472)

L:SetGeneralLocalization({
	name 		= "Гримлок"
})

L = DBM:GetModLocalization(473)

L:SetGeneralLocalization({
	name 		= "Аркедас"
})

L = DBM:GetModLocalization(474)

L:SetGeneralLocalization({
	name 		= "Повелительница Анакондра"
})

L = DBM:GetModLocalization(476)

L:SetGeneralLocalization({
	name 		= "Лорд Питонас"
})

L = DBM:GetModLocalization(475)

L:SetGeneralLocalization({
	name 		= "Лорд Кобран"
})

L = DBM:GetModLocalization(477)

L:SetGeneralLocalization({
	name 		= "Криг"
})

L = DBM:GetModLocalization(478)

L:SetGeneralLocalization({
	name 		= "Шкам"
})

L = DBM:GetModLocalization(479)

L:SetGeneralLocalization({
	name 		= "Лорд Серпентис"
})

L = DBM:GetModLocalization(480)

L:SetGeneralLocalization({
	name 		= "Вердан Бессмертный"
})

L = DBM:GetModLocalization(481)

L:SetGeneralLocalization({
	name 		= "Мутанус Пожиратель"
})

L = DBM:GetModLocalization("DeviateFaerie")

L:SetGeneralLocalization({
	name 		= "Загадочный волшебный дракон"
})

L = DBM:GetModLocalization(483)

L:SetGeneralLocalization({
	name 		= "Газ'рилла"
})

L = DBM:GetModLocalization(484)

L:SetGeneralLocalization({
	name 		= "Анту'сул"
})

L = DBM:GetModLocalization(485)

L:SetGeneralLocalization({
	name 		= "Тека Мученик"
})

L = DBM:GetModLocalization(486)

L:SetGeneralLocalization({
	name 		= "Знахарь Зум'рах"
})

L = DBM:GetModLocalization("HydromancerVelrath")

L:SetGeneralLocalization({
	name 		= "Гидромант Велрата"
})

L = DBM:GetModLocalization(487)

L:SetGeneralLocalization({
	name 		= "Некрум и Шезз'зиз"
})

L = DBM:GetModLocalization(489)

L:SetGeneralLocalization({
	name 		= "Вождь Укорз Песчаная Плешь"
})
end
loadModule(pack.modId, pack.private)
end

-- Classic.lua
do
local function loadModule(...)
local addon, Classic = ...
local maps = {
	{874},
	{881},
	{883},
	{883},
	{887, 926},
	{880},
	{876},
	{885},
	{681},
	{888},
	{889},
	{890, 937, 939, 940, 941},
	{891},
	{892},
	{875},
	{893},
	{688},
	{877},
	{750, 938},
	{872},
}

function Classic.New(id, tab, instance)
	local mod = DBM:NewMod(id, addon, tab, instance)
	mod:SetRevision("20261220000000")
	mod:SetZone(unpack(maps[tab]))
	return mod
end

function Classic.Track(id, tab, instance, ...)
	local mod = Classic.New(id, tab, instance)
	mod:SetCreatureID(...)
	mod:RegisterCombat("combat")
end
end
loadModule(pack.modId, pack.private)
end

-- BlackfathomDeeps.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New("GhamooRa", 1)

	mod:SetCreatureID(4887)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5568"
	)

	local warningTrample			= mod:NewSpellAnnounce(5568, 2)

	local timerTrampleCD			= mod:NewAITimer(180, 5568, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerTrampleCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5568 then
			warningTrample:Show()
			timerTrampleCD:Start()
		end
	end
end

do
	local mod = Classic.New("LadySerevess", 1)

	mod:SetCreatureID(4831)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 246",
		"SPELL_AURA_APPLIED 246"
	)

	local warningSlow			= mod:NewTargetNoFilterAnnounce(246, 2)

	local timerSlowCD			= mod:NewAITimer(180, 246, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerSlowCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 246 and args:IsSrcTypeHostile() then
			timerSlowCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 246 and args:IsDestTypePlayer() then
			warningSlow:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Gelihast", 1)

	mod:SetCreatureID(6243)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 6533",
		"SPELL_AURA_APPLIED 6533"
	)

	local warningNet			= mod:NewTargetNoFilterAnnounce(6533, 2)

	local timerNetCD			= mod:NewAITimer(180, 6533, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerNetCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6533 then
			timerNetCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6533 then
			warningNet:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("TwilightLordKelris", 1)

	mod:SetCreatureID(4832)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8399",
		"SPELL_AURA_APPLIED 8399"
	)

	local warningSleep			= mod:NewTargetNoFilterAnnounce(8399, 2)

	local timerSleepCD			= mod:NewAITimer(180, 8399, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerSleepCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8399 and args:IsSrcTypeHostile() then
			timerSleepCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8399 and args:IsDestTypePlayer() then
			warningSleep:Show(args.destName)
		end
	end
end

Classic.Track("OldSerrakis", 1, nil, 4830)

do
	local mod = Classic.New("Akumai", 1)

	mod:SetCreatureID(4829)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 3815",
		"SPELL_CAST_SUCCESS 3490"
	)

	local warningPoisonCloud		= mod:NewSpellAnnounce(3815, 4)
	local warningFrenziedRage		= mod:NewSpellAnnounce(3490, 4)

	local timerPoisonCloudCD		= mod:NewAITimer(180, 3815, nil, nil, nil, 3)
	local timerFrenziedRageCD		= mod:NewAITimer(180, 3490, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerPoisonCloudCD:Start(1-delay)
		timerFrenziedRageCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 3490 then
			warningFrenziedRage:Show()
			timerFrenziedRageCD:Start()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 3815 then
			warningPoisonCloud:Show()
			timerPoisonCloudCD:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- BlackrockDepths.lua
do
local function loadModule(...)
local _, Classic = ...

Classic.Track(369, 2, 228, 9018)

Classic.Track(370, 2, 228, 9025)

Classic.Track(371, 2, 228, 9319)

do
	local mod = Classic.New(372, 2, 228)

	mod:SetCreatureID(9028, 9031, 9029, 9030, 9032, 9027)

	mod:SetBossHPInfoToHighest()

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"UNIT_DIED"
	)

	function mod:OnCombatStart()
		self.vb.bossLeft = 1
		self.numBoss = 1
	end

	function mod:UNIT_DIED(args)
		local cid = self:GetCIDFromGUID(args.destGUID)

		if cid == 9028 or cid == 9031 or cid == 9029 or cid == 9030 or cid == 9032 or cid == 9027 then

				DBM:EndCombat(self)

		end
	end
end

Classic.Track(373, 2, 228, 9024)

Classic.Track(374, 2, 228, 9017)

Classic.Track(375, 2, 228, 9041)

Classic.Track(376, 2, 228, 9056)

Classic.Track(377, 2, 228, 9016)

Classic.Track(378, 2, 228, 9033)

Classic.Track(379, 2, 228, 8983)

Classic.Track(380, 2, 228, 9537)

Classic.Track(381, 2, 228, 9502)

Classic.Track(383, 2, 228, 9499)

Classic.Track(384, 2, 228, 9156)

Classic.Track(385, 2, 228, 9035, 9039, 9040, 9037, 9034, 9038, 9036)

Classic.Track(386, 2, 228, 9938)

Classic.Track(387, 2, 228, 9019)
end
loadModule(pack.modId, pack.private)
end

-- LowerBlackrockSpire.lua
do
local function loadModule(...)
local _, Classic = ...

Classic.Track(388, 3, 229, 9196)

Classic.Track(389, 3, 229, 9236)

Classic.Track(390, 3, 229, 9237)

Classic.Track(391, 3, 229, 10596)

Classic.Track(392, 3, 229, 10584)

Classic.Track(393, 3, 229, 9736)

Classic.Track(394, 3, 229, 10220)

Classic.Track(395, 3, 229, 10268)

Classic.Track(396, 3, 229, 9568)
end
loadModule(pack.modId, pack.private)
end

-- UpperBlackrockSpire.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New("PyroguardEmberseer", 4)
	local L		= mod:GetLocalizedStrings()

	mod:SetCreatureID(9816)

	mod:RegisterCombat("combat")

	mod:RegisterEvents(
		"CHAT_MSG_MONSTER_EMOTE"
	)

	local timerCombatStart	= mod:NewCombatTimer(64)

	function mod:CHAT_MSG_MONSTER_EMOTE(msg)
		if msg == L.Pull or msg:find(L.Pull) then
			timerCombatStart:Start()
		end
	end
end

Classic.Track("SolakarFlamewreath", 4, nil, 10264)

Classic.Track("GoralukAnvilcrack", 4, nil, 10899)

Classic.Track("JedRunewatcher", 4, nil, 10509)

do
	local mod = Classic.New("WarchiefRendBlackhand", 4)

	mod:SetCreatureID(10339, 10429)
	mod:SetMainBossID(10429)
	mod:SetModelID(10429)

	mod:RegisterCombat("combat")
end

Classic.Track("TheBeast", 4, nil, 10430)

do
	local mod = Classic.New("GeneralDrakkisath", 4)

	mod:SetCreatureID(10363)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 16805",
		"SPELL_AURA_REMOVED 16805"
	)

	local warnConflagration		= mod:NewTargetNoFilterAnnounce(16805, 2)

	local timerConflagration	= mod:NewTargetTimer(10, 16805, nil, nil, nil, 3)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 16805 then
			warnConflagration:Show(args.destName)
			timerConflagration:Start(args.destName)
		end
	end

	function mod:SPELL_AURA_REMOVED(args)
		if args.spellId == 16805 then
			timerConflagration:Stop(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Deadmines.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New("RhahkZor", 5)

	mod:SetCreatureID(644)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 6304",
		"SPELL_AURA_APPLIED 6304"
	)

	local warningSlam			= mod:NewTargetNoFilterAnnounce(6304, 2)

	local timerSlamCD			= mod:NewAITimer(180, 6304, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerSlamCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6304 then
			timerSlamCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6304 then
			warningSlam:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("MinerJohnson", 5)

	mod:SetCreatureID(3586)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12097",
		"SPELL_AURA_APPLIED 12097"
	)

	local warningPierceArmor			= mod:NewTargetNoFilterAnnounce(12097, 2)

	local timerPierceArmorCD			= mod:NewAITimer(180, 12097, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerPierceArmorCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12097 then
			timerPierceArmorCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12097 then
			warningPierceArmor:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("SneedsShredder", 5)

	mod:SetCreatureID(642, 643)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7399 6713 5141",
		"SPELL_AURA_APPLIED 7399 6713"
	)

	local warningFear			= mod:NewTargetNoFilterAnnounce(7399, 2)
	local warningDisarm			= mod:NewTargetNoFilterAnnounce(6713, 2)
	local warningEjectSneed		= mod:NewSpellAnnounce(5141, 2)

	local timerFearCD			= mod:NewAITimer(180, 7399, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerDisarmCD			= mod:NewAITimer(180, 6713, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerFearCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7399 and args:IsSrcTypeHostile() then
			timerFearCD:Start()
		elseif args.spellId == 6713 and args:IsSrcTypeHostile() then
			timerDisarmCD:Start()
		elseif args.spellId == 5141 then
			warningEjectSneed:Show()
			timerFearCD:Stop()
			timerDisarmCD:Start(1)
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7399 and args:IsDestTypePlayer() then
			warningFear:Show(args.destName)
		elseif args.spellId == 6713 and args:IsDestTypePlayer() then
			warningDisarm:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Gilnid", 5)

	mod:SetCreatureID(1763)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5213",
		"SPELL_AURA_APPLIED 5213"
	)

	local warningMoltenMetal	= mod:NewTargetNoFilterAnnounce(5213, 2)

	local timerMoltenMetalCD	= mod:NewAITimer(180, 5213, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerMoltenMetalCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5213 then
			timerMoltenMetalCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 5213 then
			warningMoltenMetal:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("MrSmite", 5)

	mod:SetCreatureID(646)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 6432",
		"SPELL_AURA_APPLIED 6435 6264"
	)

	local warningSmiteSlam		= mod:NewTargetNoFilterAnnounce(6435, 2)
	local warningNimbleReflexes	= mod:NewTargetNoFilterAnnounce(6264, 2)

	local timerSmiteStomp		= mod:NewBuffFadesTimer(10, 6432, nil, nil, nil, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6432 then
			timerSmiteStomp:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6435 then
			warningSmiteSlam:Show(args.destName)
		elseif args.spellId == 6264 then
			warningNimbleReflexes:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("CaptainGreenskin", 5)

	mod:SetCreatureID(647)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5208",
		"SPELL_AURA_APPLIED 5208"
	)

	local warningPoisonedHarpoon		= mod:NewTargetNoFilterAnnounce(5208, 2, nil, "RemovePoison")

	local timerPoisonedHarpoonCD		= mod:NewAITimer(30, 5208, nil, "RemovePoison", nil, 5, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerPoisonedHarpoonCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5208 then
			timerPoisonedHarpoonCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 5208 then
			warningPoisonedHarpoon:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("EdwinVanCleef", 5)

	mod:SetCreatureID(639)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 5200",
		"SPELL_AURA_APPLIED 3391"
	)

	local warningThrash					= mod:NewSpellAnnounce(3391, 3)
	local warningAllies					= mod:NewSpellAnnounce(5200, 3)

	local timerTrashD					= mod:NewAITimer(180, 3391, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerTrashD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 5200 and self:AntiSpam(3, 1) then
			warningAllies:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 3391 and args:IsDestTypeHostile() then
			warningThrash:Show()
			timerTrashD:Start()
		end
	end
end

do
	local mod = Classic.New("Cookie", 5)

	mod:SetCreatureID(645)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 5174"
	)

	local specWarnHeal			= mod:NewSpecialWarningInterrupt(5174, "HasInterrupt", nil, nil, 1, 2)

	local timerHealCD			= mod:NewAITimer(180, 5174, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerHealCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 5174 then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- DireMaul.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New(402, 6, 230)

	mod:SetCreatureID(11490)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 22651"
	)

	local warnSacrifice				= mod:NewTargetNoFilterAnnounce(22651, 4)

	local yellSacrifice				= mod:NewYell(22651)

	function mod:SacTarget(targetname)
		if not targetname then return end
		warnSacrifice:Show(targetname)
		if targetname == UnitName("player") then
			yellSacrifice:Yell()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 22651 and args:IsSrcTypeHostile() then
			self:BossTargetScanner(args.sourceGUID, "SacTarget", 0.1, 8)
		end
	end
end

Classic.Track(403, 6, 230, 13280)

Classic.Track(404, 6, 230, 14327)

Classic.Track(405, 6, 230, 11492)

Classic.Track(406, 6, 230, 11489)

Classic.Track(407, 6, 230, 11488)

Classic.Track(408, 6, 230, 11487)

Classic.Track(409, 6, 230, 11496)

Classic.Track(410, 6, 230, 11486)

Classic.Track(411, 6, 230, 14326)

Classic.Track(412, 6, 230, 14322)

Classic.Track(413, 6, 230, 14321)

Classic.Track(414, 6, 230, 14323)

Classic.Track(415, 6, 230, 14325)

do
	local mod = Classic.New(416, 6, 230)
	local L		= mod:GetLocalizedStrings()

	mod:SetCreatureID(14324)

	mod:RegisterCombat("combat")
	mod:RegisterKill("yell", L.Defeat)
end

Classic.Track(417, 6, 230, 11501)
end
loadModule(pack.modId, pack.private)
end

-- Gnomeregan.lua
do
local function loadModule(...)
local _, Classic = ...

Classic.Track(419, 7, 231, 7361)

do
	local mod = Classic.New(420, 7, 231)

	mod:SetCreatureID(7079)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 21687"
	)

	local warningToxicVolley			= mod:NewSpellAnnounce(21687, 2, nil, "Healer|RemovePoison")

	local timerToxicVolleyCD			= mod:NewAITimer(180, 21687, nil, nil, nil, 3, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerToxicVolleyCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21687 then
			warningToxicVolley:Show()
			timerToxicVolleyCD:Start()
		end
	end
end

do
	local mod = Classic.New(421, 7, 231)

	mod:SetCreatureID(6235)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 11082 11085",
		"SPELL_CAST_SUCCESS 11084"
	)

	local warningShock				= mod:NewSpellAnnounce(11084, 2, nil, "Tank|Healer")

	local specWarnMegavolt			= mod:NewSpecialWarningInterrupt(11082, "HasInterrupt", nil, nil, 1, 2)
	local specWarnChainBolt			= mod:NewSpecialWarningInterrupt(11085, "HasInterrupt", nil, nil, 1, 2)

	local timerMegavoltCD			= mod:NewAITimer(180, 11082, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerChainBoltCD			= mod:NewAITimer(180, 11085, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerShockCD				= mod:NewAITimer(180, 11084, nil, "Tank|Healer", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerMegavoltCD:Start(1-delay)
		timerChainBoltCD:Start(1-delay)
		timerShockCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 11082 then
			timerMegavoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnMegavolt:Show(args.sourceName)
				specWarnMegavolt:Play("kickcast")
			end
		elseif args.spellId == 11085 then
			timerChainBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainBolt:Show(args.sourceName)
				specWarnChainBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11084 then
			warningShock:Show()
			timerShockCD:Start()
		end
	end
end

do
	local mod = Classic.New(418, 7, 231)

	mod:SetCreatureID(6229)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10887 8374"
	)

	local specWarnCrowdPummel			= mod:NewSpecialWarningSpell(10887, "Melee", nil, nil, 2, 2)

	local timerCrowdPummelCD			= mod:NewAITimer(180, 10887, nil, nil, nil, 2)

	local timerArcingSmashD				= mod:NewAITimer(180, 8374, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerCrowdPummelCD:Start(1-delay)
		timerArcingSmashD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10887 then
			specWarnCrowdPummel:Show()
			specWarnCrowdPummel:Play("carefly")
			timerCrowdPummelCD:Start()
		elseif args.spellId == 8374 then
			timerArcingSmashD:Start()
		end
	end
end

do
	local mod = Classic.New(422, 7, 231)
	local L		= mod:GetLocalizedStrings()

	mod:SetCreatureID(7800)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10101 11130",
		"CHAT_MSG_MONSTER_YELL"
	)

	local warningKnockAway			= mod:NewSpellAnnounce(10101, 2)
	local warningActivateBomb		= mod:NewSpellAnnounce(11511, 2)

	local timerKnockAwayCD			= mod:NewAITimer(180, 10101, nil, nil, nil, 2)
	local timerActivateBomb			= mod:NewNextTimer(30, 11511, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerKnockAwayCD:Start(1-delay)
		timerActivateBomb:Start(-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args:IsSpellID(10101, 11130) then
			warningKnockAway:Show()
			timerKnockAwayCD:Start()
		end
	end

	function mod:CHAT_MSG_MONSTER_YELL(msg)
		if msg == L.YellBomb and self:AntiSpam(3, 1) then
			warningActivateBomb:Show()
			timerActivateBomb:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Maraudon.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New(423, 8, 232)

	mod:SetCreatureID(13282)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10966 21707"
	)

	local warningSpawns					= mod:NewSpellAnnounce(21707, 2)
	local warningUppercut				= mod:NewSpellAnnounce(10966, 2)

	local timerSpawnsCD					= mod:NewAITimer(180, 21707, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerUppercutCD				= mod:NewAITimer(180, 10966, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerSpawnsCD:Start(1-delay)
		timerUppercutCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10966 then
			warningUppercut:Show()
			timerUppercutCD:Start()
		elseif args.spellId == 21707 then
			warningSpawns:Show()
			timerSpawnsCD:Start()
		end
	end
end

Classic.Track(424, 8, 232, 12258)

do
	local mod = Classic.New(425, 8, 232)

	mod:SetCreatureID(13601)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 21833"
	)

	local warningGoblinDragonGun		= mod:NewSpellAnnounce(21833, 2)

	local timerGoblinDragonGunCD		= mod:NewCDTimer(20.7, 21833, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerGoblinDragonGunCD:Start(12.8-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21833 then
			warningGoblinDragonGun:Show()
			timerGoblinDragonGunCD:Start()
		end
	end
end

do
	local mod = Classic.New(427, 8, 232)

	mod:SetCreatureID(12236)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7964"
	)

	local warningSmokeBomb				= mod:NewSpellAnnounce(7964, 2)

	local timerSmokeBombCD				= mod:NewCDTimer(14.6, 7964, nil, nil, nil, 3)

	function mod:OnCombatStart()

	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7964 and args:IsSrcTypeHostile() then
			warningSmokeBomb:Show()
			timerSmokeBombCD:Start()
		end
	end
end

do
	local mod = Classic.New(428, 8, 232)

	mod:SetCreatureID(12225)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 21807",
		"SPELL_CAST_SUCCESS 21968",
		"SPELL_AURA_APPLIED 12747"
	)

	local warningEntanglingRoots		= mod:NewTargetNoFilterAnnounce(12747, 2)
	local warningCorruptForces			= mod:NewSpellAnnounce(21968, 2, nil, false)

	local specWarnWrath					= mod:NewSpecialWarningInterrupt(21807, "HasInterrupt", nil, nil, 1, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 21807 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnWrath:Show(args.sourceName)
				specWarnWrath:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21968 then
			warningCorruptForces:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12747 and args:IsDestTypePlayer() then
			warningEntanglingRoots:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(429, 8, 232)

	mod:SetCreatureID(12203)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 21808",
		"SPELL_CAST_SUCCESS 11130 5568"
	)

	local warningLandSlide				= mod:NewSpellAnnounce(21808, 2)
	local warningKnockAway				= mod:NewSpellAnnounce(11130, 2)
	local warningTrample				= mod:NewSpellAnnounce(5568, 2)

	local timerLandslideCD				= mod:NewAITimer(180, 21808, nil, nil, nil, 1)
	local timerKnockAwayCD				= mod:NewCDTimer(15.9, 11130, nil, nil, nil, 2)
	local timerTrampleCD				= mod:NewCDTimer(13.4, 5568, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerTrampleCD:Start(6-delay)
		timerKnockAwayCD:Start(9-delay)
		timerLandslideCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 21808 then
			warningLandSlide:Show()
			timerLandslideCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11130 then
			warningKnockAway:Show()
			timerKnockAwayCD:Start()
		elseif args.spellId == 5568 and args:IsSrcTypeHostile() then
			warningTrample:Show()
			timerTrampleCD:Start()
		end
	end
end

do
	local mod = Classic.New(430, 8, 232)

	mod:SetCreatureID(13596)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 16495"
	)

	local warningFatalBite				= mod:NewSpellAnnounce(16495, 3)

	local timerFatalBiteCD				= mod:NewAITimer(180, 16495, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerFatalBiteCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 16495 then
			warningFatalBite:Show()
			timerFatalBiteCD:Start()
		end
	end
end

do
	local mod = Classic.New(431, 8, 232)

	mod:SetCreatureID(12201)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 21832",
		"SPELL_CAST_SUCCESS 21869 21909"

	)

	local warningRepulsiveGaze			= mod:NewSpellAnnounce(21869, 2)
	local warningBoulder				= mod:NewSpellAnnounce(21832, 2)
	local warningDustField				= mod:NewSpellAnnounce(21909, 2)

	local specWarnDustField				= mod:NewSpecialWarningRun(21909, "Melee", nil, nil, 4, 2)

	local timerRespulsiveGazeCD			= mod:NewCDTimer(26.8, 21869, nil, nil, nil, 3)
	local timerDustFieldCD				= mod:NewCDTimer(21.9, 21909, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerRespulsiveGazeCD:Start(7-delay)
		timerDustFieldCD:Start(8-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 21832 and args:GetSrcCreatureID() == 12201 then
			warningBoulder:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 21869 then
			warningRepulsiveGaze:Show()
			timerRespulsiveGazeCD:Start()
		elseif args.spellId == 21909 then
			if self.Options.SpecWarn21909run and not self:IsTrivial(60) then
				specWarnDustField:Show()
				specWarnDustField:Play("justrun")
			else
				warningDustField:Show()
			end
			timerDustFieldCD:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- RagefireChasm.lua
do
local function loadModule(...)
local _, Classic = ...

Classic.Track("Oggleflint", 9, nil, 11517)

do
	local mod = Classic.New("Taragaman", 9)

	mod:SetCreatureID(11520)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 18072 11970"
	)

	local warningUppercut			= mod:NewSpellAnnounce(18072, 3, nil, "Tank", 2)
	local warningFireNova			= mod:NewSpellAnnounce(11970, 3)

	local timerUppercutCD			= mod:NewAITimer(180, 18072, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerFireNovaCD			= mod:NewAITimer(180, 11970, nil, nil, nil, 2, nil, DBM_COMMON_L.HEALER_ICON)

	function mod:OnCombatStart(delay)
		timerUppercutCD:Start(1-delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 18072 then
			warningUppercut:Show()
			timerUppercutCD:Start()
		elseif args.spellId == 11970 then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end
end

do
	local mod = Classic.New("Jergosh", 9)

	mod:SetCreatureID(11518)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 18267 20800",
		"SPELL_AURA_APPLIED 18267 20800"
	)

	local warningCurseofWeakness			= mod:NewTargetNoFilterAnnounce(18267, 2)
	local warningImmolate					= mod:NewTargetNoFilterAnnounce(20800, 2, nil, "Healer|RemoveMagic")

	local timerCurseofWeaknessCD			= mod:NewAITimer(180, 18267, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerImmolateCD					= mod:NewAITimer(180, 20800, nil, "Healer|RemoveMagic", nil, 5, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerCurseofWeaknessCD:Start(1-delay)
		timerImmolateCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 18267 then
			timerCurseofWeaknessCD:Start()
		elseif args.spellId == 20800 then
			timerImmolateCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 18267 then
			warningCurseofWeakness:Show(args.destName)
		elseif args.spellId == 20800 then
			warningImmolate:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Bazzalan", 9)

	mod:SetCreatureID(11519)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 744",
		"SPELL_AURA_APPLIED 744"
	)

	local warningDeadlyPoison			= mod:NewTargetNoFilterAnnounce(744, 2, nil, "RemovePoison")

	local timerDeadlyPoisonCD			= mod:NewAITimer(180, 744, nil, "RemovePoison", nil, 5, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerDeadlyPoisonCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 744 and args:IsSrcTypeHostile() then
			timerDeadlyPoisonCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 744 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningDeadlyPoison:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- RazorfenDowns.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New("Tutenkash", 10)

	mod:SetCreatureID(7355)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12255 12252",
		"SPELL_AURA_APPLIED 12255"
	)

	local warningCurseofTut				= mod:NewTargetNoFilterAnnounce(12255, 2, nil, "RemoveCurse")
	local warningWebSpray				= mod:NewSpellAnnounce(12252, 2)

	local timerCurseofTutCD				= mod:NewAITimer(180, 12255, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerWebSprayCD				= mod:NewAITimer(180, 12252, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerCurseofTutCD:Start(1-delay)
		timerWebSprayCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12255 then
			timerCurseofTutCD:Start()
		elseif args.spellId == 12252 then
			warningWebSpray:Show()
			timerWebSprayCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12255 and self:CheckDispelFilter() then
			warningCurseofTut:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("MordreshFireEye", 10)

	mod:SetCreatureID(7357)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12466",
		"SPELL_CAST_SUCCESS 12470"
	)

	local warningFireNova			= mod:NewSpellAnnounce(12470, 2)

	local specWarnFireball			= mod:NewSpecialWarningInterrupt(12466, "HasInterrupt", nil, nil, 1, 2)

	local timerFireballCD			= mod:NewAITimer(180, 12466, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerFireNovaCD			= mod:NewAITimer(180, 12470, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)

	function mod:OnCombatStart(delay)
		timerFireballCD:Start(1-delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12466 and args:IsSrcTypeHostile() then
			timerFireballCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFireball:Show(args.sourceName)
				specWarnFireball:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12470 then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end
end

do
	local mod = Classic.New("Glutton", 10)

	mod:SetCreatureID(8567)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12795"
	)

	local warningEnrage					= mod:NewSpellAnnounce(12795, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12795 and args:IsSrcTypeHostile() then
			warningEnrage:Show()
		end
	end
end

do
	local mod = Classic.New("Ragglesnout", 10)

	mod:SetCreatureID(7354)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12039 7645",
		"SPELL_AURA_APPLIED 7645"
	)

	DBM.MindControl:Register(mod, 7645)
	local warningDominateMind			= mod:NewTargetNoFilterAnnounce(7645, 2)

	local specWarnHeal					= mod:NewSpecialWarningInterrupt(12039, "HasInterrupt", nil, nil, 1, 2)

	local timerHealCD					= mod:NewAITimer(180, 12039, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerDominateMindCD			= mod:NewAITimer(180, 7645, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerHealCD:Start(1-delay)
		timerDominateMindCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12039 and args:IsSrcTypeHostile() then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		elseif args.spellId == 7645 then
			timerDominateMindCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7645 then
			warningDominateMind:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("AmnennartheColdbringer", 10)

	mod:SetCreatureID(7358)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12675",
		"SPELL_CAST_SUCCESS 13009 12642"
	)

	local warningAmnennarsWrath			= mod:NewSpellAnnounce(13009, 2)

	local specWarnFrostbolt				= mod:NewSpecialWarningInterrupt(12675, "HasInterrupt", nil, nil, 1, 2)
	local specWarnFrostSpectres			= mod:NewSpecialWarningSwitch(13322, "-Healer", nil, nil, 1, 2)

	local timerAmnennarsWrathCD			= mod:NewAITimer(180, 13009, nil, nil, nil, 2)
	local timerFrostboltCD				= mod:NewAITimer(180, 12675, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerSummonFrostSpectresCD	= mod:NewAITimer(180, 13322, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerAmnennarsWrathCD:Start(1-delay)
		timerFrostboltCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12675 and args:IsSrcTypeHostile()  then
			timerFrostboltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFrostbolt:Show(args.sourceName)
				specWarnFrostbolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 13009 then
			warningAmnennarsWrath:Show()
			timerAmnennarsWrathCD:Start()
		elseif args.spellId == 12642 then
			specWarnFrostSpectres:Show()
			specWarnFrostSpectres:Play("killmob")
			timerSummonFrostSpectresCD:Start()
		end
	end
end

do
	local mod = Classic.New("PlaguemawtheRotting", 10)

	mod:SetCreatureID(7356)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12946",
		"SPELL_AURA_APPLIED 12946 11442"
	)

	local warningWitheredTouch			= mod:NewTargetNoFilterAnnounce(11442, 2, nil, "RemoveDisease")

	local specWarnPutridStench			= mod:NewSpecialWarningDispel(12946, "RemoveDisease", nil, nil, 1, 2)

	local timerPutridStenchCD			= mod:NewAITimer(180, 12946, nil, nil, nil, 5, nil, DBM_COMMON_L.DISEASE_ICON)

	function mod:OnCombatStart(delay)
		timerPutridStenchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12946 then
			timerPutridStenchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12946 and self:CheckDispelFilter() then
			specWarnPutridStench:Show(args.destName)
			specWarnPutridStench:Play("helpdispel")
		elseif args.spellId == 11442 and self:CheckDispelFilter() then
			warningWitheredTouch:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- RazorfenKraul.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New("Roogug", 11)

	mod:SetCreatureID(6168)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 8270"
	)

	local warningSummonEarthRumbler		= mod:NewSpellAnnounce(8270, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8270 then
			warningSummonEarthRumbler:Show()
		end
	end
end

do
	local mod = Classic.New("AggemThorncurse", 11)

	mod:SetCreatureID(4424)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 14900",
		"SPELL_CAST_SUCCESS 8286"
	)

	local warningSummonBoar		= mod:NewSpellAnnounce(8286, 2)

	local specWarnHeal			= mod:NewSpecialWarningInterrupt(14900, "HasInterrupt", nil, nil, 1, 2)

	local timerSummonBoarCD		= mod:NewAITimer(180, 8286, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerHealCD			= mod:NewAITimer(180, 14900, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart()

	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 14900 and args:IsSrcTypeHostile() then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8286 then
			warningSummonBoar:Show()
			timerSummonBoarCD:Start()
		end
	end
end

do
	local mod = Classic.New("DeathSpeakerJargba", 11)

	mod:SetCreatureID(4428)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 14515",
		"SPELL_CAST_SUCCESS 14515",
		"SPELL_AURA_APPLIED 14515"
	)

	DBM.MindControl:Register(mod, 14515)
	local warningMCCast			= mod:NewCastAnnounce(14515, 3)
	local warningMC				= mod:NewTargetNoFilterAnnounce(14515, 4, nil, false, 2)

	local timerMCCD				= mod:NewAITimer(180, 14515, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)

	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 14515 then
			warningMCCast:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 14515 then
			timerMCCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 14515 then
			warningMC:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("OverlordRamtusk", 11)

	mod:SetCreatureID(4420)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8259"
	)

	local warningWhirlingBarrage		= mod:NewCastAnnounce(8259, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8259 and self:AntiSpam(3, 1) then
			warningWhirlingBarrage:Show()
		end
	end
end

do
	local mod = Classic.New("AgathelostheRaging", 11)

	mod:SetCreatureID(4422)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8269"
	)

	local warningEnrage				= mod:NewTargetNoFilterAnnounce(8269, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8269 and args:IsDestTypeHostile() then
			warningEnrage:Show(args.destName)
		end
	end
end

Classic.Track("BlindHunter", 11, nil, 4425)

do
	local mod = Classic.New("EarthcallerHalmgar", 11)

	mod:SetCreatureID(4842)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 8270"
	)

	local warningSummonEarthRumbler		= mod:NewSpellAnnounce(8270, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8270 then
			warningSummonEarthRumbler:Show()
		end
	end
end

do
	local mod = Classic.New("CharlgaRazorflank", 11)

	mod:SetCreatureID(4421)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8292",
		"SPELL_CAST_SUCCESS 8358",
		"SPELL_AURA_APPLIED 8361"
	)

	local warningPurity				= mod:NewTargetNoFilterAnnounce(8361, 2)
	local warningManaSpike			= mod:NewSpellAnnounce(8358, 2)

	local specWarnChainBolt			= mod:NewSpecialWarningInterrupt(8292, "HasInterrupt", nil, nil, 1, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8292 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainBolt:Show(args.sourceName)
				specWarnChainBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8358 then
			warningManaSpike:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8361 then
			warningPurity:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ScarletMonastery.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New("InterrogatorVishas", 12)

	mod:SetCreatureID(3983)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 9034",
		"SPELL_AURA_APPLIED 9034"
	)

	local warningImmolate				= mod:NewTargetNoFilterAnnounce(9034, 2)

	local timerImmolateCD				= mod:NewAITimer(180, 9034, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerImmolateCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 9034 and args:IsSrcTypeHostile() then
			timerImmolateCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 9034 and args:IsDestTypePlayer() then
			warningImmolate:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("BloodmageThalnos", 12)

	mod:SetCreatureID(4543)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8814",
		"SPELL_CAST_SUCCESS 12470"
	)

	local warningFlameSpike				= mod:NewSpellAnnounce(8814, 2)
	local warningFireNova				= mod:NewSpellAnnounce(12470, 2)

	local timerFlameSpikeCD				= mod:NewAITimer(180, 8814, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)

	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8814 then
			warningFlameSpike:Show()
			timerFlameSpikeCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12470 then
			warningFireNova:Show()
		end
	end
end

do
	local mod = Classic.New("HoundmasterLoksey", 12)

	mod:SetCreatureID(3974)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 6742"
	)

	local warningBloodLust		= mod:NewTargetNoFilterAnnounce(6742, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6742 and args:IsDestTypeHostile() then
			warningBloodLust:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("ArcanistDoan", 12)

	mod:SetCreatureID(6487)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 9435 8988",
		"SPELL_CAST_SUCCESS 9433",
		"SPELL_AURA_APPLIED 13323"
	)

	local warningPolymorph				= mod:NewTargetNoFilterAnnounce(13323, 2)
	local warningSilence				= mod:NewCastAnnounce(8988, 2)
	local warningArcaneExplosion		= mod:NewSpellAnnounce(9433, 2, nil, false, 2)

	local specWarnDetonation			= mod:NewSpecialWarningRun(9435, nil, nil, nil, 4, 2)

	local timerSilenceCD				= mod:NewCDTimer(15.5, 8988, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)

		timerSilenceCD:Start(9.9-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 9435 then
			specWarnDetonation:Show()
			specWarnDetonation:Play("justrun")

		elseif args.spellId == 8988 and args:IsSrcTypeHostile() then
			warningSilence:Show()
			timerSilenceCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 9433 and args:IsSrcTypeHostile()  then
			warningArcaneExplosion:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 13323 and args:IsDestTypePlayer() then
			warningPolymorph:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Herod", 12)

	mod:SetCreatureID(3975)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8989 8269"
	)

	local warningEnrage					= mod:NewTargetNoFilterAnnounce(8269, 2)

	local specWarnWhirlwind				= mod:NewSpecialWarningRun(8989, nil, nil, nil, 4, 2)

	local timerWhirlwindCD				= mod:NewCDTimer(18, 8989, nil, nil, nil, 4, nil, DBM_COMMON_L.DEADLY_ICON)

	function mod:OnCombatStart(delay)
		timerWhirlwindCD:Start(10.5-delay)
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8269 and args:IsDestTypeHostile() then
			specWarnWhirlwind:Show()
			specWarnWhirlwind:Play("justrun")
			timerWhirlwindCD:Start()
		elseif args.spellId == 8269 and args:IsDestTypeHostile() then
			warningEnrage:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("Mograine_and_Whitemane", 12)

	mod:SetCreatureID(3977, 3976, 99999)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12039",
		"SPELL_CAST_SUCCESS 9256",
		"UNIT_DIED"
	)

	local warnDeepSleep				= mod:NewSpellAnnounce(9256, 2)

	local specWarnHeal				= mod:NewSpecialWarningInterrupt(12039, "HasInterrupt", nil, nil, 1, 2)

	local timerDeepSleep			= mod:NewBuffFadesTimer(10, 9256, nil, nil, nil, 6)

	function mod:OnCombatStart(delay)
		self:SetStage(1)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12039 and args:IsSrcTypeHostile() and self:CheckInterruptFilter(args.sourceGUID, false, true) then
			specWarnHeal:Show(args.sourceName)
			specWarnHeal:Play("kickcast")
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 9256 then
			self:SetStage(3)
			warnDeepSleep:Show()
			timerDeepSleep:Start()
		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 3976 then
			if self.vb.phase == 3 then
				DBM:EndCombat(self)
			else
				self:SetStage(2)
			end
		end
	end
end

do
	local mod = Classic.New("Fairbanks", 12)

	mod:SetCreatureID(4542)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8282"
	)

	local warningCurseofBlood			= mod:NewTargetNoFilterAnnounce(8282, 2, nil, "RemoveCurse")

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8282 then
			warningCurseofBlood:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Scholomance.lua
do
local function loadModule(...)
local _, Classic = ...

Classic.Track("KirtonostheHerald", 13, nil, 10506)

Classic.Track("JandiceBarov", 13, nil, 10503)

Classic.Track("Rattlegore", 13, nil, 11622)

Classic.Track("MardukBlackpool", 13, nil, 10433)

Classic.Track("Vectus", 13, nil, 10432)

Classic.Track("RasFrostwhisper", 13, nil, 10508)

Classic.Track("InstructorMalicia", 13, nil, 10505)

Classic.Track("DoctorTheolenKrastinov", 13, nil, 11261)

Classic.Track("LorekeeperPolkelt", 13, nil, 10901)

Classic.Track("TheRavenian", 13, nil, 10507)

do
	local mod = Classic.New("LordAlexeiBarov", 13)

	mod:SetCreatureID(10504)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 17820"
	)

	local warningVeilofShadow			= mod:NewTargetNoFilterAnnounce(17820, 2, nil, "RemoveCurse")

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17820 then
			warningVeilofShadow:CombinedShow(0.5, args.destName)
		end
	end
end

Classic.Track("LadyIlluciaBarov", 13, nil, 10502)

do
	local mod = Classic.New("DarkmasterGandling", 13)

	mod:SetCreatureID(1853)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17950"
	)

	local warningShadowPortal		= mod:NewSpellAnnounce(17950, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17950 then
			warningShadowPortal:Show()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Shadowfangkeep.lua
do
local function loadModule(...)
local _, Classic = ...

Classic.Track("Rethilgore", 14, nil, 3914)

Classic.Track("RazorclawtheButcher", 14, nil, 3886)

do
	local mod = Classic.New("BaronSilverlaine", 14)

	mod:SetCreatureID(3887)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 7068",
		"SPELL_AURA_APPLIED 7068"
	)

	local warningVeilofShadow			= mod:NewTargetNoFilterAnnounce(7068, 2)

	local timerVeilofShadowCD			= mod:NewAITimer(180, 7068, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)

	function mod:OnCombatStart(delay)
		timerVeilofShadowCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 7068 then
			timerVeilofShadowCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7068 then
			warningVeilofShadow:Show(args.destName)
		end
	end
end

Classic.Track("CommanderSpringvale", 14, nil, 4278)

Classic.Track("OdotheBlindwatcher", 14, nil, 4279)

Classic.Track("DeathswornCaptain", 14, nil, 3872)

do
	local mod = Classic.New("FenrustheDevourer", 14)

	mod:SetCreatureID(4274)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7125",
		"SPELL_AURA_APPLIED 7125"
	)

	local warningToxicSaliva				= mod:NewTargetNoFilterAnnounce(7125, 2, nil, "RemovePoison")

	local timerToxicSalivaCD				= mod:NewAITimer(180, 7125, nil, nil, nil, 3, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerToxicSalivaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7125 then
			timerToxicSalivaCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7125 and self:CheckDispelFilter() then
			warningToxicSaliva:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("WolfMasterNandos", 14)

	mod:SetCreatureID(3927)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 7487 7489 7488"
	)

	local warningBleakWorg		= mod:NewSpellAnnounce(7487, 2)
	local warningLupineHorror	= mod:NewSpellAnnounce(7489, 2)
	local warningSlaveringWorg	= mod:NewSpellAnnounce(7488, 2)

	local timerBleakWorgCD		= mod:NewAITimer(180, 7487, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerLupineHorrorCD	= mod:NewAITimer(180, 7489, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerSlaveringWorgCD	= mod:NewAITimer(180, 7488, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerBleakWorgCD:Start(1-delay)
		timerLupineHorrorCD:Start(1-delay)
		timerSlaveringWorgCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 7487 then
			warningBleakWorg:Show()
			timerBleakWorgCD:Start()
		elseif args.spellId == 7489 then
			warningLupineHorror:Show()
			timerLupineHorrorCD:Start()
		elseif args.spellId == 7488 then
			warningSlaveringWorg:Show()
			timerSlaveringWorgCD:Start()
		end
	end
end

do
	local mod = Classic.New("ArchmageArugal", 14)

	mod:SetCreatureID(4275)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7621 7587",
		"SPELL_AURA_APPLIED 7621"
	)

	DBM.MindControl:Register(mod, 7621)
	local warningArugalsCurse			= mod:NewTargetNoFilterAnnounce(7621, 2)
	local warningShadowPort				= mod:NewSpellAnnounce(7587, 2)

	local timerArugalsCurseCD			= mod:NewAITimer(180, 7621, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerShadowPortCD				= mod:NewAITimer(180, 7587, nil, nil, nil, 6)

	function mod:OnCombatStart(delay)
		timerArugalsCurseCD:Start(1-delay)
		timerShadowPortCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7621 then
			timerArugalsCurseCD:Start()
		elseif args.spellId == 7587 then
			warningShadowPort:Show()
			timerShadowPortCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7621 then
			warningArugalsCurse:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- StormwindStockaid.lua
do
local function loadModule(...)
local _, Classic = ...

Classic.Track("Targorr", 15, nil, 1696)

Classic.Track("KamDeepfury", 15, nil, 1666)

do
	local mod = Classic.New("Hamhock", 15)

	mod:SetCreatureID(1717)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 6742"
	)

	local warningBloodlust				= mod:NewTargetNoFilterAnnounce(6742, 2)

	mod:AddRangeFrameOption("10")

	function mod:OnCombatStart(delay)
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(10)
		end
	end

	function mod:OnCombatEnd()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6742 and args:IsDestTypeHostile() then
			warningBloodlust:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("BazilThredd", 15)

	mod:SetCreatureID(1716)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 7964"
	)

	local warningSmokeBomb			= mod:NewSpellAnnounce(7964, 2)

	local timerSmokeBombCD			= mod:NewCDTimer(15.8, 7964, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerSmokeBombCD:Start(8-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7964 and args:IsSrcTypeHostile() then
			warningSmokeBomb:Show()
			timerSmokeBombCD:Start()
		end
	end
end

Classic.Track("DextrenWard", 15, nil, 1663)

Classic.Track("BruegalIronknuckle", 15, nil, 1720)
end
loadModule(pack.modId, pack.private)
end

-- Stratholme.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New(443, 16, 236)

	mod:SetCreatureID(10558)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 16798",
		"SPELL_AURA_APPLIED 16798"
	)

	local warningEnchantingLullaby		= mod:NewTargetNoFilterAnnounce(16798, 2)

	local specWarnEnchantingLullaby		= mod:NewSpecialWarningInterrupt(16798, "HasInterrupt", nil, nil, 1, 2)

	local timerEnchantingLullabyCD		= mod:NewAITimer(180, 16798, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerEnchantingLullabyCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 16798 then
			timerEnchantingLullabyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnEnchantingLullaby:Show(args.sourceName)
				specWarnEnchantingLullaby:Play("kickcast")
			end
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 16798 then
			warningEnchantingLullaby:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(445, 16, 236)

	mod:SetCreatureID(10808)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8599"
	)

	local warningEnrage		= mod:NewTargetNoFilterAnnounce(8599, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8599 and args:IsDestTypeHostile() then
			warningEnrage:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(749, 16, 236)

	mod:SetCreatureID(11032)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 15245",
		"SPELL_CAST_SUCCESS 12734"
	)

	local warningGroundSmash				= mod:NewSpellAnnounce(12734, 2)

	local specWarnShadowBoltVolley			= mod:NewSpecialWarningInterrupt(15245, "HasInterrupt", nil, nil, 1, 2)

	local timerShadowBoltVolleyCD			= mod:NewAITimer(180, 15245, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerGroundSmashCD				= mod:NewAITimer(180, 12734, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerShadowBoltVolleyCD:Start(1-delay)
		timerGroundSmashCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 15245 then
			timerShadowBoltVolleyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnShadowBoltVolley:Show(args.sourceName)
				specWarnShadowBoltVolley:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12734 and args:IsSrcTypeHostile() then
			warningGroundSmash:Show()
			timerGroundSmashCD:Start()
		end
	end
end

do
	local mod = Classic.New(446, 16, 236)

	mod:SetCreatureID(10997)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17279"
	)

	local warningSummonRisenRifleman		= mod:NewSpellAnnounce(17279, 2, nil, false)

	local timerSummonRisenRiflemanCD		= mod:NewAITimer(180, 17279, nil, nil, nil, 1)

	function mod:OnCombatStart(delay)
		timerSummonRisenRiflemanCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17279 then
			warningSummonRisenRifleman:Show()
			timerSummonRisenRiflemanCD:Start()
		end
	end
end

do
	local mod = Classic.New(448, 16, 236)

	mod:SetCreatureID(10811)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 17293",
		"SPELL_CAST_SUCCESS 17366",
		"SPELL_AURA_APPLIED 17293"
	)

	local warningBurningWinds			= mod:NewTargetNoFilterAnnounce(17293, 2)
	local warningFireNova				= mod:NewSpellAnnounce(17366, 2)

	local timerBurningWindsCD			= mod:NewAITimer(180, 17293, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerFireNovaCD				= mod:NewAITimer(180, 17366, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerBurningWindsCD:Start(1-delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17366 and args:IsSrcTypeHostile() then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 17293 then
			timerBurningWindsCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17293 then
			warningBurningWinds:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(449, 16, 236)

	mod:SetCreatureID(10812, 10813)
	mod:SetModelID(10813)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17405 13704",
		"SPELL_AURA_APPLIED 17405",
		"UNIT_DIED"
	)

	DBM.MindControl:Register(mod, 17405)
	local warningDomination					= mod:NewTargetNoFilterAnnounce(17405, 4)

	local warningPsychicScream				= mod:NewSpellAnnounce(13704, 3)

	local timerDominationCD					= mod:NewAITimer(180, 17405, nil, nil, nil, 3)

	local timerPsychicScreamCD				= mod:NewAITimer(180, 13704, nil, nil, nil, 2, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)

	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17405 and args:IsSrcTypeHostile() then
			timerDominationCD:Start()
		elseif args.spellId == 13704 and args:IsSrcTypeHostile() then
			warningPsychicScream:Show()
			timerPsychicScreamCD:Start()

		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17405 and args:IsDestTypePlayer() then
			warningDomination:Show(args.destName)

		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 10813 then
			DBM:EndCombat(self)
		end
	end
end

Classic.Track(450, 16, 236, 10516)

do
	local mod = Classic.New(451, 16, 236)

	mod:SetCreatureID(10436)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(

		"SPELL_AURA_APPLIED 17244 16867 18327"
	)

	local warningBansheeCurse		= mod:NewTargetNoFilterAnnounce(16867, 2, nil, "RemoveCurse")
	local warningSilence			= mod:NewTargetNoFilterAnnounce(18327, 2, nil, "RemoveMagic")

	DBM.MindControl:Register(mod, 17244)
	local specWarnPossess			= mod:NewSpecialWarningTargetChange(17244, nil, nil, nil, 1, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 17244 then
			specWarnPossess:Show(args.destName)
			specWarnPossess:Play("targetchange")
		elseif args.spellId == 16867 then
			warningBansheeCurse:CombinedShow(0.5, args.destName)
		elseif args.spellId == 18327 and args:IsDestTypePlayer() then
			warningSilence:CombinedShow(0.5, args.destName)
		end
	end
end

do
	local mod = Classic.New(452, 16, 236)

	mod:SetCreatureID(10437)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 17235",
		"SPELL_CAST_SUCCESS 6016",
		"SPELL_AURA_APPLIED 6016"
	)

	local warningRaiseUndeadScarab		= mod:NewSpellAnnounce(17235, 2)
	local warningPierceArmor			= mod:NewTargetNoFilterAnnounce(6016, 2, nil, "Tank|Healer", 2)

	local timerRaiseUndeadScarabCD		= mod:NewAITimer(180, 17235, nil, nil, nil, 1)
	local timerPierceArmorCD			= mod:NewAITimer(180, 6016, nil, "Tank|Healer", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerRaiseUndeadScarabCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 17235 then
			warningRaiseUndeadScarab:Show()
			timerRaiseUndeadScarabCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6016 then
			timerPierceArmorCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6016 then
			warningPierceArmor:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(453, 16, 236)

	mod:SetCreatureID(10438)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 16869",
		"SPELL_AURA_APPLIED 16869"
	)

	local warningIceTomb				= mod:NewTargetNoFilterAnnounce(16869, 3)

	local timerIceTombCD				= mod:NewAITimer(180, 16869, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerIceTombCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 16869 then
			timerIceTombCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 16869 then
			warningIceTomb:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(454, 16, 236)

	mod:SetCreatureID(10435)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10887 14099"
	)

	local warningCrowdPummel		= mod:NewSpellAnnounce(10887, 2)
	local warningMightyBlow			= mod:NewSpellAnnounce(14099, 2)

	local timerCrowdPummelCD		= mod:NewAITimer(180, 10887, nil, nil, nil, 2)
	local timerMightyBlowCD			= mod:NewAITimer(180, 14099, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerCrowdPummelCD:Start(1-delay)
		timerMightyBlowCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10887 then
			warningCrowdPummel:Show()
			timerCrowdPummelCD:Start()
		elseif args.spellId == 14099 then
			warningMightyBlow:Show()
			timerMightyBlowCD:Start()
		end
	end
end

do
	local mod = Classic.New(455, 16, 236)

	mod:SetCreatureID(10439)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 17307 5568"
	)

	local warningKnockout			= mod:NewSpellAnnounce(17307, 2)
	local warningTrample			= mod:NewSpellAnnounce(5568, 2)

	local timerKnockoutCD			= mod:NewAITimer(180, 17307, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerTrampleCD			= mod:NewAITimer(180, 5568, nil, nil, nil, 2)

	mod:AddBoolOption("TimerGuards", true, "timer", nil, 1)

	function mod:OnCombatStart(delay)
		timerKnockoutCD:Start(1-delay)
		timerTrampleCD:Start(1-delay)
	end

	function mod:OnCombatEnd(wipe, isSecondRun)
		if not wipe and not isSecondRun and self.Options.TimerGuards then

			DBT:CreateBar(91, self.localization.timers.TimerGuards, "Interface\\Icons\\Spell_Fire_Fire", nil, nil, nil, nil, self.Options.TimerGuardsTColor, nil, nil, nil, self.Options.TimerGuardsCVoice)
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 17307 and args:IsSrcTypeHostile() then
			warningKnockout:Show()
			timerKnockoutCD:Start()
		elseif args.spellId == 5568 and args:IsSrcTypeHostile() then
			warningTrample:Show()
			timerTrampleCD:Start()
		end
	end
end

do
	local mod = Classic.New(456, 16, 236)

	mod:SetCreatureID(10440)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_SUMMON 17480"
	)

	local warningRaiseDead					= mod:NewSpellAnnounce(17473, 2)

	local timerRaiseDeadCD					= mod:NewAITimer(180, 17473, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerDeathPactCD					= mod:NewNextTimer(12, 17471, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerRaiseDeadCD:Start(1-delay)
	end

	function mod:SPELL_SUMMON(args)
		if args.spellId == 17480 and self:AntiSpam(5, 1) then
			warningRaiseDead:Show()
			timerDeathPactCD:Start()
			timerRaiseDeadCD:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- SunkenTemple.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New(457, 17, 237)

	mod:SetCreatureID(8443)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12889 12888",
		"SPELL_AURA_APPLIED 12889 12888"
	)

	local warningCurseofTongues			= mod:NewTargetNoFilterAnnounce(12889, 2, nil, "RemoveCurse")
	DBM.MindControl:Register(mod, 12888)
	local warningCauseInsanity			= mod:NewTargetNoFilterAnnounce(12888, 4)

	local timerCurseofTonguesCD			= mod:NewAITimer(180, 12889, nil, nil, nil, 3, nil, DBM_COMMON_L.CURSE_ICON)
	local timerCauseInsanityCD			= mod:NewAITimer(180, 12888, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerCurseofTonguesCD:Start(1-delay)
		timerCauseInsanityCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12889 then
			timerCurseofTonguesCD:Start()
		elseif args.spellId == 12888 then
			timerCauseInsanityCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12889 then
			warningCurseofTongues:Show(args.destName)
		elseif args.spellId == 12888 then
			warningCauseInsanity:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(458, 17, 237)

	mod:SetCreatureID(5710)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12492 12468 8376 12471",
		"SPELL_CAST_SUCCESS 12479",
		"SPELL_AURA_APPLIED 12479 11639 12493",
		"UNIT_DIED"
	)

	local warningHealingWave				= mod:NewCastAnnounce(12492, 2)
	local warningEarthgrabTotem				= mod:NewSpellAnnounce(8376, 2)
	local warningFlamestrike				= mod:NewCastAnnounce(12468, 2)
	local warningHexofJammalan				= mod:NewTargetNoFilterAnnounce(12479, 2)

	local warningCurseofWeakness			= mod:NewTargetNoFilterAnnounce(12493, 2, nil, "RemoveCurse")
	local warningShadowWordPain				= mod:NewTargetNoFilterAnnounce(11639, 2, nil, "RemoveMagic")

	local specWarnHexofJammalan				= mod:NewSpecialWarningYou(12479, nil, nil, nil, 1, 2)
	local yellHexofJammalan					= mod:NewYell(12479)

	local specWarnShadowBolt				= mod:NewSpecialWarningInterrupt(12471, "HasInterrupt", nil, nil, 1, 2)

	local timerEarthgrabTotemCD				= mod:NewAITimer(180, 8376, nil, nil, nil, 1)
	local timerHexofJammalanCD				= mod:NewAITimer(180, 12479, nil, nil, nil, 3)

	local timerShadowBoltCD					= mod:NewAITimer(180, 12471, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)

		timerEarthgrabTotemCD:Start(1-delay)
		timerHexofJammalanCD:Start(1-delay)
		timerShadowBoltCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12492 and args:IsSrcTypeHostile() then
			warningHealingWave:Show()

		elseif args.spellId == 12468 and args:IsSrcTypeHostile() then
			warningFlamestrike:Show()
		elseif args.spellId == 8376 and args:IsSrcTypeHostile() then
			warningEarthgrabTotem:Show()
			timerEarthgrabTotemCD:Start()
		elseif args.spellId == 12471 and args:IsSrcTypeHostile() then
			timerShadowBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnShadowBolt:Show(args.sourceName)
				specWarnShadowBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12479 then
			timerHexofJammalanCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12479 then
			if args:IsPlayer() then
				specWarnHexofJammalan:Show()
				specWarnHexofJammalan:Play("targetyou")
				yellHexofJammalan:Yell()

			else
				warningHexofJammalan:Show(args.destName)
			end
		elseif args.spellId == 11639 and args:IsDestTypePlayer() then
			warningShadowWordPain:Show(args.destName)
		elseif args.spellId == 12493 and args:IsDestTypePlayer() then
			warningCurseofWeakness:Show(args.destName)
		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 5711 then
			timerShadowBoltCD:Stop()
		end
	end
end

do
	local mod = Classic.New("Dreamscythe", 17)

	mod:SetCreatureID(5721)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New("Weaver", 17)

	mod:SetCreatureID(5720)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New("Morphaz", 17)

	mod:SetCreatureID(5719)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New("Hazzas", 17)

	mod:SetCreatureID(5722)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12882 12884"
	)

	local warnWingFlap						= mod:NewSpellAnnounce(12882, 2)
	local warnAcidBreath					= mod:NewSpellAnnounce(12884, 2)

	local timerWingFlapCD					= mod:NewAITimer(180, 12882, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerAcidBreathCD					= mod:NewAITimer(180, 12884, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)

	function mod:OnCombatStart(delay)
		timerWingFlapCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12882 and args:IsSrcTypeHostile() then
			warnWingFlap:Show()
			timerWingFlapCD:Start()
		elseif args.spellId == 12884 then
			warnAcidBreath:Show()
			timerAcidBreathCD:Start()
		end
	end
end

do
	local mod = Classic.New(463, 17, 237)

	mod:SetCreatureID(5709)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 12890 12533 24375",
		"SPELL_AURA_APPLIED 12890"
	)

	local warningDeepSlumber			= mod:NewTargetNoFilterAnnounce(12890, 2)
	local warningAcidBreath				= mod:NewSpellAnnounce(12533, 2)
	local warningWarStomp				= mod:NewSpellAnnounce(24375, 2)

	local timerDeepSlumberCD			= mod:NewAITimer(180, 12890, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerAcidBreathCD				= mod:NewAITimer(180, 12533, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerWarStompCD				= mod:NewAITimer(180, 24375, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerDeepSlumberCD:Start(1-delay)
		timerAcidBreathCD:Start(1-delay)
		timerWarStompCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 12890 then
			timerDeepSlumberCD:Start()
		elseif args.spellId == 12533 then
			warningAcidBreath:Show()
			timerAcidBreathCD:Start()
		elseif args.spellId == 24375 and args:IsSrcTypeHostile() then
			warningWarStomp:Show()
			timerWarStompCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 12890 then
			warningDeepSlumber:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Uldaman.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New(467, 18, 239)

	mod:SetCreatureID(6910)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 16006 15801"
	)

	local specWarnChainLightning			= mod:NewSpecialWarningInterrupt(16006, "HasInterrupt", nil, nil, 1, 2)
	local specWarnLightningBolt				= mod:NewSpecialWarningInterrupt(15801, false, nil, nil, 1, 2)

	local timerChainLightningCD				= mod:NewAITimer(180, 16006, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerLightningBoltCD				= mod:NewAITimer(180, 15801, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerChainLightningCD:Start(1-delay)
		timerLightningBoltCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 16006 and args:IsSrcTypeHostile() then
			timerChainLightningCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainLightning:Show(args.sourceName)
				specWarnChainLightning:Play("kickcast")
			end
		elseif args.spellId == 15801 and args:IsSrcTypeHostile() then
			timerLightningBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnLightningBolt:Show(args.sourceName)
				specWarnLightningBolt:Play("kickcast")
			end
		end
	end
end

if UnitFactionGroup("player") ~= "Alliance" then
	local mod = Classic.New(468, 18, 239)

	mod:SetCreatureID(6906, 6907, 6908)

	mod:SetBossHPInfoToHighest()

	mod:RegisterCombat("combat")
end

do
	local mod = Classic.New(469, 18, 239)

	mod:SetCreatureID(7228)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 8374 11876"
	)

	local warningArcingSmash			= mod:NewSpellAnnounce(8374, 2)
	local warningWarStomp				= mod:NewSpellAnnounce(11876, 2)

	local timerArcingSmashCD			= mod:NewAITimer(180, 8374, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)
	local timerWarStompCD				= mod:NewAITimer(180, 11876, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerArcingSmashCD:Start(1-delay)
		timerWarStompCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 8374 then
			warningArcingSmash:Show()
			timerArcingSmashCD:Start()
		elseif args.spellId == 11876 then
			warningWarStomp:Show()
			timerWarStompCD:Start()
		end
	end
end

do
	local mod = Classic.New(748, 18, 239)

	mod:SetCreatureID(7023)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10072",
		"SPELL_AURA_APPLIED 9941"
	)

	local warningReflection				= mod:NewTargetNoFilterAnnounce(9941, 2)
	local warningSplinteredObsidian		= mod:NewSpellAnnounce(10072, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 10072 and self:AntiSpam(3, 1) then
			warningSplinteredObsidian:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 9941 and self:AntiSpam(3, args.destName) then
			warningReflection:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(470, 18, 239)

	mod:SetCreatureID(7206)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 10132 10094"
	)

	local warningSandStorms				= mod:NewSpellAnnounce(10132, 2)

	local timerSandStormsCD				= mod:NewAITimer(180, 10132, nil, nil, nil, 3)

	function mod:OnCombatStart(delay)
		timerSandStormsCD:Start(1-delay)
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args:IsSpellID(10132, 10094) then
			warningSandStorms:Show()
			timerSandStormsCD:Start()
		end
	end
end

do
	local mod = Classic.New(471, 18, 239)

	mod:SetCreatureID(7291)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 6725 3356 11969"
	)

	local warningFireNova				= mod:NewSpellAnnounce(11969, 2)

	local specWarnFlameSpike			= mod:NewSpecialWarningInterrupt(6725, "HasInterrupt", nil, nil, 1, 2)
	local specWarnFlameLash				= mod:NewSpecialWarningInterrupt(3356, "HasInterrupt", nil, nil, 1, 2)

	local timerFireNovaCD				= mod:NewAITimer(180, 11969, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerFireNovaCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 6725 then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFlameSpike:Show(args.sourceName)
				specWarnFlameSpike:Play("kickcast")
			end
		elseif args.spellId == 3356 then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnFlameLash:Show(args.sourceName)
				specWarnFlameLash:Play("kickcast")
			end
		elseif args.spellId == 11969 then
			warningFireNova:Show()
			timerFireNovaCD:Start()
		end
	end
end

do
	local mod = Classic.New(472, 18, 239)

	mod:SetCreatureID(4854)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8292 12167",
		"SPELL_CAST_SUCCESS 6742",
		"SPELL_AURA_APPLIED 6742 9906 3636"
	)

	local warningBloodlust				= mod:NewTargetNoFilterAnnounce(6742, 3)
	local warningReflection				= mod:NewTargetNoFilterAnnounce(9906, 4)
	local warningCrystallineSlumber		= mod:NewTargetNoFilterAnnounce(3636, 4, nil, "RemoveMagic")

	local specWarnChainBolt				= mod:NewSpecialWarningInterrupt(8292, "HasInterrupt", nil, nil, 1, 2)
	local specWarnLightningBolt			= mod:NewSpecialWarningInterrupt(12167, false, nil, nil, 1, 2)

	local timerChainBoltCD				= mod:NewAITimer(180, 8292, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerLightningBoltCD			= mod:NewAITimer(180, 12167, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerBloodlustCD				= mod:NewAITimer(180, 6742, nil, nil, nil, 5, nil, DBM_COMMON_L.MAGIC_ICON)

	function mod:OnCombatStart(delay)
		timerChainBoltCD:Start(1-delay)
		timerLightningBoltCD:Start(1-delay)
		timerBloodlustCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8292 and args:IsSrcTypeHostile() then
			timerChainBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnChainBolt:Show(args.sourceName)
				specWarnChainBolt:Play("kickcast")
			end
		elseif args.spellId == 12167 and args:IsSrcTypeHostile() then
			timerLightningBoltCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnLightningBolt:Show(args.sourceName)
				specWarnLightningBolt:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6742 and args:IsSrcTypeHostile() then
			timerBloodlustCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 6742 and args:IsDestTypeHostile() then
			warningBloodlust:Show(args.destName)
		elseif args.spellId == 9906 then
			warningReflection:Show(args.destName)
		elseif args.spellId == 3636 then
			warningCrystallineSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(473, 18, 239)

	mod:SetCreatureID(2748)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 10252 10258",
		"SPELL_CAST_SUCCESS 6524"
	)

	local warningAwakenEarthenGuardians		= mod:NewSpellAnnounce(10252, 2)
	local warningAwakenVaultWarder			= mod:NewSpellAnnounce(10258, 2)
	local warningGroundTremor				= mod:NewSpellAnnounce(6524, 3)

	local timerAwakenEarthenGuardiansCD		= mod:NewAITimer(180, 10252, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerGroundTremorCD				= mod:NewAITimer(180, 6524, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerAwakenEarthenGuardiansCD:Start(1-delay)
		timerGroundTremorCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 10252 then
			warningAwakenEarthenGuardians:Show()
			timerAwakenEarthenGuardiansCD:Start()
		elseif args.spellId == 10258 then
			warningAwakenVaultWarder:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 6524 then
			warningGroundTremor:Show()
			timerGroundTremorCD:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- WailingCaverns.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New(474, 19, 240)

	mod:SetCreatureID(3671)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(476, 19, 240)

	mod:SetCreatureID(3670)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(475, 19, 240)

	mod:SetCreatureID(3669)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_CAST_SUCCESS 7965 17330",
		"SPELL_AURA_APPLIED 8040 17330"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)
	local warningPoison					= mod:NewTargetNoFilterAnnounce(17330, 2, nil, "RemovePoison")

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerPoisonCD					= mod:NewAITimer(180, 17330, nil, "RemovePoison", nil, 5, nil, DBM_COMMON_L.POISON_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7965 then
			timerDruidsSlumberCD:Stop()
			timerHealingTouchCD:Stop()
			timerPoisonCD:Start(1)
		elseif args.spellId == 17330 and args:IsSrcTypeHostile() then
			timerPoisonCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		elseif args.spellId == 17330 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningPoison:Show(args.destName)
		end
	end
end

Classic.Track(477, 19, 240, 3653)

do
	local mod = Classic.New(478, 19, 240)

	mod:SetCreatureID(3674)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 6254"
	)

	local timerChainedBoltCD			= mod:NewAITimer(180, 6254, nil, nil, nil, 3)

	mod:AddRangeFrameOption(10, 6254)

	function mod:OnCombatStart(delay)
		timerChainedBoltCD:Start(1-delay)
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(10)
		end
	end

	function mod:OnCombatEnd()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 6254 and args:IsSrcTypeHostile() then
			timerChainedBoltCD:Start()
		end
	end
end

do
	local mod = Classic.New(479, 19, 240)

	mod:SetCreatureID(3673)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040 23381",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)
	local warningHealingTouch			= mod:NewCastAnnounce(23381, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	local timerDruidsSlumberCD			= mod:NewAITimer(180, 8040, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingTouchCD			= mod:NewAITimer(180, 23381, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerDruidsSlumberCD:Start(1-delay)
		timerHealingTouchCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		elseif args.spellId == 23381 and args:IsSrcTypeHostile() then
			warningHealingTouch:Show()
			timerHealingTouchCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(480, 19, 240)

	mod:SetCreatureID(5775)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8142"
	)

	local warnVines			= mod:NewSpellAnnounce(8142, 2)

	local timerVinesCD		= mod:NewAITimer(180, 8142, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerVinesCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8142 and args:IsDestTypePlayer() then
			warnVines:Show(args.sourceName)
			timerVinesCD:Start()
		end
	end
end

do
	local mod = Classic.New(481, 19, 240)

	mod:SetCreatureID(3654)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 7967",
		"SPELL_CAST_SUCCESS 7399 8150",
		"SPELL_AURA_APPLIED 7399"
	)

	local warningNaralexsNightmare		= mod:NewTargetNoFilterAnnounce(7967, 2)
	local warningTerrify				= mod:NewTargetNoFilterAnnounce(7399, 2)

	local specWarnNaralexsNightmare		= mod:NewSpecialWarningInterrupt(7967, "HasInterrupt", nil, nil, 1, 2)

	local timerNaralexsNightmareCD		= mod:NewAITimer(180, 7967, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerTerrifyCD				= mod:NewAITimer(180, 7399, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerThundercrackCD			= mod:NewAITimer(180, 8150, nil, nil, nil, 2, nil, DBM_COMMON_L.HEALER_ICON)

	function mod:OnCombatStart(delay)
		timerNaralexsNightmareCD:Start(1-delay)
		timerTerrifyCD:Start(1-delay)
		timerThundercrackCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 7967 then
			if args.destName then warningNaralexsNightmare:Show(args.destName) end
			timerNaralexsNightmareCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnNaralexsNightmare:Show(args.sourceName)
				specWarnNaralexsNightmare:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 7399 then
			timerTerrifyCD:Start()
		elseif args.spellId == 8150 then
			timerThundercrackCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 7399 then
			warningTerrify:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New("DeviateFaerie", 19)

	mod:SetCreatureID(5912)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8040",
		"SPELL_AURA_APPLIED 8040"
	)

	local warningDruidSlumber			= mod:NewTargetNoFilterAnnounce(8040, 2)

	local specWarnDruidsSlumber			= mod:NewSpecialWarningInterrupt(8040, "HasInterrupt", nil, nil, 1, 2)

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8040 and args:IsSrcTypeHostile() then
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnDruidsSlumber:Show(args.sourceName)
				specWarnDruidsSlumber:Play("kickcast")
			end
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8040 and args:IsDestTypePlayer() then
			warningDruidSlumber:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ZulFarrak.lua
do
local function loadModule(...)
local _, Classic = ...

do
	local mod = Classic.New(483, 20, 241)

	mod:SetCreatureID(7273)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 11836",
		"SPELL_CAST_SUCCESS 11902",
		"SPELL_AURA_APPLIED 11836"
	)

	local warningFreezeSolid			= mod:NewTargetNoFilterAnnounce(11836, 2)
	local warningSlam					= mod:NewSpellAnnounce(11902, 2)

	local timerFreezeSolidCD			= mod:NewAITimer(180, 11836, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
	local timerSlamCD					= mod:NewAITimer(180, 11902, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerFreezeSolidCD:Start(1-delay)
		timerSlamCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 11836 and args:IsSrcTypeHostile() then
			timerFreezeSolidCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 11836 and args:IsDestTypePlayer() then
			warningFreezeSolid:Show(args.destName)
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11902 and args:IsSrcTypeHostile() then
			warningSlam:Show()
			timerSlamCD:Start()
		end
	end
end

do
	local mod = Classic.New(484, 20, 241)

	mod:SetCreatureID(8127)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 11895 15982 4971 8376",
		"SPELL_CAST_SUCCESS 11894"
	)

	local warningEarthgrabTotem			= mod:NewSpellAnnounce(8376, 2)
	local warningHealingWard			= mod:NewSpellAnnounce(4971, 4)

	local specWarnHealingWaveSelf			= mod:NewSpecialWarningInterrupt(11895, "HasInterrupt", nil, nil, 1, 2)
	local specWarnHealingWaveAlly			= mod:NewSpecialWarningInterrupt(15982, "HasInterrupt", nil, nil, 1, 2)
	local specWarnMinions					= mod:NewSpecialWarningSwitch(11894, "Dps", nil, nil, 1, 2)

	local timerHealingWaveSelfCD			= mod:NewAITimer(180, 11895, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealingWaveAllyCD			= mod:NewAITimer(180, 15982, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerMinionsCD					= mod:NewAITimer(180, 11894, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)

	function mod:OnCombatStart(delay)
		timerHealingWaveSelfCD:Start(1-delay)
		timerHealingWaveAllyCD:Start(1-delay)
		timerMinionsCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 11895 then
			timerHealingWaveSelfCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWaveSelf:Show(args.sourceName)
				specWarnHealingWaveSelf:Play("kickcast")
			end
		elseif args.spellId == 15982 and args:IsSrcTypeHostile() then
			timerHealingWaveAllyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWaveAlly:Show(args.sourceName)
				specWarnHealingWaveAlly:Play("kickcast")
			end
		elseif args.spellId == 8376 and args:IsSrcTypeHostile() then
			warningEarthgrabTotem:Show()
		elseif args.spellId == 4971 and args:IsSrcTypeHostile() then
			warningHealingWard:Show()
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11894 then
			specWarnMinions:Show()
			specWarnMinions:Play("killmob")
			timerMinionsCD:Start()
		end
	end
end

do
	local mod = Classic.New(485, 20, 241)

	mod:SetCreatureID(7272)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_SUCCESS 11089",
		"SPELL_AURA_APPLIED 8600"
	)

	local warningFeveredPlague			= mod:NewTargetNoFilterAnnounce(8600, 2, nil, "RemoveDisease")
	local warningThekaTransoform		= mod:NewSpellAnnounce(11089, 2)

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11089 then
			warningThekaTransoform:Show()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8600 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningFeveredPlague:Show(args.destName)
		end
	end
end

do
	local mod = Classic.New(486, 20, 241)

	mod:SetCreatureID(7271)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12491 15245",
		"SPELL_CAST_SUCCESS 11086"
	)

	local warningWardZumrah				= mod:NewSpellAnnounce(11086, 2)

	local specWarnHealingWave			= mod:NewSpecialWarningInterrupt(12491, "HasInterrupt", nil, nil, 1, 2)
	local specWarnShadowBoltVolley		= mod:NewSpecialWarningInterrupt(15245, "HasInterrupt", nil, nil, 1, 2)

	local timerWardZumrahCD				= mod:NewAITimer(180, 11086, nil, nil, nil, 1, nil, DBM_COMMON_L.DAMAGE_ICON)
	local timerHealingWaveCD			= mod:NewAITimer(180, 12491, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerShadowBoltVolleyCD		= mod:NewAITimer(180, 15245, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerWardZumrahCD:Start(1-delay)
		timerHealingWaveCD:Start(1-delay)
		timerShadowBoltVolleyCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12491 and args:IsSrcTypeHostile() then
			timerHealingWaveCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWave:Show(args.sourceName)
				specWarnHealingWave:Play("kickcast")
			end
		elseif args.spellId == 15245 and args:IsSrcTypeHostile() then
			timerShadowBoltVolleyCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnShadowBoltVolley:Show(args.sourceName)
				specWarnShadowBoltVolley:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 11086 then
			warningWardZumrah:Show()
			timerWardZumrahCD:Start()
		end
	end
end

do
	local mod = Classic.New("HydromancerVelrath", 20)

	mod:SetCreatureID(7795)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 12491"
	)

	local specWarnHealingWave			= mod:NewSpecialWarningInterrupt(12491, "HasInterrupt", nil, nil, 1, 2)

	local timerHealingWaveCD			= mod:NewAITimer(180, 12491, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

	function mod:OnCombatStart(delay)
		timerHealingWaveCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 12491 and args:IsSrcTypeHostile() then
			timerHealingWaveCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHealingWave:Show(args.sourceName)
				specWarnHealingWave:Play("kickcast")
			end
		end
	end
end

do
	local mod = Classic.New(487, 20, 241)

	mod:SetCreatureID(7796, 7275)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_CAST_START 8362 12039",
		"SPELL_CAST_SUCCESS 13704",
		"SPELL_AURA_APPLIED 8600",
		"UNIT_DIED"
	)

	local warningFeveredPlague			= mod:NewTargetNoFilterAnnounce(8600, 2, nil, "RemoveDisease")

	local specWarnRenew					= mod:NewSpecialWarningInterrupt(8362, "HasInterrupt", nil, nil, 1, 2)
	local specWarnHeal					= mod:NewSpecialWarningInterrupt(12039, "HasInterrupt", nil, nil, 1, 2)

	local timerRenewCD					= mod:NewAITimer(180, 8362, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerHealCD					= mod:NewAITimer(180, 12039, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
	local timerPsychicScreamCD			= mod:NewAITimer(180, 13704, nil, nil, nil, 2)

	function mod:OnCombatStart(delay)
		timerRenewCD:Start(1-delay)
		timerHealCD:Start(1-delay)
		timerPsychicScreamCD:Start(1-delay)
	end

	function mod:SPELL_CAST_START(args)
		if args.spellId == 8362 and args:IsSrcTypeHostile() then
			timerRenewCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnRenew:Show(args.sourceName)
				specWarnRenew:Play("kickcast")
			end
		elseif args.spellId == 12039 and args:IsSrcTypeHostile() then
			timerHealCD:Start()
			if self:CheckInterruptFilter(args.sourceGUID, false, true) then
				specWarnHeal:Show(args.sourceName)
				specWarnHeal:Play("kickcast")
			end
		end
	end

	function mod:SPELL_CAST_SUCCESS(args)
		if args.spellId == 13704 and args:IsSrcTypeHostile() then
			timerPsychicScreamCD:Start()
		end
	end

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8600 and args:IsDestTypePlayer() and self:CheckDispelFilter() then
			warningFeveredPlague:Show(args.destName)
		end
	end

	function mod:UNIT_DIED(args)
		if self:GetCIDFromGUID(args.destGUID) == 7275 then
			timerRenewCD:Stop()
			timerHealCD:Stop()
			timerPsychicScreamCD:Stop()
		end
	end
end

do
	local mod = Classic.New(489, 20, 241)

	mod:SetCreatureID(7267)

	mod:RegisterCombat("combat")

	mod:RegisterEventsInCombat(
		"SPELL_AURA_APPLIED 8269"
	)

	local warningEnrage			= mod:NewTargetNoFilterAnnounce(8269, 2)

	function mod:SPELL_AURA_APPLIED(args)
		if args.spellId == 8269 and args:IsDestTypePlayer() then
			warningEnrage:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end
