-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Party-BC", kind = "PARTY",
  name = ru and "Подземелья (BC)" or "Dungeons (BC)",
  mapId = {849, 836, 844, 839, 837, 838, 723, 843, 834, 835, 846, 845, 841, 840, 842, 850},
  zone = ru and {"Бастионы Адского Пламени", "Кузня Крови", "Разрушенные залы", "Узилище", "Нижетопь", "Паровое подземелье", "Аукенайские гробницы", "Гробницы Маны", "Сетеккские залы", "Темный лабиринт", "Старые предгорья Хилсбрада", "Черные топи", "Механар", "Ботаника", "Аркатрац", "Терраса Магистров"} or {"Hellfire Ramparts", "The Blood Furnace", "The Shattered Halls", "The Slave Pens", "The Underbog", "The Steamvault", "Auchenai Crypts", "Mana-Tombs", "Sethekk Halls", "Shadow Labyrinth", "Old Hillsbrad Foothills", "The Black Morass", "The Mechanar", "The Botanica", "The Arcatraz", "Magisters' Terrace", "Underbog", "Black Morass"},
  subTabs = ru and {"Бастионы Адского Пламени", "Кузня Крови", "Разрушенные залы", "Узилище", "Нижетопь", "Паровое подземелье", "Аукенайские гробницы", "Гробницы Маны", "Сетеккские залы", "Темный лабиринт", "Старые предгорья Хилсбрада", "Черные топи", "Механар", "Ботаника", "Аркатрац", "Терраса Магистров"} or {"Hellfire Ramparts", "The Blood Furnace", "The Shattered Halls", "The Slave Pens", "The Underbog", "The Steamvault", "Auchenai Crypts", "Mana-Tombs", "Sethekk Halls", "Shadow Labyrinth", "Old Hillsbrad Foothills", "The Black Morass", "The Mechanar", "The Botanica", "The Arcatraz", "Magisters' Terrace"},
  zonesEN = {"Hellfire Ramparts", "The Blood Furnace", "The Shattered Halls", "The Slave Pens", "The Underbog", "The Steamvault", "Auchenai Crypts", "Mana-Tombs", "Sethekk Halls", "Shadow Labyrinth", "Old Hillsbrad Foothills", "The Black Morass", "The Mechanar", "The Botanica", "The Arcatraz", "Magisters' Terrace", "Underbog", "Black Morass"}, zonesRU = {"Бастионы Адского Пламени", "Кузня Крови", "Разрушенные залы", "Узилище", "Нижетопь", "Паровое подземелье", "Аукенайские гробницы", "Гробницы Маны", "Сетеккские залы", "Темный лабиринт", "Старые предгорья Хилсбрада", "Черные топи", "Механар", "Ботаника", "Аркатрац", "Терраса Магистров"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Galgolmar")
L:SetGeneralLocalization({ name = "Watchkeeper Gargolmar" })

L = DBM:GetModLocalization("Omor")
L:SetGeneralLocalization({ name = "Omor the Unscarred" })

L = DBM:GetModLocalization("529")
L:SetGeneralLocalization({ name = "Nazan and Vazruden" })
L:SetMiscLocalization({
	EmoteNazan = "Nazan descends"
})

L = DBM:GetModLocalization("HRTrash")
L:SetGeneralLocalization({ name = "Trash" })
L:SetTimerLocalization({
	Dogs = "Warhounds"
})
L:SetOptionLocalization({
	Dogs = "Show a timer for the warhounds"
})
L:SetMiscLocalization({
	yellDogs = "Intruders! Hold them off while I release the warhounds!"
})

L = DBM:GetModLocalization("TheMaker")
L:SetGeneralLocalization({ name = "The Maker" })

L = DBM:GetModLocalization("Broggok")
L:SetGeneralLocalization({ name = "Broggok" })

L = DBM:GetModLocalization("Kelidan")
L:SetGeneralLocalization({ name = "Keli'dan the Breaker" })
L:SetTimerLocalization({
	Explosion = "Explosion"
})
L:SetOptionLocalization({
	Explosion = "Show a timer for the explosion"
})

L = DBM:GetModLocalization("BloodFurnaceTrash")
L:SetGeneralLocalization({ name = "Trash" })

L = DBM:GetModLocalization("566")
L:SetGeneralLocalization({ name = "Grand Warlock Nethekurse" })

L = DBM:GetModLocalization("728")
L:SetGeneralLocalization({ name = "Blood Guard Porung" })

L = DBM:GetModLocalization("568")
L:SetGeneralLocalization({ name = "Warbringer O'mrogg" })

L = DBM:GetModLocalization("569")
L:SetGeneralLocalization({ name = "Warchief Kargath Bladefist" })
L:SetWarningLocalization({
	warnHeathen = "Heathen guards (%s)",
	warnReaver = "Reaver guards (%s)",
	warnSharpShooter = "Sharpshooters (%s)"
})
L:SetTimerLocalization({
	timerHeathen = "Heathen guards",
	timerReaver = "Reaver guards",
	timerSharpShooter = "Sharpshooters"
})
L:SetOptionLocalization({
	warnHeathen = "Announce heathen guards",
	warnReaver = "Announce reaver guards",
	warnSharpShooter = "Announce sharpshooters",
	timerHeathen = "Show a timer for heathen guards",
	timerReaver = "Show a timer for reaver guards",
	timerSharpShooter = "Show a timer for sharpshooters"
})

L = DBM:GetModLocalization("570")
L:SetGeneralLocalization({ name = "Mennu the Betrayer" })

L = DBM:GetModLocalization("571")
L:SetGeneralLocalization({ name = "Rokmar the Crackler" })

L = DBM:GetModLocalization("572")
L:SetGeneralLocalization({ name = "Quagmirran" })

L = DBM:GetModLocalization("SlavePensTrash")
L:SetGeneralLocalization({ name = "Trash" })

L = DBM:GetModLocalization("576")
L:SetGeneralLocalization({ name = "Hungarfen" })

L = DBM:GetModLocalization("Ghaz'an")
L:SetGeneralLocalization({ name = "Ghaz'an" })

L = DBM:GetModLocalization("578")
L:SetGeneralLocalization({ name = "Swamplord Musel'ek" })

L = DBM:GetModLocalization("The Black Stalker")
L:SetGeneralLocalization({ name = "The Black Stalker" })

L = DBM:GetModLocalization("UnderbogTrash")
L:SetGeneralLocalization({ name = "Trash" })

L = DBM:GetModLocalization("573")
L:SetGeneralLocalization({ name = "Hydromancer Thespia" })

L = DBM:GetModLocalization("574")
L:SetGeneralLocalization({ name = "Mekgineer Steamrigger" })
L:SetWarningLocalization({
	warnSummon = "Switch to the mechanics!"
})
L:SetOptionLocalization({
	warnSummon = "Show a special warning for mechanics"
})
L:SetMiscLocalization({
	Mechs = "Tune 'em up good boys!"
})

L = DBM:GetModLocalization("575")
L:SetGeneralLocalization({ name = "Warlord Kalithresh" })

L = DBM:GetModLocalization("Shirrak")
L:SetGeneralLocalization({ name = "Shirrak the Dead Watcher" })
L:SetMiscLocalization({
	Focus = "focuses",
	FocusTarget = "focuses on ([^!%.]+)"
})

L = DBM:GetModLocalization("Maladaar")
L:SetGeneralLocalization({ name = "Exarch Maladaar" })

L = DBM:GetModLocalization("AuctTombsTrash")
L:SetGeneralLocalization({ name = "Trash" })

L = DBM:GetModLocalization("Pandemonius")
L:SetGeneralLocalization({ name = "Pandemonius" })

L = DBM:GetModLocalization("Tavarok")
L:SetGeneralLocalization({ name = "Tavarok" })

L = DBM:GetModLocalization("Shaffar")
L:SetGeneralLocalization({ name = "Nexus-Prince Shaffar" })
L:SetTimerLocalization({
	TimerEtherealOrb = "Ethereal Beacon",
	TimerEtherealSpawn = "Ethereal Apprentice"
})
L:SetOptionLocalization({
	TimerEtherealOrb = "Show a timer for Ethereal Beacons",
	TimerEtherealSpawn = "Show a timer for Ethereal Apprentices"
})

L = DBM:GetModLocalization("Yor")
L:SetGeneralLocalization({ name = "Yor" })

L = DBM:GetModLocalization("541")
L:SetGeneralLocalization({ name = "Darkweaver Syth" })
L:SetWarningLocalization({
	warnSummon = "Elementals summoned"
})
L:SetOptionLocalization({
	warnSummon = "Announce elementals"
})

L = DBM:GetModLocalization("542")
L:SetGeneralLocalization({ name = "Anzu" })
L:SetWarningLocalization({
	warnBrood = "Brood of Anzu incoming",
	warnStoned = "%s returned to stone"
})
L:SetOptionLocalization({
	warnBrood = "Warn before the Brood of Anzu appears",
	warnStoned = "Announce spirits returning to stone"
})
L:SetMiscLocalization({
	BirdStone = "returns to stone"
})

L = DBM:GetModLocalization("543")
L:SetGeneralLocalization({ name = "Talon King Ikiss" })

L = DBM:GetModLocalization("TrashSethek")
L:SetGeneralLocalization({ name = "Trash" })

L = DBM:GetModLocalization("544")
L:SetGeneralLocalization({ name = "Ambassador Hellmaw" })

L = DBM:GetModLocalization("545")
L:SetGeneralLocalization({ name = "Blackheart the Inciter" })

L = DBM:GetModLocalization("546")
L:SetGeneralLocalization({ name = "Grandmaster Vorpil" })

L = DBM:GetModLocalization("547")
L:SetGeneralLocalization({ name = "Murmur" })

L = DBM:GetModLocalization("538")
L:SetGeneralLocalization({ name = "Lieutenant Drake" })

L = DBM:GetModLocalization("539")
L:SetGeneralLocalization({ name = "Captain Skarloc" })

L = DBM:GetModLocalization("540")
L:SetGeneralLocalization({ name = "Epoch Hunter" })

L = DBM:GetModLocalization("552")
L:SetGeneralLocalization({ name = "Chrono Lord Deja" })

L = DBM:GetModLocalization("553")
L:SetGeneralLocalization({ name = "Temporus" })

L = DBM:GetModLocalization("554")
L:SetGeneralLocalization({ name = "Aeonus" })

L = DBM:GetModLocalization("PT")
L:SetGeneralLocalization({ name = "Dark Portal" })
L:SetTimerLocalization({
	TimerNextPortal = "Portal %d"
})
L:SetWarningLocalization({
	WarnWavePortalSoon = "Next portal soon",
	WarnWavePortal = "Portal %d opened",
	WarnBossPortal = "Boss portal opened"
})
L:SetOptionLocalization({
	TimerNextPortal = "Show a timer for the next portal",
	WarnWavePortalSoon = "Warn before a portal opens",
	WarnWavePortal = "Announce portal numbers",
	WarnBossPortal = "Announce portals with bosses",
	ShowAllPortalTimers = "Also show timers between regular waves"
})
L:SetMiscLocalization({
	Shielddown = "No! Damn this feeble, mortal coil!"
})

L = DBM:GetModLocalization("Gyrokill")
L:SetGeneralLocalization({ name = "Gatewatcher Gyro-Kill" })

L = DBM:GetModLocalization("Ironhand")
L:SetGeneralLocalization({ name = "Gatewatcher Iron-Hand" })
L:SetMiscLocalization({
	JackHammer = "raises his hammer menacingly"
})

L = DBM:GetModLocalization("563")
L:SetGeneralLocalization({ name = "Mechano-Lord Capacitus" })

L = DBM:GetModLocalization("564")
L:SetGeneralLocalization({ name = "Nethermancer Sepethrea" })

L = DBM:GetModLocalization("565")
L:SetGeneralLocalization({ name = "Pathaleon the Calculator" })

L = DBM:GetModLocalization("558")
L:SetGeneralLocalization({ name = "Commander Sarannis" })

L = DBM:GetModLocalization("559")
L:SetGeneralLocalization({ name = "High Botanist Freywinn" })

L = DBM:GetModLocalization("560")
L:SetGeneralLocalization({ name = "Thorngrin the Tender" })

L = DBM:GetModLocalization("561")
L:SetGeneralLocalization({ name = "Laj" })

L = DBM:GetModLocalization("562")
L:SetGeneralLocalization({ name = "Warp Splinter" })

L = DBM:GetModLocalization("548")
L:SetGeneralLocalization({ name = "Zereketh the Unbound" })

L = DBM:GetModLocalization("549")
L:SetGeneralLocalization({ name = "Dalliah the Doomsayer" })

L = DBM:GetModLocalization("550")
L:SetGeneralLocalization({ name = "Wrath-Scryer Soccothrates" })

L = DBM:GetModLocalization("551")
L:SetGeneralLocalization({ name = "Harbinger Skyriss" })
L:SetWarningLocalization({
	warnSplitSoon = "Illusion soon",
	warnSplit = "Illusion summoned"
})
L:SetTimerLocalization({
	TimerNxtPrisoner = "Next prisoner",
	TimerPullBoss = "Harbinger Skyriss"
})
L:SetOptionLocalization({
	warnSplitSoon = "Warn before an illusion appears",
	warnSplit = "Announce illusions",
	TimerNxtPrisoner = "Show a timer for the next prisoner",
	TimerPullBoss = "Show a timer for Skyriss entering combat"
})
L:SetMiscLocalization({
	Split = "We span the universe, as countless as the stars!",
	Prisoner1 = "I knew the prince",
	Prisoner2 = "another terrifying creature",
	Prisoner3 = "How did I get here",
	Prisoner4 = "One final cell"
})

L = DBM:GetModLocalization("530")
L:SetGeneralLocalization({ name = "Selin Fireheart" })
L:SetWarningLocalization({
	warningFelCrystal = "Destroy the Fel Crystal!"
})
L:SetTimerLocalization({
	timerFelCrystal = "Fel Crystal"
})
L:SetOptionLocalization({
	warningFelCrystal = "Warn when Selin drains a Fel Crystal",
	timerFelCrystal = "Show a timer for the next Fel Crystal"
})
L:SetMiscLocalization({
	ChannelCrystal = "begins to channel from the nearby Fel Crystal"
})

L = DBM:GetModLocalization("531")
L:SetGeneralLocalization({ name = "Vexallus" })
L:SetWarningLocalization({
	warnEnergy = "Switch to Pure Energy!"
})
L:SetOptionLocalization({
	warnEnergy = "Show a special warning for Pure Energy"
})
L:SetMiscLocalization({
	Discharge = "Un...con...tainable"
})

L = DBM:GetModLocalization("532")
L:SetGeneralLocalization({ name = "Priestess Delrissa" })

L = DBM:GetModLocalization("533")
L:SetGeneralLocalization({ name = "Kael'thas Sunstrider" })
L:SetMiscLocalization({
	KaelP2 = "I'll turn your world... upside... down."
})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("Galgolmar")
L:SetGeneralLocalization({ name = "Начальник стражи Гарголмар" })

L = DBM:GetModLocalization("Omor")
L:SetGeneralLocalization({ name = "Омор Неодолимый" })

L = DBM:GetModLocalization("529")
L:SetGeneralLocalization({ name = "Назан и Вазруден" })
L:SetMiscLocalization({
	EmoteNazan = "Назан спускается"
})

L = DBM:GetModLocalization("HRTrash")
L:SetGeneralLocalization({ name = "Противники" })
L:SetTimerLocalization({
	Dogs = "Боевые псы"
})
L:SetOptionLocalization({
	Dogs = "Отсчитывать время до появления боевых псов"
})
L:SetMiscLocalization({
	yellDogs = "Незваные гости! Задержите их, а я спущу бойцовых псов!"
})

L = DBM:GetModLocalization("TheMaker")
L:SetGeneralLocalization({ name = "Мастер" })

L = DBM:GetModLocalization("Broggok")
L:SetGeneralLocalization({ name = "Броггок" })

L = DBM:GetModLocalization("Kelidan")
L:SetGeneralLocalization({ name = "Кели'дан Разрушитель" })
L:SetTimerLocalization({
	Explosion = "Взрыв"
})
L:SetOptionLocalization({
	Explosion = "Отсчитывать время до взрыва"
})

L = DBM:GetModLocalization("BloodFurnaceTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("566")
L:SetGeneralLocalization({ name = "Главный чернокнижник Пустоклят" })

L = DBM:GetModLocalization("728")
L:SetGeneralLocalization({ name = "Кровавый страж Порунг" })

L = DBM:GetModLocalization("568")
L:SetGeneralLocalization({ name = "О'мрогг Завоеватель" })

L = DBM:GetModLocalization("569")
L:SetGeneralLocalization({ name = "Вождь Каргат Острорук" })
L:SetWarningLocalization({
	warnHeathen = "Стражи-язычники (%s)",
	warnReaver = "Стражи-разорители (%s)",
	warnSharpShooter = "Снайперы (%s)"
})
L:SetTimerLocalization({
	timerHeathen = "Стражи-язычники",
	timerReaver = "Стражи-разорители",
	timerSharpShooter = "Снайперы"
})
L:SetOptionLocalization({
	warnHeathen = "Объявлять о появлении стражей-язычников",
	warnReaver = "Объявлять о появлении стражей-разорителей",
	warnSharpShooter = "Объявлять о появлении снайперов",
	timerHeathen = "Отсчитывать время до появления стражей-язычников",
	timerReaver = "Отсчитывать время до появления стражей-разорителей",
	timerSharpShooter = "Отсчитывать время до появления снайперов"
})

L = DBM:GetModLocalization("570")
L:SetGeneralLocalization({ name = "Менну Предатель" })

L = DBM:GetModLocalization("571")
L:SetGeneralLocalization({ name = "Рокмар Трескун" })

L = DBM:GetModLocalization("572")
L:SetGeneralLocalization({ name = "Зыбун" })

L = DBM:GetModLocalization("SlavePensTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("576")
L:SetGeneralLocalization({ name = "Топеглад" })

L = DBM:GetModLocalization("Ghaz'an")
L:SetGeneralLocalization({ name = "Газ'ан" })

L = DBM:GetModLocalization("578")
L:SetGeneralLocalization({ name = "Владыка болот Мусел'ек" })

L = DBM:GetModLocalization("The Black Stalker")
L:SetGeneralLocalization({ name = "Черная Охотница" })

L = DBM:GetModLocalization("UnderbogTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("573")
L:SetGeneralLocalization({ name = "Гидромантка Теспия" })

L = DBM:GetModLocalization("574")
L:SetGeneralLocalization({ name = "Анжинер Паропуск" })
L:SetWarningLocalization({
	warnSummon = "Убейте механиков!"
})
L:SetOptionLocalization({
	warnSummon = "Показывать спецпредупреждение при появлении механиков"
})
L:SetMiscLocalization({
	Mechs = "Эй, ребята, тут надо кое-что настроить!"
})

L = DBM:GetModLocalization("575")
L:SetGeneralLocalization({ name = "Полководец Калитреш" })

L = DBM:GetModLocalization("Shirrak")
L:SetGeneralLocalization({ name = "Ширрак Страж Мертвых" })
L:SetMiscLocalization({
	Focus = "оказывается в зоне внимания",
	FocusTarget = "^([^ ]+) оказывается в зоне внимания"
})

L = DBM:GetModLocalization("Maladaar")
L:SetGeneralLocalization({ name = "Экзарх Маладаар" })

L = DBM:GetModLocalization("AuctTombsTrash")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("Pandemonius")
L:SetGeneralLocalization({ name = "Пандемоний" })

L = DBM:GetModLocalization("Tavarok")
L:SetGeneralLocalization({ name = "Таварок" })

L = DBM:GetModLocalization("Shaffar")
L:SetGeneralLocalization({ name = "Принц Шаффар" })
L:SetTimerLocalization({
	TimerEtherealOrb = "Эфириальный маяк",
	TimerEtherealSpawn = "Ученик-эфириал"
})
L:SetOptionLocalization({
	TimerEtherealOrb = "Отсчитывать время до появления эфириального маяка",
	TimerEtherealSpawn = "Отсчитывать время до появления ученика-эфириала"
})

L = DBM:GetModLocalization("Yor")
L:SetGeneralLocalization({ name = "Йор" })

L = DBM:GetModLocalization("541")
L:SetGeneralLocalization({ name = "Темнопряд Сит" })
L:SetWarningLocalization({
	warnSummon = "Призваны элементали"
})
L:SetOptionLocalization({
	warnSummon = "Объявлять о призыве элементалей"
})

L = DBM:GetModLocalization("542")
L:SetGeneralLocalization({ name = "Анзу" })
L:SetWarningLocalization({
	warnBrood = "Скоро появится стая Анзу",
	warnStoned = "%s обращается в камень"
})
L:SetOptionLocalization({
	warnBrood = "Предупреждать о скором появлении стаи Анзу",
	warnStoned = "Объявлять о превращении духов в камень"
})
L:SetMiscLocalization({
	BirdStone = "обращается в камень"
})

L = DBM:GetModLocalization("543")
L:SetGeneralLocalization({ name = "Король воронов Айкисс" })

L = DBM:GetModLocalization("TrashSethek")
L:SetGeneralLocalization({ name = "Противники" })

L = DBM:GetModLocalization("544")
L:SetGeneralLocalization({ name = "Посол Гиблочрев" })

L = DBM:GetModLocalization("545")
L:SetGeneralLocalization({ name = "Черносерд Подстрекатель" })

L = DBM:GetModLocalization("546")
L:SetGeneralLocalization({ name = "Великий мастер Ворпил" })

L = DBM:GetModLocalization("547")
L:SetGeneralLocalization({ name = "Бормотун" })

L = DBM:GetModLocalization("538")
L:SetGeneralLocalization({ name = "Лейтенант Дрейк" })

L = DBM:GetModLocalization("539")
L:SetGeneralLocalization({ name = "Капитан Скарлок" })

L = DBM:GetModLocalization("540")
L:SetGeneralLocalization({ name = "Охотник Вечности" })

L = DBM:GetModLocalization("552")
L:SetGeneralLocalization({ name = "Повелитель времени Дежа" })

L = DBM:GetModLocalization("553")
L:SetGeneralLocalization({ name = "Темпорус" })

L = DBM:GetModLocalization("554")
L:SetGeneralLocalization({ name = "Эонус" })

L = DBM:GetModLocalization("PT")
L:SetGeneralLocalization({ name = "Тёмный портал" })
L:SetTimerLocalization({
	TimerNextPortal = "Портал %d"
})
L:SetWarningLocalization({
	WarnWavePortalSoon = "Скоро откроется портал",
	WarnWavePortal = "Открылся портал %d",
	WarnBossPortal = "Открылся портал босса"
})
L:SetOptionLocalization({
	TimerNextPortal = "Отсчитывать время до следующего портала",
	WarnWavePortalSoon = "Предупреждать о скором открытии портала",
	WarnWavePortal = "Объявлять номера порталов",
	WarnBossPortal = "Объявлять о порталах с боссами",
	ShowAllPortalTimers = "Отсчитывать время и между обычными волнами"
})
L:SetMiscLocalization({
	Shielddown = "Нет! Будь проклята эта жалкая смертная оболочка!"
})

L = DBM:GetModLocalization("Gyrokill")
L:SetGeneralLocalization({ name = "Страж ворот Точеный Нож" })

L = DBM:GetModLocalization("Ironhand")
L:SetGeneralLocalization({ name = "Страж ворот Стальная Клешня" })
L:SetMiscLocalization({
	JackHammer = "угрожающе поднимает свой молот"
})

L = DBM:GetModLocalization("563")
L:SetGeneralLocalization({ name = "Механолорд Конденсарон" })

L = DBM:GetModLocalization("564")
L:SetGeneralLocalization({ name = "Пустомант Сепетрея" })

L = DBM:GetModLocalization("565")
L:SetGeneralLocalization({ name = "Паталеон Вычислитель" })

L = DBM:GetModLocalization("558")
L:SetGeneralLocalization({ name = "Командир Сараннис" })

L = DBM:GetModLocalization("559")
L:SetGeneralLocalization({ name = "Верховный ботаник Фрейвин" })

L = DBM:GetModLocalization("560")
L:SetGeneralLocalization({ name = "Скалезуб Скорбный" })

L = DBM:GetModLocalization("561")
L:SetGeneralLocalization({ name = "Ладж" })

L = DBM:GetModLocalization("562")
L:SetGeneralLocalization({ name = "Узлодревень" })

L = DBM:GetModLocalization("548")
L:SetGeneralLocalization({ name = "Зерекет Бездонный" })

L = DBM:GetModLocalization("549")
L:SetGeneralLocalization({ name = "Даллия Глашатай Судьбы" })

L = DBM:GetModLocalization("550")
L:SetGeneralLocalization({ name = "Провидец Гнева Соккорат" })

L = DBM:GetModLocalization("551")
L:SetGeneralLocalization({ name = "Предвестник Скайрисс" })
L:SetWarningLocalization({
	warnSplitSoon = "Скоро появится иллюзия",
	warnSplit = "Призвана иллюзия"
})
L:SetTimerLocalization({
	TimerNxtPrisoner = "Следующий пленник",
	TimerPullBoss = "Предвестник Скайрисс"
})
L:SetOptionLocalization({
	warnSplitSoon = "Предупреждать о скором появлении иллюзии",
	warnSplit = "Объявлять о появлении иллюзии",
	TimerNxtPrisoner = "Отсчитывать время до освобождения пленника",
	TimerPullBoss = "Отсчитывать время до вступления Скайрисса в бой"
})
L:SetMiscLocalization({
	Split = "Мы бесчисленны, как звезды! Мы заполоним вселенную!",
	Prisoner1 = "Я знаю, принцу это не понравится",
	Prisoner2 = "еще одно ужасное создание",
	Prisoner3 = "Как я здесь очутился",
	Prisoner4 = "Осталась последняя камера"
})

L = DBM:GetModLocalization("530")
L:SetGeneralLocalization({ name = "Селин Огненное Сердце" })
L:SetWarningLocalization({
	warningFelCrystal = "Разрушьте кристалл Скверны!"
})
L:SetTimerLocalization({
	timerFelCrystal = "Кристалл Скверны"
})
L:SetOptionLocalization({
	warningFelCrystal = "Предупреждать, когда Селин поглощает энергию кристалла",
	timerFelCrystal = "Отсчитывать время до следующего кристалла"
})
L:SetMiscLocalization({
	ChannelCrystalRU = "начинает поглощать энергию"
})

L = DBM:GetModLocalization("531")
L:SetGeneralLocalization({ name = "Вексалиус" })
L:SetWarningLocalization({
	warnEnergy = "Убейте чистую энергию!"
})
L:SetOptionLocalization({
	warnEnergy = "Предупреждать о появлении чистой энергии"
})
L:SetMiscLocalization({
	DischargeRU = "Не...удержать"
})

L = DBM:GetModLocalization("532")
L:SetGeneralLocalization({ name = "Жрица Делрисса" })

L = DBM:GetModLocalization("533")
L:SetGeneralLocalization({ name = "Кель'тас Солнечный Скиталец" })
L:SetMiscLocalization({
	KaelP2 = "Я переверну ваш мир... вверх... дном."
})
end
loadModule(pack.modId, pack.private)
end

-- PartyBC.lua
do
local function loadModule(...)
local addon, BC = ...

local instances = {248, 256, 259, 260, 262, 261, 247, 250, 252, 253, 772, 768, 258, 257, 254, 249}

function BC.New(id, tab, ...)
	local mod = DBM:NewMod(id, addon, tab, instances[tab])
	mod:SetRevision("20261220000000")
	mod:SetZone(mod.addon.mapId[tab], mod.addon.subTabs[tab])
	if select("#", ...) > 0 then
		mod:SetCreatureID(...)
		mod:RegisterCombat("combat")
	else
		mod.isTrashMod = true
		mod.noStatistics = true
	end
	return mod, mod:GetLocalizedStrings()
end

BC.Open = DBM.Dungeon.Open

function BC.TrashTimers(mod, cooldowns, first)
	local timers = {}
	for spell, cd in pairs(cooldowns) do
		timers[spell] = mod:NewCDTimer(cd, spell, nil, nil, nil, 3)
	end

	mod:RegisterEvents("PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "UNIT_DIED")

	function mod:PLAYER_REGEN_DISABLED()
		if not self.Options.Enabled then return end
		local guid = UnitGUID("target")
		local opening = guid and first[DBM:GetCIDFromGUID(guid)]
		if opening then
			for spell, delay in pairs(opening) do
				timers[spell]:Start(delay, guid)
			end
		end
	end

	function mod:UNIT_DIED(args)
		if not args.destGUID or not DBM:IsNonPlayableGUID(args.destGUID) then return end
		for _, timer in pairs(timers) do timer:Stop(args.destGUID) end
	end

	function mod:PLAYER_REGEN_ENABLED()
		for _, timer in pairs(timers) do timer:Stop() end
	end

	return function(spell, guid, delay)
		if guid and DBM:IsNonPlayableGUID(guid) then
			timers[spell]:Start(delay, guid)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_Ramp/Gargolmar.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Galgolmar", 1, 17306)
mod:SetModelOffset(-0.2, 0, -0.3)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 34645 19196 22857",
	"SPELL_AURA_APPLIED 36814 30641",
	"SPELL_AURA_APPLIED_DOSE 36814 30641"
)

local wound = mod:NewCDTimer(10, 36814, nil, nil, nil, 1)
local charge = mod:NewCDTimer(7, 34645, nil, nil, nil, 2)
local retaliation = mod:NewBuffActiveTimer(17, 22857, nil, "Melee", nil, 5)
local stacks = mod:NewStackAnnounce(36814, 2, nil, "Tank|Healer")
local stop = mod:NewSpecialWarningReflect(22857, "Melee", nil, nil, 1, 2)

function mod:SPELL_AURA_APPLIED(args)
	wound:Start()
	if args.amount then stacks:Show(args.destName, args.amount) end
end
mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 22857 then
		retaliation:Start()
		stop:Show(args.sourceName)
		stop:Play("stopattack")
	else
		charge:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_Ramp/Omor.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Omor", 1, 17308)
mod:SetModelOffset(-2, 0.8, -1)
mod:SetUsedIcons(8, 7, 6)
mod:AddSetIconOption("SetIconOnBaneTarget", 37566, true, 0, {8, 7, 6})
mod:AddRangeFrameOption(15, 37566)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 30637",
	"SPELL_AURA_APPLIED 37566 30695 31901",
	"SPELL_AURA_REMOVED 37566 30695 31901"
)

local bane = mod:NewTargetNoFilterAnnounce(37566, 3)
local move = mod:NewSpecialWarningMoveAway(37566, nil, nil, nil, 1, 2)
local yell = mod:NewYell(37566)
local orbital = mod:NewCDTimer(30.2, 30637, nil, nil, nil, 2)
local debuff = mod:NewTargetTimer(15, 37566, nil, nil, nil, 3)
local shield = mod:NewBuffActiveTimer(10, 31901, nil, nil, nil, 5)

function mod:OnCombatStart(delay)
	self.vb.icon = 8
	BC.Open(orbital, 24.5, delay)
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START()
	orbital:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31901 then
		shield:Start()
		return
	end
	debuff:Start(nil, args.destName)
	if self.Options.SetIconOnBaneTarget then
		local icon = self.vb.icon or 8
		self:SetIcon(args.destName, icon, 15)
		self.vb.icon = icon == 6 and 8 or icon - 1
	end
	if args:IsPlayer() then
		move:Show()
		move:Play("runout")
		yell:Yell()
		if self.Options.RangeFrame then DBM.RangeCheck:Show(15) end
	else
		bane:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 31901 then
		shield:Stop()
		return
	end
	debuff:Stop(args.destName)
	if self.Options.SetIconOnBaneTarget then self:RemoveIcon(args.destName) end
	if args:IsPlayer() and self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_Ramp/Vazruden.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("529", 1, 17537, 17307)
mod:SetModelID(17307)
mod:SetModelOffset(-0.2, 0, -0.3)
mod:RegisterKill("kill", 17537, 17307)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 22686",
	"SPELL_CAST_SUCCESS 36921 33793",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local roar = mod:NewCDTimer(21, 22686, nil, nil, nil, 3)
local fire = mod:NewCDTimer(12, 36921, nil, nil, nil, 3)
local interrupt = mod:NewSpecialWarningInterrupt(22686, "HasInterrupt", nil, nil, 1, 2)
local move = mod:NewSpecialWarningMove(36921, nil, nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	roar:Start()
	if self:CheckInterruptFilter(args.sourceGUID, false, true) then
		interrupt:Show(args.sourceName)
		interrupt:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 36921 then fire:Start() end
	if args:IsPlayer() and self:AntiSpam(2, 1) then
		move:Show()
		move:Play("watchstep")
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.EmoteNazan, 1, true) then
		fire:Start()
		roar:Start(5)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_Ramp/HRTrash.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("HRTrash", 1)
mod:SetModelID(17280)
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

local timerDogs = mod:NewTimer(16, "Dogs", 53186)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self.Options.Enabled and msg == L.yellDogs then
		timerDogs:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_BloodFurnace/Maker.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("TheMaker", 2, 17381)
mod:SetModelOffset(-4, 0, -0.4)
mod:SetUsedIcons(6)
mod:AddSetIconOption("SetIconOnDominateMind", 30923, true, 0, {6})
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 30925",
	"SPELL_AURA_APPLIED 30923 30925",
	"SPELL_AURA_REMOVED 30923"
)

DBM.MindControl:Register(mod, 30923)
local warnControl = mod:NewTargetAnnounce(30923, 4)
local bomb = mod:NewCDTimer(10, 30925, nil, nil, nil, 2)
local controlCD = mod:NewCDTimer(30, 30923, nil, nil, nil, 2)
local control = mod:NewTargetTimer(10, 30923, nil, nil, nil, 3)
local intervals = {25.1, 30.1}

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17381, "The Maker")
	self.vb.control = 0
	BC.Open(bomb, 5, delay)
	BC.Open(controlCD, 34.5, delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 17381, "The Maker", wipe)
end

function mod:SPELL_CAST_SUCCESS()
	if self:AntiSpam(1, 1) then bomb:Start() end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 30925 then
		self:SPELL_CAST_SUCCESS()
		return
	end
	warnControl:Show(args.destName)
	control:Start(nil, args.destName)
	self.vb.control = (self.vb.control or 0) + 1
	controlCD:Start(intervals[self.vb.control])
	if self.Options.SetIconOnDominateMind then self:SetIcon(args.destName, 6, 10) end
end

function mod:SPELL_AURA_REMOVED(args)
	control:Stop(args.destName)
	if self.Options.SetIconOnDominateMind then self:RemoveIcon(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_BloodFurnace/Broggok.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Broggok", 2, 17380)
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 30916 38459 30917 30913")

local cloud = mod:NewCDTimer(20, 30916, nil, nil, nil, 3)
local poison = mod:NewCDTimer(5, 38459, nil, nil, nil, 3)
local spray = mod:NewSpellAnnounce(30913, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 30916 then
		cloud:Start()
	elseif args.spellId == 30913 then
		spray:Show()
	else
		poison:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_BloodFurnace/Kelidan.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Kelidan", 2, 17377)
mod:SetModelOffset(0, 0, -0.1)
mod:RegisterEventsInCombat(
	"SPELL_AURA_REMOVED 30935",
	"SPELL_AURA_APPLIED 30940 30939"
)

local circle = mod:NewCDTimer(28, 30940, nil, nil, nil, 2)
local explosion = mod:NewTimer(5, "Explosion", 37371, nil, nil, 2)
local volley = mod:NewCDTimer(25, 30939, nil, nil, nil, 2)
local run = mod:NewSpecialWarningRun(30940, nil, nil, nil, 4, 2)

function mod:SPELL_AURA_REMOVED()
	circle:Start(15)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 30940 then
		run:Show()
		run:Play("justrun")
		circle:Start()
		explosion:Start()
	elseif self:AntiSpam(1, 1) then
		volley:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_BloodFurnace/BloodFurnaceTrash.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("BloodFurnaceTrash", 2)
mod:SetModelID(17414)
mod:RegisterEvents(
	"SPELL_CAST_START 30851 30853 16102",
	"SPELL_CAST_SUCCESS 32784 6726 31900",
	"SPELL_AURA_APPLIED 6726"
)

local start = BC.TrashTimers(mod, {
	[32784] = 20, [6726] = 24, [31900] = 17, [30851] = 10, [16102] = 15
}, {
	[17414] = { [32784] = 5, [6726] = 10 },
	[17398] = { [31900] = 7 },
	[17395] = { [16102] = 15 }
})
local bomb = mod:NewTargetAnnounce(32784, 4)
local move = mod:NewSpecialWarningMoveAway(32784, nil, nil, nil, 1, 2)
local silence = mod:NewTargetAnnounce(6726, 3)
local flames = mod:NewSpellAnnounce(16102, 3)
local summon = mod:NewSpecialWarningInterrupt(30851, "HasInterrupt", nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	if args.spellId == 16102 then
		flames:Show()
		start(16102, args.sourceGUID)
	else
		start(30851, args.sourceGUID)
		if self:CheckInterruptFilter(args.sourceGUID, false, true) then
			summon:Show(args.sourceName)
			summon:Play("kickcast")
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(args.spellId, args.sourceGUID)
	if args.spellId == 32784 and args.destName then
		if args:IsPlayer() then
			move:Show()
			move:Play("runout")
		else
			bomb:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if self.Options.Enabled and args:IsDestTypePlayer() then silence:Show(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_ShatteredHalls/Nethekurse.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("566", 3, 16807)
mod:SetModelOffset(-1, 0.4, -0.4)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 30496"
)

local warnShadowFissure = mod:NewSpellAnnounce(30496, 3)

local timerShadowFissureCD = mod:NewNextTimer(8.5, 30496, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(timerShadowFissureCD, 8.3, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 30496 then
		warnShadowFissure:Show()
		timerShadowFissureCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_ShatteredHalls/Porung.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("728", 3, 20923)
mod.statTypes = "heroic,mythic"
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 845")

local cleave = mod:NewSpellAnnounce(845, 2, nil, "Melee")

function mod:SPELL_CAST_SUCCESS(args)
	if self:GetCIDFromGUID(args.sourceGUID) == 20923 then cleave:Show() end
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_ShatteredHalls/Omrogg.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("568", 3, 16809)
mod:SetModelOffset(0, 0, -0.1)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 30618 30584 39001",
	"SPELL_AURA_APPLIED 30599",
	"SPELL_AURA_REMOVED 30599"
)

local aggro = mod:NewTargetAnnounce(30618, 3)
local fear = mod:NewSpellAnnounce(30584, 3)
local blast = mod:NewSpellAnnounce(39001, 2)
local hammer = mod:NewBuffActiveTimer(18, 30599, nil, nil, nil, 5)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 30618 then
		aggro:Show(args.destName or DBM_COMMON_L.UNKNOWN)
	elseif args.spellId == 30584 then
		fear:Show()
	else
		blast:Show()
	end
end

function mod:SPELL_AURA_APPLIED()
	hammer:Start()
end

function mod:SPELL_AURA_REMOVED()
	hammer:Stop()
end
end
loadModule(pack.modId, pack.private)
end

-- Hellfire_ShatteredHalls/Kargath.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("569", 3, 16808)
mod:SetModelOffset(-0.4, 0.1, -0.4)

mod:RegisterEventsInCombat(
	"UNIT_SPELLCAST_START boss1 target focus",
	"SPELL_CAST_START 30738"
)

local warnHeathenGuard = mod:NewAnnounce("warnHeathen", 2, "Interface\\Icons\\Ability_Warrior_RallyingCry")
local warnReaverGuard = mod:NewAnnounce("warnReaver", 2, "Interface\\Icons\\Ability_Warrior_RallyingCry")
local warnSharpShooterGuard = mod:NewAnnounce("warnSharpShooter", 2, "Interface\\Icons\\Ability_Warrior_RallyingCry")

local specWarnBladeDance = mod:NewSpecialWarningSpell(30739, nil, nil, nil, 2, 2)

local timerHeathenCD = mod:NewTimer(21, "timerHeathen", "Interface\\Icons\\Ability_Warrior_RallyingCry", nil, nil, 1)
local timerReaverCD = mod:NewTimer(21, "timerReaver", "Interface\\Icons\\Ability_Warrior_RallyingCry", nil, nil, 1)
local timerSharpShooterCD = mod:NewTimer(21, "timerSharpShooter", "Interface\\Icons\\Ability_Warrior_RallyingCry", nil, nil, 1)
local timerBladeDanceCD = mod:NewCDTimer(35, 30739, nil, nil, nil, 2)

local guards = {timerHeathenCD, timerReaverCD, timerSharpShooterCD}
local warnings = {warnHeathenGuard, warnReaverGuard, warnSharpShooterGuard}

local function Adds(self)
	if not self:IsInCombat() then return end
	local index = self.vb.addSet % 3 + 1
	self.vb.addSet = self.vb.addSet + 1
	warnings[index]:Show(self.vb.addSet.."-"..index)
	guards[index % 3 + 1]:Start()
	self:Schedule(21, Adds, self)
end

function mod:OnCombatStart(delay)
	local elapsed = delay < 27.5 and 0 or math.floor((delay - 27.5) / 21) + 1
	local remaining = 27.5 + elapsed * 21 - delay
	self.vb.addSet = elapsed
	guards[elapsed % 3 + 1]:Start(remaining)
	self:Schedule(remaining, Adds, self)
	BC.Open(timerBladeDanceCD, 72, delay)
end

function mod:SPELL_CAST_START()
	self:OnSync("BladeDance")
end

function mod:UNIT_SPELLCAST_START(unit, spellName)
	if self:GetUnitCreatureId(unit) == 16808 and spellName == GetSpellInfo(30738) then
		self:SendSync("BladeDance")
	end
end

function mod:OnSync(msg)
	if msg == "BladeDance" and self:IsInCombat() and self:AntiSpam(3, 1) then
		specWarnBladeDance:Show()
		timerBladeDanceCD:Start()
		specWarnBladeDance:Play("aesoon")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Slavepens/Mennu.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("570", 4, 17941)
mod:SetModelOffset(-0.4, 0, -0.3)
mod:RegisterEventsInCombat(
	"SPELL_SUMMON 31991 31985 34980 31981 31983",
	"SPELL_CAST_SUCCESS 31991 31985 34980 31981 31983 35010",
	"SPELL_DAMAGE 35010"
)

local skin = mod:NewSpellAnnounce(31985, 2)
local heal = mod:NewSpellAnnounce(34980, 3)
local nova = mod:NewSpecialWarningMove(31991, false, nil, nil, 1, 2)
local lightning = mod:NewCDTimer(7, 35010, nil, nil, nil, 3)
local totem = mod:NewCDTimer(10, 31985, nil, nil, nil, 1)

function mod:OnCombatStart(delay)
	BC.Open(lightning, 8, delay)
	BC.Open(totem, 20, delay)
end

function mod:SPELL_DAMAGE(sourceGUID)
	if self:GetCIDFromGUID(sourceGUID) == 17941 and self:AntiSpam(2, 1) then lightning:Start() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 35010 then
		self:SPELL_DAMAGE(args.sourceGUID)
	elseif self:AntiSpam(1, args.spellId) then
		totem:Start()
		if args.spellId == 31991 then
			nova:Show()
			nova:Play("runaway")
		elseif args.spellId == 31985 then
			skin:Show()
		elseif args.spellId == 34980 then
			heal:Show()
		end
	end
end
mod.SPELL_SUMMON = mod.SPELL_CAST_SUCCESS
end
loadModule(pack.modId, pack.private)
end

-- Coil_Slavepens/Rokmar.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("571", 4, 17991)
mod:SetModelOffset(-3, 0, -0.8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 35008",
	"SPELL_AURA_APPLIED 31956 38801 34970"
)

local WarnFrenzy = mod:NewSpellAnnounce(34970)

local specWarnWound = mod:NewSpecialWarningTarget(38801, "Healer", nil, nil, 1, 7)

local spit = mod:NewCDTimer(16, 35008, nil, nil, nil, 3)
local wound = mod:NewCDTimer(25, 38801, nil, nil, nil, 5)

function mod:OnCombatStart(delay)
	BC.Open(wound, 10, delay)
	BC.Open(spit, 14, delay)
end

function mod:SPELL_CAST_START()
	spit:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(31956, 38801) then
		wound:Start()
		specWarnWound:Show(args.destName)
		specWarnWound:Play("healfull")
	elseif args.spellId == 34970 then
		WarnFrenzy:Show(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Slavepens/Quagmirran.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("572", 4, 17942)
mod:SetModelOffset(-2, 0.4, -1)
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 38153 39340 34780 32055")

local spray = mod:NewCDTimer(22, 38153, nil, nil, nil, 3)
local poison = mod:NewCDTimer(24, 39340, nil, nil, nil, 2)
local uppercut = mod:NewCDTimer(22, 32055, nil, nil, nil, 5)

function mod:OnCombatStart(delay)
	BC.Open(uppercut, 20, delay)
	BC.Open(spray, 25, delay)
	BC.Open(poison, 33, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38153 then
		spray:Start()
	elseif args.spellId == 32055 then
		uppercut:Start()
	else
		poison:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Slavepens/SlavePensTrash.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("SlavePensTrash", 4)
mod:SetModelID(17957)
mod:RegisterEvents(
	"SPELL_CAST_START 31554",
	"SPELL_CAST_SUCCESS 19134",
	"SPELL_AURA_APPLIED 30923 35280"
)

local start = BC.TrashTimers(mod, {
	[19134] = 28, [31554] = 13.2, [35280] = 10
}, {
	[17957] = { [19134] = 15 },
	[17958] = { [31554] = 11 },
	[17960] = { [35280] = 10 }
})
local reflect = mod:NewSpellAnnounce(31554, 2)
local fear = mod:NewSpellAnnounce(19134, 3)
local control = mod:NewTargetAnnounce(30923, 3)

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(31554, args.sourceGUID)
	reflect:Show()
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(19134, args.sourceGUID)
	fear:Show()
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	start(35280, args.sourceGUID)
	control:Show(args.destName)
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Underbog/Hungarfen.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("576", 5, 17770)
mod:SetModelOffset(-2, 0.4, -1)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 31673 38739"
)

local warnFoulSpores = mod:NewSpecialWarningRun(31673, nil, nil, nil, 4, 2)

local geyser = mod:NewCDTimer(30, 38739, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(geyser, 30, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38739 then
		geyser:Start()
	else
		warnFoulSpores:Show()
		warnFoulSpores:Play("runout")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Underbog/Ghazan.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Ghaz'an", 5, 18105)
mod:RegisterEventsInCombat("SPELL_AURA_APPLIED 15716", "SPELL_CAST_SUCCESS 34290 34268 38737 34267")

local enrage = mod:NewSpellAnnounce(15716, 4)
local breath = mod:NewCDTimer(6, 34268, nil, nil, nil, 3)
local swipe = mod:NewCDTimer(10, 38737, nil, nil, nil, 3)
local spit = mod:NewCDTimer(8, 34290, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(breath, 2, delay)
	BC.Open(swipe, 10, delay)
end

function mod:SPELL_AURA_APPLIED()
	enrage:Show()
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 34290 then
		spit:Start()
	elseif args.spellId == 34268 then
		breath:Start()
	else
		swipe:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Underbog/Muselek.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("578", 5, 17826)
mod:SetModelOffset(-0.4, 0, 0.3)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 39435",
	"SPELL_AURA_APPLIED 31429 34971"
)

local warnRoar = mod:NewSpellAnnounce(31429, 2)
local warnFrenzy = mod:NewSpellAnnounce(34971, 4)

local charge = mod:NewTargetAnnounce(39435, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args.destName then charge:Show(args.destName) end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31429 then
		warnRoar:Show()
	elseif args.spellId == 34971 then
		warnFrenzy:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Underbog/Stalker.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("The Black Stalker", 5, 17882)
mod:SetModelOffset(-0.4, 1.5, -0.3)
mod:SetUsedIcons(8, 7)
mod:AddSetIconOption("SetIconOnCharge", 31715, true, 0, {8, 7})
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 31717",
	"SPELL_CAST_SUCCESS 31715 38755",
	"SPELL_SUMMON 38755",
	"SPELL_AURA_APPLIED 31704 31715",
	"SPELL_AURA_REMOVED 31715"
)

local levitate = mod:NewTargetNoFilterAnnounce(31704, 2, nil, "RemoveMagic|Healer")
local charge = mod:NewTargetAnnounce(31715, 3)
local move = mod:NewSpecialWarningMoveAway(31715, nil, nil, nil, 1, 2)
local summon = mod:NewCDTimer(58.8, 38755, nil, nil, nil, 1)
local lightning = mod:NewCDTimer(14, 31717, nil, nil, nil, 3)
local static = mod:NewCDTimer(10, 31715, nil, nil, nil, 3)
local charged = mod:NewTargetTimer(12, 31715, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17882, "The Black Stalker")
	self.vb.icon = 8
	BC.Open(summon, 58.8, delay)
	BC.Open(lightning, 14, delay)
	BC.Open(static, 10, delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 17882, "The Black Stalker", wipe)
end

function mod:SPELL_CAST_START()
	lightning:Start()
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38755 then
		if self:AntiSpam(2, 1) then summon:Start() end
	elseif self:AntiSpam(1, 2) then
		static:Start()
	end
end
mod.SPELL_SUMMON = mod.SPELL_CAST_SUCCESS

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31704 then
		levitate:Show(args.destName)
		return
	end
	if self:AntiSpam(1, 2) then static:Start() end
	charged:Start(nil, args.destName)
	if self.Options.SetIconOnCharge then
		local icon = self.vb.icon or 8
		self:SetIcon(args.destName, icon, 12)
		self.vb.icon = icon == 8 and 7 or 8
	end
	if args:IsPlayer() then
		move:Show()
		move:Play("runout")
	else
		charge:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	charged:Stop(args.destName)
	if self.Options.SetIconOnCharge then self:RemoveIcon(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Underbog/UnderbogTrash.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("UnderbogTrash", 5)
mod:SetModelID(17734)
mod:RegisterEvents("SPELL_AURA_APPLIED 32065")

local rot = mod:NewTargetAnnounce(32065, 2)

function mod:SPELL_AURA_APPLIED(args)
	if self.Options.Enabled and args:IsDestTypePlayer() then rot:Show(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Steamvault/Thespia.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("573", 6, 17797)
mod:SetModelScale(0.95)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 25033",
	"SPELL_AURA_APPLIED 31718 31481",
	"SPELL_AURA_REMOVED 31718 31481"
)

local warningCloud = mod:NewSpellAnnounce(25033, 2)
local warningWinds = mod:NewTargetNoFilterAnnounce(31718, 2)
local warningBurst = mod:NewTargetNoFilterAnnounce(31481, 3)

local timerWinds = mod:NewTargetTimer(6, 31718, nil, nil, nil, 3)
local timerBurst = mod:NewTargetTimer(10, 31481, nil, nil, nil, 3)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 25033 then
		warningCloud:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31718 then
		warningWinds:Show(args.destName)
		timerWinds:Start(nil, args.destName)
	elseif args.spellId == 31481 then
		warningBurst:Show(args.destName)
		timerBurst:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 31718 then
		timerWinds:Stop(args.destName)
	elseif args.spellId == 31481 then
		timerBurst:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Steamvault/Steamrigger.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("574", 6, 17796)
mod:SetModelOffset(-10, 0, 1)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 35107",
	"SPELL_AURA_REMOVED 35107",
	"CHAT_MSG_MONSTER_YELL"
)

local WarnNet = mod:NewTargetAnnounce(35107, 2)

local specWarnSummon = mod:NewSpecialWarning("warnSummon", "-Healer", nil, nil, 1, 2)

local timerNet = mod:NewTargetTimer(6, 35107, nil, nil, nil, 3)

local enrageTimer = mod:NewBerserkTimer(300)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		BC.Open(enrageTimer, 300, delay)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 35107 then
		WarnNet:Show(args.destName)
		timerNet:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 35107 then
		timerNet:Stop(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.Mechs then
		specWarnSummon:Show()
		specWarnSummon:Play("killmob")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Coil_Steamvault/Kalithresh.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("575", 6, 17798)
mod:SetModelScale(0.95)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 31543",
	"SPELL_AURA_APPLIED 31534"
)

local WarnChannel = mod:NewSpellAnnounce(31543, 2)

local specWarnReflect = mod:NewSpecialWarningReflect(31534, "-Melee", nil, nil, 1, 2)

local timerReflect = mod:NewBuffActiveTimer(8, 31534, nil, nil, nil, 5)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 31543 then
		WarnChannel:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31534 then
		timerReflect:Start()
		specWarnReflect:Show(args.destName)
		specWarnReflect:Play("stopattack")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_Crypts/Shirrak.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("Shirrak", 7, 18371)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 32264",
	"SPELL_CAST_SUCCESS 39382 36383 32265",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local target = mod:NewTargetAnnounce(32300, 3)
local dodge = mod:NewSpecialWarningDodge(32300, nil, nil, nil, 1, 2)
local suppression = mod:NewCDTimer(3.3, 32264, nil, nil, nil, 1)
local bite = mod:NewCDTimer(10, 39382, nil, nil, nil, 1)
local focus = mod:NewCDTimer(15, 32300, nil, nil, nil, 3)
local attraction = mod:NewCDTimer(30, 32265, nil, nil, nil, 1)

function mod:OnCombatStart(delay)
	BC.Open(suppression, 3.3, delay)
	BC.Open(bite, 10, delay)
	BC.Open(focus, 15, delay)
	BC.Open(attraction, 30, delay)
end

function mod:SPELL_AURA_APPLIED()
	if self:AntiSpam(1, 1) then suppression:Start() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 32265 then
		attraction:Start()
	else
		bite:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, sender, _, _, name)
	if sender ~= L.name and not msg:find(L.Focus, 1, true) then return end
	if not name or name == "" then name = msg:match(L.FocusTarget) end
	if not name or not self:AntiSpam(2, 2) then return end
	focus:Start()
	if name == UnitName("player") then
		dodge:Show()
		dodge:Play("watchstep")
	else
		target:Show(name)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_Crypts/Maladaar.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Maladaar", 7, 18373)
mod:SetModelScale(0.85)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 32421 16856",
	"SPELL_CAST_START 32346",
	"SPELL_SUMMON 32424",
	"SPELL_AURA_APPLIED 16856"
)

local timerScreamCD = mod:NewCDTimer(33, 32421)
local timerSoulCD = mod:NewCDTimer(25, 32346)
local timerMortalCD = mod:NewCDTimer(30, 16856)
local timerMortal = mod:NewTargetTimer(5, 16856, nil, "Tank|Healer")
local specWarnSoul = mod:NewSpecialWarningYou(32346, nil, nil, nil, 1, 2)
local warnSoul = mod:NewTargetAnnounce(32346, 3)

function mod:OnCombatStart(delay)
	self.vb.avatar = nil
	BC.Open(timerScreamCD, 33, delay)
	BC.Open(timerSoulCD, 25, delay)
end

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(32424) then
		self.vb.avatar = args.destGUID
		timerMortalCD:Start(10)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(32346) then
		timerSoulCD:Start()
		if args.destName then warnSoul:Show(args.destName) end
		if args:IsPlayer() then
			specWarnSoul:Show()
			specWarnSoul:Play("targetyou")
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(32421) then
		timerScreamCD:Start()
	elseif args:IsSpellID(16856) and self.vb.avatar and args.sourceGUID == self.vb.avatar then
		timerMortalCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(16856) and self.vb.avatar and args.sourceGUID == self.vb.avatar then
		timerMortal:Start(nil, args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_Tombs/AuctTombsTrash.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("AuctTombsTrash", 8)
mod:SetModelID(18313)
mod:RegisterEvents(
	"SPELL_AURA_APPLIED 34925 13323 34940 34922",
	"SPELL_CAST_START 34945 15785 34931 13323 34934",
	"SPELL_CAST_SUCCESS 32353 38065 34322 37669 38064 34940 32316",
	"SPELL_SUMMON 32316"
)

local start = BC.TrashTimers(mod, {
	[32353] = 15, [38065] = 18, [34322] = 20, [37669] = 15,
	[38064] = 11, [34940] = 12, [32316] = 15, [34934] = 10
}, {
	[18313] = { [32353] = 15 },
	[19307] = { [38065] = 9, [34322] = 15 },
	[18317] = { [37669] = 7 },
	[18315] = { [38064] = 6 },
	[18314] = { [34940] = 7 },
	[18312] = { [32316] = 15 }
})
local curse = mod:NewTargetNoFilterAnnounce(34925, 2)
local polymorph = mod:NewTargetAnnounce(13323, 3)
local gouge = mod:NewTargetAnnounce(34940, 2)
local shadows = mod:NewSpecialWarningDispel(34922, "RemoveMagic", nil, nil, 1, 2)
local dispel = mod:NewSpecialWarningDispel(13323, "RemoveMagic", nil, nil, 1, 2)
local fiend = mod:NewSpellAnnounce(32353, 3)
local wraith = mod:NewSpellAnnounce(32316, 3)
local fear = mod:NewSpellAnnounce(34322, 3)
local coil = mod:NewTargetAnnounce(38065, 2)
local burn = mod:NewSpecialWarningInterrupt(15785, "HasInterrupt", nil, nil, 1, 2)
local interrupts = {
	[34945] = mod:NewSpecialWarningInterrupt(34945, "HasInterrupt", nil, nil, 1, 2),
	[15785] = burn,
	[34931] = burn,
	[13323] = mod:NewSpecialWarningInterrupt(13323, "HasInterrupt", nil, nil, 1, 2),
	[34934] = mod:NewSpecialWarningInterrupt(34934, "HasInterrupt", nil, nil, 1, 2)
}

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	if args.spellId == 34925 then
		curse:Show(args.destName)
	elseif args.spellId == 34940 then
		gouge:Show(args.destName)
	else
		if args.spellId == 13323 then polymorph:Show(args.destName) end
		if self:CheckDispelFilter("magic") then
			local warning = args.spellId == 13323 and dispel or shadows
			warning:Show(args.destName)
			warning:Play("dispelnow")
		end
	end
end

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	if args.spellId == 34934 then start(34934, args.sourceGUID) end
	if self:CheckInterruptFilter(args.sourceGUID, false, true) then
		local warning = interrupts[args.spellId]
		warning:Show(args.sourceName)
		warning:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(args.spellId, args.sourceGUID)
	if args.spellId == 32353 then
		fiend:Show()
	elseif args.spellId == 32316 then
		wraith:Show()
	elseif args.spellId == 34322 then
		fear:Show()
	elseif args.spellId == 38065 and args.destName then
		coil:Show(args.destName)
	end
end

function mod:SPELL_SUMMON(args)
	if self.Options.Enabled then start(34934, args.destGUID, 5) end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_Tombs/Pandemonius.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Pandemonius", 8, 18341)
mod:SetModelScale(0.6)
mod:SetModelOffset(0, 0, 0.8)
mod:RegisterEventsInCombat("SPELL_CAST_START 32358 38759 38760 32325")

local reflect = mod:NewSpecialWarningReflect(32358, nil, nil, nil, 1, 2)
local shell = mod:NewBuffActiveTimer(7, 32358, nil, nil, nil, 5)
local nextShell = mod:NewCDTimer(20, 38759, nil, nil, nil, 5)
local blast = mod:NewCDTimer(20, 38760, nil, nil, nil, 2)

function mod:OnCombatStart(delay)
	BC.Open(blast, 20, delay)
	BC.Open(nextShell, 20, delay)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(32358, 38759) then
		shell:Start()
		nextShell:Start()
		reflect:Show(args.sourceName)
		reflect:Play("stopattack")
	elseif self:AntiSpam(10, 1) then
		blast:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_Tombs/Tavarok.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Tavarok", 8, 18343)
mod:SetModelScale(0.5)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 33919",
	"SPELL_AURA_APPLIED 32361 33919",
	"SPELL_AURA_REMOVED 32361"
)

local WarnPrison = mod:NewTargetNoFilterAnnounce(32361, 3)

local specWarnQuake = mod:NewSpecialWarningSpell(33919, nil, nil, nil, 2, 2)

local timerEarthquakeCD = mod:NewCDTimer(22, 33919, nil, nil, nil, 2)
local timerPrisonCD = mod:NewCDTimer(17.8, 32361, nil, nil, nil, 2)
local timerPrison = mod:NewTargetTimer(5, 32361, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(timerEarthquakeCD, 10, delay)
	BC.Open(timerPrisonCD, 17, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 33919 then
		specWarnQuake:Show()
		specWarnQuake:Play("stunsoon")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 32361 then
		WarnPrison:Show(args.destName)
		timerPrison:Start(nil, args.destName)
		timerPrisonCD:Start()
	elseif self:AntiSpam(1, 1) then
		timerEarthquakeCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 32361 then
		timerPrison:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_Tombs/Shaffar.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Shaffar", 8, 18344)
mod:SetModelScale(0.5)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 32363 32364",
	"SPELL_CAST_SUCCESS 32365 34605 33548 32371",
	"UNIT_SPELLCAST_SUCCEEDED boss1 target focus"
)

local adds = mod:NewSpecialWarningAdds(32371, "-Healer", nil, nil, 1, 2)
local fire = mod:NewCDTimer(5, 32363, nil, nil, nil, 3)
local frost = mod:NewCDTimer(5, 32364, nil, nil, nil, 3)
local nova = mod:NewCDTimer(24, 32365, nil, nil, nil, 2)
local blink = mod:NewCDTimer(24, 34605, nil, nil, nil, 3)
local beacon = mod:NewTimer(10, "TimerEtherealOrb", 32371, nil, nil, 1)
local apprentice = mod:NewTimer(10, "TimerEtherealSpawn", 32369, nil, nil, 1)

local function nextAdds(self)
	if not self:IsInCombat() then return end
	beacon:Start()
	apprentice:Start()
	self:Schedule(10, nextAdds, self)
end

function mod:OnCombatStart(delay)
	BC.Open(fire, 5, delay)
	BC.Open(frost, 5, delay)
	BC.Open(nova, 15, delay)
	BC.Open(blink, 16, delay)
	local remaining = 10 - delay % 10
	beacon:Start(remaining)
	apprentice:Start(remaining)
	self:Schedule(remaining, nextAdds, self)
end

function mod:SPELL_CAST_START(args)
	if self:GetCIDFromGUID(args.sourceGUID) ~= 18344 then return end
	if args.spellId == 32363 then fire:Start() else frost:Start() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 32365 then
		nova:Start()
	elseif args.spellId == 32371 then
		self:OnSync("Adds")
	else
		blink:Start()
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	if self:GetUnitCreatureId(unit) == 18344 and spellName == GetSpellInfo(32371) then
		self:SendSync("Adds")
	end
end

function mod:OnSync(msg)
	if msg ~= "Adds" or not self:IsInCombat() or not self:AntiSpam(5, 1) then return end
	self:Unschedule(nextAdds)
	nextAdds(self)
	adds:Show()
	adds:Play("killmob")
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_Tombs/Yor.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Yor", 8, 22930)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 36405 34716",
	"SPELL_CAST_START 38361 41438"
)

local warnStomp = mod:NewSpellAnnounce(36405, 2)
local timerBreathCD = mod:NewCDTimer(7.5, 38361)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(38361, 41438) then
		timerBreathCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(36405, 34716) then
		warnStomp:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_SethekkHalls/Syth.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("541", 9, 18472)
mod:SetModelScale(0.9)
mod:RegisterEventsInCombat("SPELL_SUMMON 33537 33538 33539 33540", "SPELL_CAST_SUCCESS 21401 12548")

local summon = mod:NewAnnounce("warnSummon", 3, 33537)
local shock = mod:NewCDTimer(10, 21401, nil, nil, nil, 3)

function mod:SPELL_SUMMON()
	if self:AntiSpam(3, 1) then
		summon:Show()
		shock:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if self:GetCIDFromGUID(args.sourceGUID) == 18472 then shock:Start() end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_SethekkHalls/Anzu.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("542", 9, 23035)
mod.statTypes = "heroic,mythic"

mod:SetModelScale(0.5)
mod:SetModelOffset(0, 1, 3)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 40184",
	"SPELL_AURA_APPLIED 40321 40184 40303",
	"SPELL_AURA_REMOVED 40303 40321",
	"UNIT_HEALTH boss1 target focus",
	"CHAT_MSG_MONSTER_EMOTE"
)

local warnBirds = mod:NewAnnounce("warnBrood", 2, 32038)
local warnStoned = mod:NewAnnounce("warnStoned", 1, 32810, false)
local warnCyclone = mod:NewTargetAnnounce(40321, 2)
local warnSpellBomb = mod:NewTargetAnnounce(40303, 2)

local specWarnScreech = mod:NewSpecialWarningSpell(40184, nil, nil, nil, 2, 2)

local timerScreech = mod:NewCastTimer(5, 40184, nil, nil, nil, 2)
local timerScreechDebuff = mod:NewBuffActiveTimer(6, 40184, nil, nil, nil, 3)
local timerCyclone = mod:NewTargetTimer(6, 40321, nil, nil, nil, 3)
local timerSpellBomb = mod:NewTargetTimer(8, 40303, nil, nil, nil, 3)
local timerScreechCD = mod:NewCDTimer(30, 40184, nil, nil, nil, 2)

mod.vb.warnedbirds1 = false
mod.vb.warnedbirds2 = false

function mod:OnCombatStart(delay)
	BC.Open(timerScreechCD, 30, delay)
	self.vb.warnedbirds1 = false
	self.vb.warnedbirds2 = false
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 40184 then
		specWarnScreech:Show()
		specWarnScreech:Play("aesoon")
		timerScreech:Start()
		timerScreechCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 40321 then
		warnCyclone:Show(args.destName)
		timerCyclone:Start(nil, args.destName)
	elseif args.spellId == 40184 then
		if self:AntiSpam(1, 1) then timerScreechDebuff:Start() end
	elseif args.spellId == 40303 then
		warnSpellBomb:Show(args.destName)
		timerSpellBomb:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 40303 then
		timerSpellBomb:Stop(args.destName)
	else
		timerCyclone:Stop(args.destName)
	end
end

function mod:UNIT_HEALTH(uId)
	if self:GetUnitCreatureId(uId) ~= 23035 or UnitHealthMax(uId) <= 0 then return end
	if not self.vb.warnedbirds1 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.70 then
		self.vb.warnedbirds1 = true
		warnBirds:Show()
	elseif not self.vb.warnedbirds2 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.37 then
		self.vb.warnedbirds2 = true
		warnBirds:Show()
	end
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg, npc)
	if msg:find(L.BirdStone, 1, true) then
		warnStoned:Show(npc)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_SethekkHalls/Ikiss.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("543", 9, 18473)
mod:SetModelScale(0.85)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 38197 40425 43309 38245",
	"SPELL_CAST_SUCCESS 35059 40424 38194",
	"SPELL_AURA_APPLIED 38245 43309 35032",
	"SPELL_AURA_REMOVED 38245 43309"
)

local sheep = mod:NewTargetAnnounce(38245, 3)
local slow = mod:NewSpecialWarningYou(35032, nil, nil, nil, 1, 2)
local hide = mod:NewSpecialWarningSpell(38197, nil, nil, nil, 3, 2)
local explosion = mod:NewCastTimer(5, 38197, nil, nil, nil, 2)
local volley = mod:NewCDTimer(11, 40424, nil, nil, nil, 2)
local polymorph = mod:NewCDTimer(20, 43309, nil, nil, nil, 3)
local duration = mod:NewTargetTimer(6, 43309, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(volley, 4, delay)
	BC.Open(polymorph, 7, delay)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(38197, 40425) then
		hide:Show()
		hide:Play("findshelter")
		explosion:Start()
	else
		polymorph:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 38194 then
		explosion:Start(6)
	else
		volley:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId ~= 35032 then
		sheep:Show(args.destName)
		duration:Start(nil, args.destName)
	elseif args:IsPlayer() then
		slow:Show()
		slow:Play("targetyou")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	duration:Stop(args.destName)
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_SethekkHalls/TrashSethek.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("TrashSethek", 9)
mod:SetModelID(18326)
mod:SetUsedIcons(8)
mod:AddSetIconOption("TotemIcons", 32764, true, 5, {8})
mod:RegisterEvents(
	"SPELL_SUMMON 32764",
	"SPELL_CAST_SUCCESS 35120",
	"SPELL_AURA_APPLIED 35120 35013"
)

local totem = mod:NewSpellAnnounce(32764, 4)
local control = mod:NewTargetAnnounce(35120, 3)
local shrink = mod:NewTargetAnnounce(35013, 2)

function mod:SPELL_SUMMON(args)
	if not self.Options.Enabled then return end
	totem:Show()
	if self.Options.TotemIcons and args.destGUID then
		self:ScanForMobs(args.destGUID, 2, 8, 1, nil, 8, "TotemIcons", false, false, true)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args.destName then return end
	if args.spellId == 35013 then
		shrink:Show(args.destName)
	elseif self:AntiSpam(1, args.destName) then
		control:Show(args.destName)
	end
end
mod.SPELL_CAST_SUCCESS = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- Auct_ShadowLabyrinth/Hellmaw.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("544", 10, 18731)
mod:SetModelScale(0.7)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 33547"
)

local warnFear = mod:NewSpellAnnounce(33547, 3)

local timerFear = mod:NewNextTimer(25, 33547, nil, nil, nil, 2)

local enrageTimer = mod:NewBerserkTimer(180)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		BC.Open(enrageTimer, 180, delay)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 33547 then
		warnFear:Show()
		timerFear:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_ShadowLabyrinth/Inciter.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("545", 10, 18667)
mod:SetModelScale(0.95)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 33676 33707"
)

local warnChaos = mod:NewSpellAnnounce(33676, 4)

local timerChaos = mod:NewBuffActiveTimer(15, 33676, nil, nil, nil, 3)
local timerNextChaos = mod:NewNextTimer(70, 33676, nil, nil, nil, 6)

local stomp = mod:NewCDTimer(37, 33707, nil, nil, nil, 2)

function mod:OnCombatStart(delay)
	BC.Open(stomp, 19, delay)
	BC.Open(timerNextChaos, 15, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 33707 then
		stomp:Start()
	else
		warnChaos:Show()
		timerChaos:Start()
		timerNextChaos:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_ShadowLabyrinth/Vorpil.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("546", 10, 18732)
mod:SetModelScale(0.7)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 33563",
	"SPELL_AURA_APPLIED 33563 38791 30231",
	"SPELL_AURA_REMOVED 38791 30231"
)

local draw = mod:NewSpellAnnounce(33563, 3)
local teleport = mod:NewNextTimer(37, 33563, nil, nil, nil, 6)
local banish = mod:NewTargetAnnounce(38791, 3)
local duration = mod:NewTargetTimer(8, 38791, nil, nil, nil, 3)
local cooldown = mod:NewCDTimer(16, 38791, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(teleport, 40, delay)
end

function mod:SPELL_CAST_SUCCESS()
	if not self:AntiSpam(3, 1) then return end
	draw:Show()
	teleport:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 33563 then
		self:SPELL_CAST_SUCCESS()
	else
		banish:Show(args.destName)
		duration:Start(nil, args.destName)
		cooldown:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	duration:Stop(args.destName)
end
end
loadModule(pack.modId, pack.private)
end

-- Auct_ShadowLabyrinth/Murmur.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("547", 10, 18708)
mod:SetModelScale(0.05)
mod:SetModelOffset(10, -2, 0)
mod:SetUsedIcons(8)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 33711 38794",
	"SPELL_AURA_REMOVED 33711 38794",
	"SPELL_CAST_START 33923 38796"
)

local warnTouch = mod:NewTargetAnnounce(33711, 3)

local specWarnBoom = mod:NewSpecialWarningRun(33923, nil, nil, nil, 4, 2)
local specWarnTouch = mod:NewSpecialWarningMoveAway(33711, nil, nil, nil, 1, 2)

local timerBoomCast = mod:NewCastTimer(5, 33923, nil, nil, nil, 2)
local timerTouch = mod:NewTargetTimer(14, 33711, nil, nil, nil, 3)

mod:AddSetIconOption("SetIconOnTouchTarget", 33711, true, 0, {8})

function mod:SPELL_CAST_START(args)
	if args.spellId == 33923 or args.spellId == 38796 then
		specWarnBoom:Show()
		specWarnBoom:Play("justrun")
		timerBoomCast:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(33711, 38794) then
		timerTouch:Start(nil, args.destName)
		if self.Options.SetIconOnTouchTarget then
			self:SetIcon(args.destName, 8, 14)
		end
		if args:IsPlayer() then
			specWarnTouch:Show()
			specWarnTouch:Play("runout")
		else
			warnTouch:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(33711, 38794) then
		timerTouch:Stop(args.destName)
		if self.Options.SetIconOnTouchTarget then
			self:RemoveIcon(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- CoT_OldHillsbrad/Drake.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("538", 11, 17848)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 31909 21910",
	"SPELL_AURA_APPLIED 33792 31911",
	"SPELL_AURA_REMOVED 33792"
)

local warnShot = mod:NewTargetNoFilterAnnounce(33792)
local warningMortalStrike = mod:NewTargetNoFilterAnnounce(31911, 1, nil, "Tank|Healer")

local specWarnWhirlwind = mod:NewSpecialWarningRun(31909, nil, nil, nil, 4, 2)

local timerShot = mod:NewTargetTimer(6, 33792, nil, nil, nil, 3)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 31909 or args.spellId == 21910 then
		specWarnWhirlwind:Show()
		specWarnWhirlwind:Play("justrun")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 33792 then
		warnShot:Show(args.destName)
		timerShot:Start(nil, args.destName)
	elseif args.spellId == 31911 then
		warningMortalStrike:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 33792 then
		timerShot:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- CoT_OldHillsbrad/Skarloc.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("539", 11, 17862)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 29427",
	"SPELL_AURA_APPLIED 13005",
	"SPELL_AURA_REMOVED 13005",
	"SPELL_PERIODIC_DAMAGE 38385",
	"SPELL_PERIODIC_MISSED 38385"
)

local warnHammer = mod:NewTargetNoFilterAnnounce(13005, 2)

local specWarnHeal = mod:NewSpecialWarningInterrupt(29427, "HasInterrupt", nil, nil, 1, 2)
local specWarnConsecration = mod:NewSpecialWarningMove(38385, nil, nil, nil, 1, 2)

local timerHammer = mod:NewTargetTimer(6, 13005, nil, nil, nil, 3)

function mod:SPELL_CAST_START(args)
	if args.spellId == 29427 and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specWarnHeal:Show(args.sourceName)
		specWarnHeal:Play("kickcast")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 13005 then
		warnHammer:Show(args.destName)
		timerHammer:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 13005 then
		timerHammer:Stop(args.destName)
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if spellId == 38385 and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnConsecration:Show()
		specWarnConsecration:Play("runaway")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE
end
loadModule(pack.modId, pack.private)
end

-- CoT_OldHillsbrad/EpochHunter.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("540", 11, 18096)
mod:SetModelScale(0.15)
mod:SetModelOffset(0, 0, 8)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 33834 31914"
)

local warnSandBreath = mod:NewSpellAnnounce(31914, 2)

local timerManaDisruption = mod:NewBuffActiveTimer(15, 33834, nil, nil, nil, 1)

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 33834 then
		timerManaDisruption:Start()
	elseif args.spellId == 31914 then
		warnSandBreath:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- CoT_BlackMorass/Deja.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("552", 12, 17879)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 38539 31472",
	"SPELL_AURA_APPLIED 31467"
)

local warnArcaneDischarge = mod:NewSpellAnnounce(38539, 2)

local specwarnTimeLapse = mod:NewSpecialWarningDispel(31467, "Healer", nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(38539, 31472) then
		warnArcaneDischarge:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31467 and self:AntiSpam(2, 1) then
		specwarnTimeLapse:Show(args.destName)
		specwarnTimeLapse:Play("dispelnow")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- CoT_BlackMorass/Temporus.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("553", 12, 17880)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 31458 38592",
	"SPELL_AURA_REMOVED 31458 38592"
)

local specWarnSpellReflect = mod:NewSpecialWarningReflect(38592, nil, nil, nil, 1, 2)
local specWarnHasten = mod:NewSpecialWarningDispel(31458, "MagicDispeller", nil, nil, 1, 2)

local timerSpellReflect = mod:NewBuffActiveTimer(6, 38592, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerSpellReflectCD = mod:NewCDTimer(30, 38592, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerHasten = mod:NewTargetTimer(10, 31458, nil, "MagicDispeller|Healer|Tank", nil, 5, nil, DBM_COMMON_L.TANK_ICON)

function mod:OnCombatStart(delay)
	BC.Open(timerSpellReflectCD, 30, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31458 and not args:IsDestTypePlayer() then
		specWarnHasten:Show(args.destName)
		specWarnHasten:Play("dispelboss")
		timerHasten:Start(nil, args.destName)
	elseif args.spellId == 38592 then
		specWarnSpellReflect:Show(args.destName)
		specWarnSpellReflect:Play("stopattack")
		timerSpellReflect:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 31458 then
		timerHasten:Stop(args.destName)
	elseif args.spellId == 38592 then
		timerSpellReflect:Stop()
		timerSpellReflectCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- CoT_BlackMorass/Aeonus.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("554", 12, 17881)
mod:SetModelScale(0.2)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 37605",
	"SPELL_CAST_SUCCESS 31422"
)

local warnFrenzy = mod:NewSpellAnnounce(37605, 3)
local warnTimeStop = mod:NewSpellAnnounce(31422, 3)

local timerTimeStop = mod:NewBuffActiveTimer(4, 31422, nil, nil, nil, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 37605 then
		warnFrenzy:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 31422 then
		warnTimeStop:Show()
		timerTimeStop:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- CoT_BlackMorass/PortalTimers.lua
do
local function loadModule(...)
local GetWorldStateUIInfo = DBM.WorldStateInfo
local _, BC = ...
local mod, L = BC.New("PT", 12)
mod:SetModelID(17839)
mod.isTrashMod = false
mod:RegisterEvents("UPDATE_WORLD_STATES", "UNIT_DIED", "CHAT_MSG_MONSTER_YELL", "PLAYER_LEAVING_WORLD")
mod:AddBoolOption("ShowAllPortalTimers", false, "timer")

local soon = mod:NewAnnounce("WarnWavePortalSoon", 2, 33404)
local wave = mod:NewAnnounce("WarnWavePortal", 3, 33404)
local boss = mod:NewAnnounce("WarnBossPortal", 4, 33341)
local portal = mod:NewTimer(65, "TimerNextPortal", 33404, nil, nil, 6)
local current = 0

local function cancel()
	soon:Cancel()
	portal:Cancel()
end

local function nextPortal()
	cancel()
	portal:Start(65, current + 1)
	soon:Schedule(60)
end

function mod:UNIT_DIED(args)
	if not self.Options.Enabled then return end
	local id = self:GetCIDFromGUID(args.destGUID)
	if id == 17879 or id == 17880 then
		current = id == 17879 and 6 or 12
		nextPortal()
	end
end

function mod:UPDATE_WORLD_STATES()
	if not self.Options.Enabled then return end
	local text = select(3, GetWorldStateUIInfo(2))
	local number = text and tonumber((text:match("(%d+)%D+18")))
	if not number or number > 18 or number == current then return end
	cancel()
	current = number
	if number == 0 then return end
	if number % 6 == 0 then
		boss:Show()
	else
		wave:Show(number)
		if self.Options.ShowAllPortalTimers then nextPortal() end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self.Options.Enabled and msg:find(L.Shielddown, 1, true) then self:SendSync("Wipe") end
end

function mod:OnSync(msg)
	if msg == "Wipe" then self:PLAYER_LEAVING_WORLD() end
end

function mod:PLAYER_LEAVING_WORLD()
	current = 0
	cancel()
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Mechanar/Gyrokill.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("Gyrokill", 13, 19218)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 39193 35322",
	"SPELL_AURA_REMOVED 39193 35322"
)

local warnShadowpower = mod:NewTargetNoFilterAnnounce(35322, 3)

local specWarnShadowpower = mod:NewSpecialWarningDispel(35322, "MagicDispeller", nil, nil, 1, 2)

local timerShadowpower = mod:NewBuffActiveTimer(15, 35322, nil, "Tank|MagicDispeller", nil, 5, nil, DBM_COMMON_L.TANK_ICON)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39193, 35322) and not args:IsDestTypePlayer() then
		timerShadowpower:Start(nil, args.destName)
		if self.Options[specWarnShadowpower.option] then
			specWarnShadowpower:Show(args.destName)
			specWarnShadowpower:Play("dispelboss")
		else
			warnShadowpower:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39193, 35322) and not args:IsDestTypePlayer() then
		timerShadowpower:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Mechanar/Ironhand.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("Ironhand", 13, 19710)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 39193 35322",
	"SPELL_AURA_REMOVED 39193 35322",
	"SPELL_CAST_SUCCESS 39194 35327",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnShadowpower = mod:NewTargetNoFilterAnnounce(35322, 3)
local WarnJackHammer = mod:NewSpellAnnounce(39194, 4)

local specWarnJackHammer = mod:NewSpecialWarningRun(39194, "Melee", nil, nil, 4, 2)
local specWarnShadowpower = mod:NewSpecialWarningDispel(35322, "MagicDispeller", nil, nil, 1, 2)

local timerShadowpower = mod:NewBuffActiveTimer(15, 35322, nil, "Tank|MagicDispeller", nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerJackhammer = mod:NewBuffActiveTimer(8, 39194, nil, nil, nil, 2)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39193, 35322) and not args:IsDestTypePlayer() then
		timerShadowpower:Start(nil, args.destName)
		if self.Options[specWarnShadowpower.option] then
			specWarnShadowpower:Show(args.destName)
			specWarnShadowpower:Play("dispelboss")
		else
			warnShadowpower:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39193, 35322) and not args:IsDestTypePlayer() then
		timerShadowpower:Stop(args.destName)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(39194, 35327) then
		timerJackhammer:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.JackHammer, 1, true) then
		if self.Options[specWarnJackHammer.option] then
			specWarnJackHammer:Show()
			specWarnJackHammer:Play("justrun")
		else
			WarnJackHammer:Show()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Mechanar/Capacitus.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("563", 13, 19219)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 35158 35159",
	"SPELL_CAST_START 39096"
)

local warnPolarity = mod:NewCastAnnounce(39096, 4)
local warnMagicShield = mod:NewSpellAnnounce(35158, 3)
local warnDamageShield = mod:NewSpellAnnounce(35159, 3)

local timerMagicShield = mod:NewBuffActiveTimer(10, 35158, nil, nil, nil, 5)
local timerDamageShield = mod:NewBuffActiveTimer(10, 35159, nil, nil, nil, 5)

local enrageTimer = mod:NewBerserkTimer(180)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		BC.Open(enrageTimer, 180, delay)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 39096 then
		warnPolarity:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 35158 then
		warnMagicShield:Show(args.destName)
		timerMagicShield:Start()
	elseif args.spellId == 35159 then
		warnDamageShield:Show(args.destName)
		timerDamageShield:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Mechanar/Sepethrea.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("564", 13, 19221)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 19695",
	"SPELL_AURA_APPLIED 29964 19695",
	"SPELL_AURA_REMOVED 29964 19695"
)

local breath = mod:NewTargetAnnounce(29964, 3)
local burning = mod:NewTargetTimer(6, 29964, nil, nil, nil, 3)
local inferno = mod:NewSpecialWarningRun(19695, "Melee", nil, nil, 4, 2)
local fire = mod:NewBuffActiveTimer(8, 19695, nil, nil, nil, 3)

function mod:SPELL_CAST_START()
	if self:AntiSpam(2, 1) then
		inferno:Show()
		inferno:Play("justrun")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 29964 then
		breath:Show(args.destName)
		burning:Start(nil, args.destName)
	else
		self:SPELL_CAST_START()
		fire:Start(nil, args.destGUID)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 29964 then
		burning:Stop(args.destName)
	else
		fire:Stop(args.destGUID)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Mechanar/Pathaleon.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("565", 13, 19220)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 35280",
	"SPELL_AURA_REMOVED 35280"
)

DBM.MindControl:Register(mod, 35280)
local warnMC = mod:NewTargetNoFilterAnnounce(35280, 3)

local timerMC = mod:NewTargetTimer(10, 35280, nil, nil, nil, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 35280 then
		warnMC:Show(args.destName)
		timerMC:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 35280 then
		timerMC:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Botanica/Sarannis.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("558", 14, 17976)
local warnReinforcementsNow = mod:NewSpellAnnounce(34803, 1)
local warnReinforcementsSoon = mod:NewSoonAnnounce(34803, 3)

local timerReinforcements = mod:NewCDTimer(60, 34803, nil, nil, nil, 2)

function mod:OnCombatStart(delay)
	if self:IsNormal() then
		self:RegisterShortTermEvents("UNIT_HEALTH boss1 target focus")
	else
		self:RegisterShortTermEvents("UNIT_SPELLCAST_SUCCEEDED boss1 target focus")
		BC.Open(timerReinforcements, 60, delay)
		if delay < 55 then warnReinforcementsSoon:Schedule(55 - delay) end
	end
end

function mod:OnCombatEnd()
	self:UnregisterShortTermEvents()
end

do
	local UnitHealth, UnitHealthMax = UnitHealth, UnitHealthMax

	function mod:UNIT_HEALTH(uId)
		if self:GetUnitCreatureId(uId) == 17976 and UnitHealthMax(uId) > 0 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.60 then
			warnReinforcementsSoon:Show()
			self:UnregisterShortTermEvents()
		end
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	if self:GetUnitCreatureId(unit) == 17976 and spellName == GetSpellInfo(34803) and self:AntiSpam(3, 1) then
		timerReinforcements:Start()
		warnReinforcementsSoon:Schedule(55)
		warnReinforcementsNow:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Botanica/Freywinn.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("559", 14, 17975)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 34759 34761 34762 34763",
	"SPELL_CAST_SUCCESS 34557",
	"SPELL_AURA_APPLIED 34752 34551",
	"SPELL_AURA_REMOVED 34551"
)

local seeds = mod:NewCDTimer(30, 34759, nil, nil, nil, 1)
local tree = mod:NewCDTimer(30, 34551, nil, nil, nil, 6)
local form = mod:NewBuffActiveTimer(45, 34551, nil, nil, nil, 6)
local warnForm = mod:NewSpellAnnounce(34551, 2)
local dispel = mod:NewSpecialWarningDispel(34752, "RemoveMagic", nil, nil, 1, 2)
local adds = mod:NewSpecialWarningAdds(34557, "-Healer", nil, nil, 1, 2)

function mod:OnCombatStart(delay)
	BC.Open(tree, 30, delay)
	BC.Open(seeds, 30, delay)
end

function mod:SPELL_CAST_START()
	seeds:Start()
end

function mod:SPELL_CAST_SUCCESS()
	adds:Show()
	adds:Play("killmob")
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 34551 then
		warnForm:Show()
		seeds:Stop()
		tree:Stop()
		form:Start()
	elseif self:CheckDispelFilter("magic") then
		dispel:Show(args.destName)
		dispel:Play("dispelnow")
	end
end

function mod:SPELL_AURA_REMOVED()
	form:Stop()
	tree:Start()
	seeds:Start()
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Botanica/Thorngrin.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("560", 14, 17978)
mod:RegisterEventsInCombat(
	"SPELL_DAMAGE 34660 39131",
	"SPELL_MISSED 34660 39131",
	"SPELL_PERIODIC_DAMAGE 34660 39131",
	"SPELL_PERIODIC_MISSED 34660 39131",
	"SPELL_AURA_APPLIED 34661 34670 39131 34659",
	"SPELL_AURA_REMOVED 34661 34670"
)

local warnSacrifice = mod:NewTargetNoFilterAnnounce(34661, 2)
local warnEnrage = mod:NewSpellAnnounce(34670, 2, nil, "Healer|Tank")

local specWarnGTFO = mod:NewSpecialWarningGTFO(34660, nil, nil, nil, 1, 8)

local timerSacrifice = mod:NewTargetTimer(8, 34661, nil, nil, nil, 3)
local timerFrenzy = mod:NewBuffActiveTimer(10, 34670, nil, "Healer|Tank")

local hellfire = mod:NewCDTimer(18, 39131, nil, nil, nil, 3)
local run = mod:NewSpecialWarningRun(39131, "Melee", nil, nil, 4, 2)

function mod:OnCombatStart(delay)
	BC.Open(hellfire, 18, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39131, 34659) then
		hellfire:Start()
		run:Show()
		run:Play("justrun")
	elseif args.spellId == 34661 then
		warnSacrifice:Show(args.destName)
		timerSacrifice:Start(nil, args.destName)
	elseif args.spellId == 34670 then
		warnEnrage:Show(args.destName)
		timerFrenzy:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 34661 then
		timerSacrifice:Stop(args.destName)
	elseif args.spellId == 34670 then
		timerFrenzy:Stop(args.destName)
	end
end

do
	local player = UnitGUID("player")

	function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
		if (spellId == 34660 or spellId == 39131) and destGUID == player and self:AntiSpam(4, 1) then
			specWarnGTFO:Show(spellName)
			specWarnGTFO:Play("watchfeet")
		end
	end
	mod.SPELL_MISSED = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_DAMAGE = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_MISSED = mod.SPELL_DAMAGE
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Botanica/Laj.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("561", 14, 17980)
mod:SetModelScale(0.8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 38549",
	"SPELL_AURA_APPLIED 34697",
	"SPELL_AURA_REMOVED 34697"
)

local warnAllergic = mod:NewTargetNoFilterAnnounce(34697, 2)

local timerAllergic = mod:NewTargetTimer(18, 34697, nil, nil, nil, 3)

local teleport = mod:NewCDTimer(20, 38549, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(teleport, 20, delay)
end

function mod:SPELL_CAST_SUCCESS()
	teleport:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 34697 then
		warnAllergic:Show(args.destName)
		timerAllergic:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 34697 then
		timerAllergic:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Botanica/WarpSplinter.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("562", 14, 17977)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 39133",
	"SPELL_CAST_SUCCESS 34716 34741",
	"SPELL_SUMMON 34727"
)

local warnTreants = mod:NewSpellAnnounce(34727, 3)
local warnStomp = mod:NewSpellAnnounce(34716, 4)

local timerTreants = mod:NewNextTimer(45, 34727, nil, nil, nil, 1)
local timerStomp = mod:NewBuffActiveTimer(5, 34716, nil, nil, nil, 3)

local volley = mod:NewCDTimer(32, 39133, nil, nil, nil, 2)
local stomp = mod:NewCDTimer(32, 34716, nil, nil, nil, 2)

function mod:SPELL_CAST_START()
	volley:Start()
end

function mod:OnCombatStart(delay)
	BC.Open(volley, 10, delay)
	BC.Open(timerTreants, 15, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 34716 then
		warnStomp:Show()
		timerStomp:Start()
		stomp:Start()
	else
		self:SPELL_SUMMON()
	end
end

function mod:SPELL_SUMMON()
	if self:AntiSpam(3, 1) then
		warnTreants:Show()
		timerTreants:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Arcatraz/Zereketh.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("548", 15, 20870)
mod:RegisterEventsInCombat(
	"SPELL_DAMAGE 36121 39004",
	"SPELL_MISSED 36121 39004",
	"SPELL_PERIODIC_DAMAGE 36121 39004",
	"SPELL_PERIODIC_MISSED 36121 39004",
	"SPELL_CAST_START 36127 39005",
	"SPELL_CAST_SUCCESS 36119 30533",
	"SPELL_AURA_APPLIED 39367 32863 36123",
	"SPELL_AURA_REMOVED 39367 32863 36123"
)

local warnVoid = mod:NewSpellAnnounce(36119, 3)

local specwarnNova = mod:NewSpecialWarningSpell(39005, nil, nil, nil, 2, 2)
local specwarnSoC = mod:NewSpecialWarningDispel(39367, "Healer", nil, nil, 1, 2)
local specWarnGTFO = mod:NewSpecialWarningGTFO(36121, nil, nil, nil, 1, 8)

local timerSoC = mod:NewTargetTimer(18, 39367, nil, "Healer", nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(36127, 39005) then
		specwarnNova:Show()
		specwarnNova:Play("aesoon")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(36119, 30533) then
		warnVoid:Show()
	end
end

do
	local player = UnitGUID("player")

	function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
		if (spellId == 36121 or spellId == 39004) and destGUID == player and self:AntiSpam(4, 1) then
			specWarnGTFO:Show(spellName)
			specWarnGTFO:Play("watchfeet")
		end
	end
	mod.SPELL_MISSED = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_DAMAGE = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_MISSED = mod.SPELL_DAMAGE
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39367, 32863, 36123) then
		if self:CheckDispelFilter("magic") then
			specwarnSoC:Show(args.destName)
			specwarnSoC:Play("dispelnow")
		end
		timerSoC:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39367, 32863, 36123) then
		timerSoC:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Arcatraz/Dalliah.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("549", 15, 20885)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 39013 36144 36175 36142 39016",
	"SPELL_CAST_SUCCESS 36142 36175",
	"SPELL_AURA_APPLIED 39009 36173",
	"SPELL_AURA_REMOVED 39009 36173"
)

local warnGift = mod:NewTargetNoFilterAnnounce(39009, 3, nil, "Healer")

local specwarnWhirlwind = mod:NewSpecialWarningRun(36175, "Melee", nil, nil, 4, 6)
local specwarnHeal = mod:NewSpecialWarningInterrupt(39013, "HasInterrupt", nil, nil, 1, 2)

local timerGift = mod:NewTargetTimer(10, 39009, nil, "Healer", nil, 5, nil, DBM_COMMON_L.HEALER_ICON)

local gift = mod:NewCDTimer(20, 39009, nil, nil, nil, 3)
local whirl = mod:NewCDTimer(20, 36142, nil, nil, nil, 3)
local wave = mod:NewCDTimer(16, 39016, nil, nil, nil, 2)
local heal = mod:NewCDTimer(20, 39013, nil, nil, nil, 4)

function mod:OnCombatStart(delay)
	BC.Open(gift, 3, delay)
	BC.Open(whirl, 8, delay)
	if not self:IsNormal() then BC.Open(wave, 15, delay) end
	BC.Open(heal, 17, delay)
end

function mod:SPELL_CAST_SUCCESS()
	whirl:Start()
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 39016 then
		wave:Start()
	elseif args:IsSpellID(39013, 36144) then
		heal:Start()
	end
	if args:IsSpellID(39013, 36144) and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specwarnHeal:Show(args.sourceName)
		specwarnHeal:Play("kickcast")
	elseif args:IsSpellID(36175, 36142) then
		specwarnWhirlwind:Show()
		specwarnWhirlwind:Play("whirlwind")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39009, 36173) then
		gift:Start()
		warnGift:Show(args.destName)
		timerGift:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39009, 36173) then
		timerGift:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Arcatraz/Soccothrates.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("550", 15, 20886)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 39006 35759",
	"SPELL_CAST_SUCCESS 36512 35769",
	"SPELL_AURA_APPLIED 35759 39006"
)

local warnKnockaway = mod:NewSpellAnnounce(36512, 2, nil, nil, nil, nil, nil, 2)

local specwarnFelFireShock = mod:NewSpecialWarningDispel(35759, "Healer", nil, nil, 1, 2)

local charge = mod:NewCDTimer(11, 35769, nil, nil, nil, 3)
local shock = mod:NewCDTimer(60, 39006, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	BC.Open(charge, 11, delay)
	BC.Open(shock, 35, delay)
end

function mod:SPELL_CAST_START()
	shock:Start()
end

function mod:SPELL_CAST_SUCCESS(args)
	charge:Start()
	if args.spellId == 36512 then
		warnKnockaway:Show()
		warnKnockaway:Play("carefly")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(35759, 39006) and self:CheckDispelFilter("magic") then
		specwarnFelFireShock:Show(args.destName)
		specwarnFelFireShock:Play("dispelnow")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TK_Arcatraz/Skyriss.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("551", 15, 20912)
mod:SetModelScale(0.4)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 39019 37162 36924 36929 39017 39021",
	"SPELL_AURA_REMOVED 39019 37162 36924 36929 39017 39021",
	"UNIT_HEALTH boss1 target focus"
)

DBM.MindControl:Register(mod, 39019, 37162)
local warnSplitSoon = mod:NewAnnounce("warnSplitSoon", 2)
local warnSplit = mod:NewAnnounce("warnSplit", 3)
local warnMindControl = mod:NewTargetNoFilterAnnounce(39019, 4)
local warnMindRend = mod:NewTargetNoFilterAnnounce(39017, 2)

local timerMindControl = mod:NewTargetTimer(6, 39019, nil, nil, nil, 3)
local timerMindRend = mod:NewTargetTimer(6, 39017, nil, false, 2, 3)

mod.vb.warnedSplit1 = false
mod.vb.warnedSplit2 = false

mod:RegisterEvents("CHAT_MSG_MONSTER_YELL", "UNIT_DIED")
local prisoner = mod:NewTimer(6, "TimerNxtPrisoner", 1804, nil, nil, 6)
local arrival = mod:NewTimer(56, "TimerPullBoss", 36924, nil, nil, 6)

function mod:OnCombatStart()
	prisoner:Stop()
	arrival:Stop()
	self.vb.warnedSplit1 = false
	self.vb.warnedSplit2 = false
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39019, 37162) then
		warnMindControl:Show(args.destName)
		timerMindControl:Start(nil, args.destName)
	elseif args:IsSpellID(36924, 36929, 39017, 39021) then
		warnMindRend:Show(args.destName)
		timerMindRend:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39019, 37162) then
		timerMindControl:Stop(args.destName)
	elseif args:IsSpellID(36924, 36929, 39017, 39021) then
		timerMindRend:Stop(args.destName)
	end
end

function mod:UNIT_DIED(args)
	if not self.Options.Enabled or self:IsInCombat() then return end
	local id = self:GetCIDFromGUID(args.destGUID)
	if id == 20911 or id == 20910 or id == 21618 then
		prisoner:Stop()
		arrival:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self.Options.Enabled then return end
	if not self:IsInCombat() then
		if msg:find(L.Prisoner1, 1, true) then
			prisoner:Start(40)
		elseif msg:find(L.Prisoner2, 1, true) then
			prisoner:Start(12)
		elseif msg:find(L.Prisoner3, 1, true) then
			prisoner:Start(80)
		elseif msg:find(L.Prisoner4, 1, true) then
			prisoner:Start(15)
		end
		return
	end
	if msg == L.Split then
		warnSplit:Show()
	end
end

do
	local UnitHealth, UnitHealthMax = UnitHealth, UnitHealthMax

	function mod:UNIT_HEALTH(uId)
		if self:GetUnitCreatureId(uId) ~= 20912 or UnitHealthMax(uId) <= 0 then return end
		if not self.vb.warnedSplit1 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.70 then
			self.vb.warnedSplit1 = true
			warnSplitSoon:Show()
		elseif not self.vb.warnedSplit2 and self:IsHeroic() and UnitHealth(uId) / UnitHealthMax(uId) <= 0.37 then
			self.vb.warnedSplit2 = true
			warnSplitSoon:Show()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MagistersTerrace/Selin.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("530", 16, 24723)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 44320",
	"CHAT_MSG_MONSTER_EMOTE"
)

local specWarnChannel = mod:NewSpecialWarning("warningFelCrystal", "-Healer", nil, nil, 1, 2, nil, 44320, 44320)

local timerChannelCD = mod:NewTimer(47, "timerFelCrystal", 44320, nil, nil, 1)

function mod:OnCombatStart(delay)
	BC.Open(timerChannelCD, 15, delay)
end

local function channel(self)
	if self:AntiSpam(3, 1) then
		specWarnChannel:Show()
		specWarnChannel:Play("targetchange")
		timerChannelCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED()
	channel(self)
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	if msg:find(L.ChannelCrystal, 1, true) or L.ChannelCrystalRU and msg:find(L.ChannelCrystalRU, 1, true) then
		channel(self)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MagistersTerrace/Vexallus.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("531", 16, 24744)
mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_SUMMON 44335"
)

local energy = mod:NewSpecialWarning("warnEnergy", "-Healer", nil, nil, 1, 2, nil, 44335, 44335)

local function warn(self)
	if self:AntiSpam(5, 1) then
		energy:Show()
		energy:Play("killmob")
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE()
	warn(self)
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.Discharge, 1, true) or L.DischargeRU and msg:find(L.DischargeRU, 1, true) then warn(self) end
end

mod.SPELL_SUMMON = warn
end
loadModule(pack.modId, pack.private)
end

-- MagistersTerrace/Delrissa.lua
do
local function loadModule(...)
local _, BC = ...
local mod = BC.New("532", 16, 24560, 24553, 24554, 24555, 24556, 24557, 24558, 24559, 24561)
mod:SetMainBossID(24560)
mod:RegisterKill("kill", 24560)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 17843 44256 46181",
	"SPELL_CAST_SUCCESS 27621 44178 46195",
	"SPELL_AURA_APPLIED 13323 44141 44175 44291 46193 44174 46192"
)

local warnWindFury = mod:NewSpellAnnounce(27621, 2, nil, false)
local warnBlizzard = mod:NewSpellAnnounce(46195, 2)
local warnRenew = mod:NewTargetAnnounce(46192, 3, nil, false)
local warnSoC = mod:NewTargetAnnounce(44141, 2, nil, false)
local warnPolymorph = mod:NewTargetAnnounce(13323, 4)

local specWarnFlashHeal = mod:NewSpecialWarningInterrupt(17843, "HasInterrupt", nil, nil, 1, 2)
local specWarnLHW = mod:NewSpecialWarningInterrupt(46181, "HasInterrupt", nil, nil, 1, 2)
local specWarnPWS = mod:NewSpecialWarningDispel(44175, "MagicDispeller", nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 17843 and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specWarnFlashHeal:Show(args.sourceName)
		specWarnFlashHeal:Play("kickcast")
	elseif args:IsSpellID(44256, 46181) and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specWarnLHW:Show(args.sourceName)
		specWarnLHW:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	local spellId = args.spellId
	if spellId == 27621 and self:IsInCombat() then
		warnWindFury:Show()
	elseif args:IsSpellID(44178, 46195) then
		warnBlizzard:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if spellId == 13323 then
		warnPolymorph:Show(args.destName)
	elseif spellId == 44141 then
		warnSoC:Show(args.destName)
	elseif args:IsSpellID(44175, 44291, 46193) and not args:IsDestTypePlayer() then
		specWarnPWS:Show(args.destName)
		specWarnPWS:Play("dispelboss")
	elseif args:IsSpellID(44174, 46192) and not args:IsDestTypePlayer() then
		warnRenew:Show(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- MagistersTerrace/Kaelthas.lua
do
local function loadModule(...)
local _, BC = ...
local mod, L = BC.New("533", 16, 24664)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 36819 44224",
	"SPELL_CAST_SUCCESS 44194 36819",
	"SPELL_AURA_APPLIED 46165",
	"SPELL_AURA_REMOVED 46165",
	"UNIT_SPELLCAST_SUCCEEDED boss1 target focus",
	"CHAT_MSG_MONSTER_YELL"
)

local WarnShockBarrier = mod:NewSpellAnnounce(46165, 3)
local WarnGravityLapse = mod:NewSpellAnnounce(44224, 2)

local specwarnPyroblast = mod:NewSpecialWarningInterrupt(36819, "HasInterrupt", nil, nil, 1, 2)
local specwarnPhoenix = mod:NewSpecialWarningSwitch(44194, "-Healer", nil, nil, 1, 2)

local timerPyroblast = mod:NewCastTimer(4, 36819, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
local timerShockBarrier = mod:NewNextTimer(60, 46165, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
local timerPhoenix = mod:NewCDTimer(45, 44194, nil, nil, nil, 1)
local timerGravityLapse = mod:NewBuffActiveTimer(35, 44224, nil, nil, nil, 6)
local timerGravityLapseCD = mod:NewNextTimer(13.5, 44224, nil, nil, nil, 6)

mod.vb.interruptible = false

function mod:OnCombatStart(delay)
	self.vb.interruptible = false
	self:SetStage(1)
	if self:IsHeroic() then
		BC.Open(timerShockBarrier, 60, delay)
	end
end

function mod:SPELL_CAST_START(args)
	local spellId = args.spellId
	if spellId == 36819 then
		self.vb.interruptible = true
		timerPyroblast:Start()
	elseif spellId == 44224 then
		WarnGravityLapse:Show()
		timerGravityLapse:Start()
		timerGravityLapseCD:Schedule(35)
		if self.vb.phase ~= 2 then
			self:SetStage(2)
			timerShockBarrier:Stop()
			timerPhoenix:Stop()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 44194 then
		specwarnPhoenix:Show()
		specwarnPhoenix:Play("killmob")
		timerPhoenix:Start()
	elseif args.spellId == 36819 then
		self.vb.interruptible = false
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 46165 then
		WarnShockBarrier:Show(args.destName)
		timerShockBarrier:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 46165 and self.vb.interruptible then
		specwarnPyroblast:Show(args.destName)
		specwarnPyroblast:Play("kickcast")
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(_, spellName)
	if spellName == GetSpellInfo(47109) and self.vb.phase ~= 2 then
		self:SetStage(2)
		timerShockBarrier:Stop()
		timerPhoenix:Stop()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.KaelP2 and self.vb.phase ~= 2 then
		self:SetStage(2)
		timerShockBarrier:Stop()
		timerPhoenix:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end
