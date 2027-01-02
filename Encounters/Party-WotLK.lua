-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-Party-WotLK", kind = "PARTY",
  name = ru and "Подземелья (WotLK)" or "Dungeons (WotLK)",
  mapId = {523, 534, 522, 535, 531, 526, 527, 521, 529, 524, 525, 537, 543, 602, 603, 604},
  zone = ru and {"Ан'кахет: Старое Королевство", "Азжол-Неруб", "Очищение Стратхольма", "Крепость Драк'Тарон", "Гундрак", "Чертоги Молний", "Чертоги Камня", "Нексус", "Окулус", "Крепость Утгард", "Вершина Утгард", "Аметистовая крепость", "Испытание чемпиона", "Кузня Душ", "Яма Сарона", "Залы Отражений"} or {"Ahn'kahet: The Old Kingdom", "Azjol-Nerub", "The Culling of Stratholme", "Drak'Tharon Keep", "Gundrak", "Halls of Lightning", "Halls of Stone", "The Nexus", "The Oculus", "Utgarde Keep", "Utgarde Pinnacle", "The Violet Hold", "Trial of the Champion", "The Forge of Souls", "Pit of Saron", "Halls of Reflection"},
  subTabs = ru and {"Ан'кахет: Старое Королевство", "Азжол-Неруб", "Очищение Стратхольма", "Крепость Драк'Тарон", "Гундрак", "Чертоги Молний", "Чертоги Камня", "Нексус", "Окулус", "Крепость Утгард", "Вершина Утгард", "Аметистовая крепость", "Испытание чемпиона", "Кузня Душ", "Яма Сарона", "Залы Отражений"} or {"Ahn'kahet: The Old Kingdom", "Azjol-Nerub", "The Culling of Stratholme", "Drak'Tharon Keep", "Gundrak", "Halls of Lightning", "Halls of Stone", "The Nexus", "The Oculus", "Utgarde Keep", "Utgarde Pinnacle", "The Violet Hold", "Trial of the Champion", "The Forge of Souls", "Pit of Saron", "Halls of Reflection"},
  zonesEN = {"Ahn'kahet: The Old Kingdom", "Azjol-Nerub", "The Culling of Stratholme", "Drak'Tharon Keep", "Gundrak", "Halls of Lightning", "Halls of Stone", "The Nexus", "The Oculus", "Utgarde Keep", "Utgarde Pinnacle", "The Violet Hold", "Trial of the Champion", "The Forge of Souls", "Pit of Saron", "Halls of Reflection"}, zonesRU = {"Ан'кахет: Старое Королевство", "Азжол-Неруб", "Очищение Стратхольма", "Крепость Драк'Тарон", "Гундрак", "Чертоги Молний", "Чертоги Камня", "Нексус", "Окулус", "Крепость Утгард", "Вершина Утгард", "Аметистовая крепость", "Испытание чемпиона", "Кузня Душ", "Яма Сарона", "Залы Отражений"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("Taldaram")
L:SetGeneralLocalization({ name = "Prince Taldaram" })

L = DBM:GetModLocalization("Nadox")
L:SetGeneralLocalization({ name = "Elder Nadox" })

L = DBM:GetModLocalization("JedogaShadowseeker")
L:SetGeneralLocalization({ name = "Jedoga Shadowseeker" })

L = DBM:GetModLocalization("Volazj")
L:SetGeneralLocalization({ name = "Herald Volazj" })

L = DBM:GetModLocalization("Amanitar")
L:SetGeneralLocalization({ name = "Amanitar" })

L = DBM:GetModLocalization("Krikthir")
L:SetGeneralLocalization({ name = "Krik'thir the Gatewatcher" })

L = DBM:GetModLocalization("Hadronox")
L:SetGeneralLocalization({ name = "Hadronox" })

L = DBM:GetModLocalization("Anubarak")
L:SetGeneralLocalization({ name = "Anub'arak (Party)" })
L:SetTimerLocalization({ TimerEmerge = "Emerge" })
L:SetOptionLocalization({ TimerEmerge = "Show timer until Anub'arak resurfaces" })

L = DBM:GetModLocalization("Meathook")
L:SetGeneralLocalization({ name = "Meathook" })

L = DBM:GetModLocalization("SalrammTheFleshcrafter")
L:SetGeneralLocalization({ name = "Salramm the Fleshcrafter" })

L = DBM:GetModLocalization("ChronoLordEpoch")
L:SetGeneralLocalization({ name = "Chrono-Lord Epoch" })

L = DBM:GetModLocalization("MalGanis")
L:SetGeneralLocalization({ name = "Mal'Ganis" })
L:SetMiscLocalization({
	Outro = "Your journey has just begun, young prince. Gather your forces and meet me in the arctic land of Northrend. It is there that we shall settle the score between us. It is there that your true destiny will unfold."
})

L = DBM:GetModLocalization("StratWaves")
L:SetGeneralLocalization({ name = "Stratholme Waves" })
L:SetWarningLocalization({
	WarningWaveNow = "Wave %d: %s spawned"
})
L:SetTimerLocalization({
	TimerWaveIn = "Next wave (6)",
	TimerRoleplay = "Arthas roleplay"
})
L:SetOptionLocalization({
	WarningWaveNow = "Show warning for new wave",
	TimerWaveIn = "Show timer for next set of waves (after wave 5 boss)",
	TimerRoleplay = "Show timer for opening roleplay event."
})
L:SetMiscLocalization({
	Meathook = "Meathook",
	Salramm = "Salramm the Fleshcrafter",
	Devouring = "Devouring Ghoul",
	Enraged = "Enraging Ghoul",
	Necro = "Necromancer",
	Fiend = "Crypt Fiend",
	Stalker = "Tomb Stalker",
	Abom = "Patchwork Construct",
	Acolyte = "Acolyte",
	Wave1 = "%d %s",
	Wave2 = "%d %s and %d %s",
	Wave3 = "%d %s, %d %s and %d %s",
	Wave4 = "%d %s, %d %s, %d %s and %d %s",
	WaveBoss = "%s",
	WaveCheck = "Scourge Wave = (%d+)/10",
	Roleplay = "Glad you could make it, Uther.",
	Roleplay2 = "Everyone looks ready. Remember, these people are all infected with the plague and will die soon. We must purge Stratholme to protect the remainder of Lordaeron from the Scourge. Let's go."
})

L = DBM:GetModLocalization("Trollgore")
L:SetGeneralLocalization({ name = "Trollgore" })
L:SetMiscLocalization({
	YellExplosion = "Corpse go boom!"
})

L = DBM:GetModLocalization("NovosTheSummoner")
L:SetGeneralLocalization({ name = "Novos the Summoner" })
L:SetWarningLocalization({
	WarnCrystalHandler = "Crystal Handler spawned (%d remaining)"
})
L:SetTimerLocalization({
	timerCrystalHandler = "Crystal Handler spawns"
})
L:SetOptionLocalization({
	WarnCrystalHandler = "Show warning when Crystal Handler spawns",
	timerCrystalHandler = "Show timer for next Crystal Handler spawn"
})
L:SetMiscLocalization({
	YellPull = "The chill you feel is the herald of your doom!",
	HandlerYell = "Bolster my defenses! Hurry, curse you!",
	Phase2 = "Surely you can see the futility of it all!",
	YellKill = "Your efforts... are in vain."
})

L = DBM:GetModLocalization("KingDred")
L:SetGeneralLocalization({ name = "King Dred" })

L = DBM:GetModLocalization("ProphetTharonja")
L:SetGeneralLocalization({ name = "The Prophet Tharon'ja" })

L = DBM:GetModLocalization("Sladran")
L:SetGeneralLocalization({ name = "Slad'ran" })

L = DBM:GetModLocalization("Moorabi")
L:SetGeneralLocalization({ name = "Moorabi" })

L = DBM:GetModLocalization("BloodstoneAnnihilator")
L:SetGeneralLocalization({ name = "Drakkari Colossus" })
L:SetWarningLocalization({
	WarningElemental = "Phase 2: The Elemental",
	WarningStone = "Phase 1: The Colossus"
})
L:SetOptionLocalization({
	WarningElemental = "Show warning for Phase 2: The Elemental",
	WarningStone = "Show warning for Phase 1: The Colossus"
})

L = DBM:GetModLocalization("Galdarah")
L:SetGeneralLocalization({ name = "Gal'darah" })
L:SetWarningLocalization({
	WarnPhase2 = "Stage 2: The Avatar of Akali",
	WarnPhase1 = "Stage 1: High Prophet of Akali"
})
L:SetTimerLocalization({
	TimerPhase2 = "Stage 2: The Avatar of Akali",
	TimerPhase1 = "Stage 1: High Prophet of Akali"
})
L:SetOptionLocalization({
	WarnPhase1 = "Announce stage one",
	WarnPhase2 = "Announce stage two",
	TimerPhase1 = "Show timer for stage one",
	TimerPhase2 = "Show timer for stage two"
})
L:SetMiscLocalization({
	YellPhase2_1 = "Ain't gonna be nothin' left after this!",
	YellPhase2_2 = "You wanna see power? I'm gonna show you power!"
})

L = DBM:GetModLocalization("Eck")
L:SetGeneralLocalization({ name = "Eck the Ferocious" })

L = DBM:GetModLocalization("Bjarngrin")
L:SetGeneralLocalization({ name = "General Bjarngrim" })

L = DBM:GetModLocalization("Ionar")
L:SetGeneralLocalization({ name = "Ionar" })

L = DBM:GetModLocalization("Volkhan")
L:SetGeneralLocalization({ name = "Volkhan" })

L = DBM:GetModLocalization("Loken")
L:SetGeneralLocalization({ name = "Loken" })

L = DBM:GetModLocalization("MaidenOfGrief")
L:SetGeneralLocalization({ name = "Maiden of Grief" })

L = DBM:GetModLocalization("Krystallus")
L:SetGeneralLocalization({ name = "Krystallus" })

L = DBM:GetModLocalization("SjonnirTheIronshaper")
L:SetGeneralLocalization({ name = "Sjonnir the Ironshaper" })

L = DBM:GetModLocalization("BrannBronzebeard")
L:SetGeneralLocalization({ name = "Brann Escort Event" })
L:SetWarningLocalization({
	WarningPhase = "Phase %d"
})
L:SetTimerLocalization({
	timerEvent = "Time remaining"
})
L:SetOptionLocalization({
	WarningPhase = "Show warning for phase change",
	timerEvent = "Show timer for event duration"
})
L:SetMiscLocalization({
	Pull = "Now keep an eye out! I'll have this licked in two shakes of a--",
	Phase1 = "Security breach in progress. Analysis of historical archives transferred to lower-priority queue. Countermeasures engaged.",
	Phase2 = "Threat index threshold exceeded.  Celestial archive aborted. Security level heightened.",
	Phase3 = "Critical threat index. Void analysis diverted. Initiating sanitization protocol.",
	Kill = "Alert: security fail-safes deactivated. Beginning memory purge and... "
})

L = DBM:GetModLocalization("Anomalus")
L:SetGeneralLocalization({ name = "Anomalus" })

L = DBM:GetModLocalization("OrmorokTheTreeShaper")
L:SetGeneralLocalization({ name = "Ormorok the Tree-Shaper" })

L = DBM:GetModLocalization("GrandMagusTelestra")
L:SetGeneralLocalization({ name = "Grand Magus Telestra" })
L:SetWarningLocalization({
	WarningSplitSoon = "Split soon",
	WarningSplitNow = "Split",
	WarningMerge = "Merge"
})
L:SetOptionLocalization({
	WarningSplitSoon = "Show warning for Split soon",
	WarningSplitNow = "Show warning for Split",
	WarningMerge = "Show warning for Merge"
})
L:SetMiscLocalization({
	SplitTrigger1 = "There's plenty of me to go around.",
	SplitTrigger2 = "I'll give you more than you can handle.",
	MergeTrigger = "Now to finish the job!"
})

L = DBM:GetModLocalization("Keristrasza")
L:SetGeneralLocalization({ name = "Keristrasza" })

L = DBM:GetModLocalization("Commander")

L:SetGeneralLocalization({ name = UnitFactionGroup("player") == "Alliance" and "Commander Kolurg" or "Commander Stoutbeard" })

L = DBM:GetModLocalization("DrakosTheInterrogator")
L:SetGeneralLocalization({ name = "Drakos the Interrogator" })
L:SetOptionLocalization({
	MakeitCountTimer = "Show timer for Make It Count (achievement)"
})
L:SetMiscLocalization({
	MakeitCountTimer = "Make It Count"
})

L = DBM:GetModLocalization("MageLordUrom")
L:SetGeneralLocalization({ name = "Mage-Lord Urom" })
L:SetMiscLocalization({
	CombatStart = "Poor blind fools!"
})

L = DBM:GetModLocalization("VarosCloudstrider")
L:SetGeneralLocalization({ name = "Varos Cloudstrider" })

L = DBM:GetModLocalization("LeyGuardianEregos")
L:SetGeneralLocalization({ name = "Ley-Guardian Eregos" })
L:SetMiscLocalization({
	MakeitCountTimer = "Make It Count"
})

L = DBM:GetModLocalization("Keleseth")
L:SetGeneralLocalization({ name = "Prince Keleseth" })

L = DBM:GetModLocalization("ConstructorAndController")
L:SetGeneralLocalization({ name = "Skarvald & Dalronn" })

L = DBM:GetModLocalization("IngvarThePlunderer")
L:SetGeneralLocalization({ name = "Ingvar the Plunderer" })
L:SetMiscLocalization({
	YellIngvarPhase2 = "I return! A second chance to carve your skull!",
	YellCombatEnd = "No! I can do... better! I can..."
})

L = DBM:GetModLocalization("SkadiTheRuthless")
L:SetGeneralLocalization({ name = "Skadi the Ruthless" })
L:SetMiscLocalization({

	Phase2 = "You motherless knaves! Your corpses will make fine morsels for my new drake!"
})

L = DBM:GetModLocalization("Ymiron")
L:SetGeneralLocalization({ name = "King Ymiron" })

L = DBM:GetModLocalization("SvalaSorrowgrave")
L:SetGeneralLocalization({ name = "Svala Sorrowgrave" })
L:SetTimerLocalization({
	timerRoleplay = "Svala Sorrowgrave active"
})
L:SetOptionLocalization({
	timerRoleplay = "Show timer for roleplay before Svala Sorrowgrave becomes active"
})
L:SetMiscLocalization({
	SvalaRoleplayStart = "My liege! I have done as you asked, and now beseech you for your blessing!"
})

L = DBM:GetModLocalization("GortokPalehoof")
L:SetGeneralLocalization({ name = "Gortok Palehoof" })

L = DBM:GetModLocalization("Cyanigosa")
L:SetGeneralLocalization({ name = "Cyanigosa" })
L:SetMiscLocalization({
	CyanArrived = "A valiant defense, but this city must be razed. I will fulfill Malygos's wishes myself!"
})

L = DBM:GetModLocalization("Erekem")
L:SetGeneralLocalization({ name = "Erekem" })

L = DBM:GetModLocalization("Ichoron")
L:SetGeneralLocalization({ name = "Ichoron" })
L:SetMiscLocalization({ IchoronPull = "I... am... fury" })

L = DBM:GetModLocalization("Lavanthor")
L:SetGeneralLocalization({ name = "Lavanthor" })

L = DBM:GetModLocalization("Moragg")
L:SetGeneralLocalization({ name = "Moragg" })

L = DBM:GetModLocalization("Xevoss")
L:SetGeneralLocalization({ name = "Xevozz" })
L:SetMiscLocalization({ XevossPull = "Back in business" })

L = DBM:GetModLocalization("Zuramat")
L:SetGeneralLocalization({ name = "Zuramat the Obliterator" })

L = DBM:GetModLocalization("PortalTimers")
L:SetGeneralLocalization({ name = "Portal Timers" })
L:SetWarningLocalization({
	WarningPortalSoon = "New portal soon",
	WarningPortalNow = "Portal #%d",
	WarningBossNow = "Boss incoming"
})
L:SetTimerLocalization({
	TimerPortalIn = "Portal #%d",
	TimerTrashIn = "Enemies emerge",
})
L:SetOptionLocalization({
	WarningPortalNow = "Show warning for new portal",
	WarningPortalSoon = "Show pre-warning for new portal",
	WarningBossNow = "Show warning for boss incoming",
	TimerPortalIn = "Show timer for next portal (after Boss)",
	TimerTrashIn = "Show timer for enemies emerging from a portal",
	ShowAllPortalTimers = "Show timers for all portals (inaccurate)"
})
L:SetMiscLocalization({
	Sealbroken = "We've broken through the prison gate! The way into Dalaran is clear! Now we finally put an end to the Nexus War!",
	WavePortal = "Portals Opened: (%d+)/18"
})

L = DBM:GetModLocalization("BlackKnight")
L:SetGeneralLocalization({ name = "The Black Knight" })
L:SetOptionLocalization({
	AchievementCheck = "Announce 'I've Had Worse' achievement failure to party"
})
L:SetMiscLocalization({
	Pull = "Well done. You have proven yourself today-",
	AchievementFailed = ">> ACHIEVEMENT FAILED: %s was hit by Ghoul Explode <<",
	YellCombatEnd = "My congratulations, champions. Through trials both planned and unexpected, you have triumphed."
})

L = DBM:GetModLocalization("GrandChampions")
L:SetGeneralLocalization({ name = "Grand Champions" })
L:SetMiscLocalization({
	YellCombatEnd = "Well fought! Your next challenge comes from the Crusade's own ranks. You will be tested against their considerable prowess."
})

L = DBM:GetModLocalization("Confessor")
L:SetGeneralLocalization({ name = "Argent Confessor Paletress" })
L:SetMiscLocalization({
	YellCombatEnd = "Excellent work!"
})

L = DBM:GetModLocalization("EadricthePure")
L:SetGeneralLocalization({ name = "Eadric the Pure" })
L:SetMiscLocalization({
	YellCombatEnd = "I yield! I submit. Excellent work. May I run away now?"
})

L = DBM:GetModLocalization("Ick")
L:SetGeneralLocalization({ name = "Ick and Krick" })

L = DBM:GetModLocalization("ForgemasterGarfrost")
L:SetGeneralLocalization({ name = "Forgemaster Garfrost" })
L:SetOptionLocalization({
	AchievementCheck = "Announce 'Doesn't Go to Eleven' achievement warnings to party"
})
L:SetMiscLocalization({
	SaroniteRockThrow = "hurls a massive saronite boulder at you!",
	AchievementWarning = "Warning: %s has %d stacks of Permafrost",
	AchievementFailed = ">> ACHIEVEMENT FAILED: %s has %d stacks of Permafrost <<"
})

L = DBM:GetModLocalization("ScourgelordTyrannus")
L:SetGeneralLocalization({ name = "Scourgelord Tyrannus" })
L:SetMiscLocalization({
	CombatStart = "Alas, brave, brave adventurers, your meddling has reached its end. Do you hear the clatter of bone and steel coming up the tunnel behind you? That is the sound of your impending demise.",
	HoarfrostTarget = "The frostwyrm Rimefang gazes at (%S+) and readies an icy attack!",

})

L = DBM:GetModLocalization("Bronjahm")
L:SetGeneralLocalization({ name = "Bronjahm" })

L = DBM:GetModLocalization("Devourer of Souls")
L:SetGeneralLocalization({ name = "Devourer of Souls" })

L = DBM:GetModLocalization("HoRWaveTimer")
L:SetGeneralLocalization({ name = "Wave Timers" })
L:SetWarningLocalization({
	WarnNewWaveSoon = "New wave soon",
	WarnNewWave = "%s incoming"
})
L:SetTimerLocalization({
	TimerNextWave = "Next wave"
})
L:SetOptionLocalization({
	WarnNewWave = "Show warning for boss incoming",
	WarnNewWaveSoon = "Show pre-warning for new wave (after wave 5 boss)",
	ShowAllWaveWarnings = "Show warnings for all waves",
	TimerNextWave = "Show timer for next set of waves (after wave 5 boss)",
	ShowAllWaveTimers = "Show pre-warning and timers for all waves (Inaccurate)"
})
L:SetMiscLocalization({
	Boss = "Boss",
	Wave = "Wave",
	WaveCheck = "Spirit Wave = (%d+)/10"
})

L = DBM:GetModLocalization("Falric")
L:SetGeneralLocalization({ name = "Falric" })

L = DBM:GetModLocalization("Marwyn")
L:SetGeneralLocalization({ name = "Marwyn" })

L = DBM:GetModLocalization("LichKingEvent")
L:SetGeneralLocalization({ name = "Lich King event" })
L:SetWarningLocalization({
	WarnWave = "%s"
})
L:SetOptionLocalization({
	WarnWave = "Show warning for incoming waves"
})
L:SetMiscLocalization({
	Ghoul = "Raging Ghoul",
	Abom = "Lumbering Abomination",
	WitchDoctor = "Risen Witch Doctor",
	Wave1 = "There is no escape!",
	Wave2 = "Succumb to the chill of the grave.",
	Wave3 = "Another dead end.",
	Wave4 = "How long can you fight it?"
})

L = DBM:GetModLocalization("AhnKahetTrash")
L:SetGeneralLocalization({ name = "Ahn'kahet Trash" })

L = DBM:GetModLocalization("HoLTrash")
L:SetGeneralLocalization({ name = "Halls of Lightning Trash" })

L = DBM:GetModLocalization("UtgardeKeepTrash")
L:SetGeneralLocalization({ name = "Utgarde Keep Trash" })
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

local optionWarning		= "Предупреждение для %s"
local optionPreWarning	= "Предупреждать заранее о %s"

L = DBM:GetModLocalization("Taldaram")
L:SetGeneralLocalization({ name = "Принц Талдарам" })

L = DBM:GetModLocalization("Nadox")
L:SetGeneralLocalization({ name = "Старейшина Надокс" })

L = DBM:GetModLocalization("JedogaShadowseeker")
L:SetGeneralLocalization({ name = "Джедога Искательница Теней" })

L = DBM:GetModLocalization("Volazj")
L:SetGeneralLocalization({ name = "Глашатай Волаж" })

L = DBM:GetModLocalization("Amanitar")
L:SetGeneralLocalization({ name = "Аманитар" })

L = DBM:GetModLocalization("Krikthir")
L:SetGeneralLocalization({ name = "Крик'тир Хранитель Врат" })

L = DBM:GetModLocalization("Hadronox")
L:SetGeneralLocalization({ name = "Хадронокс" })

L = DBM:GetModLocalization("Anubarak")
L:SetGeneralLocalization({ name = "Ануб'арак (группа)" })
L:SetTimerLocalization({ TimerEmerge = "Выход из-под земли" })
L:SetOptionLocalization({ TimerEmerge = "Отсчёт до выхода Ануб'арака из-под земли" })

L = DBM:GetModLocalization("Meathook")
L:SetGeneralLocalization({ name = "Мясной Крюк" })

L = DBM:GetModLocalization("SalrammTheFleshcrafter")
L:SetGeneralLocalization({ name = "Салрамм Плоторез" })

L = DBM:GetModLocalization("ChronoLordEpoch")
L:SetGeneralLocalization({ name = "Хронолорд Эпох" })

L = DBM:GetModLocalization("MalGanis")
L:SetGeneralLocalization({ name = "Мал'Ганис" })
L:SetMiscLocalization({
	Outro = "Твое путешествие начинается, юный принц. Собирай свои войска и отправляйся в царство вечных снегов, в Нордскол. Там мы и уладим все наши дела, там ты узнаешь свою судьбу."
})

L = DBM:GetModLocalization("StratWaves")
L:SetGeneralLocalization({ name = "Волны Стратхольма" })
L:SetWarningLocalization({
	WarningWaveNow = "Волна %d: призыв %s"
})
L:SetTimerLocalization({
	TimerWaveIn = "Следующая волна (6)",
	TimerRoleplay = "Вступительное представление"
})
L:SetOptionLocalization({
	WarningWaveNow = optionWarning:format("новой волны"),
	TimerWaveIn = "Отсчет времени до cледующей волны (после босса 5-ой волны)",
	TimerRoleplay = "Отсчет времени для вступительного представления"
})
L:SetMiscLocalization({
	Meathook = "Мясной Крюк",
	Salramm = "Салрамм Плоторез",
	Devouring = "Всепожирающий вурдалак",
	Enraged = "Разъярившийся вурдалак",
	Necro = "Некромант",
	Fiend = "Некрорахнид",
	Stalker = "Кладбищенский ловец",
	Abom = "Лоскутное создание",
	Acolyte = "Послушник",
	Wave1 = "%d %s",
	Wave2 = "%d %s и %d %s",
	Wave3 = "%d %s, %d %s и %d %s",
	Wave4 = "%d %s, %d %s, %d %s и %d %s",
	WaveBoss = "%s",
	WaveCheck = "Атаки Плети: (%d+)/10",
	Roleplay = "Я рад, что ты пришел, Утер!",
	Roleplay2 = "Похоже, все готовы. Помните, эти люди заражены чумой и скоро умрут. Мы должны очистить Стратхольм и защитить Лордерон от Плети. Вперед."
})

L = DBM:GetModLocalization("Trollgore")
L:SetGeneralLocalization({ name = "Кровотролль" })
L:SetMiscLocalization({
	YellExplosion = "Труп бдыжь!"
})

L = DBM:GetModLocalization("NovosTheSummoner")
L:SetGeneralLocalization({ name = "Новос Призыватель" })
L:SetWarningLocalization({
	WarnCrystalHandler = "Хрустальный укротитель (%d осталось)"
})
L:SetTimerLocalization({
	timerCrystalHandler = "Хрустальный укротитель"
})
L:SetOptionLocalization({
	WarnCrystalHandler = "Предупреждение при появлении Хрустального укротителя",
	timerCrystalHandler = "Отсчет времени до появления следующего Хрустального укротителя"
})
L:SetMiscLocalization({
	YellPull = "Вам холодно? Это дыхание скорой смерти.",
	HandlerYell = "Защищайте меня! Быстрее, будьте вы прокляты!",
	Phase2 = "Неужели вы не понимаете всей бесполезности происходящего?",
	YellKill = "Ваши усилия… напрасны."
})

L = DBM:GetModLocalization("KingDred")
L:SetGeneralLocalization({ name = "Король Дред" })

L = DBM:GetModLocalization("ProphetTharonja")
L:SetGeneralLocalization({ name = "Пророк Тарон'джа" })

L = DBM:GetModLocalization("Sladran")
L:SetGeneralLocalization({ name = "Слад'ран" })

L = DBM:GetModLocalization("Moorabi")
L:SetGeneralLocalization({ name = "Мураби" })

L = DBM:GetModLocalization("BloodstoneAnnihilator")
L:SetGeneralLocalization({ name = "Колосс Драккари" })
L:SetWarningLocalization({
	WarningElemental = "Фаза 2. Элементаль",
	WarningStone = "Фаза 1. Колосс"
})
L:SetOptionLocalization({
	WarningElemental = "Предупреждение для Фаза 2. Элементаль",
	WarningStone = "Предупреждение для Фаза 1. Колосс"
})

L = DBM:GetModLocalization("Galdarah")
L:SetGeneralLocalization({ name = "Гал'дара" })
L:SetWarningLocalization({
	WarnPhase2 = "Фаза 2: Аватара Акали",
	WarnPhase1 = "Фаза 1: Верховный пророк Акали"
})
L:SetTimerLocalization({
	TimerPhase2 = "Фаза 2: Аватара Акали",
	TimerPhase1 = "Фаза 1: Верховный пророк Акали"
})
L:SetOptionLocalization({
	WarnPhase1 = "Предупреждать о первой фазе",
	WarnPhase2 = "Предупреждать о второй фазе",
	TimerPhase1 = "Отсчёт до первой фазы",
	TimerPhase2 = "Отсчёт до второй фазы"
})
L:SetMiscLocalization({
	YellPhase2_1 = "После этого ничего не останется!",
	YellPhase2_2 = "Хотите увидеть силу? Я покажу вам... силу!"
})

L = DBM:GetModLocalization("Eck")
L:SetGeneralLocalization({ name = "Эк Свирепый" })

L = DBM:GetModLocalization("Bjarngrin")
L:SetGeneralLocalization({ name = "Генерал Бьярнгрим" })

L = DBM:GetModLocalization("Ionar")
L:SetGeneralLocalization({ name = "Ионар" })

L = DBM:GetModLocalization("Volkhan")
L:SetGeneralLocalization({ name = "Волхан" })

L = DBM:GetModLocalization("Loken")
L:SetGeneralLocalization({ name = "Локен" })

L = DBM:GetModLocalization("MaidenOfGrief")
L:SetGeneralLocalization({ name = "Дева Скорби" })

L = DBM:GetModLocalization("Krystallus")
L:SetGeneralLocalization({ name = "Кристаллус" })

L = DBM:GetModLocalization("SjonnirTheIronshaper")
L:SetGeneralLocalization({ name = "Сьоннир Литейщик" })

L = DBM:GetModLocalization("BrannBronzebeard")
L:SetGeneralLocalization({ name = "Эскорт Бранна" })
L:SetWarningLocalization({
	WarningPhase = "Фаза %d"
})
L:SetTimerLocalization({
	timerEvent = "Оставшееся время"
})
L:SetOptionLocalization({
	WarningPhase = optionWarning:format("фаз"),
	timerEvent = "Отсчет времени продолжительности события"
})
L:SetMiscLocalization({
	Pull = "Теперь будьте внимательны! Не успеете и глазом моргнуть, как…",
	Phase1 = "Обнаружено вторжение в систему. Приоритетность работ по анализу исторических архивов понижена. Ответные меры инициированы.",
	Phase2 = "Порог допустимой угрозы превышен. Астрономический архив отключен. Уровень безопасности повышен.",
	Phase3 = "Критическое значение уровня угрозы. Перенаправление анализа Бездны. Инициирование протокола очищения.",
	Kill = "Внимание: меры предосторожности деактивированы. Начинаю стирание памяти и…"
})

L = DBM:GetModLocalization("Anomalus")
L:SetGeneralLocalization({ name = "Аномалус" })

L = DBM:GetModLocalization("OrmorokTheTreeShaper")
L:SetGeneralLocalization({ name = "Орморок Воспитатель Дерев" })

L = DBM:GetModLocalization("GrandMagusTelestra")
L:SetGeneralLocalization({ name = "Великая ведунья Телестра" })
L:SetWarningLocalization({
	WarningSplitSoon = "Скоро Разделение",
	WarningSplitNow = "Разделение",
	WarningMerge = "Слияние"
})
L:SetOptionLocalization({
	WarningSplitSoon = "Предупреждать заранее о Разделении",
	WarningSplitNow = "Предупреждать о Разделении",
	WarningMerge = "Предупреждать о Слиянии"
})
L:SetMiscLocalization({
	SplitTrigger1 = "Меня на вас хватит!",
	SplitTrigger2 = "Вы получите больше, чем заслуживаете!",
	MergeTrigger = "Ну а теперь, покончим с этим!"
})

L = DBM:GetModLocalization("Keristrasza")
L:SetGeneralLocalization({ name = "Керистраза" })

L = DBM:GetModLocalization("Commander")

L:SetGeneralLocalization({ name = UnitFactionGroup("player") == "Alliance" and "Командир Колург" or "Командир Пивобород" })

L = DBM:GetModLocalization("DrakosTheInterrogator")
L:SetGeneralLocalization({ name = "Дракос Дознаватель" })
L:SetOptionLocalization({
	MakeitCountTimer = "Отсчет времени для Вам всем зачтется (достижение)"
})
L:SetMiscLocalization({
	MakeitCountTimer = "Вам всем зачтется"
})

L = DBM:GetModLocalization("MageLordUrom")
L:SetGeneralLocalization({ name = "Маг-лорд Уром" })
L:SetMiscLocalization({
	CombatStart = "Несчастные слепые глупцы!"
})

L = DBM:GetModLocalization("VarosCloudstrider")
L:SetGeneralLocalization({ name = "Варос Заоблачный Странник" })

L = DBM:GetModLocalization("LeyGuardianEregos")
L:SetGeneralLocalization({ name = "Хранитель энергии Эрегос" })
L:SetMiscLocalization({
	MakeitCountTimer = "Вам всем зачтется"
})

L = DBM:GetModLocalization("Keleseth")
L:SetGeneralLocalization({ name = "Принц Келесет" })

L = DBM:GetModLocalization("ConstructorAndController")
L:SetGeneralLocalization({ name = "Скарвальд и Далронн" })

L = DBM:GetModLocalization("IngvarThePlunderer")
L:SetGeneralLocalization({ name = "Ингвар Расхититель" })
L:SetMiscLocalization({
	YellIngvarPhase2 = "Я вернулся! Еще один шанс раскроить вам головы!",
	YellCombatEnd = "Нет! Я смогу это сделать… я смогу…"
})

L = DBM:GetModLocalization("SkadiTheRuthless")
L:SetGeneralLocalization({ name = "Скади Безжалостный" })
L:SetMiscLocalization({

	Phase2 = "Ничтожные лакеи! Ваши трупы послужат хорошей закуской для моего нового дракона!"
})

L = DBM:GetModLocalization("Ymiron")
L:SetGeneralLocalization({ name = "Король Имирон" })

L = DBM:GetModLocalization("SvalaSorrowgrave")
L:SetGeneralLocalization({ name = "Свала Вечноскорбящая" })
L:SetTimerLocalization({
	timerRoleplay = "Свала Вечноскорбящая активируется"
})
L:SetOptionLocalization({
	timerRoleplay = "Отсчет времени для представления перед активацией Свалы Вечноскорбящей"
})
L:SetMiscLocalization({
	SvalaRoleplayStart = "Мой господин! Я сделала, как вы велели, и теперь молю вас о благословении!"
})

L = DBM:GetModLocalization("GortokPalehoof")
L:SetGeneralLocalization({ name = "Горток Бледное Копыто" })

L = DBM:GetModLocalization("Cyanigosa")
L:SetGeneralLocalization({ name = "Синигоса" })
L:SetMiscLocalization({
	CyanArrived = "Вы доблестно обороняетесь, но этот город должен быть стерт с лица земли, и я лично исполню волю Малигоса!"
})

L = DBM:GetModLocalization("Erekem")
L:SetGeneralLocalization({ name = "Эрекем" })

L = DBM:GetModLocalization("Ichoron")
L:SetGeneralLocalization({ name = "Гнойрон" })
L:SetMiscLocalization({
	IchoronPull = "Я... сама... ярость!"
})

L = DBM:GetModLocalization("Lavanthor")
L:SetGeneralLocalization({ name = "Лавантор" })

L = DBM:GetModLocalization("Moragg")
L:SetGeneralLocalization({ name = "Морагг" })

L = DBM:GetModLocalization("Xevoss")
L:SetGeneralLocalization({ name = "Ксевозз" })
L:SetMiscLocalization({
	XevossPull = "Снова в деле! Так, подумаем о путях отхода."
})

L = DBM:GetModLocalization("Zuramat")
L:SetGeneralLocalization({ name = "Зурамат Уничтожитель" })

L = DBM:GetModLocalization("PortalTimers")
L:SetGeneralLocalization({ name = "Таймеры порталов" })
L:SetWarningLocalization({
	WarningPortalSoon = "Скоро новый портал",
	WarningPortalNow = "Портал #%d",
	WarningBossNow = "Прибытие Босса"
})
L:SetTimerLocalization({
	TimerPortalIn = "Портал #%d",
	TimerTrashIn = "Выход противников",
})
L:SetOptionLocalization({
	WarningPortalNow = optionWarning:format("нового портала"),
	WarningPortalSoon = optionPreWarning:format("новом портале"),
	WarningBossNow = optionWarning:format("прибытия босса"),
	TimerPortalIn = "Отсчет времени до следующего портала (после босса)",
	TimerTrashIn = "Отсчёт до появления противников из портала",
	ShowAllPortalTimers = "Отсчет времени для всех порталов (неточный)"
})
L:SetMiscLocalization({

	Sealbroken = "Мы прорвались через тюремные ворота! Дорога в Даларан открыта! Теперь мы наконец прекратим войну Нексуса!",
	WavePortal = "Открыто порталов: (%d+)/18",

})

L = DBM:GetModLocalization("BlackKnight")
L:SetGeneralLocalization({ name = "Черный рыцарь" })
L:SetOptionLocalization({
	AchievementCheck = "Объявлять о провале достижения 'Бывало и хуже' в чат группы"
})
L:SetMiscLocalization({
	Pull = "Великолепно. Сегодня вы в честной борьбе заслужили…",
	AchievementFailed = ">> ДОСТИЖЕНИЕ ПРОВАЛЕНО: %s получил урон от Взрыва вурдалака <<",
	YellCombatEnd = "Нет! Я не могу... снова... проиграть."
})

L = DBM:GetModLocalization("GrandChampions")
L:SetGeneralLocalization({ name = "Абсолютные чемпионы" })
L:SetMiscLocalization({
	YellCombatEnd = "Вы отлично сражались! Следующим испытанием станет битва с одним из членов Авангарда. Вы проверите свои силы в схватке с достойным соперником."
})

L = DBM:GetModLocalization("Confessor")
L:SetGeneralLocalization({ name = "Исповедница Пейлтресс" })
L:SetMiscLocalization({
	YellCombatEnd = "Превосходно!"
})

L = DBM:GetModLocalization("EadricthePure")
L:SetGeneralLocalization({ name = "Эдрик Чистый" })
L:SetMiscLocalization({
	YellCombatEnd = "Я сдаюсь! Я побежден. Отличная работа. Можно теперь убегать?"
})

L = DBM:GetModLocalization("Ick")
L:SetGeneralLocalization({ name = "Ик и Крик" })

L = DBM:GetModLocalization("ForgemasterGarfrost")
L:SetGeneralLocalization({ name = "Начальник кузни Гархлад" })
L:SetOptionLocalization({
	AchievementCheck = "Объявлять предупреждения о достижении 'Не жди до одиннадцати!' в чат группы"
})
L:SetMiscLocalization({
	SaroniteRockThrow = "швыряет в вас глыбой саронита!",
	AchievementWarning = "Предупреждение: %s получил %d стаков Вечной мерзлоты",
	AchievementFailed = ">> ДОСТИЖЕНИЕ ПРОВАЛЕНО: %s получил %d стаков Вечной мерзлоты <<"
})

L = DBM:GetModLocalization("ScourgelordTyrannus")
L:SetGeneralLocalization({ name = "Повелитель Плети Тираний" })
L:SetMiscLocalization({
	CombatStart = "Увы, бесстрашные герои, ваша навязчивость ускорила развязку. Вы слышите громыхание костей и скрежет стали за вашими спинами? Это предвестники скорой погибели.",
	HoarfrostTarget = "Ледяной змей Иней смотрит на (%S+), готовя морозную атаку!",

})

L = DBM:GetModLocalization("Bronjahm")
L:SetGeneralLocalization({ name = "Броньям" })

L = DBM:GetModLocalization("Devourer of Souls")
L:SetGeneralLocalization({ name = "Пожиратель Душ" })

L = DBM:GetModLocalization("HoRWaveTimer")
L:SetGeneralLocalization({ name = "Таймеры волн" })
L:SetWarningLocalization({
	WarnNewWaveSoon = "Скоро новая волна",
	WarnNewWave = "%s вступает в бой"
})
L:SetTimerLocalization({
	TimerNextWave = "Следующая волна"
})
L:SetOptionLocalization({
	WarnNewWave = "Предупреждение о вступлении босса в бой",
	WarnNewWaveSoon = "Предупреждать заранее о новой волне (после босса 5-ой волны)",
	ShowAllWaveWarnings = "Предупреждения для всех волн",
	TimerNextWave = "Отсчет времени до следующей волны (после босса 5-ой волны)",
	ShowAllWaveTimers = "Предупреждения и отсчет времени для всех волн (неточный)"
})
L:SetMiscLocalization({
	Boss = "Босс",
	Wave = "Волна",
	WaveCheck = "Отражено атак призраков = (%d+)/10"
})

L = DBM:GetModLocalization("Falric")
L:SetGeneralLocalization({ name = "Фалрик" })

L = DBM:GetModLocalization("Marwyn")
L:SetGeneralLocalization({ name = "Марвин" })

L = DBM:GetModLocalization("LichKingEvent")
L:SetGeneralLocalization({ name = "Побег от Короля-лича" })
L:SetOptionLocalization({
	WarnWave = "Предупреждение для прибывающих волн"
})
L:SetMiscLocalization({
	Ghoul = "Гневный вурдалак",
	Abom = "Неуклюжее поганище",
	WitchDoctor = "Воскрешенный ведьмак",
	Wave1 = "Бежать некуда",
	Wave2 = "Покоритесь леденящей смерти!",
	Wave3 = "Вы в ловушке!",
	Wave4 = "Как долго вы сможете сопротивляться?"
})

L = DBM:GetModLocalization("AhnKahetTrash")
L:SetGeneralLocalization({ name = "Ан'кахет — противники" })

L = DBM:GetModLocalization("HoLTrash")
L:SetGeneralLocalization({ name = "Чертоги Молний — противники" })

L = DBM:GetModLocalization("UtgardeKeepTrash")
L:SetGeneralLocalization({ name = "Крепость Утгард — противники" })
end
loadModule(pack.modId, pack.private)
end

-- Party.lua
do
local function loadModule(...)
local GetWorldStateUIInfo = DBM.WorldStateInfo
local addon, P = ...

function P.New(id, tab, ...)
	local mod = DBM:NewMod(id, addon, tab)
	mod:SetRevision("20261220000000")
	mod:SetZone(mod.addon.mapId[tab], mod.addon.zone[tab])
	if ... then
		mod:SetCreatureID(...)
	else
		mod.noStatistics = true
		mod:RemoveOption("HealthFrame")
	end
	return mod, mod:GetLocalizedStrings()
end

P.Open = DBM.Dungeon.Open
P.Below = DBM.Dungeon.Below
P.Trash = DBM.Dungeon.Trash
P.Interrupt = DBM.Dungeon.Interrupt

function P.Wave(pattern, maximum)
	for i = 1, GetNumWorldStateUI() do
		local text = select(3, GetWorldStateUIInfo(i))
		if type(text) == "string" then
			local wave = tonumber(text:match(pattern) or text:match("(%d+)%s*/%s*" .. maximum .. "%s*$"))
			if wave and wave >= 0 and wave <= maximum then return wave end
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AhnKahet/Amanitar.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Amanitar", 1, 30258)
mod:RegisterCombat("combat")
mod.statTypes = "heroic,mythic"

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 57055 57088",
	"SPELL_AURA_APPLIED 57095"
)

local warningMini = mod:NewSpellAnnounce(57055, 3)

local timerMiniCD = mod:NewCDTimer(30, 57055, nil, nil, nil, 2)

local warningPoison = mod:NewSpellAnnounce(57088, 2)
local warningRoots = mod:NewTargetAnnounce(57095, 2)
local dispelRoots = mod:NewSpecialWarningDispel(57095, "RemoveMagic", nil, nil, 1, 2)
local timerPoison = mod:NewCDTimer(16, 57088)
local timerRoots = mod:NewCDTimer(10, 57095)

function mod:OnCombatStart(delay)
	P.Open(timerMiniCD, 17, delay)
	P.Open(timerPoison, 10, delay)
	P.Open(timerRoots, 8, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	timerRoots:Start()
	if self.Options.SpecWarn57095dispel and self:CheckDispelFilter("magic") then
		dispelRoots:Show(args.destName)
		dispelRoots:Play("helpdispel")
	else
		warningRoots:Show(args.destName)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 57055 then
		warningMini:Show()
		timerMiniCD:Start()
	else
		warningPoison:Show()
		timerPoison:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AhnKahet/JedogaShadowseeker.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("JedogaShadowseeker", 1, 29310)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 56926 60029 60032",
	"SPELL_DAMAGE 56926 60029",
	"SPELL_CAST_START 56855 60030"
)

local warningThundershock = mod:NewSpellAnnounce(56926, 3)
local warningCycloneStrike = mod:NewSpellAnnounce(56855, 3)

local warningBolt = mod:NewTargetAnnounce(60032, 2)
local move = mod:NewSpecialWarningGTFO(56926, nil, nil, nil, 1, 8)
local timerBolt = mod:NewCDTimer(20, 60032)
local timerShock = mod:NewCDTimer(15, 56926)

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, _, spellName)
	if destGUID == UnitGUID("player") and self:AntiSpam(3) then
		move:Show(spellName)
		move:Play("watchfeet")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(56926, 60029) then
		warningThundershock:Show()
		timerShock:Start()
	elseif args.spellId == 60032 then
		warningBolt:Show(args.destName)
		timerBolt:Start()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(56855, 60030) then
		warningCycloneStrike:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AhnKahet/Nadox.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Nadox", 1, 29309)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 56130 59467 56153",
	"SPELL_AURA_REMOVED 56130 59467"
)

local warningPlague = mod:NewTargetAnnounce(56130, 2, nil, "Healer")

local warningGuardian = mod:NewSpellAnnounce(56153, 3)
local timerPlague = mod:NewTargetTimer(30, 56130, nil, "Healer", nil, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(56130, 59467) then
		warningPlague:Show(args.destName)
		timerPlague:Start(args.destName)
	elseif args.spellId == 56153 and self:AntiSpam(30) then
		warningGuardian:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(56130, 59467) then
		timerPlague:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AhnKahet/Taldaram.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Taldaram", 1, 29308)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 55931",
	"SPELL_AURA_APPLIED 55959 59513",
	"SPELL_AURA_REMOVED 55959 59513"
)

local warningEmbrace = mod:NewTargetAnnounce(55959, 2)
local warningFlame = mod:NewSpellAnnounce(55931, 3)

local timerEmbrace = mod:NewTargetTimer(20, 55959, nil, nil, nil, 3, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerFlameCD = mod:NewCDTimer(15, 55931, nil, nil, nil, 3)

function mod:SPELL_CAST_START(args)
	if args.spellId == 55931 then
		warningFlame:Show()
		timerFlameCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(55959, 59513) then
		warningEmbrace:Show(args.destName)
		timerEmbrace:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(55959, 59513) then
		timerEmbrace:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AhnKahet/Volazj.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Volazj", 1, 29311)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"UNIT_SPELLCAST_START boss1",
	"SPELL_CAST_START 57496",
	"SPELL_CAST_SUCCESS 59974 59975"
)

local warningInsanity = mod:NewCastAnnounce(57496, 3)
local warningFlay = mod:NewTargetAnnounce(59974, 4)
local warningVolley = mod:NewSpellAnnounce(59975, 2)
local timerInsanity = mod:NewCastTimer(5, 57496, nil, nil, nil, 6)
local timerFlay = mod:NewCDTimer(20, 59974)
local timerVolley = mod:NewCDTimer(6, 59975)

function mod:OnCombatStart(delay)
	if self:IsDifficulty("normal5") then return end
	P.Open(timerFlay, 8, delay)
	P.Open(timerVolley, 16, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59974 then
		warningFlay:Show(args.destName)
		timerFlay:Start()
	else
		warningVolley:Show()
		timerVolley:Start()
	end
end

function mod:SPELL_CAST_START()
	if self:AntiSpam(2) then
		warningInsanity:Show()
		timerInsanity:Start()
	end
end

function mod:UNIT_SPELLCAST_START(_, spellName)
	if spellName == GetSpellInfo(57496) then self:SPELL_CAST_START() end
end
end
loadModule(pack.modId, pack.private)
end

-- AhnKahet/AhnKahetTrash.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("AhnKahetTrash", 1)
mod:SetModelID(30279)

P.Trash(mod, {
	{59108, 10, 30279},
	{61568, 10, 30111},
	{60848, 20, 30414},
	{60851, 20, 30414},
	{34322, 20, 30414},
	{59116, 17, 30329},
	{59106, 18, 30276},
	{59103, 14, 30278},
	{59107, 10, 30284},
	{19134, 20, 30284},
	{61462, 20, 30286}
}, "SPELL_CAST_START 59108 61568 60848 59103", "SPELL_CAST_SUCCESS 60851 34322 59116 59106 59103 59107 61462", "SPELL_AURA_APPLIED 19134 59116")

local warnPoison = mod:NewSpellAnnounce(59108, 2)
local warnWeb = mod:NewTargetAnnounce(59106, 3)
local warnCrash = mod:NewTargetAnnounce(60848, 4)
local warnCloud = mod:NewSpellAnnounce(59116, 3)
local warnTrample = mod:NewSpellAnnounce(59107, 3)
local warnFear = mod:NewSpellAnnounce(19134, 2)
local warnScream = mod:NewSpellAnnounce(34322, 2)
local warnNova = mod:NewSpellAnnounce(60851, 3)
local interruptPillar = mod:NewSpecialWarningInterrupt(61568, "HasInterrupt", nil, nil, 1, 2)
local interruptSickle = mod:NewSpecialWarningInterrupt(59103, "HasInterrupt", nil, nil, 1, 2)
local moveCloud = mod:NewSpecialWarningMove(59116, nil, nil, nil, 1, 8)
local moveCrash = mod:NewSpecialWarningDodge(60848, nil, nil, nil, 1, 2)
local nearCrash = mod:NewSpecialWarningClose(60848, nil, nil, nil, 1, 2)
local yellCrash = mod:NewYell(60848)

function mod:CrashTarget(name)
	if not name or not self:AntiSpam(2, name) then return end
	if name == UnitName("player") then
		moveCrash:Show()
		moveCrash:Play("watchstep")
		yellCrash:Yell()
	elseif self:CheckNearby(5, name) then
		nearCrash:Show(name)
		nearCrash:Play("watchstep")
	else
		warnCrash:Show(name)
	end
end

function mod:SPELL_CAST_START(args)
	local spell = args.spellId
	if not self:TrashCast(args, spell == 59103) then return end
	if spell == 59108 then
		warnPoison:Show()
	elseif spell == 61568 then
		P.Interrupt(self, args, interruptPillar)
	elseif spell == 59103 then
		P.Interrupt(self, args, interruptSickle)
	elseif spell == 60848 then
		self:BossTargetScanner(args.sourceGUID, "CrashTarget", 0.1, 12, nil, nil, nil, nil, nil, true)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self:TrashCast(args) then return end
	local spell = args.spellId
	if spell == 60851 then
		warnNova:Show()
	elseif spell == 34322 then
		warnScream:Show()
	elseif spell == 59116 then
		warnCloud:Show()
	elseif spell == 59106 then
		warnWeb:Show(args.destName)
	elseif spell == 59107 then
		warnTrample:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 19134 and self:AntiSpam(1, "fear") and self:TrashCast(args) then
		warnFear:Show()
	elseif args.spellId == 59116 and args:IsPlayer() and self:TrashCast(args, true) then
		moveCloud:Show()
		moveCloud:Play("watchfeet")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AzjolNerub/Anubarak.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Anubarak", 2, 29120)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 53472 59433",
	"SPELL_AURA_REMOVED 53467 53468"
)

local warningPound = mod:NewSpellAnnounce(53472, 3)

local timerEmerge = mod:NewTimer(60, "TimerEmerge", 53467)

function mod:SPELL_AURA_REMOVED()
	if self:AntiSpam(5) then timerEmerge:Start() end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(53472, 59433) then
		warningPound:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- AzjolNerub/Hadronox.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Hadronox", 2, 28921)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 53400 59419 57731 53406",
	"SPELL_AURA_APPLIED 53030 59417",
	"SPELL_PERIODIC_DAMAGE 53400 59419",
	"SPELL_PERIODIC_MISSED 53400 59419"
)

local warningLeech = mod:NewSpellAnnounce(53030, 1)

local warningCloud = mod:NewSpellAnnounce(53400, 3)
local warningGrab = mod:NewSpellAnnounce(57731, 2)
local specWarnGTFO = mod:NewSpecialWarningGTFO(53400, nil, nil, nil, 1, 8)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(53400, 59419) then
		warningCloud:Show()
	else
		warningGrab:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(53030, 59417) and args:IsPlayer() then
		warningLeech:Show()
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
	if (spellId == 53400 or spellId == 59419) and destGUID == UnitGUID("player") and self:AntiSpam(3, 1) then
		specWarnGTFO:Show(spellName)
		specWarnGTFO:Play("watchfeet")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE
end
loadModule(pack.modId, pack.private)
end

-- AzjolNerub/Krikthir.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Krikthir", 2, 28684)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 52592 59368 52086 52524",
	"SPELL_CAST_START 52592 59368 52524"
)

local warnWeb = mod:NewTargetAnnounce(52086, 3)
local warnBinding = mod:NewSpellAnnounce(52524, 3)
local timerBinding = mod:NewBuffActiveTimer(4, 52524)
local warnCurse = mod:NewSpellAnnounce(52592, 2)

local specWarnCurse = mod:NewSpecialWarningYou(52592, nil, nil, nil, 1, 2)

local timerCurseCD = mod:NewCDTimer(10, 52592, nil, nil, nil, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(52592, 59368) then
		warnCurse:Show()
	else
		warnBinding:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(52592, 59368) then
		if self:AntiSpam(1, "curse") then timerCurseCD:Start() end
		if args:IsPlayer() then
			specWarnCurse:Show()
			specWarnCurse:Play("targetyou")
		end
	elseif args.spellId == 52086 then
		warnWeb:Show(args.destName)
	elseif args.spellId == 52524 and self:AntiSpam(5, "binding") then
		timerBinding:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- OldStratholme/ChronoLordEpoch.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("ChronoLordEpoch", 3, 26532)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 58848 52766",
	"SPELL_AURA_APPLIED 52772",
	"SPELL_AURA_REMOVED 52772"
)

local warningTime = mod:NewSpellAnnounce(58848, 3)
local warningCurse = mod:NewTargetNoFilterAnnounce(52772, 2, nil, "RemoveCurse", 2)

local timerCurse = mod:NewTargetTimer(10, 52772, nil, "RemoveCurse", nil, 5, nil, DBM_COMMON_L.CURSE_ICON)
local timerTimeCD = mod:NewCDTimer(25, 58848, nil, nil, nil, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(58848, 52766) then
		warningTime:Show()
		timerTimeCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 52772 then
		warningCurse:Show(args.destName)
		timerCurse:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 52772 then
		timerCurse:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- OldStratholme/MalGanis.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("MalGanis", 3, 26533)
mod:RegisterCombat("combat")
mod:RegisterKill("yell", L.Outro)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 52721 58849",
	"SPELL_AURA_REMOVED 52721 58849"
)

local warningSleep = mod:NewTargetNoFilterAnnounce(52721, 2)

local timerSleep = mod:NewTargetTimer(10, 52721, nil, nil, nil, 5, nil, DBM_COMMON_L.MAGIC_ICON)
local timerSleepCD = mod:NewCDTimer(20, 52721, nil, nil, nil, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(52721, 58849) then
		warningSleep:Show(args.destName)
		timerSleep:Start(args.destName)
		timerSleepCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(52721, 58849) then
		timerSleep:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- OldStratholme/Meathook.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Meathook", 3, 26529)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 52696 58823"
)

local warningChains = mod:NewTargetNoFilterAnnounce(52696, 4)

local timerChains = mod:NewTargetTimer(5, 52696, nil, nil, nil, 3)
local timerChainsCD = mod:NewCDTimer(15, 52696, nil, nil, nil, 3)

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(52696, 58823) then
		warningChains:Show(args.destName)
		timerChains:Start(args.destName)
		timerChainsCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- OldStratholme/OldStratholmeWaves.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("StratWaves", 3)
mod:SetModelID(28249)
mod:RegisterEvents(
	"UPDATE_WORLD_STATES",
	"UNIT_DIED",
	"CHAT_MSG_MONSTER_SAY"
)

local warningWaveNow = mod:NewAnnounce("WarningWaveNow", 3)

local timerWaveIn = mod:NewTimer(20, "TimerWaveIn", 57687, nil, nil, 1)
local timerRoleplay = mod:NewTimer(162, "TimerRoleplay")

local wavesNormal = {
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{L.Meathook},
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{2, L.Devouring},
	{L.Salramm},
}

local wavesHeroic = {
	{3, L.Devouring},
	{1, L.Devouring, 1, L.Enraged, 1, L.Necro},
	{1, L.Devouring, 1, L.Enraged, 1, L.Necro, 1, L.Fiend},
	{1, L.Necro, 4, L.Acolyte, 1, L.Fiend},
	{L.Meathook},
	{1, L.Devouring, 1, L.Necro, 1, L.Fiend, 1, L.Stalker},
	{1, L.Devouring, 2, L.Enraged, 1, L.Abom},
	{1, L.Devouring, 1, L.Enraged, 1, L.Necro, 1, L.Abom},
	{1, L.Devouring, 1, L.Necro, 1, L.Fiend, 1, L.Abom},
	{L.Salramm},
}

local formats = { [1] = L.WaveBoss, [2] = L.Wave1, [4] = L.Wave2, [6] = L.Wave3, [8] = L.Wave4 }

function mod:UPDATE_WORLD_STATES()
	local wave = P.Wave(L.WaveCheck, 10)
	if not wave or wave == self.vb.wave then return end
	self.vb.wave = wave
	if wave == 0 then return end
	local info = self:IsDifficulty("normal5") and wavesNormal[wave] or wavesHeroic[wave]
	timerWaveIn:Stop()
	warningWaveNow:Show(wave, formats[#info]:format(unpack(info)))
end

function mod:UNIT_DIED(args)
	if args:GetDestCreatureID() == 26529 then timerWaveIn:Start() end
end

function mod:CHAT_MSG_MONSTER_SAY(msg)
	if msg:find(L.Roleplay, 1, true) then
		self.vb.wave = 0
		timerRoleplay:Start()
	elseif msg:find(L.Roleplay2, 1, true) then
		timerRoleplay:Start(106)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- OldStratholme/SalrammTheFleshCrafter.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("SalrammTheFleshcrafter", 3, 26530)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 58845 52709",
	"SPELL_AURA_REMOVED 58845",
	"SPELL_SUMMON 52451"
)

local warningCurse = mod:NewTargetNoFilterAnnounce(58845, 2, nil, "RemoveCurse", 2)
local warningSteal = mod:NewTargetNoFilterAnnounce(52709, 2)
local warningGhoul = mod:NewSpellAnnounce(52451, 3)

local timerGhoulCD = mod:NewCDTimer(20, 52451, nil, nil, nil, 1)
local timerCurse = mod:NewTargetTimer(30, 58845, nil, "RemoveCurse", nil, 5, nil, DBM_COMMON_L.CURSE_ICON)

function mod:SPELL_SUMMON(args)
	if args.spellId == 52451 then
		warningGhoul:Show()
		timerGhoulCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 58845 then
		warningCurse:Show(args.destName)
		timerCurse:Start(args.destName)
	elseif args.spellId == 52709 then
		warningSteal:Show(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 58845 then
		timerCurse:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- DrakTharon/Dred.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("KingDred", 4, 27483)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 59416",
	"SPELL_CAST_SUCCESS 22686",
	"SPELL_AURA_APPLIED 48920 48873 48878"
)

local warningSlash = mod:NewSpellAnnounce(48873, 3)
local warningBite = mod:NewTargetNoFilterAnnounce(48920, 2, nil, "Healer")
local warningFear = mod:NewSpellAnnounce(22686, 1)

local timerFearCD = mod:NewCDTimer(15, 22686, nil, nil, nil, 2)
local timerSlash = mod:NewTargetTimer(10, 48873)
local timerSlashCD = mod:NewCDTimer(18, 48873, nil, "Tank|Healer", nil, 5)

local warningRaptor = mod:NewSpellAnnounce(59416, 2)
local timerRaptor = mod:NewCDTimer(22, 59416)

function mod:SPELL_CAST_START()
	warningRaptor:Show()
	timerRaptor:Start()
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 22686 and args:GetSrcCreatureID() == 27483 then
		warningFear:Show()
		timerFearCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 48920 then
		warningBite:Show(args.destName)
	elseif args:IsSpellID(48873, 48878) then
		warningSlash:Show()
		timerSlash:Start(args.spellId == 48873 and 15 or 10, args.destName)
		timerSlashCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- DrakTharon/NovosTheSummoner.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("NovosTheSummoner", 4, 26631)
mod:RegisterCombat("yell", L.YellPull)
mod:RegisterKill("yell", L.YellKill)
mod:SetWipeTime(25)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 59856 59854",
	"SPELL_AURA_APPLIED 59856 59854",
	"SPELL_DAMAGE 49034 49198",
	"SPELL_AURA_REMOVED 47346",
	"CHAT_MSG_MONSTER_YELL"
)

local WarnCrystalHandler = mod:NewAnnounce("WarnCrystalHandler", 2, 59910)
local warnPhase2 = mod:NewPhaseAnnounce(2)
local warnCurseTarget = mod:NewTargetAnnounce(59856)

local specwarnCurse = mod:NewSpecialWarningDispel(59856, "RemoveCurse")
local specwarnSnow = mod:NewSpecialWarningMove(59854)

local timerCrystalHandler = mod:NewTimer(20, "timerCrystalHandler", 59910, nil, nil, 1, DBM_COMMON_L.DAMAGE_ICON)
local timerNextCurse = mod:NewCDTimer(20, 59856)

mod.vb.CrystalHandlers = 4

function mod:OnCombatStart(delay)
	self:SetStage(1)
	P.Open(timerCrystalHandler, 25.5, delay)
	self.vb.CrystalHandlers = 4
end

function mod:PhaseTwo()
	if self:GetStage(2) then return end
	self:SetStage(2)
	timerCrystalHandler:Stop()
	warnPhase2:Show()
end

function mod:SPELL_AURA_REMOVED(args)
	if args:GetDestCreatureID() == 26631 then self:PhaseTwo() end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID)
	if destGUID == UnitGUID("player") and self:AntiSpam(3, 2) then
		specwarnSnow:Show()
		specwarnSnow:Play("watchfeet")
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.HandlerYell and self.vb.CrystalHandlers > 0 and self:GetStage(1) then
		self.vb.CrystalHandlers = self.vb.CrystalHandlers - 1
		WarnCrystalHandler:Show(self.vb.CrystalHandlers)
		if self.vb.CrystalHandlers > 0 then
			timerCrystalHandler:Start()
		end
	elseif msg == L.Phase2 then
		self:PhaseTwo()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59856 and args.destName and self:AntiSpam(1, args.destGUID) then
		warnCurseTarget:Show(args.destName)
		if self:CheckDispelFilter("curse") then
			specwarnCurse:Show(args.destName)
			specwarnCurse:Play("helpdispel")
		end
		timerNextCurse:Start()
	elseif args.spellId == 59854 and args:IsPlayer() and self:AntiSpam(3, 2) then
		specwarnSnow:Show()
	end
end
mod.SPELL_AURA_APPLIED = mod.SPELL_CAST_SUCCESS
end
loadModule(pack.modId, pack.private)
end

-- DrakTharon/ProphetTharonja.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("ProphetTharonja", 4, 26632)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 49548 59969",
	"SPELL_AURA_APPLIED 49356",
	"UNIT_HEALTH boss1 target focus"
)

local warningCloud = mod:NewSpellAnnounce(49548, 3)
local warningFleshSoon = mod:NewSoonAnnounce(49356, 3)
local warningFlesh = mod:NewSpellAnnounce(49356, 3)

mod.vb.warnedDecay = false

function mod:OnCombatStart()
	self.vb.warnedDecay = false
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(49548, 59969) then
		warningCloud:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 49356 and self:AntiSpam(1) then
		warningFleshSoon:Show()
		warningFlesh:Schedule(5)
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warnedDecay and P.Below(uId, 26632, 0.58) then
		self.vb.warnedDecay = true
		warningFleshSoon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- DrakTharon/Trollgore.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("Trollgore", 4, 26630)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 49555",
	"SPELL_CAST_SUCCESS 59803",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnConsume = mod:NewSpellAnnounce(59803, 1)

local timerExplosionCD = mod:NewCDTimer(16, 49555)
local timerNextConsume = mod:NewNextTimer(15, 59803)

function mod:OnCombatStart(delay)
	P.Open(timerExplosionCD, 3, delay)
	P.Open(timerNextConsume, 15, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 49555 then
		timerExplosionCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59803 and self:AntiSpam(1) then
		warnConsume:Show()
		timerNextConsume:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.YellExplosion, 1, true) then
		timerExplosionCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Gundrak/BloodstoneAnnihilator.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("BloodstoneAnnihilator", 5, 29307)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 54850 54878",
	"SPELL_PERIODIC_DAMAGE 59451"
)

local warningElemental = mod:NewAnnounce("WarningElemental", 3, 54850)
local warningStone = mod:NewAnnounce("WarningStone", 3, 54878)

local specWarnPuddle = mod:NewSpecialWarningMove(59451, nil, nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	if args.spellId == 54850 then
		warningElemental:Show()
	elseif args.spellId == 54878 then
		warningStone:Show()
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if spellId == 59451 and destGUID == UnitGUID("player") and self:AntiSpam(2, 1) and not self:IsTrivial() then
		specWarnPuddle:Show()
		specWarnPuddle:Play("runaway")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Gundrak/Eck.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Eck", 5, 29932)
mod:RegisterCombat("combat")
local enrageTimer = mod:NewBerserkTimer(120)

function mod:OnCombatStart(delay)
	P.Open(enrageTimer, 120, delay)
end
end
loadModule(pack.modId, pack.private)
end

-- Gundrak/Galdarah.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("Galdarah", 5, 29306)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 59824 59829 59827",
	"CHAT_MSG_MONSTER_YELL"
)

local warnPhase1 = mod:NewAnnounce("WarnPhase1", 4, "Interface\\Icons\\Spell_Shadow_ShadesOfDarkness")
local warnPhase2 = mod:NewAnnounce("WarnPhase2", 4, "Interface\\Icons\\Spell_Shadow_ShadesOfDarkness")

local specWarnSlash = mod:NewSpecialWarningMove(59824)

local timerStomp = mod:NewCDTimer(20, 59829)
local timerSlash = mod:NewCDTimer(21, 59824)
local timerCharge = mod:NewCDTimer(21, 59827)
local timerPhase1 = mod:NewTimer(52, "TimerPhase1", 72262)
local timerPhase2 = mod:NewTimer(52, "TimerPhase2", 72262)

function mod:OnCombatStart(delay)
	self:SetStage(1)
	P.Open(timerSlash, 21, delay)
	P.Open(timerPhase2, 52, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59824 then
		timerSlash:Start()
		specWarnSlash:Show()
	elseif args.spellId == 59829 then
		timerStomp:Start()
	elseif args.spellId == 59827 then
		timerCharge:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.YellPhase2_1, 1, true) or msg:find(L.YellPhase2_2, 1, true) then
		if self.vb.phase == 1 then
			self:SetStage(2)
			timerPhase2:Stop()
			warnPhase2:Show()
			timerPhase1:Start(52)
			timerSlash:Stop()
			timerStomp:Stop()
			timerCharge:Stop()
			timerStomp:Start(25)
			timerCharge:Start(21)
		elseif self.vb.phase == 2 then
			self:SetStage(1)
			timerPhase1:Stop()
			warnPhase1:Show()
			timerPhase2:Start(52)
			timerSlash:Stop()
			timerStomp:Stop()
			timerCharge:Stop()
			timerSlash:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Gundrak/Moorabi.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Moorabi", 5, 29305)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 55098",
	"UNIT_HEALTH boss1 target focus"
)

local specWarnTransform = mod:NewSpecialWarningInterruptCount(55098, nil, nil, nil, 1, 2)

local timerTransform = mod:NewCDTimer(10, 55098, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)

mod.vb.lowHealth = false
mod.vb.kickCount = 0

function mod:OnCombatStart()
	self.vb.lowHealth = false
	self.vb.kickCount = 0
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 55098 then
		self.vb.kickCount = self.vb.kickCount + 1
		specWarnTransform:Show(args.sourceName, self.vb.kickCount)
		specWarnTransform:Play("kickcast")
		if self.vb.lowHealth then
			timerTransform:Start(5)
		else
			timerTransform:Start()
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.lowHealth and P.Below(uId, 29305, 0.50) then
		self.vb.lowHealth = true
		local remaining = timerTransform:GetRemaining()
		if remaining and remaining > 5 then timerTransform:Start(remaining - 5) end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Gundrak/Sladran.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Sladran", 5, 29304)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 55081 59842"
)

local warningNova = mod:NewSpellAnnounce(55081, 3)

local timerNovaCD = mod:NewCDTimer(24, 55081, nil, nil, nil, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(55081, 59842) then
		warningNova:Show()
		timerNovaCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/Bjarngrin.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Bjarngrin", 6, 28586)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52027 52028",
	"SPELL_AURA_APPLIED 36096"
)

local warningWhirlwind = mod:NewSpellAnnounce(52027, 3)

local specWarnWhirlwind = mod:NewSpecialWarningRun(52027, "Melee", nil, nil, 4, 2)

local warningReflect = mod:NewSpellAnnounce(36096, 3)
local timerReflect = mod:NewCDTimer(9, 36096)

function mod:SPELL_AURA_APPLIED(args)
	if args:GetDestCreatureID() ~= 28586 then return end
	warningReflect:Show()
	timerReflect:Start()
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() == 28586 and self:AntiSpam(3, 52027) then
		if self.Options.SpecWarn52027run then
			specWarnWhirlwind:Show()
			specWarnWhirlwind:Play("runout")
		else
			warningWhirlwind:Show()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/Ionar.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Ionar", 6, 28546)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8, 7)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 52658 59795",
	"SPELL_AURA_REFRESH 52658 59795",
	"SPELL_AURA_REMOVED 52658 59795",
	"SPELL_CAST_START 52770 59800",
	"UNIT_HEALTH boss1 target focus"
)

local warningDisperseSoon = mod:NewSoonAnnounce(52770, 2)
local warningDisperse = mod:NewSpellAnnounce(52770, 3)
local warningOverload = mod:NewTargetAnnounce(52658, 2)
local specWarnOverload = mod:NewSpecialWarningMoveAway(52658, nil, nil, nil, 1, 2)
local timerOverload = mod:NewTargetTimer(10, 52658, nil, nil, nil, 3)

mod:AddRangeFrameOption(10, 52658)
mod:AddSetIconOption("SetIconOnOverloadTarget", 59795, true, 0, {8, 7})

local warningBall = mod:NewTargetAnnounce(59800, 4)
local warningBallYou = mod:NewSpecialWarningYou(59800, nil, nil, nil, 1, 2)
local yellBall = mod:NewYell(59800)
local timerBall = mod:NewCDTimer(10.5, 59800)
local overloadIcons = {}

function mod:BallTarget(name)
	if name == UnitName("player") then
		warningBallYou:Show()
		warningBallYou:Play("targetyou")
		yellBall:Yell()
	elseif name then
		warningBall:Show(name)
	end
end

function mod:OnCombatStart(delay)
	table.wipe(overloadIcons)
	self.vb.warnedDisperse = false
	if not self:IsDifficulty("normal5") then P.Open(timerBall, 10.5, delay) end
end

function mod:OnCombatEnd()
	table.wipe(overloadIcons)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:ClearOverloadIcon(name)
	for icon = 8, 7, -1 do
		if overloadIcons[icon] == name then
			overloadIcons[icon] = nil
			if self:GetIcon(name) == icon then self:RemoveIcon(name) end
			return
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local name = args.destName
	if not name or not args:IsDestTypePlayer() then return end
	if args:IsPlayer() then
		specWarnOverload:Show()
		specWarnOverload:Play("runout")
		if self.Options.RangeFrame then DBM.RangeCheck:Show(10) end
	else
		warningOverload:Show(name)
	end
	timerOverload:Start(name)
	if self.Options.SetIconOnOverloadTarget then
		local icon
		for i = 8, 7, -1 do
			if overloadIcons[i] == name then
				icon = i
				break
			elseif not overloadIcons[i] and not icon then
				icon = i
			end
		end
		if icon then
			overloadIcons[icon] = name
			self:SetIcon(name, icon)
			self:UnscheduleMethod("ClearOverloadIcon", name)
			self:ScheduleMethod(10, "ClearOverloadIcon", name)
		end
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	local name = args.destName
	if not name then return end
	timerOverload:Stop(name)
	self:UnscheduleMethod("ClearOverloadIcon", name)
	self:ClearOverloadIcon(name)
	if args:IsPlayer() and self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28546 then return end
	if args.spellId == 52770 then
		warningDisperse:Show()
		if not self:IsDifficulty("normal5") then timerBall:Start(33) end
	elseif args.spellId == 59800 then
		timerBall:Start()
		self:BossTargetScanner(args.sourceGUID, "BallTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warnedDisperse and P.Below(uId, 28546, 0.54) then
		self.vb.warnedDisperse = true
		warningDisperseSoon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/Loken.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Loken", 6, 28923)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52960 59835",
	"SPELL_CAST_SUCCESS 52921"
)

local warningNova = mod:NewSpellAnnounce(52960, 3)

local timerNovaCD = mod:NewCDTimer(30, 52960, nil, nil, nil, 2)

local warningArc = mod:NewTargetAnnounce(52921, 2)
local timerArc = mod:NewCDTimer(15, 52921)

function mod:SPELL_CAST_SUCCESS(args)
	if self:AntiSpam(1) then
		warningArc:Show(args.destName)
		timerArc:Start()
	end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28923 then return end
	if args:IsSpellID(52960, 59835) then
		warningNova:Show()
		timerNovaCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/Volkhan.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Volkhan", 6, 28587)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 59529 52237"
)

local warningStomp = mod:NewSpellAnnounce(52237, 3)

local timerStompCD = mod:NewCDTimer(30, 52237, nil, nil, nil, 2)

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28587 then return end
	if args:IsSpellID(59529, 52237) then
		warningStomp:Show()
		timerStompCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/HoLTrash.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("HoLTrash", 6)
mod:SetModelID(28579)
mod.isTrashModBossFightAllowed = true

P.Trash(mod, {
	{59259, 15, 28579},
	{59183, 18, 28583, 28584},
	{59141, 12, 28583, 28584},
	{61579, 16, 28835},
	{61581, 28, 28836},
	{59155, 10, 28920}
}, "SPELL_CAST_START 59259 59183", "SPELL_CAST_SUCCESS 59141 61579 61581 59155", "SPELL_AURA_APPLIED 59183", "SPELL_AURA_REFRESH 59183")

local warnWeapon = mod:NewTargetAnnounce(59259, 3)
local warnFocus = mod:NewTargetAnnounce(61579, 3)
local warnBolt = mod:NewTargetAnnounce(59155, 3)
local warnFlurry = mod:NewSpellAnnounce(61581, 4)
local weaponYou = mod:NewSpecialWarningYou(59259, nil, nil, nil, 1, 2)
local avoidFlurry = mod:NewSpecialWarningRun(61581, "Melee", nil, nil, 1, 2)
local dispel = mod:NewSpecialWarningDispel(59183, "RemoveMagic", nil, nil, 1, 2)

function mod:WeaponTarget(name)
	if name == UnitName("player") then
		weaponYou:Show()
		weaponYou:Play("targetyou")
	elseif name then
		warnWeapon:Show(name)
	end
end

function mod:SPELL_CAST_START(args)
	if self:TrashCast(args) and args.spellId == 59259 then
		self:BossTargetScanner(args.sourceGUID, "WeaponTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self:TrashCast(args) then return end
	if args.spellId == 61579 then
		warnFocus:Show(args.destName)
	elseif args.spellId == 59155 then
		warnBolt:Show(args.destName)
	elseif args.spellId == 61581 then
		if self.Options.SpecWarn61581run then
			avoidFlurry:Show()
			avoidFlurry:Play("runout")
		else
			warnFlurry:Show()
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if self:TrashCast(args, true) and args:IsDestTypePlayer() and self:CheckDispelFilter("magic") then
		dispel:Show(args.destName)
		dispel:Play("helpdispel")
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- HallsOfStone/BrannBronzebeard.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("BrannBronzebeard", 7, 28070)
mod:RegisterCombat("yell", L.Pull)
mod:RegisterKill("yell", L.Kill)
mod:SetMinCombatTime(50)
mod:SetWipeTime(25)

mod:RegisterEventsInCombat(
	"CHAT_MSG_MONSTER_YELL"
)

local warningPhase = mod:NewAnnounce("WarningPhase", 2, "Interface\\Icons\\Spell_Nature_WispSplode")

local timerEvent = mod:NewTimer(302, "timerEvent", "Interface\\Icons\\Spell_Holy_BorrowedTime", nil, nil, 6)

function mod:OnCombatStart(delay)
	P.Open(timerEvent, 302, delay)
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if L.Phase1 == msg then
		warningPhase:Show(1)
	elseif msg == L.Phase2 then
		warningPhase:Show(2)
	elseif msg == L.Phase3 then
		warningPhase:Show(3)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfStone/Krystallus.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Krystallus", 7, 27977)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 50833"
)

local warningShatter = mod:NewSpellAnnounce(50810, 3)

local timerShatterCD = mod:NewCDTimer(25, 50810, nil, nil, nil, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 50833 then
		warningShatter:Show()
		timerShatterCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfStone/MaidenOfGrief.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("MaidenOfGrief", 7, 27975)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 50760 59726",
	"SPELL_CAST_SUCCESS 50760 59726 50752 59772",
	"SPELL_AURA_APPLIED 50761 59727",
	"SPELL_AURA_REMOVED 50761 59727"
)

local warningWoe = mod:NewTargetNoFilterAnnounce(50761, 2, nil, "Healer", 2)
local warningStorm = mod:NewSpellAnnounce(50752, 2)

local specWarnSorrow = mod:NewSpecialWarningMoveTo(50760, nil, nil, nil, 2, 2)

local timerWoe = mod:NewTargetTimer(10, 50761, nil, "Healer", nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerSorrow = mod:NewBuffActiveTimer(6, 50760)
local timerStormCD = mod:NewCDTimer(20, 50752, nil, nil, nil, 3)
local timerSorrowCD = mod:NewCDTimer(30, 50760, nil, nil, nil, 2)

local stormName = DBM:GetSpellInfo(50752)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(50760, 59726) then
		specWarnSorrow:Show(stormName)
		specWarnSorrow:Play("takedamage")
		timerSorrowCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(50760, 59726) then
		timerSorrow:Start()
	elseif args:IsSpellID(50752, 59772) then
		warningStorm:Show()
		timerStormCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(50761, 59727) then
		warningWoe:Show(args.destName)
		timerWoe:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(50761, 59727) then
		timerWoe:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfStone/SjonnirTheIronshaper.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("SjonnirTheIronshaper", 7, 27978)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 59848 50840 59861 51849 50834 59846"
)

local warningCharge = mod:NewTargetAnnounce(50834, 2)
local warningRing = mod:NewSpellAnnounce(50840, 3)

local specWarnCharge = mod:NewSpecialWarningMoveAway(50834, nil, nil, nil, 1, 2)
local yellCharge = mod:NewYell(50834)

local timerCharge = mod:NewTargetTimer(10, 50834)
local timerChargeCD = mod:NewCDTimer(25, 50834, nil, nil, nil, 3)
local timerRingCD = mod:NewCDTimer(25, 50840, nil, nil, nil, 2)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(59848, 50840, 59861, 51849) then
		warningRing:Show()
		timerRingCD:Start()
	elseif args:IsSpellID(50834, 59846) then
		if args:IsPlayer() then
			specWarnCharge:Show()
			specWarnCharge:Play("runout")
			yellCharge:Yell()
		else
			warningCharge:Show(args.destName)
		end
		timerCharge:Start(args.destName)
		timerChargeCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheNexus/Anomalus.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Anomalus", 8, 26763)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_SUMMON 47743",
	"UNIT_HEALTH boss1 target focus"
)

local warningRiftSoon = mod:NewSoonAnnounce(47743, 2)
local warningRiftNow = mod:NewSpellAnnounce(47743, 3)

function mod:OnCombatStart()
	self.vb.rift = 0
end

function mod:SPELL_SUMMON()
	warningRiftNow:Show()
end

function mod:UNIT_HEALTH(unit)
	if DBM:GetUnitCreatureId(unit) ~= 26763 then return end
	local maximum = UnitHealthMax(unit)
	if maximum <= 0 then return end
	local hp = UnitHealth(unit) / maximum
	local index = (hp < 0.80 and hp > 0.77 and 1) or (hp < 0.55 and hp > 0.52 and 2) or (hp < 0.30 and hp > 0.27 and 3)
	if index and index > self.vb.rift then
		self.vb.rift = index
		warningRiftSoon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheNexus/Commander.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Commander", 8, UnitFactionGroup("player") == "Alliance" and 26798 or 26796)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 19134",
	"SPELL_CAST_START 38619 38618"
)

local warningFear = mod:NewSpellAnnounce(19134, 3)
local warningWhirlwind = mod:NewSpellAnnounce(38619, 3)

local specWarnWW = mod:NewSpecialWarningRun(38619, "MeleeDps", nil, nil, 4, 2)

local timerFearCD = mod:NewCDTimer(20, 19134, nil, nil, nil, 2)
local timerWhirlwindCD = mod:NewCDTimer(15, 38619, nil, nil, nil, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 19134 then
		warningFear:Show()
		timerFearCD:Start()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(38619, 38618) then
		if self.Options.SpecWarn38619run then
			specWarnWW:Show()
			specWarnWW:Play("runaway")
		else
			warningWhirlwind:Show()
		end
		timerWhirlwindCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheNexus/GrandMagusTelestra.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("GrandMagusTelestra", 8, 26731)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"UNIT_HEALTH boss1 target focus",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_AURA_APPLIED 56935 60074 47731"
)

local warningSplitSoon = mod:NewAnnounce("WarningSplitSoon", 2)
local warningSplitNow = mod:NewAnnounce("WarningSplitNow", 3)
local warningMerge = mod:NewAnnounce("WarningMerge", 2)

local warnPolymorph = mod:NewSpecialWarningYou(47731)
local warnDebuff = mod:NewSpecialWarningYou(56935)

function mod:SPELL_AURA_APPLIED(args)
	if not args:IsPlayer() then return end
	if args.spellId == 47731 then
		warnPolymorph:Show()
	else
		warnDebuff:Show()
	end
end

mod.vb.warnedSplit1 = false
mod.vb.warnedSplit2 = false

function mod:OnCombatStart()
	self.vb.warnedSplit1 = false
	self.vb.warnedSplit2 = false
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warnedSplit1 and P.Below(uId, 26731, 0.58) then
		self.vb.warnedSplit1 = true
		warningSplitSoon:Show()
	elseif not self.vb.warnedSplit2 and not self:IsDifficulty("normal5") and P.Below(uId, 26731, 0.19) then
		self.vb.warnedSplit2 = true
		warningSplitSoon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.SplitTrigger1 or msg == L.SplitTrigger2 then
		warningSplitNow:Show()
	elseif msg == L.MergeTrigger then
		warningMerge:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheNexus/Keristrasza.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Keristrasza", 8, 26723)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 50997 8599 48179",
	"SPELL_CAST_START 48096",
	"SPELL_AURA_APPLIED 50997",
	"SPELL_AURA_REMOVED 50997"
)

local warningChains = mod:NewTargetAnnounce(50997, 4)
local warningNova = mod:NewSpellAnnounce(48179, 3)
local warningEnrage = mod:NewSpellAnnounce(8599, 3, nil, "Tank|Healer", 2)

local timerChains = mod:NewTargetTimer(10, 50997, nil, "Healer", 2, 5, nil, DBM_COMMON_L.MAGIC_ICON)
local timerChainsCD = mod:NewCDTimer(25, 50997, nil, nil, nil, 3)
local timerNova = mod:NewBuffActiveTimer(10, 48179)
local timerNovaCD = mod:NewCDTimer(25, 48179, nil, nil, nil, 2)

local warnBreath = mod:NewSpellAnnounce(48096, 3, nil, "Tank|Healer")
local warnChainsYou = mod:NewSpecialWarningYou(50997, nil, nil, nil, 1, 2)

function mod:SPELL_CAST_START()
	warnBreath:Show()
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsPlayer() then
		warnChainsYou:Show()
		warnChainsYou:Play("targetyou")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 50997 then
		warningChains:Show(args.destName)
		timerChains:Start(args.destName)
		timerChainsCD:Start()
	elseif args.spellId == 8599 and args:GetSrcCreatureID() == 26723 then
		warningEnrage:Show()
	elseif args.spellId == 48179 then
		warningNova:Show()
		timerNova:Start()
		timerNovaCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 50997 then
		timerChains:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheNexus/OrmorokTheTreeShaper.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("OrmorokTheTreeShaper", 8, 26794)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 47958 57082 57083 48017 57086",
	"SPELL_AURA_APPLIED 47981",
	"SPELL_AURA_REMOVED 47981",
	"SPELL_SUMMON 61564"
)

local warningFrenzy = mod:NewSpellAnnounce(48017, 3, nil, "Tank|Healer", 2)
local warningAdd = mod:NewSpellAnnounce(61564, 2)

local specWarnReflection = mod:NewSpecialWarningReflect(47981, "SpellCaster", nil, nil, 1, 2)
local specWarnSpikes = mod:NewSpecialWarningDodge(47958, nil, nil, nil, 2, 2)

local timerReflection = mod:NewBuffActiveTimer(15, 47981, nil, "SpellCaster", 2, 5, nil, DBM_COMMON_L.DEADLY_ICON)
local timerReflectionCD = mod:NewCDTimer(30, 47981, nil, "SpellCaster", 2, 5, nil, DBM_COMMON_L.DEADLY_ICON)
local timerSpikesCD = mod:NewCDTimer(12.1, 47958, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	P.Open(timerSpikesCD, 10, delay)
	P.Open(timerReflectionCD, 20, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(47958, 57082, 57083) then
		specWarnSpikes:Show()
		specWarnSpikes:Play("watchstep")
		timerSpikesCD:Start()
	elseif args:IsSpellID(48017, 57086) then
		warningFrenzy:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 47981 then
		specWarnReflection:Show(args.sourceName)
		specWarnReflection:Play("stopattack")
		timerReflection:Start()
		timerReflectionCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 47981 then
		timerReflection:Stop()
	end
end

function mod:SPELL_SUMMON(args)
	if args.spellId == 61564 then
		warningAdd:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheOculus/DrakosTheInterrogator.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("DrakosTheInterrogator", 9, 27654)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 51336")
mod:AddBoolOption("MakeitCountTimer", true, "timer")

local warningPull = mod:NewSpellAnnounce(51336, 3)

function mod:SPELL_CAST_SUCCESS()
	warningPull:Show()
end

function mod:OnCombatEnd(wipe, cleanup)
	if wipe or cleanup or self:IsDifficulty("normal5") then return end
	if self.Options.MakeitCountTimer and not DBT:GetBar(L.MakeitCountTimer) then
		DBT:CreateBar(1200, L.MakeitCountTimer)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheOculus/LeyGuardianEregos.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("LeyGuardianEregos", 9, 27656)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 51162 51170"
)

local warningShift = mod:NewSpellAnnounce(51162, 4)
local warningShiftEnd = mod:NewEndAnnounce(51162, 1)
local warningEnraged = mod:NewSpellAnnounce(51170, 3)

local timerEnraged = mod:NewBuffActiveTimer(12, 51170, nil, nil, nil, 6)
local timerShift = mod:NewBuffActiveTimer(18, 51162, nil, nil, nil, 6)

function mod:OnCombatEnd(wipe)
	if not wipe and DBT:GetBar(L.MakeitCountTimer) then
		DBT:CancelBar(L.MakeitCountTimer)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 51162 then
		warningShift:Show()
		warningShiftEnd:Schedule(18)
		timerShift:Start()
	elseif args.spellId == 51170 then
		warningEnraged:Show()
		timerEnraged:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheOculus/MageLordUrom.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("MageLordUrom", 9, 27655)
mod:RegisterCombat("yell", L.CombatStart)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 51121 59376",
	"SPELL_CAST_START 51110 59377"
)

local warningTimeBomb = mod:NewTargetNoFilterAnnounce(51121, 4)

local specWarnExplosion = mod:NewSpecialWarningMoveTo(51110, nil, nil, nil, 3, 2)
local specWarnBombYou = mod:NewSpecialWarningYou(51121)

local timerTimeBomb = mod:NewTargetTimer(6, 51121, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerExplosion = mod:NewCastTimer(8, 51110, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(51110, 59377) then
		specWarnExplosion:Show(DBM_COMMON_L.BREAK_LOS)
		specWarnExplosion:Play("findshelter")
		timerExplosion:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(51121, 59376) then
		if args:IsPlayer() then
			specWarnBombYou:Show()
			specWarnBombYou:Play("targetyou")
		else
			warningTimeBomb:Show(args.destName)
		end
		timerTimeBomb:Start(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TheOculus/VarosCloudstrider.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("VarosCloudstrider", 9, 27447)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 51054 59371",
	"SPELL_AURA_REMOVED 51054 59371"
)

local warningAmplify = mod:NewTargetNoFilterAnnounce(51054, 2)

local timerAmplify = mod:NewTargetTimer(30, 51054, nil, "Healer", nil, 5, nil, DBM_COMMON_L.HEALER_ICON)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(51054, 59371) then
		warningAmplify:Show(args.destName)
		timerAmplify:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(51054, 59371) then
		timerAmplify:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardeKeep/ConstructorAndController.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("ConstructorAndController", 10, 24200, 24201)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 43650",
	"SPELL_AURA_REMOVED 43650",
	"SPELL_SUMMON 52611"
)

local warningEnfeeble = mod:NewTargetNoFilterAnnounce(43650, 2)
local warningSummon = mod:NewSpellAnnounce(52611, 3)

local timerEnfeeble = mod:NewTargetTimer(6, 43650)

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 43650 then
		warningEnfeeble:Show(args.destName)
		timerEnfeeble:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 43650 then
		timerEnfeeble:Stop(args.destName)
	end
end

function mod:SPELL_SUMMON(args)
	if args.spellId == 52611 and self:AntiSpam() then
		warningSummon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardeKeep/IngvarThePlunderer.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("IngvarThePlunderer", 10, 23980, 23954)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterKill("kill", 23980)
mod:RegisterKill("yell", L.YellCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 42723 42669 59706 59709 42708 42729 59708 59734",
	"SPELL_AURA_APPLIED 42730 59735",
	"SPELL_AURA_REMOVED 42730 59735",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_SPELLCAST_SUCCEEDED boss1"
)

local warningWoeStrike = mod:NewTargetNoFilterAnnounce(42730, 2, nil, "RemoveCurse", 2)

local specWarnSpelllock = mod:NewSpecialWarningCast(42729, "SpellCaster", nil, 2, 1, 2)
local specWarnSmash = mod:NewSpecialWarningDodge(42723, "Tank", nil, nil, 1, 2)

local timerSmash = mod:NewCastTimer(3, 42723)
local timerSmashCD = mod:NewCDTimer(13, 42723)
local timerWoeStrike = mod:NewTargetTimer(10, 42730, nil, "RemoveCurse", nil, 5, nil, DBM_COMMON_L.CURSE_ICON)

mod:AddSetIconOption("WoeStrikeIcon", 42730, true, 0, {8})

function mod:OnCombatStart(delay)
	self:SetStage(1)
	P.Open(timerSmashCD, 15, delay)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(42723, 42669, 59706, 59709) then
		specWarnSmash:Show()
		specWarnSmash:Play("shockwave")
		timerSmash:Start()
		timerSmashCD:Start()
	elseif args:IsSpellID(42708, 42729, 59708, 59734) then
		specWarnSpelllock:Show()
		specWarnSpelllock:Play("stopcast")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(42730, 59735) then
		warningWoeStrike:Show(args.destName)
		timerWoeStrike:Start(args.destName)
		if self.Options.WoeStrikeIcon then
			self:SetIcon(args.destName, 8, 10)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(42730, 59735) then
		timerWoeStrike:Stop(args.destName)
		if self.Options.WoeStrikeIcon then
			self:RemoveIcon(args.destName)
		end
	end
end

local warningAxe = mod:NewTargetAnnounce(42748, 4)
local warningAxeYou = mod:NewSpecialWarningMove(42748, nil, nil, nil, 1, 2)
local timerAxe = mod:NewCDTimer(30, 42748)
local yellAxe = mod:NewYell(42748)

function mod:AxeTarget(name)
	if name == UnitName("player") then
		warningAxeYou:Show()
		warningAxeYou:Play("watchstep")
		yellAxe:Yell()
	elseif name then
		warningAxe:Show(name)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self:GetStage(1) and msg:find(L.YellIngvarPhase2, 1, true) then self:SetStage(2) end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	if spellName == GetSpellInfo(42748) then
		timerAxe:Start()
		self:BossTargetScanner(UnitGUID(unit), "AxeTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	elseif spellName == GetSpellInfo(42863) and self:GetStage(1) then
		self:SetStage(2)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardeKeep/Keleseth.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Keleseth", 10, 23953)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 48400",
	"SPELL_AURA_REMOVED 48400"
)

local warningTomb = mod:NewTargetNoFilterAnnounce(48400, 4)

local timerTomb = mod:NewTargetTimer(10, 48400)
local timerTombCD = mod:NewCDTimer(17, 48400)

function mod:OnCombatStart(delay)
	P.Open(timerTombCD, 17, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 48400 then
		warningTomb:Show(args.destName)
		timerTomb:Start(args.destName)
		timerTombCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 48400 then
		timerTomb:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardeKeep/UtgardeKeepTrash.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("UtgardeKeepTrash", 10)
mod:SetModelID(23956)

P.Trash(mod, {
	{59685, 7, 23956},
	{60227, 13, 23956},
	{43935, 15, 24069},
	{59692, 11, 24083}
}, "SPELL_CAST_START 59685 60227", "SPELL_CAST_SUCCESS 43935 59692 60227")

local warnDagger = mod:NewTargetAnnounce(59685, 3)
local warnBomb = mod:NewTargetAnnounce(60227, 4)
local warnBreath = mod:NewSpellAnnounce(59692, 2)
local warnKnockdown = mod:NewSpellAnnounce(43935, 2)
local daggerYou = mod:NewSpecialWarningYou(59685, nil, nil, nil, 1, 2)
local interruptBomb = mod:NewSpecialWarningInterrupt(60227, "HasInterrupt", nil, nil, 1, 2)
local bombYou = mod:NewSpecialWarningYou(60227, nil, nil, nil, 1, 2)
local yellBomb = mod:NewYell(60227)

function mod:DaggerTarget(name)
	if name == UnitName("player") then
		daggerYou:Show()
		daggerYou:Play("targetyou")
	elseif name then
		warnDagger:Show(name)
	end
end

function mod:SPELL_CAST_START(args)
	if not self:TrashCast(args) then return end
	if args.spellId == 60227 then
		P.Interrupt(self, args, interruptBomb)
	else
		self:BossTargetScanner(args.sourceGUID, "DaggerTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self:TrashCast(args, args.spellId == 60227) then return end
	if args.spellId == 43935 then
		warnKnockdown:Show()
	elseif args.spellId == 59692 then
		warnBreath:Show()
	elseif args:IsPlayer() then
		bombYou:Show()
		bombYou:Play("targetyou")
		yellBomb:Yell()
	elseif args.destName then
		warnBomb:Show(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardePinnacle/GortokPalehoof.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("GortokPalehoof", 11, 26687)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 48261 59268"
)

local warningImpale = mod:NewTargetNoFilterAnnounce(48261, 2, nil, "Healer")

local timerImpale = mod:NewTargetTimer(9, 48261, nil, "Healer", 2, 5, nil, DBM_COMMON_L.HEALER_ICON)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(48261, 59268) then
		warningImpale:Show(args.destName)
		timerImpale:Start(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardePinnacle/SkadiTheRuthless.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("SkadiTheRuthless", 11, 26693)
mod:RegisterCombat("yell", L.Phase2)
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 50255 59331",
	"SPELL_AURA_APPLIED 50258 59334 50228 59322",
	"SPELL_AURA_REMOVED 50258 59334"
)

local warnPhase2 = mod:NewPhaseAnnounce(2)
local warningPoisonDebuff = mod:NewTargetNoFilterAnnounce(50258, 2, nil, "Healer")

local specWarnWhirlwind = mod:NewSpecialWarningRun(59322, nil, nil, 2, 4, 2)

local timerPoisonDebuff = mod:NewTargetTimer(12, 50258, nil, "Healer", 2, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerPoisonCD = mod:NewCDTimer(10, 59331, nil, "Healer", nil, 5)
local timerWhirlwindCD = mod:NewCDTimer(20, 59322, nil, nil, nil, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(50255, 59331) then
		timerPoisonCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(50258, 59334) then
		warningPoisonDebuff:Show(args.destName)
		timerPoisonDebuff:Start(args.destName)
	elseif args:IsSpellID(50228, 59322) then
		timerWhirlwindCD:Start()
		specWarnWhirlwind:Show()
		specWarnWhirlwind:Play("runout")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(50258, 59334) then
		timerPoisonDebuff:Stop(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.Phase2, 1, true) then
		warnPhase2:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardePinnacle/SvalaSorrowgrave.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("SvalaSorrowgrave", 11, 26668)
mod:RegisterCombat("combat")
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 48267 48276",
	"SPELL_AURA_REMOVED 48276"
)

local warningSacrifice = mod:NewTargetNoFilterAnnounce(48267, 4)

local timerSacrifice = mod:NewBuffActiveTimer(25, 48276, nil, nil, nil, 5, nil, DBM_COMMON_L.DAMAGE_ICON)
local timerRoleplay = mod:NewTimer(67, "timerRoleplay", "Interface\\Icons\\Spell_Holy_BorrowedTime")

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 48267 then
		warningSacrifice:Show(args.destName)
	elseif args.spellId == 48276 then
		timerSacrifice:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 48276 then
		timerSacrifice:Stop()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.SvalaRoleplayStart, 1, true) then
		timerRoleplay:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- UtgardePinnacle/Ymiron.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Ymiron", 11, 26861)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 51750 48292",
	"SPELL_AURA_APPLIED 48294 59301",
	"SPELL_AURA_REMOVED 48294 59301"
)

local warningBane = mod:NewSpellAnnounce(48294, 3)
local warningScreams = mod:NewSpellAnnounce(51750, 2)

local timerBane = mod:NewBuffActiveTimer(5, 48294, nil, nil, nil, 5, nil, DBM_COMMON_L.MAGIC_ICON)
local timerScreams = mod:NewBuffActiveTimer(8, 51750, nil, nil, nil, 2)

local timerWound = mod:NewCDTimer(34, 48292)

function mod:OnCombatStart(delay)
	P.Open(timerWound, 34, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 51750 then
		warningScreams:Show()
		timerScreams:Start()
	else
		timerWound:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(48294, 59301) then
		warningBane:Show()
		timerBane:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(48294, 59301) then
		timerBane:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/Cyanigosa.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("Cyanigosa", 12, 31134)
mod:RegisterCombat("combat")
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 58694 58693 59369",
	"SPELL_AURA_APPLIED 59374",
	"SPELL_AURA_REMOVED 59374"
)

local warningVacuum = mod:NewSpellAnnounce(58694, 1)
local warningBlizzard = mod:NewSpellAnnounce(58693, 3)

local specwarnMana = mod:NewSpecialWarningDispel(59374, "Healer", nil, nil, 1, 2)

local timerVacuumCD = mod:NewCDTimer(35, 58694, nil, nil, nil, 2)
local timerMana = mod:NewTargetTimer(8, 59374, nil, "Healer", nil, 5, nil, DBM_COMMON_L.MAGIC_ICON)
local timerCombat = mod:NewCombatTimer(14)

function mod:OnCombatStart(delay)
	P.Open(timerVacuumCD, 30, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 58694 then
		warningVacuum:Show()
		timerVacuumCD:Start()
	elseif args:IsSpellID(58693, 59369) then
		warningBlizzard:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 59374 then
		if self:CheckDispelFilter("magic") then
			specwarnMana:Show(args.destName)
			specwarnMana:Play("helpdispel")
		end
		timerMana:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 59374 then
		timerMana:Stop(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.CyanArrived then
		self:SendSync("CyanArrived")
	end
end

function mod:OnSync(msg)
	if msg == "CyanArrived" then
		timerCombat:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/Erekem.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Erekem", 12, 29315)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 54479 59471"
)

local warningES = mod:NewSpellAnnounce(54479, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(54479, 59471) and args:GetSrcCreatureID() == 29315 then
		warningES:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/Ichoron.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("Ichoron", 12, 29313)
mod:RegisterCombat("combat")
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL")

local timerCombat = mod:NewCombatTimer(17)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.IchoronPull, 1, true) then self:SendSync("IchoronPull") end
end

function mod:OnSync(msg)
	if msg == "IchoronPull" then timerCombat:Start() end
end
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/Lavanthor.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Lavanthor", 12, 29312)
mod:RegisterCombat("combat")
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/Moragg.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Moragg", 12, 29316)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 54396"
)

local warningLink = mod:NewTargetNoFilterAnnounce(54396, 2)

local timerLink = mod:NewTargetTimer(12, 54396, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerLinkCD = mod:NewCDTimer(45, 54396, nil, nil, nil, 3)

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 54396 then
		warningLink:Show(args.destName)
		timerLink:Start(args.destName)
		timerLinkCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/PortalTimers.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("PortalTimers", 12)
mod:SetModelID(30660)
mod:RegisterEvents(
	"UPDATE_WORLD_STATES",
	"UNIT_DIED",
	"CHAT_MSG_MONSTER_YELL"
)

local warningPortalNow = mod:NewAnnounce("WarningPortalNow", 2, 57687)
local warningPortalSoon = mod:NewAnnounce("WarningPortalSoon", 1, 57687)
local warningBossNow = mod:NewAnnounce("WarningBossNow", 4, 33341)

local timerPortalIn = mod:NewTimer(122, "TimerPortalIn", 57687, nil, nil, 1)

local timerTrash = mod:NewTimer(15, "TimerTrashIn", 10696)
mod:AddBoolOption("ShowAllPortalTimers", false, "timer")

local bosses = {
	[29266] = true, [29312] = true, [29313] = true, [29314] = true, [29315] = true, [29316] = true,
	[32226] = true, [32230] = true, [32231] = true, [32234] = true, [32235] = true, [32237] = true
}

local function clearTimers()
	warningPortalSoon:Cancel()
	timerPortalIn:Stop()
	timerTrash:Stop()
end

function mod:UPDATE_WORLD_STATES()
	local wave = P.Wave(L.WavePortal, 18)
	if not wave or wave == self.vb.wave then return end
	self.vb.wave = wave
	clearTimers()
	if wave == 0 then return end
	if wave % 6 == 0 then
		warningBossNow:Show()
	else
		warningPortalNow:Show(wave)
		timerTrash:Start()
		if self.Options.ShowAllPortalTimers then
			timerPortalIn:Start(122, wave + 1)
			warningPortalSoon:Schedule(112)
		end
	end
end

function mod:UNIT_DIED(args)
	if not bosses[args:GetDestCreatureID()] then return end
	local wave = self.vb.wave or P.Wave(L.WavePortal, 18)
	if wave == 6 or wave == 12 then
		clearTimers()
		timerPortalIn:Start(45, wave + 1)
		warningPortalSoon:Schedule(40)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.Sealbroken, 1, true) then self:SendSync("Wipe") end
end

function mod:OnSync(msg)
	if msg == "Wipe" then
		self.vb.wave = 0
		clearTimers()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/Xevoss.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("Xevoss", 12, 29266)
mod:RegisterCombat("combat")
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL")

local timerCombat = mod:NewCombatTimer(11)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.XevossPull, 1, true) then self:SendSync("XevossPull") end
end

function mod:OnSync(msg)
	if msg == "XevossPull" then timerCombat:Start() end
end
end
loadModule(pack.modId, pack.private)
end

-- VioletHold/Zuramat.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Zuramat", 12, 29314)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 59743 54361 54343 59745 54524"
)

local warningVoidShift = mod:NewTargetNoFilterAnnounce(59743, 2)
local warningShroudofDarkness = mod:NewTargetNoFilterAnnounce(59745, 3)

local specWarnVoidShifted = mod:NewSpecialWarningYou(54343, nil, nil, nil, 1, 2)
local specWarnShroud = mod:NewSpecialWarningDispel(59745, "MagicDispeller", nil, nil, 1, 2)

local timerVoidShift = mod:NewTargetTimer(5, 59743)
local timerVoidShifted = mod:NewTargetTimer(15, 54343)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(59743, 54361) then
		warningVoidShift:Show(args.destName)
		timerVoidShift:Start(args.destName)
	elseif args.spellId == 54343 then
		if args:IsPlayer() then
			specWarnVoidShifted:Show()
			specWarnVoidShifted:Play("targetyou")
		end
		timerVoidShifted:Start(args.destName)
	elseif args:IsSpellID(59745, 54524) then
		if self.Options.SpecWarn59745dispel then
			specWarnShroud:Show(args.destName)
			specWarnShroud:Play("dispelboss")
		else
			warningShroudofDarkness:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TrialoftheChampion/Black_Knight.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("BlackKnight", 13, 35451)
mod:DisableBossDeathKill()
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterKill("yell", L.YellCombatEnd)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 67729 67886",
	"SPELL_AURA_APPLIED 67823 67882 67751",
	"SPELL_DAMAGE 67781 67876 67729 67886",
	"SPELL_MISSED 67781 67876"
)

local warnMarked = mod:NewTargetNoFilterAnnounce(67823, 3)

local specWarnDesecration = mod:NewSpecialWarningMove(67781, nil, nil, nil, 1, 8)
local specWarnExplode = mod:NewSpecialWarningRun(67751, "Melee", nil, 2, 4, 2)

local timerCombatStart = mod:NewCombatTimer(38.5)
local timerMarked = mod:NewTargetTimer(10, 67823, nil, nil, nil, 3)
local timerExplode = mod:NewCastTimer(4, 67729, nil, nil, nil, 2)

mod:AddSetIconOption("SetIconOnMarkedTarget", 67823, false, 0, {8})
mod:AddBoolOption("AchievementCheck", false, "announce")

function mod:OnCombatStart(delay)
	self.vb.warnedfailed = false
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(67729, 67886) and self:AntiSpam(2, 2) then
		specWarnExplode:Show()
		specWarnExplode:Play("justrun")
		timerExplode:Start()
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, destName, _, spellId)
	if (spellId == 67781 or spellId == 67876) and destGUID == UnitGUID("player") and self:AntiSpam(3, 1) then
		specWarnDesecration:Show()
		specWarnDesecration:Play("watchfeet")
	elseif spellId == 67729 or spellId == 67886 then
		if self.Options.AchievementCheck and not self.vb.warnedfailed then
			SendChatMessage(L.AchievementFailed:format(destName), "PARTY")
			self.vb.warnedfailed = true
		end
	end
end
mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(67823, 67882) and args:IsDestTypePlayer() then
		if self.Options.SetIconOnMarkedTarget then
			self:SetIcon(args.destName, 8, 10)
		end
		warnMarked:Show(args.destName)
		timerMarked:Start(args.destName)
	elseif args.spellId == 67751 and self:AntiSpam(2, 2) then
		specWarnExplode:Show()
		specWarnExplode:Play("justrun")
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.Pull, 1, true) then
		timerCombatStart:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TrialoftheChampion/Champions.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("GrandChampions", 13, 34657, 34701, 34702, 34703, 34705, 35569, 35570, 35571, 35572, 35617)
mod:RegisterCombat("combat")
mod:SetWipeTime(60)
mod:SetDetectCombatInVehicle(false)

mod:RegisterKill("yell", L.YellCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68318 67528",
	"SPELL_CAST_SUCCESS 66045",
	"SPELL_AURA_APPLIED 66043 68311 67534 67594 68316"
)

local warnHealingWave = mod:NewSpellAnnounce(67528, 2)
local warnPolymorph = mod:NewTargetAnnounce(66043, 1)

local specWarnPoison = mod:NewSpecialWarningMove(67594, nil, nil, nil, 1, 8)
local specWarnHaste = mod:NewSpecialWarningDispel(66045, "MagicDispeller", nil, nil, 1, 2)
local specWarnHex = mod:NewSpecialWarningDispel(67534, "RemoveCurse", nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(68318, 67528) then
		warnHealingWave:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 66045 and not args:IsDestTypePlayer() then
		specWarnHaste:Show(args.destName)
		specWarnHaste:Play("dispelboss")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(66043, 68311) then
		warnPolymorph:Show(args.destName)
	elseif args.spellId == 67534 and self:CheckDispelFilter("curse") then
		specWarnHex:Show(args.destName)
		specWarnHex:Play("helpdispel")
	elseif args:IsSpellID(67594, 68316) and args:IsPlayer() then
		specWarnPoison:Show()
		specWarnPoison:Play("watchfeet")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TrialoftheChampion/Confessor.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("Confessor", 13, 34928)
mod:RegisterCombat("combat")
mod:RegisterKill("yell", L.YellCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 66515 66537 67675 66620 67679 66538 67676 66619 67678",
	"SPELL_AURA_REMOVED 66515 66538 67676 66619 67678"
)

local warnReflectiveShield = mod:NewTargetNoFilterAnnounce(66515, 2)
local warnOldWounds = mod:NewTargetAnnounce(66620, 3)

local specwarnRenew = mod:NewSpecialWarningDispel(66537, "MagicDispeller", nil, nil, 1, 2)
local specwarnHolyFire = mod:NewSpecialWarningDispel(66538, "Healer", nil, nil, 1, 2)
local specwarnShadows = mod:NewSpecialWarningDispel(66619, "Healer", nil, nil, 1, 2)

local timerOldWounds = mod:NewTargetTimer(12, 67679)
local timerHolyFire = mod:NewTargetTimer(8, 66538, nil, "Healer", 2, 5, nil, DBM_COMMON_L.MAGIC_ICON)
local timerShadows = mod:NewTargetTimer(5, 66619, nil, "Healer", 2, 5, nil, DBM_COMMON_L.MAGIC_ICON)

mod.vb.shielded = false

function mod:OnCombatStart(delay)
	self.vb.shielded = false
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 66515 then
		warnReflectiveShield:Show(args.destName)
		self.vb.shielded = true
	elseif args:IsSpellID(66537, 67675) and not args:IsDestTypePlayer() then
		if not self.vb.shielded or args:GetDestCreatureID() ~= 34928 then
			specwarnRenew:Show(args.destName)
			specwarnRenew:Play("dispelboss")
		end
	elseif args:IsSpellID(66620, 67679) then
		warnOldWounds:Show(args.destName)
		timerOldWounds:Start(args.destName)
	elseif args:IsSpellID(66538, 67676) and args:IsDestTypePlayer() then
		if self:CheckDispelFilter("magic") then
			specwarnHolyFire:Show(args.destName)
			specwarnHolyFire:Play("helpdispel")
		end
		timerHolyFire:Start(args.destName)
	elseif args:IsSpellID(66619, 67678) then
		if self:CheckDispelFilter("magic") then
			specwarnShadows:Show(args.destName)
			specwarnShadows:Play("helpdispel")
		end
		timerShadows:Start(args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 66515 then
		self.vb.shielded = false
	elseif args:IsSpellID(66538, 67676) then
		timerHolyFire:Stop(args.destName)
	elseif args:IsSpellID(66619, 67678) then
		timerShadows:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- TrialoftheChampion/Eadric_the_Pure.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("EadricthePure", 13, 35119)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterKill("yell", L.YellCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 66935 66867",
	"SPELL_AURA_APPLIED 66940 66889 66905"
)

local warnHammerofRighteous = mod:NewSpellAnnounce(66867, 3)
local warnVengeance = mod:NewTargetNoFilterAnnounce(66889, 3)

local specwarnRadiance = mod:NewSpecialWarningLookAway(66935, nil, nil, nil, 2, 2)
local specwarnHammerofJustice = mod:NewSpecialWarningDispel(66940, "Healer", nil, nil, 1, 2)
local specwarnHammerofRighteous = mod:NewSpecialWarningYou(66905, nil, nil, nil, 1, 2)

local timerVengeance = mod:NewBuffActiveTimer(6, 66889)

mod:AddSetIconOption("SetIconOnHammerTarget", 66940, true, 0, {8})

function mod:SPELL_CAST_START(args)
	if args.spellId == 66935 then
		specwarnRadiance:Show(args.sourceName)
		specwarnRadiance:Play("turnaway")
	elseif args.spellId == 66867 then
		warnHammerofRighteous:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 66940 then
		if self.Options.SetIconOnHammerTarget then
			self:SetIcon(args.destName, 8, 6)
		end
		if self:CheckDispelFilter("magic") then
			specwarnHammerofJustice:Show(args.destName)
			specwarnHammerofJustice:Play("helpdispel")
		end
	elseif args.spellId == 66889 then
		warnVengeance:Show(args.destName)
		timerVengeance:Start(args.destName)
	elseif args.spellId == 66905 and args:IsPlayer() then
		specwarnHammerofRighteous:Show()
		specwarnHammerofRighteous:Play("useitem")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ForgeofSouls/Bronjahm.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Bronjahm", 14, 36497)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68872 68950",
	"SPELL_AURA_APPLIED 68839",
	"UNIT_HEALTH boss1 target focus"
)

local warnSoulstormSoon = mod:NewSoonAnnounce(68872, 2)
local warnCorruptSoul = mod:NewTargetNoFilterAnnounce(68839, 4)

local specwarnSoulstorm = mod:NewSpecialWarningSpell(68872, nil, nil, nil, 2, 2)
local specwarnCorruptedSoul = mod:NewSpecialWarningMoveTo(68839, nil, nil, nil, 1, 7)

local timerSoulstormCast = mod:NewCastTimer(4, 68872, nil, nil, nil, 2)
local timerFear = mod:NewCDTimer(10.5, 68950, nil, nil, nil, 2)

mod.vb.warned_preStorm = false

mod:AddSetIconOption("SetIconOnCorrupt", 68839, false, 0, {8})

local FearTimers = {
	[2] = 10.4,
	[3] = 12.3,
	[4] = 11.4
}

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 36497, "Bronjahm")
	self:SetStage(1)
	self.vb.warned_preStorm = false
	self.vb.fear = 2
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 36497, "Bronjahm", wipe)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 68872 then
		specwarnSoulstorm:Show()
		specwarnSoulstorm:Play("aesoon")
		timerSoulstormCast:Start()
		self:SetStage(2)
	elseif args.spellId == 68950 then
		timerFear:Start(FearTimers[self.vb.fear])
		self.vb.fear = self.vb.fear + 1
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 68839 then
		if args:IsPlayer() then
			specwarnCorruptedSoul:Show(DBM_COMMON_L.EDGE)
			specwarnCorruptedSoul:Play("runtoedge")
		else
			warnCorruptSoul:Show(args.destName)
		end
		if self.Options.SetIconOnCorrupt then
			self:SetIcon(args.destName, 8, 8)
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warned_preStorm and P.Below(uId, 36497, 0.45) then
		self.vb.warned_preStorm = true
		warnSoulstormSoon:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- ForgeofSouls/DevourerofSouls.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Devourer of Souls", 14, 36502)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68982 70322 68820 68939 68899 70324",
	"SPELL_AURA_APPLIED 69051 68939",
	"SPELL_AURA_REMOVED 69051"
)

local warnUnleashedSouls = mod:NewSpellAnnounce(68939, 3)
local warnWellofSouls = mod:NewSpellAnnounce(68820, 3)
local warnMirroredSoul = mod:NewTargetAnnounce(69051, 4)

local specwarnMirroredSoul = mod:NewSpecialWarningReflect(69051, nil, nil, nil, 1, 2)
local specwarnWailingSouls = mod:NewSpecialWarningSpell(68899, nil, nil, nil, 2, 2)
local specwarnPhantomBlast = mod:NewSpecialWarningInterrupt(68982, "HasInterrupt", nil, nil, 1, 2)

local timerMirroredSoulCD = mod:NewCDTimer(20, 69051, nil, nil, nil, 2)
local timerMirroredSoul = mod:NewTargetTimer(8, 69051, nil, nil, nil, 3)
local timerUnleashedSoulsCD = mod:NewCDTimer(18.3, 68939, nil, nil, nil, 2)
local timerUnleashedSouls = mod:NewBuffActiveTimer(5, 68939, nil, nil, nil, 2)

mod:AddSetIconOption("SetIconOnMirroredTarget", 69051, false, 0, {8})

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 36502, "Devourer of Souls")
	P.Open(timerMirroredSoulCD, 7.8, delay)
	P.Open(timerUnleashedSoulsCD, 19.8, delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 36502, "Devourer of Souls", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(68982, 70322) and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specwarnPhantomBlast:Show(args.sourceName)
		specwarnPhantomBlast:Play("kickcast")
	elseif args.spellId == 68820 then
		warnWellofSouls:Show()
	elseif args.spellId == 68939 then
		warnUnleashedSouls:Show()
	elseif args:IsSpellID(68899, 70324) then
		specwarnWailingSouls:Show()
		specwarnWailingSouls:Play("aesoon")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 69051 and args:IsDestTypePlayer() then
		warnMirroredSoul:Show(args.destName)
		timerMirroredSoul:Start(args.destName)
		specwarnMirroredSoul:Show(args.sourceName)
		specwarnMirroredSoul:Play("stopattack")
		timerMirroredSoulCD:Start()
		if self.Options.SetIconOnMirroredTarget then
			self:SetIcon(args.destName, 8, 8)
		end
	elseif args.spellId == 68939 then
		timerUnleashedSouls:Start()
		timerUnleashedSoulsCD:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 69051 and args:IsDestTypePlayer() then
		timerMirroredSoul:Stop(args.destName)
		if self.Options.SetIconOnMirroredTarget then
			self:RemoveIcon(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- PitofSaron/ForgemasterGarfrost.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("ForgemasterGarfrost", 15, 36494)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68788",
	"SPELL_CREATE 68789 70851",
	"SPELL_AURA_APPLIED 70381 72930 68785 70335",
	"SPELL_AURA_APPLIED_DOSE 68786 70336",
	"CHAT_MSG_RAID_BOSS_WHISPER"
)

local warnForgeWeapon = mod:NewSpellAnnounce(68785, 2)
local warnDeepFreeze = mod:NewTargetAnnounce(70381, 2)
local warnSaroniteRock = mod:NewTargetAnnounce(68789, 3)

local specWarnSaroniteRock = mod:NewSpecialWarningYou(68789, nil, nil, nil, 1, 2)
local yellRock = mod:NewYellMe(68789)
local specWarnSaroniteRockNear = mod:NewSpecialWarningClose(68789, nil, nil, nil, 1, 2)
local specWarnPermafrost = mod:NewSpecialWarningStack(68786, nil, 9, nil, nil, 1, 2)

local timerSaroniteRockCD = mod:NewCDTimer(15.5, 68789, nil, nil, nil, 3)
local timerDeepFreezeCD = mod:NewCDTimer(19, 70381, nil, "Healer", 2, 5, nil, DBM_COMMON_L.HEALER_ICON)
local timerDeepFreeze = mod:NewTargetTimer(14, 70381, nil, false, 3, 5)

mod:AddSetIconOption("SetIconOnSaroniteRockTarget", 68789, true, 0, {8})
mod:AddBoolOption("AchievementCheck", false, "announce")

mod.vb.warnedfailed = false

function mod:OnCombatStart()
	self.vb.warnedfailed = false
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 68788 and self:AntiSpam(3, "rockTimer") then
		timerSaroniteRockCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(70381, 72930) then
		warnDeepFreeze:Show(args.destName)
		timerDeepFreeze:Start(args.destName)
		timerDeepFreezeCD:Start()
	elseif args:IsSpellID(68785, 70335) then
		warnForgeWeapon:Show()
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args:IsSpellID(68786, 70336) then
		local amount = args.amount or 1
		if amount >= 9 and args:IsPlayer() and self:AntiSpam(5) then
			specWarnPermafrost:Show(amount)
			specWarnPermafrost:Play("stackhigh")
		end
		if self.Options.AchievementCheck and not self.vb.warnedfailed then
			if amount == 9 or amount == 10 then
				SendChatMessage(L.AchievementWarning:format(args.destName, amount), "PARTY")
			elseif amount >= 11 then
				SendChatMessage(L.AchievementFailed:format(args.destName, amount), "PARTY")
				self.vb.warnedfailed = true
			end
		end
	end
end

function mod:SPELL_CREATE(args)
	if args:IsDestTypePlayer() and args.destName then
		self:OnSync("SaroniteRock", args.destName)
	elseif self:AntiSpam(3, "rockTimer") then
		timerSaroniteRockCD:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_WHISPER(msg)
	if msg:find(L.SaroniteRockThrow, 1, true) then
		self:SendSync("SaroniteRock", UnitName("player"))
	end
end

function mod:OnSync(msg, targetName)
	if msg ~= "SaroniteRock" or not self.inCombat or not targetName or targetName == "" then return end
	if not self:AntiSpam(3, "rockTarget") then return end
	if targetName == UnitName("player") then
		specWarnSaroniteRock:Show()
		specWarnSaroniteRock:Play("watchstep")
		yellRock:Yell()
	elseif self:CheckNearby(10, targetName) then
		specWarnSaroniteRockNear:Show(targetName)
		specWarnSaroniteRockNear:Play("watchstep")
	else
		warnSaroniteRock:Show(targetName)
	end
	if self.Options.SetIconOnSaroniteRockTarget then
		self:SetIcon(targetName, 8, 5)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- PitofSaron/Ick.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Ick", 15, 36476)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68987 68989 70434 69012",
	"SPELL_AURA_APPLIED 69029 70850",
	"SPELL_AURA_REMOVED 69029 70850",
	"SPELL_PERIODIC_DAMAGE 69024 70436",
	"SPELL_PERIODIC_MISSED 69024 70436",
	"UNIT_AURA player party1 party2 party3 party4"
)

local warnPursuitCast = mod:NewCastAnnounce(68987, 3)
local warnPursuit = mod:NewTargetNoFilterAnnounce(68987, 4)

local specWarnToxic = mod:NewSpecialWarningMove(69024, nil, nil, nil, 1, 2)
local specWarnMines = mod:NewSpecialWarningSpell(69015, nil, nil, nil, 2, 2)
local specWarnPursuit = mod:NewSpecialWarningRun(68987, nil, nil, 2, 4, 2)
local specWarnPoisonNova = mod:NewSpecialWarningRun(68989, "Melee", nil, 2, 4, 2)

local timerSpecialCD = mod:NewCDSpecialTimer(20)
local timerPursuitCast = mod:NewCastTimer(5, 68987)
local timerPursuitConfusion = mod:NewBuffActiveTimer(12, 69029)
local timerPoisonNova = mod:NewCastTimer(5, 68989, nil, "Melee", 2, 2)

mod:AddSetIconOption("SetIconOnPursuitTarget", 68987, true, 0, {8})

local pursuitTable = {}

function mod:OnCombatStart(delay)
	table.wipe(pursuitTable)
	P.Open(timerSpecialCD, 20, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 68987 then
		warnPursuitCast:Show()
		timerPursuitCast:Start()
		timerSpecialCD:Start()
	elseif args:IsSpellID(68989, 70434) then
		timerPoisonNova:Start()
		specWarnPoisonNova:Show()
		specWarnPoisonNova:Play("runout")
		timerSpecialCD:Start()
	elseif args.spellId == 69012 then
		specWarnMines:Show()
		specWarnMines:Play("watchstep")
		timerSpecialCD:Start(22)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(69029, 70850) then
		timerPursuitConfusion:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(69029, 70850) then
		timerPursuitConfusion:Stop()
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 69024 or spellId == 70436) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnToxic:Show()
		specWarnToxic:Play("runaway")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE

function mod:UNIT_AURA(uId)
	local name = DBM:GetUnitFullName(uId)
	if not name then return end
	local isPursuitDebuff = DBM:UnitDebuff(uId, 68987)
	if not isPursuitDebuff and pursuitTable[name] then
		pursuitTable[name] = nil
		if self.Options.SetIconOnPursuitTarget then
			self:RemoveIcon(name)
		end
	elseif isPursuitDebuff and not pursuitTable[name] then
		pursuitTable[name] = true
		if UnitIsUnit(uId, "player") then
			specWarnPursuit:Show()
			specWarnPursuit:Play("justrun")
		else
			warnPursuit:Show(name)
		end
		if self.Options.SetIconOnPursuitTarget then
			self:SetIcon(name, 8)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- PitofSaron/ScourgelordTyrannus.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("ScourgelordTyrannus", 15, 36658, 36661)
mod:RegisterCombat("combat")
mod:RegisterKill("kill", 36658)
mod:SetUsedIcons(8)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 69629 69167",
	"SPELL_CAST_SUCCESS 69155 69627",
	"SPELL_AURA_APPLIED 69172",
	"SPELL_AURA_REMOVED 69172",
	"SPELL_PERIODIC_DAMAGE 69238 69628",
	"SPELL_PERIODIC_MISSED 69238 69628",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnForcefulSmash = mod:NewSpellAnnounce(69155, 2, nil, "Tank")
local warnOverlordsBrand = mod:NewTargetAnnounce(69172, 4)
local warnHoarfrost = mod:NewTargetAnnounce(69246, 2)

local specWarnHoarfrost = mod:NewSpecialWarningMoveAway(69246, nil, nil, nil, 1, 2)
local yellHoarfrost = mod:NewYell(69246)
local specWarnHoarfrostNear = mod:NewSpecialWarningClose(69246, nil, nil, nil, 1, 2)
local specWarnIcyBlast = mod:NewSpecialWarningMove(69238, nil, nil, nil, 1, 2)
local specWarnOverlordsBrand = mod:NewSpecialWarningReflect(69172, nil, nil, nil, 3, 2)
local specWarnUnholyPower = mod:NewSpecialWarningSpell(69167, "Tank", nil, nil, 1, 2)

local timerCombatStart = mod:NewCombatTimer(36)
local timerOverlordsBrandCD = mod:NewCDTimer(12, 69172, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON)
local timerOverlordsBrand = mod:NewTargetTimer(8, 69172, nil, nil, nil, 5)
local timerUnholyPower = mod:NewBuffActiveTimer(10, 69167, nil, "Tank|Healer", 2, 5)
local timerHoarfrostCD = mod:NewCDTimer(25.5, 69246, nil, nil, nil, 3)
local timerForcefulSmash = mod:NewCDTimer(40, 69155, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

mod:AddSetIconOption("SetIconOnHoarfrostTarget", 69246, true, 0, {8})
mod:AddRangeFrameOption(8, 69246)

function mod:OnCombatStart(delay)
	P.Open(timerForcefulSmash, 9, delay)
	P.Open(timerOverlordsBrandCD, 12, delay)
	P.Open(timerHoarfrostCD, 31.5, delay)
end

function mod:OnCombatEnd()
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(69629, 69167) then
		specWarnUnholyPower:Show()
		specWarnUnholyPower:Play("justrun")
		timerUnholyPower:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(69155, 69627) then
		warnForcefulSmash:Show()
		timerForcefulSmash:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 69172 then
		timerOverlordsBrandCD:Start()
		timerOverlordsBrand:Start(args.destName)
		if args:IsPlayer() then
			specWarnOverlordsBrand:Show(args.sourceName)
			specWarnOverlordsBrand:Play("stopattack")
		else
			warnOverlordsBrand:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 69172 then
		timerOverlordsBrand:Stop(args.destName)
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId)
	if (spellId == 69238 or spellId == 69628) and destGUID == UnitGUID("player") and self:AntiSpam() then
		specWarnIcyBlast:Show()
		specWarnIcyBlast:Play("runaway")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
	if msg:find(L.HoarfrostTarget) then
		target = target and target ~= "" and target or msg:match(L.HoarfrostTarget)
		if not target then return end
		timerHoarfrostCD:Start()
		if target == UnitName("player") then
			specWarnHoarfrost:Show()
			specWarnHoarfrost:Play("targetyou")
			yellHoarfrost:Yell()
			if self.Options.RangeFrame then
				DBM.RangeCheck:Show(8, nil, nil, nil, nil, 5)
			end
		elseif self:CheckNearby(8, target) then
			specWarnHoarfrostNear:Show(target)
			specWarnHoarfrostNear:Play("watchstep")
		else
			warnHoarfrost:Show(target)
		end
		if self.Options.SetIconOnHoarfrostTarget then
			self:SetIcon(target, 8, 5)
		end
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.CombatStart, 1, true) then
		timerCombatStart:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfReflection/Falric.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Falric", 16, 38112)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 72422 72453 72426 72452 72435",
	"SPELL_AURA_REMOVED 72422 72453 72426"
)

local warnFear = mod:NewSpellAnnounce(72435, 3)
local warnImpendingDespair = mod:NewTargetNoFilterAnnounce(72426, 3)
local warnQuiveringStrike = mod:NewTargetNoFilterAnnounce(72422, 3)

local timerFear = mod:NewBuffActiveTimer(4, 72452)
local timerImpendingDespair = mod:NewTargetTimer(6, 72426, nil, "Healer", 2, 5, nil, DBM_COMMON_L.MAGIC_ICON)
local timerQuiveringStrike = mod:NewTargetTimer(5, 72422, nil, "Tank", 2, 5, nil, DBM_COMMON_L.TANK_ICON)

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(72422, 72453) then
		timerQuiveringStrike:Start(args.destName)
		warnQuiveringStrike:Show(args.destName)
	elseif args.spellId == 72426 then
		timerImpendingDespair:Start(args.destName)
		warnImpendingDespair:Show(args.destName)
	elseif args:IsSpellID(72452, 72435) and self:AntiSpam() then
		warnFear:Show()
		timerFear:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(72422, 72453) then
		timerQuiveringStrike:Stop(args.destName)
	elseif args.spellId == 72426 then
		timerImpendingDespair:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfReflection/LichKingEvent.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("LichKingEvent", 16)
mod:SetModelID(36954)
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

local WarnWave = mod:NewAnnounce("WarnWave", 2)

local addWaves = {
	[1] = { "6 "..L.Ghoul, "1 "..L.WitchDoctor },
	[2] = { "6 "..L.Ghoul, "2 "..L.WitchDoctor, "1 "..L.Abom },
	[3] = { "6 "..L.Ghoul, "2 "..L.WitchDoctor, "2 "..L.Abom },
	[4] = { "12 "..L.Ghoul, "3 "..L.WitchDoctor, "3 "..L.Abom },
}

local triggers = { L.Wave1, L.Wave2, L.Wave3, L.Wave4 }

function mod:CHAT_MSG_MONSTER_YELL(msg)
	for wave, trigger in ipairs(triggers) do
		if msg:find(trigger, 1, true) then
			WarnWave:Show(table.concat(addWaves[wave], ", "))
			return
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfReflection/Marwyn.lua
do
local function loadModule(...)
local _, P = ...
local mod = P.New("Marwyn", 16, 38113)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 72362 72436 72363",
	"SPELL_CAST_SUCCESS 72362"
)

local warnWellCorruption = mod:NewSpellAnnounce(72362, 3)
local warnCorruptedFlesh = mod:NewSpellAnnounce(72363, 3)

local specWarnWellCorruption = mod:NewSpecialWarningMove(72362, nil, nil, nil, 1, 8)

local timerWellCorruptionCD = mod:NewCDTimer(13, 72362, nil, nil, nil, 3)
local timerCorruptedFlesh = mod:NewBuffActiveTimer(8, 72363, nil, nil, nil, 5)
local timerCorruptedFleshCD = mod:NewCDTimer(20, 72363, nil, nil, nil, 2)

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 72362 and args:IsPlayer() then
		specWarnWellCorruption:Show()
		specWarnWellCorruption:Play("watchfeet")
	elseif args:IsSpellID(72436, 72363) then
		if self:AntiSpam(5) then
			warnCorruptedFlesh:Show()
			timerCorruptedFlesh:Start()
			timerCorruptedFleshCD:Start()
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 72362 then
		warnWellCorruption:Show()
		timerWellCorruptionCD:Start()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfReflection/WaveTimers.lua
do
local function loadModule(...)
local _, P = ...
local mod, L = P.New("HoRWaveTimer", 16)
mod:SetModelID(38172)
mod:RegisterEvents(
	"UPDATE_WORLD_STATES",
	"UNIT_DIED"
)

local warnNewWaveSoon = mod:NewAnnounce("WarnNewWaveSoon", 2)
local warnNewWave = mod:NewAnnounce("WarnNewWave", 3)

local timerNextWave = mod:NewTimer(150, "TimerNextWave")

mod:AddBoolOption("ShowAllWaveWarnings", true, "announce")
mod:AddBoolOption("ShowAllWaveTimers", false, "timer")

function mod:UPDATE_WORLD_STATES()
	local wave = P.Wave(L.WaveCheck, 10)
	if not wave or wave == self.vb.wave then return end
	self.vb.wave = wave
	warnNewWaveSoon:Cancel()
	timerNextWave:Stop()
	if wave == 0 then return end
	if wave == 5 or wave == 10 then
		warnNewWave:Show(L.Boss)
	else
		if self.Options.ShowAllWaveWarnings then warnNewWave:Show(L.Wave) end
		if self.Options.ShowAllWaveTimers then
			timerNextWave:Start()
			warnNewWaveSoon:Schedule(140)
		end
	end
end

function mod:UNIT_DIED(args)
	if args:GetDestCreatureID() == 38112 then
		warnNewWaveSoon:Cancel()
		timerNextWave:Start(60)
		warnNewWaveSoon:Schedule(50)
	end
end
end
loadModule(pack.modId, pack.private)
end
