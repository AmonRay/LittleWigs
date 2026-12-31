-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-SirusKeys", kind = "PARTY",
  name = ru and "Ключи Sirus" or "Sirus Keys",
  mapId = {524, 839, 535, 526, 836, 843, 723},
  zone = ru and {"Крепость Утгард", "Узилище", "Крепость Драк'Тарон", "Чертоги Молний", "Кузня Крови", "Гробницы Маны", "Аукенайские гробницы"} or {"Utgarde Keep", "The Slave Pens", "Drak'Tharon Keep", "Halls of Lightning", "The Blood Furnace", "Mana-Tombs", "Auchenai Crypts"},
  subTabs = ru and {"Крепость Утгард", "Узилище", "Крепость Драк'Тарон", "Чертоги Молний", "Кузня Крови", "Гробницы Маны", "Аукенайские гробницы"} or {"Utgarde Keep", "The Slave Pens", "Drak'Tharon Keep", "Halls of Lightning", "The Blood Furnace", "Mana-Tombs", "Auchenai Crypts"},
  zonesEN = {"Utgarde Keep", "The Slave Pens", "Drak'Tharon Keep", "Halls of Lightning", "The Blood Furnace", "Mana-Tombs", "Auchenai Crypts"}, zonesRU = {"Крепость Утгард", "Узилище", "Крепость Драк'Тарон", "Чертоги Молний", "Кузня Крови", "Гробницы Маны", "Аукенайские гробницы"},
})

-- localization.en.lua
do
local function loadModule(...)
local L = DBM:GetModLocalization("KeyBjarngrin")
L:SetGeneralLocalization({ name = "General Bjarngrim" })
L:SetTimerLocalization({ TimerStance = "Stance change" })
L:SetOptionLocalization({ TimerStance = "Show timer for the General's next stance change" })

L = DBM:GetModLocalization("KeyIonar")
L:SetGeneralLocalization({ name = "Ionar" })

L = DBM:GetModLocalization("KeyVolkhan")
L:SetGeneralLocalization({ name = "Volkhan" })
L:SetWarningLocalization({
	WarnGolems = "Volkhan is forging golems",
	WarnShatter = "Stomp — move away from Brittle Golems!"
})
L:SetTimerLocalization({
	TimerGolems = "New golems"
})
L:SetOptionLocalization({
	WarnGolems = "Announce when Volkhan starts forging golems",
	WarnShatter = "Show a special warning to move away from Brittle Golems during $spell:52237",
	TimerGolems = "Show timer for the next wave of golems"
})

L = DBM:GetModLocalization("KeyLoken")
L:SetGeneralLocalization({ name = "Loken" })
L:SetWarningLocalization({
	WarnNovaOut = "Lightning Nova — move more than 20 yards away!",
	WarnShock = "Pulsing Shockwave — move closer to Loken!",
	WarnNovaBack = "Nova ended — move back to Loken!"
})
L:SetOptionLocalization({
	WarnNovaOut = "Warn to move away from Loken for $spell:59835",
	WarnShock = "Warn if $spell:199565 deals at least 10% of your maximum health outside Lightning Nova",
	WarnNovaBack = "Warn to return to Loken to reduce damage from $spell:199565"
})

L = DBM:GetModLocalization("KeyHoLTrash")
L:SetGeneralLocalization({ name = "Halls of Lightning Trash" })
L:SetWarningLocalization({
	WarnCleave = "Cleave — stay away from the tank!",
	WarnGrievous = "Grievous Wound (%d) — heal above 90%%!"
})
L:SetOptionLocalization({
	WarnCleave = "Warn about $spell:312583 from a Ravager",
	WarnGrievous = "Warn when you have 3 or more stacks of $spell:382506"
})

L = DBM:GetModLocalization("KeyTheMaker")
L:SetGeneralLocalization({ name = "The Maker" })

L = DBM:GetModLocalization("KeyBroggok")
L:SetGeneralLocalization({ name = "Broggok" })

L = DBM:GetModLocalization("KeyKelidan")
L:SetGeneralLocalization({ name = "Keli'dan the Breaker" })
L:SetTimerLocalization({
	Explosion = "Explosion"
})
L:SetOptionLocalization({
	Explosion = "Show a timer for the explosion"
})

L = DBM:GetModLocalization("KeyBloodFurnaceTrash")
L:SetGeneralLocalization({ name = "Blood Furnace Trash" })
L:SetWarningLocalization({ WarnMine = "Mine deployed — watch your feet!" })
L:SetTimerLocalization({ TimerMine = "Mine arming" })
L:SetOptionLocalization({
	WarnMine = "Warn when a technician deploys a mine",
	TimerMine = "Show time until a technician's mine is armed"
})

L = DBM:GetModLocalization("Key570")
L:SetGeneralLocalization({ name = "Mennu the Betrayer" })
L:SetTimerLocalization({ TimerFireNova = "Totem explosion" })
L:SetOptionLocalization({ TimerFireNova = "Show time until $spell:199861 after the Fire Nova Totem spawns" })

L = DBM:GetModLocalization("Key571")
L:SetGeneralLocalization({ name = "Rokmar the Crackler" })
L:SetWarningLocalization({ WarnMoss = "Ensnaring Moss — dispel the party!" })
L:SetOptionLocalization({ WarnMoss = "Warn to dispel $spell:199060 from the party" })

L = DBM:GetModLocalization("Key572")
L:SetGeneralLocalization({ name = "Quagmirran" })
L:SetWarningLocalization({ WarnPoison = "Poison Bolt Volley — cleanse the party!" })
L:SetOptionLocalization({ WarnPoison = "Warn to remove $spell:39340 from the party" })

L = DBM:GetModLocalization("KeySlavePensTrash")
L:SetGeneralLocalization({ name = "Slave Pens Trash" })
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L = DBM:GetModLocalization("KeyBjarngrin")
L:SetGeneralLocalization({ name = "Генерал Бьярнгрим" })
L:SetTimerLocalization({ TimerStance = "Смена стойки" })
L:SetOptionLocalization({ TimerStance = "Отсчёт до смены стойки генерала" })

L = DBM:GetModLocalization("KeyIonar")
L:SetGeneralLocalization({ name = "Ионар" })

L = DBM:GetModLocalization("KeyVolkhan")
L:SetGeneralLocalization({ name = "Волхан" })
L:SetWarningLocalization({
	WarnGolems = "Волхан куёт големов",
	WarnShatter = "Топот — отойдите от хрупких големов!"
})
L:SetTimerLocalization({
	TimerGolems = "Новые големы"
})
L:SetOptionLocalization({
	WarnGolems = "Предупреждать о ковке големов",
	WarnShatter = "Спецпредупреждение об отходе от хрупких големов при $spell:52237",
	TimerGolems = "Отсчёт до следующей ковки големов"
})

L = DBM:GetModLocalization("KeyLoken")
L:SetGeneralLocalization({ name = "Локен" })
L:SetWarningLocalization({
	WarnNovaOut = "Вспышка молнии — отойдите за 20 м!",
	WarnShock = "Шоковые волны — подойдите ближе к Локену!",
	WarnNovaBack = "Вспышка прошла — вернитесь к Локену!"
})
L:SetOptionLocalization({
	WarnNovaOut = "Предупреждать об отходе от Локена при $spell:59835",
	WarnShock = "Предупреждать, если $spell:199565 снимает от 10% запаса здоровья за удар вне вспышки",
	WarnNovaBack = "Подсказывать, когда вернуться к Локену, чтобы снизить урон от $spell:199565"
})

L = DBM:GetModLocalization("KeyHoLTrash")
L:SetGeneralLocalization({ name = "Чертоги Молний — противники" })
L:SetWarningLocalization({
	WarnCleave = "Рассекающий удар — не стойте рядом с танком!",
	WarnGrievous = "Тяжкая рана (%d) — поднимите здоровье выше 90%%!"
})
L:SetOptionLocalization({
	WarnCleave = "Предупреждать о $spell:312583 у разорителя",
	WarnGrievous = "Предупреждать при 3 и более эффектах $spell:382506 на вас"
})

L = DBM:GetModLocalization("KeyTheMaker")
L:SetGeneralLocalization({ name = "Мастер" })

L = DBM:GetModLocalization("KeyBroggok")
L:SetGeneralLocalization({ name = "Броггок" })

L = DBM:GetModLocalization("KeyKelidan")
L:SetGeneralLocalization({ name = "Кели'дан Разрушитель" })
L:SetTimerLocalization({
	Explosion = "Взрыв"
})
L:SetOptionLocalization({
	Explosion = "Отсчитывать время до взрыва"
})

L = DBM:GetModLocalization("KeyBloodFurnaceTrash")
L:SetGeneralLocalization({ name = "Кузня Крови — противники" })
L:SetWarningLocalization({ WarnMine = "Техник бросил мину — отойдите от неё!" })
L:SetTimerLocalization({ TimerMine = "Взвод мины" })
L:SetOptionLocalization({
	WarnMine = "Предупреждать, когда техник бросает мину",
	TimerMine = "Отсчёт до взвода мины техника"
})

L = DBM:GetModLocalization("Key570")
L:SetGeneralLocalization({ name = "Менну Предатель" })
L:SetTimerLocalization({ TimerFireNova = "Взрыв тотема" })
L:SetOptionLocalization({ TimerFireNova = "Отсчёт до $spell:199861 после появления тотема вспышки" })

L = DBM:GetModLocalization("Key571")
L:SetGeneralLocalization({ name = "Рокмар Трескун" })
L:SetWarningLocalization({ WarnMoss = "Ведьмин мох — рассейте магию с группы!" })
L:SetOptionLocalization({ WarnMoss = "Предупреждать о рассеивании $spell:199060 на группе" })

L = DBM:GetModLocalization("Key572")
L:SetGeneralLocalization({ name = "Зыбун" })
L:SetWarningLocalization({ WarnPoison = "Ядовитый град — снимите яд с группы!" })
L:SetOptionLocalization({ WarnPoison = "Предупреждать о снятии $spell:39340 с группы" })

L = DBM:GetModLocalization("KeySlavePensTrash")
L:SetGeneralLocalization({ name = "Узилище — противники" })
end
loadModule(pack.modId, pack.private)
end

-- Keys.lua
do
local function loadModule(...)
local addon, Keys = ...

Keys.Open = DBM.Dungeon.Open
Keys.Below = DBM.Dungeon.Below
Keys.Interrupt = DBM.Dungeon.Interrupt
Keys.Trash = DBM.Dungeon.Trash

local dungeons = {
	{ id = 4, area = 524 },
	{ id = 6, area = 839 },
	{ id = 8, area = 535 },
	{ id = 9, area = 526 },
	{ id = 10, area = 836 },
	{ id = 11, area = 843 },
	{ id = 13, area = 723 },
}

local tabs = {}
for _, pack in ipairs(DBM.AddOns) do
	if pack.modId == addon then
		pack.keyDungeons = {}
		for _, dungeon in ipairs(dungeons) do
			local tab = DBM:tIndexOf(pack.mapId, dungeon.area)
			tabs[dungeon.id] = tab
			pack.keyDungeons[tab] = dungeon
		end
		break
	end
end

function Keys.New(baseID, challengeID, ...)
	local tab = tabs[challengeID]
	local mod = DBM:NewMod("Key"..baseID, addon, tab)
	mod:SetRevision("20261221000000")
	mod:SetZone(mod.addon.mapId[tab], mod.addon.zone[tab])
	mod.addon.keyDungeons[tab].ready = true
	DBM.Dungeon.RegisterKey(mod, baseID, challengeID)
	if ... then
		mod:SetCreatureID(...)
		mod:RegisterCombat("combat")
	else
		mod.isTrashMod = true
		mod.noStatistics = true
		mod:RemoveOption("HealthFrame")
	end
	return mod, mod:GetLocalizedStrings()
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/Bjarngrin.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("Bjarngrin", 9, 28586)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52027 52028",
	"SPELL_CAST_SUCCESS 52027 52029",
	"SPELL_AURA_APPLIED 16856 36096 52027 53790 53791 53792",
	"SPELL_AURA_REMOVED 16856 36096 52027"
)

local warningWhirlwind = mod:NewSpellAnnounce(52027, 3)
local warningReflect = mod:NewSpellAnnounce(36096, 3)
local specWarnWhirlwind = mod:NewSpecialWarningRun(52027, "Melee", nil, nil, 4, 2)
local specWarnReflect = mod:NewSpecialWarningReflect(36096, "CasterDps", nil, nil, 1, 2)

local timerStance = mod:NewTimer(30, "TimerStance", 53791, nil, nil, 6)
local timerWhirlwind = mod:NewBuffActiveTimer(8, 52027, nil, nil, nil, 2)
local timerWhirlwindCD = mod:NewCDTimer(18.3, 52027, nil, nil, nil, 2)
local timerReflect = mod:NewCDTimer(9, 36096)
local timerReflectActive = mod:NewBuffActiveTimer(6, 36096, nil, nil, nil, 5)
local timerMortal = mod:NewTargetTimer(5, 16856, nil, "Tank|Healer", nil, 5)
local timerKnockback = mod:NewCDTimer(10, 52029, nil, "Melee", nil, 2)

function mod:OnCombatStart(delay)
	self.vb.stanceEnd = GetTime() + 30 - delay
	Keys.Open(timerStance, 30, delay)
end

local function whirlwind()
	if not mod:AntiSpam(3, 52027) then return end
	if mod.Options.SpecWarn52027run then
		specWarnWhirlwind:Show()
		specWarnWhirlwind:Play("runout")
	else
		warningWhirlwind:Show()
	end
	timerWhirlwind:Start()
	timerWhirlwindCD:Stop()
	if mod.vb.stanceEnd - GetTime() > 18.3 then timerWhirlwindCD:Start() end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() == 28586 then whirlwind() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 28586 then return end
	if args.spellId == 52027 then
		whirlwind()
	elseif self.vb.stanceEnd - GetTime() > 10 then
		timerKnockback:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spell = args.spellId
	if spell == 16856 then
		if args:GetSrcCreatureID() == 28586 and args:IsDestTypePlayer() then
			timerMortal:Start(args.destName)
		end
		return
	end
	if args:GetDestCreatureID() ~= 28586 then return end
	if spell == 36096 then
		if self.Options.SpecWarn36096reflect then
			specWarnReflect:Show(args.destName)
			specWarnReflect:Play("stopattack")
		else
			warningReflect:Show()
		end
		timerReflectActive:Start()
		if self.vb.stanceEnd - GetTime() > 9.5 then timerReflect:Start(9.5) end
	else
		if spell == 52027 then
			whirlwind()
			return
		end
		self.vb.stanceEnd = GetTime() + 30
		timerStance:Start()
		timerWhirlwindCD:Stop()
		timerKnockback:Stop()
		timerReflect:Stop()
		if spell == 53791 then
			timerWhirlwindCD:Start(2)
		elseif spell == 53790 then
			timerKnockback:Start(5)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 16856 then
		if args:GetSrcCreatureID() == 28586 and args.destName then timerMortal:Stop(args.destName) end
		return
	end
	if args:GetDestCreatureID() ~= 28586 then return end
	if args.spellId == 52027 then
		timerWhirlwind:Stop()
	else
		timerReflectActive:Stop()
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/Volkhan.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("Volkhan", 9, 28587)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 59529 52237 52238 199069",
	"SPELL_AURA_APPLIED_DOSE 199070"
)

local warningStomp = mod:NewSpellAnnounce(52237, 3)
local warningGolems = mod:NewAnnounce("WarnGolems", 2, 52238)
local warningMagma = mod:NewStackAnnounce(199070, 2, nil, "Tank|Healer")
local warnShatter = mod:NewSpecialWarning("WarnShatter", nil, nil, nil, 4, 2, nil, 52237, 52237)
local interruptHeat = mod:NewSpecialWarningInterrupt(199069, "HasInterrupt", nil, nil, 1, 2)

local timerStompCD = mod:NewCDTimer(42.5, 52237, nil, nil, nil, 2)
local timerStompCast = mod:NewCastTimer(3, 52237, nil, nil, nil, 2)
local timerGolems = mod:NewTimer("v19-24.5", "TimerGolems", 52238, nil, nil, 1)
local timerHeat = mod:NewCDTimer("v11.5-17.5", 199069, nil, "HasInterrupt", nil, 4)

function mod:OnCombatStart(delay)
	self.vb.nextStomp = GetTime() + 42.5 - delay
	Keys.Open(timerGolems, 5, delay)
	Keys.Open(timerHeat, 13.5, delay)
	Keys.Open(timerStompCD, 42.5, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28587 then return end
	if args:IsSpellID(59529, 52237) then
		if self.Options.WarnShatter then
			warnShatter:Show()
			warnShatter:Play("watchstep")
		else
			warningStomp:Show()
		end
		self.vb.nextStomp = GetTime() + 42.5
		timerStompCast:Start()
		timerStompCD:Start()
	elseif args.spellId == 52238 then
		warningGolems:Show()
		local beforeStomp = self.vb.nextStomp - GetTime()
		timerGolems:Start(beforeStomp > 20 and "v19-19.6" or "v22-24.5")
	elseif args.spellId == 199069 then
		timerHeat:Start()
		Keys.Interrupt(self, args, interruptHeat)
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if not args:IsDestTypePlayer() then return end
	local count = args.amount or 0
	if count >= 3 and count % 2 == 1 then
		warningMagma:Show(args.destName, count)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/Ionar.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("Ionar", 9, 28546)
mod:SetUsedIcons(8, 7)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 52658 59795 52671",
	"SPELL_AURA_REFRESH 52658 59795",
	"SPELL_AURA_APPLIED_DOSE 52671 199057",
	"SPELL_AURA_REMOVED 52658 59795",
	"SPELL_CAST_START 52770 59800 199073 199074",
	"SPELL_CAST_SUCCESS 199057",
	"UNIT_HEALTH boss1 target focus"
)

local warningDisperseSoon = mod:NewSoonAnnounce(52770, 2)
local warningDisperse = mod:NewSpellAnnounce(52770, 3)
local warningOverload = mod:NewTargetAnnounce(52658, 2)
local warningStrike = mod:NewStackAnnounce(199057, 2, nil, "Tank|Healer")
local specWarnOverload = mod:NewSpecialWarningMoveAway(52658, nil, nil, nil, 1, 2)
local specWarnNearby = mod:NewSpecialWarningClose(59795, nil, nil, nil, 1, 2)
local specWarnSpark = mod:NewSpecialWarningMove(52671, nil, nil, nil, 1, 2)
local timerOverload = mod:NewTargetTimer(10, 52658, nil, nil, nil, 3)
local timerDisperse = mod:NewBuffActiveTimer("v26-32", 52770, nil, nil, nil, 6)
local timerKeyBall = mod:NewCDTimer("v5-5.7", 199073)
local timerChain = mod:NewCDTimer("v7.5-8.2", 199074, nil, "Healer", nil, 2)

mod:AddRangeFrameOption(8, 52658)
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
	self.vb.nextDisperse = 75
	self.vb.dispersed = false
	Keys.Open(timerKeyBall, 5, delay)
	Keys.Open(timerChain, 6.5, delay)
end

function mod:OnCombatEnd()
	table.wipe(overloadIcons)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:CheckOverload(name)
	if self:CheckNearby(8, name) then
		specWarnNearby:Show(name)
		specWarnNearby:Play("watchstep")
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
	if args.spellId == 52671 then
		if args:IsPlayer() and args:GetSrcCreatureID() == 28926 and self:AntiSpam(4, 52671) then
			specWarnSpark:Show()
			specWarnSpark:Play("watchfeet")
		end
		return
	end
	local name = args.destName
	if not name or not args:IsDestTypePlayer() then return end
	if args:IsPlayer() then
		specWarnOverload:Show()
		specWarnOverload:Play("runout")
		if self.Options.RangeFrame then DBM.RangeCheck:Show(8) end
	else
		warningOverload:Show(name)
		self:UnscheduleMethod("CheckOverload", name)
		self:ScheduleMethod(8, "CheckOverload", name)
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

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if args.spellId == 52671 then
		self:SPELL_AURA_APPLIED(args)
	elseif args:IsDestTypePlayer() and args:GetSrcCreatureID() == 28546 and args.amount and args.amount % 4 == 0 then
		warningStrike:Show(args.destName, args.amount)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	local name = args.destName
	if not name then return end
	timerOverload:Stop(name)
	self:UnscheduleMethod("CheckOverload", name)
	self:UnscheduleMethod("ClearOverloadIcon", name)
	self:ClearOverloadIcon(name)
	if args:IsPlayer() and self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28546 then return end
	if args.spellId == 52770 then
		warningDisperse:Show()
		self.vb.nextDisperse = self.vb.nextDisperse - 25
		self.vb.warnedDisperse = false
		self.vb.dispersed = true
		timerKeyBall:Stop()
		timerChain:Stop()
		timerDisperse:Start()
	elseif args.spellId == 59800 then
		timerBall:Start()
		self:BossTargetScanner(args.sourceGUID, "BallTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	elseif args.spellId == 199073 then
		timerKeyBall:Start()
	elseif args.spellId == 199074 then
		timerChain:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if self.vb.dispersed and args:GetSrcCreatureID() == 28546 then
		self.vb.dispersed = false
		timerDisperse:Stop()
		timerKeyBall:Start(2)
		timerChain:Start(3.5)
	end
end

function mod:UNIT_HEALTH(uId)
	if self.vb.warnedDisperse or self.vb.nextDisperse <= 0 then return end
	local threshold = (self.vb.nextDisperse + 3) / 100
	if Keys.Below(uId, 28546, threshold) then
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
local _, Keys = ...
local mod = Keys.New("Loken", 9, 28923)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 52960 59835 52921 199075",
	"SPELL_DAMAGE 199565",
	"SPELL_AURA_APPLIED 199075",
	"SPELL_AURA_REMOVED 199075"
)

local warningNova = mod:NewSpellAnnounce(52960, 3)
local warningArc = mod:NewTargetAnnounce(52921, 2)
local warningRend = mod:NewCountAnnounce(199075, 4, nil, "Tank|Healer")
local warnNovaOut = mod:NewSpecialWarning("WarnNovaOut", nil, nil, nil, 4, 2, nil, 59835, 59835)
local warnNovaBack = mod:NewSpecialWarning("WarnNovaBack", nil, nil, nil, 1, 2, nil, 199565, 199565)
local warnShock = mod:NewSpecialWarning("WarnShock", nil, nil, nil, 1, 2, nil, 199565, 199565)
local defensiveArc = mod:NewSpecialWarningDefensive(52921, nil, nil, nil, 1, 2)
local interruptRend = mod:NewSpecialWarningInterruptCount(199075, "HasInterrupt", nil, nil, 1, 2)
local defensiveRend = mod:NewSpecialWarningDefensive(199075, nil, nil, nil, 1, 2)

local timerNovaCD = mod:NewCDTimer(24, 52960, nil, nil, nil, 2)
local timerNovaCast = mod:NewCastTimer(4, 59835, nil, nil, nil, 2, nil, nil, nil, 1, 3)
local timerArc = mod:NewCDTimer(11.5, 52921)
local timerRend = mod:NewCDCountTimer(7.5, 199075, nil, nil, nil, 4, nil, DBM_COMMON_L.INTERRUPT_ICON)
local timerVulnerable = mod:NewTargetTimer(15, 199075, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	self.vb.nextNova = GetTime() + 20 - delay
	Keys.Open(timerNovaCD, 20, delay)
	Keys.Open(timerArc, 5, delay)
	self.vb.nextRend = 1
	Keys.Open(timerRend, 6, delay, 1)
end

function mod:ArcTarget(name)
	if name == UnitName("player") and self.Options.SpecWarn52921defensive then
		defensiveArc:Show()
		defensiveArc:Play("defensive")
	elseif name then
		warningArc:Show(name)
	end
end

function mod:ReturnToLoken()
	if UnitIsDeadOrGhost("player") then return end
	warnNovaBack:Show()
	warnNovaBack:Play("gather")
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28923 then return end
	if args:IsSpellID(52960, 59835) then
		if self.Options.WarnNovaOut then
			warnNovaOut:Show()
			warnNovaOut:Play("runout")
		else
			warningNova:Show()
		end
		self.vb.nextNova = GetTime() + 24
		timerNovaCast:Start()
		timerNovaCD:Start()
		self.vb.nextRend = 1
		timerRend:Restart(10, 1)
		self:UnscheduleMethod("ReturnToLoken")
		self:ScheduleMethod(4.1, "ReturnToLoken")
	elseif args.spellId == 199075 then
		local untilNova = self.vb.nextNova - GetTime()
		local count = untilNova > 0 and untilNova <= 9 and 2 or 1
		self.vb.nextRend = count == 1 and 2 or 1
		timerRend:Restart(count == 1 and 7.5 or untilNova + 10, self.vb.nextRend)
		if self.Options.SpecWarn199075interruptcount and self:CheckInterruptFilter(args.sourceGUID, false, true) then
			interruptRend:Show(args.sourceName, count)
			interruptRend:Play("kick" .. count .. "r")
		else
			warningRend:Show(count)
		end
	elseif args.spellId == 52921 then
		timerArc:Start()
		local remaining = timerRend:GetRemaining(self.vb.nextRend)
		if remaining > 0 and remaining < 1.5 then timerRend:Restart(1.5, self.vb.nextRend) end
		self:BossTargetScanner(args.sourceGUID, "ArcTarget", 0.05, 20, nil, nil, nil, nil, true, true)
	end
end

function mod:SPELL_DAMAGE(sourceGUID, _, _, destGUID, _, _, _, _, _, amount)
	if destGUID ~= UnitGUID("player") or DBM:GetCIDFromGUID(sourceGUID) ~= 28923 then return end
	local untilNova = self.vb.nextNova - GetTime()
	if untilNova <= 3 or untilNova > 16 or UnitIsDeadOrGhost("player") then return end
	if amount >= UnitHealthMax("player") * 0.1 and self:AntiSpam(10, 199565) then
		warnShock:Show()
		warnShock:Play("gather")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 28923 or not args:IsDestTypePlayer() then return end
	timerVulnerable:Start(args.destName)
	if args:IsPlayer() then
		defensiveRend:Show()
		defensiveRend:Play("defensive")
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.destName then timerVulnerable:Stop(args.destName) end
end
end
loadModule(pack.modId, pack.private)
end

-- HallsOfLightning/HoLTrash.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("HoLTrash", 9)
mod:SetModelID(28579)
mod.isTrashModBossFightAllowed = true

Keys.Trash(mod, {
	{59259, 7, 28579},
	{150691, "v11.5-13.5", 28578},
	{312583, 6, 28578},
	{199700, 12, 28582, 29240},
	{199701, 11, 28581},
	{199702, 7, 28584},
	{199561, "v11.7-12.7", 28547},
	{59167, "v9-11.7", 28826},
	{59183, 16, 28583, 28584},
	{59141, 12, 28583, 28584},
	{199094, "v8-12.3", 28835},
	{199729, "v4.5-5.6", 28837},
	{199562, 13, 28837},
	{61579, 12, 28835},
	{61581, 18, 28836},
	{59154, 8, 28920},
	{59155, "v3-5", 28920}
}, "SPELL_CAST_START 59259 59183 150691 199700 199074 199702 199561 59167 199094 199729 59154",
	"SPELL_CAST_SUCCESS 59141 61579 61581 59155 199701 199562 53047",
	"SPELL_AURA_APPLIED 59183 59085 199046 199563 199561 59151 61579 199562 199731 199095", "SPELL_AURA_REFRESH 59085",
	"SPELL_DAMAGE 312583", "SPELL_MISSED 312583",
	"SPELL_AURA_REMOVED 59085 199561 61579", "SPELL_AURA_APPLIED_DOSE 61510 199071 59834 382506")

local warnCleave = mod:NewSpecialWarning("WarnCleave", "-Tank", nil, nil, 1, 2, nil, 312583, 312583)
local warnHeal = mod:NewCastAnnounce(199700, 3, 1.5, nil, "-HasInterrupt")
local interruptHeal = mod:NewSpecialWarningInterrupt(199700, "HasInterrupt", nil, nil, 1, 2)
local interruptBeam = mod:NewSpecialWarningInterrupt(199701, "HasInterrupt", nil, nil, 1, 2)
local interruptWave = mod:NewSpecialWarningInterrupt(150691, "HasInterrupt", nil, nil, 1, 2)
local interruptChain = mod:NewSpecialWarningInterrupt(199074, false, nil, nil, 1, 2)
local interruptLava = mod:NewSpecialWarningInterrupt(199702, "HasInterrupt", nil, nil, 1, 2)
local interruptThunder = mod:NewSpecialWarningInterrupt(59167, "HasInterrupt", nil, nil, 1, 2)
local interruptFork = mod:NewSpecialWarningInterrupt(199094, "HasInterrupt", nil, nil, 1, 2)
local avoidFork = mod:NewSpecialWarningDodge(199094, "Melee", nil, nil, 1, 2)
local interruptFlash = mod:NewSpecialWarningInterrupt(199729, "HasInterrupt", nil, nil, 1, 2)
local interruptFlurry = mod:NewSpecialWarningInterrupt(61581, "HasInterrupt", nil, nil, 1, 2)
local interruptStorm = mod:NewSpecialWarningInterrupt(59154, "HasInterrupt", nil, nil, 1, 2)
local avoidStorm = mod:NewSpecialWarningRun(59154, "Melee", nil, nil, 1, 2)
local defensiveBolt = mod:NewSpecialWarningDefensive(59155, nil, nil, nil, 1, 2)
local purgeRenew = mod:NewSpecialWarningDispel(199731, "MagicDispeller|Tank", nil, nil, 1, 2)
local timerFocus = mod:NewTargetTimer(6, 61579, nil, "Healer", nil, 3)
local timerShout = mod:NewBuffActiveTimer(10, 53047, nil, "Tank|Healer", nil, 5)
local warnShout = mod:NewSpellAnnounce(53047, 3, nil, "Tank|Healer")
local dispels = {
	[199563] = {cid = 28826, warn = mod:NewSpecialWarningDispel(199563, "RemoveMagic", nil, nil, 1, 2)},
	[59151] = {cid = 28835, warn = mod:NewSpecialWarningDispel(59151, "RemoveMagic", nil, nil, 1, 2)},
	[199095] = {cid = 28920, warn = mod:NewSpecialWarningDispel(199095, "RemoveMagic", nil, nil, 1, 2)},
	[199562] = {cid = 28837, warn = mod:NewSpecialWarningDispel(199562, "RemoveMagic", nil, nil, 1, 2)}
}
local timerCyclone = mod:NewTargetTimer(4, 199561, nil, "Healer", nil, 3)
local warnCyclone = mod:NewCastAnnounce(199561, 3, 1.5)

local function stackRule(spell, threshold, cid)
	return {
		cid = cid,
		threshold = threshold,
		personal = mod:NewSpecialWarningStack(spell, nil, threshold, nil, nil, 1, 2),
		group = mod:NewStackAnnounce(spell, 2, nil, "Healer")
	}
end

local stacks = {
	[61510] = stackRule(61510, 5, 28585),
	[199071] = stackRule(199071, 3, 28584),
	[59834] = stackRule(59834, 5, 28825),
	[382506] = {
		threshold = 3,
		personal = mod:NewSpecialWarning("WarnGrievous", nil, nil, nil, 1, 2, nil, 382506, 382506),
		group = mod:NewStackAnnounce(382506, 2, nil, "Healer")
	}
}

local stopWeld = mod:NewSpecialWarningStopMove(59085, nil, nil, nil, 1, 2)
local timerWeld = mod:NewBuffFadesTimer(10, 59085)
local soothe = mod:NewSpecialWarningDispel(199046, "RemoveEnrage", nil, nil, 1, 2)
local warnWeapon = mod:NewTargetAnnounce(59259, 3)
local warnFocus = mod:NewTargetAnnounce(61579, 3)
local warnBolt = mod:NewTargetAnnounce(59155, 3)
local warnFlurry = mod:NewSpellAnnounce(61581, 4)
local weaponYou = mod:NewSpecialWarningYou(59259, nil, nil, nil, 1, 2)
local avoidFlurry = mod:NewSpecialWarningRun(61581, "Melee", nil, nil, 1, 2)
local dispel = mod:NewSpecialWarningDispel(59183, "RemoveMagic|MagicDispeller|Tank", nil, 2, 1, 2)

local function interruptOrAvoid(args, interrupt, avoid, voice)
	if mod.Options[interrupt.option] and Keys.Interrupt(mod, args, interrupt) then return end
	if mod:AntiSpam(1, args.spellId) then
		avoid:Show()
		avoid:Play(voice)
	end
end

function mod:WeaponTarget(name)
	if name == UnitName("player") then
		weaponYou:Show()
		weaponYou:Play("targetyou")
	elseif name then
		warnWeapon:Show(name)
	end
end

function mod:SPELL_DAMAGE(sourceGUID, _, _, _, _, _, spellId)
	local timer = self:TrashTimer(sourceGUID, spellId)
	if not timer or timer:GetRemaining(sourceGUID) > 5 then return end
	timer:Start(nil, sourceGUID)
	if self:AntiSpam(20, spellId) then
		warnCleave:Show()
		warnCleave:Play("watchstep")
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:SPELL_CAST_START(args)
	local spell = args.spellId
	if spell == 59259 then
		if self:TrashCast(args) then
			self:BossTargetScanner(args.sourceGUID, "WeaponTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
		end
	elseif spell == 59183 then
		self:TrashCast(args)
	elseif spell == 199700 and self:TrashCast(args, false, args:GetSrcCreatureID() == 29240 and 6 or nil) then
		if self:AntiSpam(1, spell) then warnHeal:Show() end
		Keys.Interrupt(self, args, interruptHeal)
	elseif spell == 150691 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptWave)
	elseif spell == 199702 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptLava)
	elseif spell == 59167 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptThunder)
	elseif spell == 199561 and self:TrashCast(args) and self:AntiSpam(1, spell) then
		warnCyclone:Show()
	elseif spell == 199729 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptFlash)
	elseif spell == 199094 and self:TrashCast(args) then
		interruptOrAvoid(args, interruptFork, avoidFork, "frontal")
	elseif spell == 59154 and self:TrashCast(args) then
		interruptOrAvoid(args, interruptStorm, avoidStorm, "runout")
	elseif spell == 199074 and self.Options.Enabled then
		local cid = args:GetSrcCreatureID()
		if cid == 28582 or cid == 28547 then Keys.Interrupt(self, args, interruptChain) end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled then return end
	if args.spellId == 53047 then
		if args:GetSrcCreatureID() == 28837 and self:AntiSpam(1, 53047) then
			warnShout:Show()
			timerShout:Start()
		end
		return
	end
	if not self:TrashCast(args) then return end
	if args.spellId == 199701 then
		Keys.Interrupt(self, args, interruptBeam)
	elseif args.spellId == 59155 then
		if args:IsPlayer() and self.Options.SpecWarn59155defensive then
			if self:AntiSpam(5, 59155) then
				defensiveBolt:Show()
				defensiveBolt:Play("defensive")
			end
		elseif self:AntiSpam(6, "boltTarget") then
			warnBolt:Show(args.destName)
		end
	elseif args.spellId == 61581 then
		if self.Options.SpecWarn61581interrupt and Keys.Interrupt(self, args, interruptFlurry) then return end
		if not self:AntiSpam(1, 61581) then return end
		if self.Options.SpecWarn61581run then
			avoidFlurry:Show()
			avoidFlurry:Play("runout")
		else
			warnFlurry:Show()
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled then return end
	if args.spellId == 59183 then
		if not self:TrashCast(args, true) then return end
		if args:IsDestTypePlayer() and self:CheckDispelFilter("magic") then
			dispel:Show(args.destName)
			dispel:Play("helpdispel")
		elseif args:GetDestCreatureID() == 28584 and (self:IsMagicDispeller() or IsSpellKnown(47488)) and self:AntiSpam(1, 59183) then
			dispel:Show(args.destName)
			dispel:Play("dispelboss")
		end
	elseif args.spellId == 59085 and args:IsPlayer() then
		local cid = args:GetSrcCreatureID()
		if cid ~= 28581 and cid ~= 29240 then return end
		timerWeld:Start()
		if self:AntiSpam(2, 59085) then
			stopWeld:Show()
			stopWeld:Play("dontmove")
		end
	elseif dispels[args.spellId] then
		local rule = dispels[args.spellId]
		if args:GetSrcCreatureID() ~= rule.cid or not args:IsDestTypePlayer() then return end
		if self:CheckDispelFilter("magic") and self:AntiSpam(1, args.spellId) then
			rule.warn:Show(args.destName)
			rule.warn:Play("helpdispel")
		end
	elseif args.spellId == 199731 and args:GetSrcCreatureID() == 28837 and not args:IsDestTypePlayer() then
		if (self:IsMagicDispeller() or IsSpellKnown(47488)) and self:AntiSpam(1, 199731) then
			purgeRenew:Show(args.destName)
			purgeRenew:Play("dispelboss")
		end
	elseif args.spellId == 61579 and args:IsDestTypePlayer() and self:TrashCast(args, true) then
		warnFocus:Show(args.destName)
		timerFocus:Start(args.destName)
	elseif args.spellId == 199561 and args:IsDestTypePlayer() and self:TrashCast(args, true) then
		timerCyclone:Start(args.destName)
	elseif args.spellId == 199046 and args:GetDestCreatureID() == 28579 then
		soothe:Show(args.destName)
		soothe:Play("enrage")
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	local rule, amount = stacks[args.spellId], args.amount or 0
	if amount < rule.threshold or (rule.cid and args:GetSrcCreatureID() ~= rule.cid) then return end
	if args:IsPlayer() then
		if self:AntiSpam(6, args.spellId) then
			rule.personal:Show(amount)
			rule.personal:Play("stackhigh")
		end
	elseif amount % rule.threshold == 0 then
		rule.group:Show(args.destName, amount)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 59085 and args:IsPlayer() then
		timerWeld:Stop()
	elseif args.spellId == 199561 and args.destName then
		timerCyclone:Stop(args.destName)
	elseif args.spellId == 61579 and args.destName then
		timerFocus:Stop(args.destName)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- BloodFurnace/Maker.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("TheMaker", 10, 17381)
mod:SetUsedIcons(6)
mod:AddSetIconOption("SetIconOnDominateMind", 30923, true, 0, {6})
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199033",
	"SPELL_CAST_SUCCESS 199033 199035 30925",
	"SPELL_AURA_APPLIED 199033 199035 199471 30923",
	"SPELL_AURA_REMOVED 199033 199471 30923"
)

DBM.MindControl:Register(mod, 30923, 199471)
local dodgeAcid = mod:NewSpecialWarningDodge(199033, nil, nil, nil, 2, 2)
local acidCD = mod:NewCDTimer("v25-30", 199033, nil, nil, nil, 3)
local acidCast = mod:NewCastTimer(5, 199033, nil, nil, nil, 3)
local vial = mod:NewSpellAnnounce(199035, 2)
local dispel = mod:NewSpecialWarningDispel(199035, "RemovePoison", nil, nil, 1, 2)
local warnControl = mod:NewTargetAnnounce(30923, 4)
local control = mod:NewTargetTimer(10, 30923, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	Keys.Open(acidCD, 5, delay)
end

local function acid()
	if not mod:AntiSpam(6, 199033) then return end
	acidCast:Start()
	acidCD:Start()
	dodgeAcid:Show()
	dodgeAcid:Play("watchstep")
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() == 17381 then acid() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 17381 then return end
	if args.spellId == 199033 then
		acid()
	else
		vial:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 17381 then return end
	if args.spellId == 199033 then
		acid()
	elseif args.spellId == 199035 then
		if args:IsDestTypePlayer() and self:CheckDispelFilter("poison") and self:AntiSpam(2, 199035) then
			dispel:Show(args.destName)
			dispel:Play("helpdispel")
		end
	elseif args.destName and args:IsDestTypePlayer() then
		warnControl:Show(args.destName)
		control:Start(nil, args.destName)
		if self.Options.SetIconOnDominateMind then self:SetIcon(args.destName, 6, 10) end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 199033 then
		if args:GetDestCreatureID() == 17381 then acidCast:Stop() end
	elseif args.destName and args:IsDestTypePlayer() then
		control:Stop(args.destName)
		if self.Options.SetIconOnDominateMind and self:GetIcon(args.destName) == 6 then self:RemoveIcon(args.destName) end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- BloodFurnace/Broggok.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("Broggok", 10, 17380)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199036",
	"SPELL_CAST_SUCCESS 30916 30913",
	"SPELL_AURA_APPLIED 199036 30917 38459",
	"SPELL_AURA_APPLIED_DOSE 199036"
)

local barrageCD = mod:NewCDTimer("v7-8", 199036, nil, nil, nil, 4)
local interrupt = mod:NewSpecialWarningInterrupt(199036, "HasInterrupt", nil, nil, 1, 2)
local dispelBarrage = mod:NewSpecialWarningDispel(199036, "RemovePoison", nil, nil, 1, 2)
local dispelBolt = mod:NewSpecialWarningDispel(30917, "RemovePoison", nil, nil, 1, 2)
local cloud = mod:NewSpecialWarningMove(30916, nil, nil, nil, 1, 2)
local spray = mod:NewSpellAnnounce(30913, 2)

function mod:OnCombatStart(delay)
	Keys.Open(barrageCD, 4, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17380 then return end
	barrageCD:Start()
	Keys.Interrupt(self, args, interrupt)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 17380 then return end
	if args.spellId == 30916 then
		cloud:Show()
		cloud:Play("watchfeet")
	else
		spray:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() == 17380 and args:IsDestTypePlayer() and self:CheckDispelFilter("poison") and self:AntiSpam(2, args.spellId) then
		local dispel = args.spellId == 199036 and dispelBarrage or dispelBolt
		dispel:Show(args.destName)
		dispel:Play("helpdispel")
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
end
loadModule(pack.modId, pack.private)
end

-- BloodFurnace/Kelidan.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("Kelidan", 10, 17377)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199037",
	"SPELL_AURA_APPLIED 199037 30940 30939",
	"SPELL_AURA_REMOVED 30940"
)

local corruptionCD = mod:NewCDTimer(7, 199037, nil, nil, nil, 4)
local interrupt = mod:NewSpecialWarningInterrupt(199037, "HasInterrupt", nil, nil, 1, 2)
local dispel = mod:NewSpecialWarningDispel(199037, "RemoveMagic", nil, nil, 1, 2)
local explosion = mod:NewTimer(5, "Explosion", 37371, nil, nil, 2)
local run = mod:NewSpecialWarningRun(30940, nil, nil, nil, 4, 2)
local wrath = mod:NewSpecialWarningYou(30939, nil, nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17377 then return end
	corruptionCD:Start()
	Keys.Interrupt(self, args, interrupt)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 30940 and args:GetDestCreatureID() == 17377 then
		explosion:Start()
		run:Show()
		run:Play("justrun")
	elseif args.spellId == 199037 and args:GetSrcCreatureID() == 17377 and args:IsDestTypePlayer() and self:CheckDispelFilter("magic") then
		dispel:Show(args.destName)
		dispel:Play("helpdispel")
	elseif args.spellId == 30939 and args:IsPlayer() then
		wrath:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:GetDestCreatureID() == 17377 then explosion:Stop() end
end
end
loadModule(pack.modId, pack.private)
end

-- BloodFurnace/BloodFurnaceTrash.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("BloodFurnaceTrash", 10)
mod:SetModelID(17414)
mod.isTrashModBossFightAllowed = true

Keys.Trash(mod, {
	{150691, "v11-15", 17398}
}, "SPELL_CAST_START 150691 199048 16102 199706 199707 30851 30853 199724 32863",
	"SPELL_CREATE 199756 32784 30846",
	"SPELL_CAST_SUCCESS 32784 30846 31900",
	"SPELL_AURA_APPLIED 199703 6726 199724 32863")

local interruptWave = mod:NewSpecialWarningInterrupt(150691, "HasInterrupt", nil, nil, 1, 2)
local stomp = mod:NewSpellAnnounce(31900, 3)
local flames = mod:NewSpecialWarningDodge(199048, nil, nil, nil, 2, 2)
local interrupts = {
	[199706] = mod:NewSpecialWarningInterrupt(199706, "HasInterrupt", nil, nil, 1, 2),
	[199707] = mod:NewSpecialWarningInterrupt(199707, "HasInterrupt", nil, nil, 1, 2),
	[199724] = mod:NewSpecialWarningInterrupt(199724, "HasInterrupt", nil, nil, 1, 2)
}
local seed = mod:NewSpecialWarningMoveAway(199724, nil, nil, nil, 1, 2)
local warnSeed = mod:NewTargetAnnounce(199724, 3)
local silence = mod:NewTargetAnnounce(199703, 3)
local mine = mod:NewSpecialWarning("WarnMine", nil, nil, nil, 2, 2, nil, 199756, 199756)
local arming = mod:NewTimer(4.2, "TimerMine", 199756, nil, nil, 3)

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled then return end
	local id, source = args.spellId, args:GetSrcCreatureID()
	if id == 150691 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptWave)
	elseif source == 17395 then
		if id == 199048 or id == 16102 then
			if self:AntiSpam(2, 199048) then
				flames:Show()
				flames:Play("watchstep")
			end
		else
			local warn = interrupts[id == 30851 and 199706 or id == 30853 and 199707 or id]
			if warn then Keys.Interrupt(self, args, warn) end
		end
	elseif source == 17371 and (id == 199724 or id == 32863) then
		Keys.Interrupt(self, args, interrupts[199724])
	end
end

function mod:SPELL_CREATE(args)
	if not self.Options.Enabled or args:GetSrcCreatureID() ~= 17414 or arming:IsStarted(args.sourceGUID) then return end
	arming:Start(nil, args.sourceGUID)
	if self:AntiSpam(2, 199756) then
		mine:Show()
		mine:Play("watchfeet")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 31900 then
		if self.Options.Enabled and args:GetSrcCreatureID() == 17398 then stomp:Show() end
	else
		self:SPELL_CREATE(args)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	if args:IsSpellID(199703, 6726) and args:GetSrcCreatureID() == 17414 then
		silence:Show(args.destName)
	elseif args:IsSpellID(199724, 32863) and args:GetSrcCreatureID() == 17371 then
		if args:IsPlayer() then
			seed:Show()
			seed:Play("runout")
		else
			warnSeed:Show(args.destName)
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- SlavePens/Mennu.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("570", 6, 17941)
mod:SetModelOffset(-0.4, 0, -0.3)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199056 199481",
	"SPELL_CAST_SUCCESS 199057",
	"SPELL_SUMMON 199710 199711 199713 199481"
)

local chainCD = mod:NewCDTimer("v6-12.5", 199056, nil, "HasInterrupt", nil, 4)
local stormCD = mod:NewCDTimer(10, 199057, nil, "Tank|Healer", nil, 5)
local earthCD = mod:NewCDTimer(60, 199710, nil, nil, nil, 1)
local fireCD = mod:NewCDTimer(60, 199481, nil, nil, nil, 1)
local healCD = mod:NewCDTimer(60, 199713, nil, nil, nil, 1)
local nova = mod:NewTimer("v3.2-4.1", "TimerFireNova", 199861, nil, nil, 2)
local interrupt = mod:NewSpecialWarningInterrupt(199056, "HasInterrupt", nil, nil, 1, 2)
local earth = mod:NewSpellAnnounce(199710, 2)
local stone = mod:NewSpellAnnounce(199711, 2)
local heal = mod:NewSpecialWarningSwitch(199713, "-Healer", nil, nil, 1, 2)
local fire = mod:NewSpecialWarningRun(199481, nil, nil, nil, 4, 2)

function mod:OnCombatStart(delay)
	Keys.Open(chainCD, 5, delay)
	Keys.Open(stormCD, 10.5, delay)
	Keys.Open(earthCD, 6.5, delay)
	Keys.Open(fireCD, 21.5, delay)
	Keys.Open(healCD, 51.5, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17941 then return end
	if args.spellId == 199056 then
		chainCD:Start()
		Keys.Interrupt(self, args, interrupt)
	elseif args.spellId == 199481 then
		fireCD:Start()
		fire:Show()
		fire:Play("runout")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() == 17941 then stormCD:Start() end
end

function mod:SPELL_SUMMON(args)
	if args:GetSrcCreatureID() ~= 17941 then return end
	local id = args.spellId
	if id == 199710 then
		earthCD:Start()
		earth:Show()
	elseif id == 199481 then
		nova:Start()
	elseif id == 199711 then
		stone:Show()
	elseif id == 199713 then
		healCD:Start()
		heal:Show()
		heal:Play("killmob")
	end
end
end
loadModule(pack.modId, pack.private)
end

-- SlavePens/Rokmar.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("571", 6, 17991)
mod:SetModelOffset(-3, 0, -0.8)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 35008 199060",
	"SPELL_AURA_APPLIED 199059 199060 199058"
)

local spitCD = mod:NewCDTimer("v7.5-8.5", 35008, nil, nil, nil, 2)
local mossCD = mod:NewCDTimer("v11-11.7", 199060, nil, nil, nil, 3)
local woundCD = mod:NewCDTimer("v10-11.7", 199059, nil, "Tank|Healer", nil, 5)
local moss = mod:NewSpecialWarning("WarnMoss", "RemoveMagic", nil, nil, 1, 2, nil, 199060, 199060)
local wound = mod:NewSpecialWarningTarget(199059, "Healer", nil, nil, 1, 2)
local woundYou = mod:NewSpecialWarningYou(199059, "-Healer", nil, nil, 1, 2)
local frenzy = mod:NewSpellAnnounce(199058, 4)

function mod:OnCombatStart(delay)
	Keys.Open(spitCD, 5, delay)
	Keys.Open(woundCD, 9, delay)
	Keys.Open(mossCD, 9, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17991 then return end
	if args.spellId == 35008 then
		spitCD:Start()
	elseif args.spellId == 199060 then
		mossCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 17991 then return end
	if args.spellId == 199058 then
		if args:GetDestCreatureID() == 17991 then frenzy:Show() end
	elseif args:IsDestTypePlayer() then
		if args.spellId == 199059 then
			woundCD:Start()
			if args:IsPlayer() and self.Options.SpecWarn199059you then
				woundYou:Show()
				woundYou:Play("defensive")
			else
				wound:Show(args.destName)
				wound:Play("healfull")
			end
		elseif args.spellId == 199060 and self:AntiSpam(2, 199060) and self:CheckDispelFilter("magic") then
			moss:Show()
			moss:Play("helpdispel")
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- SlavePens/Quagmirran.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("572", 6, 17942)
mod:SetModelOffset(-2, 0.4, -1)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199061",
	"SPELL_CAST_SUCCESS 39340 199033",
	"SPELL_AURA_APPLIED 199058 39340",
	"SPELL_DAMAGE 32055",
	"SPELL_MISSED 32055"
)

local poisonCD = mod:NewCDTimer("v12-17.1", 39340, nil, nil, nil, 2)
local cleaveCD = mod:NewCDTimer("v15.5-20.1", 199061, nil, "Melee", nil, 2)
local sprayCD = mod:NewCDTimer(20, 199033, nil, nil, nil, 3)
local sprayTarget = mod:NewTargetTimer(5, 199033, nil, nil, nil, 3)
local uppercutCD = mod:NewCDTimer("v20-20.5", 32055, nil, "Tank", nil, 5)
local poison = mod:NewSpecialWarning("WarnPoison", "RemovePoison", nil, nil, 1, 2, nil, 39340, 39340)
local cleave = mod:NewSpecialWarningDodge(199061, "-Tank", nil, nil, 1, 2)
local spray = mod:NewTargetAnnounce(199033, 3)
local sprayYou = mod:NewSpecialWarningMoveAway(199033, nil, nil, nil, 1, 2)
local frenzy = mod:NewSpellAnnounce(199058, 4)

function mod:OnCombatStart(delay)
	Keys.Open(poisonCD, 6.4, delay)
	Keys.Open(cleaveCD, 9.3, delay)
	Keys.Open(sprayCD, 10.4, delay)
	Keys.Open(uppercutCD, 15.5, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17942 then return end
	cleaveCD:Start()
	cleave:Show()
	cleave:Play("frontal")
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 17942 then return end
	if args.spellId == 39340 then
		poisonCD:Start()
	elseif args.spellId == 199033 then
		sprayCD:Start()
		if not args.destName or not args:IsDestTypePlayer() then return end
		sprayTarget:Start(nil, args.destName)
		if args:IsPlayer() then
			sprayYou:Show()
			sprayYou:Play("runout")
		else
			spray:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 17942 then return end
	if args.spellId == 199058 then
		if args:GetDestCreatureID() == 17942 then frenzy:Show() end
	elseif args:IsDestTypePlayer() and self:AntiSpam(2, 39340) and self:CheckDispelFilter("poison") then
		poison:Show()
		poison:Play("helpdispel")
	end
end

function mod:SPELL_DAMAGE(sourceGUID)
	if DBM:GetCIDFromGUID(sourceGUID) == 17942 and self:AntiSpam(2, 32055) then
		uppercutCD:Start()
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE
end
loadModule(pack.modId, pack.private)
end

-- SlavePens/SlavePensTrash.lua
do
local function loadModule(...)
local _, Keys = ...
local mod = Keys.New("SlavePensTrash", 6)
mod:SetModelID(17958)
mod.isTrashModBossFightAllowed = true

Keys.Trash(mod, {
	{31554, "v13-14", 17958, 81147},
	{150691, 11.5, 17958, 81147},
	{33787, 18, 17962},
	{199715, "v19-25", 17940},
	{199714, "v17-19.2", 17938},
	{199728, 15, 21126},
	{199729, "v4.5-15", 21126},
	{199469, "v15.8-18.2", 21128},
	{199062, 10, 17817},
	{199479, "v10-13", 92305}
}, "SPELL_CAST_START 31554 150691 33787 199019 199714 199728 199729 199469",
	"SPELL_CAST_SUCCESS 199715 199062 199479 199478 19134",
	"SPELL_AURA_APPLIED 199715 199714 199469 199062 199727 199046 8269 199467 30923 35280",
	"SPELL_AURA_APPLIED_DOSE 199019 199040 199472 199480 31551 37667")

local reflect = mod:NewSpecialWarningReflect(31554, "CasterDps", nil, nil, 1, 2)
local wave = mod:NewSpecialWarningDodge(150691, "Melee", nil, nil, 1, 2)
local rain = mod:NewSpecialWarningMove(199715, nil, nil, nil, 1, 2)
local nova = mod:NewCastAnnounce(199728, 3)
local horror = mod:NewCastAnnounce(199469, 3)
local grip = mod:NewTargetAnnounce(199478, 2, nil, "Healer")
local stun = mod:NewTargetAnnounce(199467, 2, nil, "Healer")
local shield = mod:NewSpecialWarningDispel(199727, "MagicDispeller", nil, nil, 1, 2)
local fear = mod:NewSpellAnnounce(19134, 3)
local control = mod:NewTargetAnnounce(30923, 3)

local interrupts = {
	[199715] = mod:NewSpecialWarningInterrupt(199715, "HasInterrupt", nil, nil, 1, 2),
	[199019] = mod:NewSpecialWarningInterrupt(199019, false, nil, nil, 1, 2),
	[199714] = mod:NewSpecialWarningInterrupt(199714, "HasInterrupt", nil, nil, 1, 2),
	[199729] = mod:NewSpecialWarningInterrupt(199729, "HasInterrupt", nil, nil, 1, 2)
}

local dispels = {
	[199062] = {cid = 17817, kind = "disease", warn = mod:NewSpecialWarningDispel(199062, "RemoveDisease", nil, nil, 1, 2)},
	[199469] = {cid = 21128, kind = "magic", warn = mod:NewSpecialWarningDispel(199469, "RemoveMagic", nil, nil, 1, 2)},
	[199714] = {cid = 17938, kind = "magic", warn = mod:NewSpecialWarningDispel(199714, "RemoveMagic", nil, nil, 1, 2)}
}

local enrages = {
	[199046] = {cid = 17816, warn = mod:NewSpecialWarningDispel(199046, "RemoveEnrage", nil, nil, 1, 2)},
	[8269] = {cid = 17962, warn = mod:NewSpecialWarningDispel(8269, "RemoveEnrage", nil, nil, 1, 2)}
}

local function stackRule(spell, creature, threshold)
	return {
		cid = creature,
		threshold = threshold,
		personal = mod:NewSpecialWarningStack(spell, nil, threshold, nil, nil, 1, 2),
		group = mod:NewStackAnnounce(spell, 2, nil, "Healer")
	}
end

local stacks = {
	[199019] = stackRule(199019, 17940, 3),
	[199040] = stackRule(199040, 21127, 5),
	[199472] = stackRule(199472, 17817, 3),
	[199480] = stackRule(199480, 92305, 3),
	[31551] = stackRule(31551, 17816, 3),
	[37667] = stackRule(37667, 17938, 3)
}

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled then return end
	local id, cid = args.spellId, args:GetSrcCreatureID()
	if id == 199019 then
		if cid == 17940 and self.Options[interrupts[id].option] and self:AntiSpam(3, id) then
			Keys.Interrupt(self, args, interrupts[id])
		end
		return
	end
	if not self:TrashCast(args, false, id == 150691 and cid == 81147 and "v15.5-16.5" or nil) then return end
	if id == 31554 then
		if cid == 17958 then
			local firstWave = self:TrashTimer(args.sourceGUID, 150691)
			if not firstWave:IsStarted(args.sourceGUID) then firstWave:Start(10, args.sourceGUID) end
		end
		if self:AntiSpam(2, id) then
			reflect:Show(args.sourceName)
			reflect:Play("stopattack")
		end
	elseif id == 150691 and self:AntiSpam(2, id) then
		wave:Show()
		wave:Play("frontal")
	elseif interrupts[id] then
		Keys.Interrupt(self, args, interrupts[id])
	elseif id == 199728 and self:AntiSpam(2, id) then
		nova:Show()
	elseif id == 199469 and self:AntiSpam(2, id) then
		horror:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled then return end
	local id = args.spellId
	if id == 199478 and args:GetSrcCreatureID() == 92304 and args:IsDestTypePlayer() then
		grip:Show(args.destName)
	elseif id == 19134 and args:GetSrcCreatureID() == 17957 and self:AntiSpam(2, id) then
		fear:Show()
	elseif self:TrashCast(args) and id == 199715 then
		Keys.Interrupt(self, args, interrupts[id])
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled then return end
	local id, cid = args.spellId, args:GetSrcCreatureID()
	local dispel, enrage = dispels[id], enrages[id]
	if id == 199715 and cid == 17940 and args:IsPlayer() and self:AntiSpam(2, id) then
		rain:Show()
		rain:Play("watchfeet")
	elseif dispel and cid == dispel.cid and args:IsDestTypePlayer() and self:CheckDispelFilter(dispel.kind) and self:AntiSpam(2, id) then
		dispel.warn:Show(args.destName)
		dispel.warn:Play("helpdispel")
	elseif enrage and args:GetDestCreatureID() == enrage.cid and self:AntiSpam(2, id) then
		enrage.warn:Show(args.destName)
		enrage.warn:Play("enrage")
	elseif id == 199727 and cid == 21126 and not args:IsDestTypePlayer() and self:AntiSpam(2, id) then
		shield:Show(args.destName)
		shield:Play("dispelboss")
	elseif id == 199467 and cid == 21127 and args:IsDestTypePlayer() and self:AntiSpam(2, id) then
		stun:Show(args.destName)
	elseif (id == 30923 or id == 35280) and cid == 17960 and args:IsDestTypePlayer() then
		control:Show(args.destName)
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	local rule, count = stacks[args.spellId], args.amount or 0
	if not rule or args:GetSrcCreatureID() ~= rule.cid or count % rule.threshold ~= 0 or count == 0 then return end
	if args:IsPlayer() then
		rule.personal:Show(count)
		rule.personal:Play("stackhigh")
	elseif self:AntiSpam(2, args.spellId) then
		rule.group:Show(args.destName, count)
	end
end
end
loadModule(pack.modId, pack.private)
end
