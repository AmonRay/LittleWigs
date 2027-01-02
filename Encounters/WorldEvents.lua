-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local DBM = BigWigs.Sirus
local ru = GetLocale() == "ruRU"
local DBT, DBM_CORE_L, DBM_COMMON_L = DBM.Bars, DBM.L, DBM.CL
local C_GUID = DBM.GUID
local GetNumRaidMembers, IsRaidLeader, IsRaidOfficer = DBM.RaidSize, DBM.Leader, DBM.Officer
local UnitMana, UnitManaMax = UnitMana or UnitPower, UnitManaMax or UnitPowerMax
local SendChatMessage, SetRaidTarget, CancelUnitBuff = DBM.Chat, DBM.Mark, DBM.CancelBuff
local pack = DBM:Pack({
  modId = "DBM-WorldEvents", kind = "OTHER",
  name = ru and "Игровые события" or "World Events",
  mapId = {881, 890, 937, 939, 940, 941, 892, 839, 932},
  zone = ru and {"Глубины Черной горы", "Монастырь Алого ордена", "Крепость Темного Клыка", "Узилище", "Логово замерзшего снеговика"} or {"Blackrock Depths", "Scarlet Monastery", "Shadowfang Keep", "The Slave Pens", "Snowman Summit"},
  subTabs = ru and {} or {},
  zonesEN = {"Blackrock Depths", "Scarlet Monastery", "Shadowfang Keep", "The Slave Pens", "Snowman Summit"}, zonesRU = {"Глубины Черной горы", "Монастырь Алого ордена", "Крепость Темного Клыка", "Узилище", "Логово замерзшего снеговика"},
})

-- localization.en.lua
do
local function loadModule(...)
local L

L = DBM:GetModLocalization("CorenDirebrew")

L:SetGeneralLocalization({
	name = "Coren Direbrew"
})

L:SetWarningLocalization({
	specWarnBrew		= "Get rid of the brew before she tosses you another one!",
	specWarnBrewStun	= "HINT: You were bonked, remember to drink the brew next time!"
})

L:SetOptionLocalization({
	specWarnBrew		= "Show special warning for Dark Brewmaiden's Brew",
	specWarnBrewStun	= "Show special warning for Dark Brewmaiden's Stun",
	YellOnBarrel		= "Yell on Barrel"
})

L:SetMiscLocalization({
	YellBarrel	= "Barrel on me!"
})

L = DBM:GetModLocalization("HeadlessHorseman")

L:SetGeneralLocalization({
	name = "Headless Horseman"
})

L:SetWarningLocalization({
	warnHorsemanSoldiers	= "Pulsing Pumpkin spawning",
	specWarnHorsemanHead	= "Whirlwind - Switch to the head"
})

L:SetOptionLocalization({
	warnHorsemanSoldiers	= "Show warning for Pulsing Pumpkin spawn",
	specWarnHorsemanHead	= "Show special warning for Whirlwind (2nd and later head spawn)"
})

L:SetMiscLocalization({
	HorsemanHead		= "Get over here, you idiot!",
	HorsemanSoldiers	= "Soldiers arise, stand and fight! Bring victory at last to this fallen knight!",
	SayCombatEnd		= "This end have I reached before.  What new adventure lies in store?"
})

L = DBM:GetModLocalization("ApothecaryTrio")

L:SetGeneralLocalization({
	name = "Apothecary Trio"
})

L:SetTimerLocalization({
	HummelActive	= "Hummel becomes active",
	BaxterActive	= "Baxter becomes active",
	FryeActive		= "Frye becomes active"
})

L:SetOptionLocalization({
	TrioActiveTimer		= "Show timers for when Apothecary Trio becomes active"
})

L:SetMiscLocalization({
	SayCombatStart		= "Did they bother to tell you who I am and why I am doing this?"
})

L = DBM:GetModLocalization("Ahune")

L:SetGeneralLocalization({
	name = "Ahune"
})

L:SetWarningLocalization({
	Submerged		= "Ahune has submerged",
	Emerged			= "Ahune has emerged",
	specWarnAttack	= "Ahune is vulnerable - Attack now!"
})

L:SetTimerLocalization({
	SubmergeTimer	= "Submerge",
	EmergeTimer		= "Emerge",
	TimerCombat		= "Combat starts"
})

L:SetOptionLocalization({
	Submerged		= "Show warning when Ahune submerges",
	Emerged			= "Show warning when Ahune emerges",
	specWarnAttack	= "Show special warning when Ahune becomes vulnerable",
	SubmergeTimer	= "Show timer for submerge",
	EmergeTimer		= "Show timer for emerge",
	TimerCombat		= "Show timer for start of combat",
})

L:SetMiscLocalization({
	Pull			= "The Ice Stone has melted!"
})

L = DBM:GetModLocalization("Snowman")

L:SetGeneralLocalization({
	name = "Snowman"
})

L:SetWarningLocalization({
	OrbDiedCount = "Ice spirits remaining: %s"
})

L:SetOptionLocalization({
	OrbDiedCount = "Show warning for Ice spirits remaining: target",
	PartySay = "Announce in party chat"
})

L:SetMiscLocalization({
	Ball = "Giant Snowball is targeting (%S+)",
	WaveLight = "Current level: (%d+)",
	Guard = "The Ice Guardian prevents all damage to the Snowman.",
	Pull = "We must thaw his heart and restore his Winter Veil spirit.",
	Pull2 = "Behold! Behold the greatest snowman ever created!",
	End = "The winner has been decided!"
})

L = DBM:GetModLocalization("Snowman")
L:SetMiscLocalization({KillSpirits = "Kill the ice spirits!"})
L:SetWarningLocalization({OrbSoon = "Ice spirits soon"})
L:SetOptionLocalization({OrbSoon = "Ice spirits soon"})
end
loadModule(pack.modId, pack.private)
end

-- localization.ru.lua
do
local function loadModule(...)
if GetLocale() ~= "ruRU" then return end

local L

L = DBM:GetModLocalization("CorenDirebrew")

L:SetGeneralLocalization({
	name = "Корен Худовар"
})

L:SetWarningLocalization({
	specWarnBrew     = "Избавьтесь от варева прежде, чем она бросит вам другое!",
	specWarnBrewStun = "СОВЕТ: Вы получили удар, не забудьте выпить варево в следующий раз!"
})

L:SetOptionLocalization({
	specWarnBrew     = "Спец-предупреждение для Пива темной официантки",
	specWarnBrewStun = "Спец-предупреждение для Оглушения темным пивом официантки",
	YellOnBarrel     = "Крикнуть, когда на вас Бочка"
})

L:SetMiscLocalization({
	YellBarrel = "Бочка на мне!"
})

L = DBM:GetModLocalization("HeadlessHorseman")

L:SetGeneralLocalization({
	name = "Всадник без головы"
})

L:SetWarningLocalization({
	warnHorsemanSoldiers = "Призыв Пульсирующих тыкв",
	specWarnHorsemanHead = "Вихрь - переключитесь на голову"
})

L:SetOptionLocalization({
	warnHorsemanSoldiers = "Предупреждать о призыве Пульсирующих тыкв",
	specWarnHorsemanHead = "Спец-предупреждение для Вихря (призыв 2ой и следующей головы)"
})

L:SetMiscLocalization({
	HorsemanHead     = "Не надоело еще убегать?",
	HorsemanSoldiers = "Восстаньте слуги, устремитесь в бой! Пусть павший рыцарь обретет покой!",
	SayCombatEnd     = "Со смертью мы давно уже друзья...Что ждет теперь на пустоши меня?"
})

L = DBM:GetModLocalization("ApothecaryTrio")

L:SetGeneralLocalization({
	name = "Трое аптекарей"
})

L:SetTimerLocalization({
	HummelActive = "Хаммел вступает в бой",
	BaxterActive = "Бакстер вступает в бой",
	FryeActive   = "Фрай вступает в бой"
})

L:SetOptionLocalization({
	TrioActiveTimer = "Отсчет времени до вступления Троих аптекарей в бой"
})

L:SetMiscLocalization({
	SayCombatStart = "Тебе хоть сказали, кто я и чем занимаюсь?"
})

L = DBM:GetModLocalization("Ahune")

L:SetGeneralLocalization({
	name = "Ахун"
})

L:SetWarningLocalization({
	Submerged      = "Ахун исчез",
	Emerged        = "Ахун появился",
	specWarnAttack = "Ахун уязвим - атакуйте сейчас!"
})

L:SetTimerLocalization({
	SubmergeTimer = "Исчезновение",
	EmergeTimer   = "Появление",
	TimerCombat   = "Начало боя"
})

L:SetOptionLocalization({
	Submerged      = "Предупреждение, когда Ахун исчезает",
	Emerged        = "Предупреждение, когда Ахун появляется",
	specWarnAttack = "Спец-предупреждение, когда Ахун становится уязвим",
	SubmergeTimer  = "Отсчет времени до исчезновения",
	EmergeTimer    = "Отсчет времени до появления",
	TimerCombat    = "Отсчет времени до начала боя",
})

L:SetMiscLocalization({
	Pull = "Камень Льда растаял!"
})

L = DBM:GetModLocalization("Snowman")

L:SetGeneralLocalization({
	name = "Мороженка"
})

L:SetWarningLocalization({
	OrbDiedCount = "Осталось ледяных духов: %s",
})

L:SetOptionLocalization({
	OrbDiedCount = "Показывать предупреждение о количестве оставшихся духов.",
	PartySay = "Оповещение в чат Группы"
})

L:SetMiscLocalization({
	Ball = "Гигантский снежный ком нацелен на (%S+)",
	WaveLight = "Текущий уровень: (%d+)",
	Cek = "Золото:",
	Guard = "Ледяной защитник предотвращает весь урон получаемый Мороженкой.",
	GuardName = "Ледяной защитник",
	Pull = "Мы должны разморозить его сердце и вернуть ему веселье Зимнего покрова.",
	Pull2 = "Узрите! Узрите величайшего снеговика из когда-либо созданных!",
	End = "Победитель определен!"
})

L = DBM:GetModLocalization("Snowman")
L:SetMiscLocalization({KillSpirits = "Убейте ледяных духов!"})
L:SetWarningLocalization({OrbSoon = "Скоро ледяные духи"})
L:SetOptionLocalization({OrbSoon = "Скоро ледяные духи"})
end
loadModule(pack.modId, pack.private)
end

-- ApothecaryTrio.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("ApothecaryTrio", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(36272, 36296, 36565)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_SAY"
)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 68821",
	"SPELL_PERIODIC_DAMAGE 68927 68934",
	"SPELL_PERIODIC_MISSED 68927 68934"
)

local warnChainReaction			= mod:NewCastAnnounce(68821, 3, nil, nil, "Melee", 2)

local specWarnGTFO				= mod:NewSpecialWarningGTFO(68927, nil, nil, nil, 1, 8)

local timerHummel				= mod:NewTimer(10.5, "HummelActive", 2457, nil, false, "TrioActiveTimer")
local timerBaxter				= mod:NewTimer(18.5, "BaxterActive", 2457, nil, false, "TrioActiveTimer")
local timerFrye					= mod:NewTimer(26.5, "FryeActive", 2457, nil, false, "TrioActiveTimer")
local timerChainReaction		= mod:NewCastTimer(3, 68821)

mod:AddBoolOption("TrioActiveTimer", true, "timer", nil, 1)

function mod:SPELL_CAST_START(args)
	if args.spellId == 68821 and self:AntiSpam(3, 1) then
		warnChainReaction:Show()
		timerChainReaction:Start()
	end
end

function mod:SPELL_PERIODIC_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
	if (spellId == 68927 or spellId == 68934) and destGUID == UnitGUID("player") and self:AntiSpam(3, 2) then
		specWarnGTFO:Show(spellName)
		specWarnGTFO:Play("watchfeet")
	end
end
mod.SPELL_PERIODIC_MISSED = mod.SPELL_PERIODIC_DAMAGE

function mod:CHAT_MSG_MONSTER_SAY(msg)
	if msg == L.SayCombatStart or msg:find(L.SayCombatStart) then
		self:SendSync("TrioPulled")
	end
end

function mod:OnSync(msg)
	if msg == "TrioPulled" then
		if self.Options.TrioActiveTimer then
			timerHummel:Start()
			timerBaxter:Start()
			timerFrye:Start()
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- Snowman.lua
do
local function loadModule(...)
local GetWorldStateUIInfo = DBM.WorldStateInfo
local addon = ...
local mod = DBM:NewMod("Snowman", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetZone(932)
mod:SetCreatureID(15866, 15869, 15837)
mod:SetModelID(15710)

mod:RegisterCombat("combat")

mod:RegisterEvents(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"CHAT_MSG_MONSTER_SAY",
	"CHAT_MSG_BG_SYSTEM_NEUTRAL"
)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 311798",
	"SPELL_AURA_REMOVED 311798",
	"SPELL_CAST_SUCCESS 311800",
	"UNIT_DIED",
	"UNIT_HEALTH"
)
local warnBall        = mod:NewTargetAnnounce(311877, 3)
local warnShield       = mod:NewStackAnnounce(311798, 3)
local warnOrbDied     = mod:NewAnnounce("OrbDiedCount", 3)
local warnOrbSoon     = mod:NewAnnounce("OrbSoon", 2)

local specWarnGuardSw = mod:NewSpecialWarningSwitch(302946, nil, nil, nil, 1, 2)
local specWarnOrbSw   = mod:NewSpecialWarningSwitch(52954, nil, nil, nil, 1, 2)
local specWarnBallYou = mod:NewSpecialWarningYou(311877, nil, nil, nil, 4, 2)
local yellBall        = mod:NewYell(311877)

local timerBallCD     = mod:NewCDTimer(60, 311877, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)

mod:AddBoolOption("PartySay", false)
local currentWave = 0
local History = false
local Hard = false
local shieldActive = false
local shieldStacks = 5
local Orbs = 0
local OrbsStack = 0

local warnedBalls = {
    Soon = false,
    [1] = false,
    [2] = false,
    [3] = false,
    [4] = false,
    [5] = false,
    [6] = false,
}

local SnowConfig = {
    Normal = {
        [18] = { 93, 90 },
        [19] = { 93, 90, 73, 70, 43, 40 },
        [20] = { 93, 90, 73, 70, 43, 40 },
        [21] = { 93, 90, 73, 70, 43, 40 },
        [22] = { 93, 90, 73, 70, 43, 40 },
        [23] = { 93, 90, 73, 70, 43, 40 },
        [24] = { 93, 90, 73, 70, 43, 40 },
        [25] = { 93, 90, 73, 70, 43, 40, 23, 20, 13, 10 },
    },
    Hard = {
        [1] = { 63, 60, 23, 20 },
        [2] = { 93, 90, 63, 60, 23, 20 },
        [3] = { 93, 90, 63, 60, 23, 20 },
        [4] = { 93, 90, 63, 60, 53, 50, 23, 20, 13, 10 },
        [5] = { 93, 90, 73, 70, 63, 60, 53, 50, 23, 20, 13, 10 },
        [6] = { 93, 90, 73, 70, 63, 60, 53, 50, 23, 20, 13, 10 },
    }
}

mod.vb.activeBoss = 0

local function Stages()
    if not Hard and (currentWave >= 20 or (currentWave > 6 and currentWave < 9)) then
        timerBallCD:Start(30)
    elseif Hard then
        timerBallCD:Start(30)
    end
end

function mod:SPELL_AURA_APPLIED(args)
    if args:IsSpellID(311798) then
        shieldActive = true
        shieldStacks = (History or Hard) and 25 or (currentWave >= 20 and 10 or 5)
        warnShield:Show(L.name, shieldStacks)
    end
end

function mod:SPELL_AURA_REMOVED(args)
    if args:IsSpellID(311798) then
        shieldActive = false
    end
end

function mod:CHAT_MSG_BG_SYSTEM_NEUTRAL(msg)
    if msg == L.End or msg:find(L.End) then
        self:Unschedule(Stages)
        timerBallCD:Stop()
        if self.inCombat then DBM:EndCombat(self) end
    end
end

function mod:SPELL_CAST_SUCCESS(args)
    if args:IsSpellID(311800) then
        if shieldActive and shieldStacks > 0 then
            shieldStacks = shieldStacks - 1
            warnShield:Show(L.name, shieldStacks)
        end
    end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg, _, _, _, target)
    local name = msg:match(L.Ball)
    if name then
        target = (target and target ~= "" and target) or name
        if target == UnitName("player") then
            specWarnBallYou:Show()
            yellBall:Yell()
        else
            warnBall:Show(target)
        end
        if Hard then
            local Timer = 61 - currentWave
            timerBallCD:Start(Timer)
        else
            timerBallCD:Start()
        end
    elseif msg == L.Guard or msg:find(L.Guard) then
        specWarnGuardSw:Show()
    end
end

function mod:OnCombatEnd()
    Hard, History, shieldActive = false, false, false
    currentWave, Orbs, OrbsStack = 0, 0, 0
    table.wipe(warnedBalls)
end

function mod:CHAT_MSG_MONSTER_SAY(msg)
    if msg == L.Pull or msg:find(L.Pull) or msg == L.Pull2 then
        local text = select(3, GetWorldStateUIInfo(4))
        if not text then return end
        timerBallCD:Stop()
        Orbs = 0
        OrbsStack = 0
        for i in pairs(warnedBalls) do
            warnedBalls[i] = false
        end
        currentWave = tonumber(text:match(L.WaveLight)) or 0
        self:Unschedule(Stages)
        self:Schedule(0.1, Stages)
    end
end

function mod:UNIT_DIED(args)
    if self:GetCIDFromGUID(args.destGUID) == 15846 then
        if not History and Orbs > 0 then
            Orbs = Orbs - 1
            warnOrbDied:Show(Orbs)
            OrbsStack = Orbs
        end
    end
end

function mod:UNIT_HEALTH(uId)
    local id = self:GetUnitCreatureId(uId)
    if id ~= 15866 and id ~= 15869 and id ~= 15837 then return end
    if not self.combatInfo.killMobs[id] or self.vb.activeBoss ~= id then
        self.vb.activeBoss = id
        self:RegisterKill("kill", id)
    end
    Hard = id == 15869
    History = id == 15837

    local Mode = Hard and SnowConfig.Hard[currentWave] or SnowConfig.Normal[currentWave]
    if not Mode then return end

    local bossHP = DBM:GetBossHPByUnitID(uId)
    if not bossHP then return end

    for i, v in ipairs(Mode) do
        if not warnedBalls[i] and bossHP <= v then
            warnedBalls[i] = true
            if i % 2 == 1 then
                warnedBalls.Soon = true
                warnOrbSoon:Show()
            else
                if self.Options.PartySay and IsInGroup() then
                    SendChatMessage(L.KillSpirits, "PARTY")
                end
                Orbs = 5 + OrbsStack
                warnedBalls.Soon = false
                specWarnOrbSw:Show()
            end
            break
        end
    end
end
end
loadModule(pack.modId, pack.private)
end

-- Ahune.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("Ahune", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(25740)

mod:SetReCombatTime(10)
mod:RegisterCombat("combat")
mod:SetMinCombatTime(15)

mod:RegisterEvents(
	"CHAT_MSG_SAY"
)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 45954",
	"SPELL_AURA_REMOVED 45954"
)

local warnSubmerged				= mod:NewAnnounce("Submerged", 2, "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp")
local warnEmerged				= mod:NewAnnounce("Emerged", 2, "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp")

local specWarnAttack			= mod:NewSpecialWarning("specWarnAttack", nil, nil, nil, 1, 2)

local timerCombatStart			= mod:NewCombatTimer(10)
local timerEmerge				= mod:NewTimer(33.5, "EmergeTimer", "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendUnBurrow.blp", nil, nil, 6)
local timerSubmerge				= mod:NewTimer(92, "SubmergeTimer", "Interface\\AddOns\\DBM-Core\\textures\\CryptFiendBurrow.blp", nil, nil, 6)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 25740, "Ahune")
	if self:AntiSpam(4, 1) then
		timerSubmerge:Start(95-delay)
	end
end

function mod:OnCombatEnd(delay)
	DBM:FireCustomEvent("DBM_EncounterEnd", 25740, "Ahune")
	timerCombatStart:Cancel()
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 45954 and self:AntiSpam(4, 1) then
		warnEmerged:Show()
		timerSubmerge:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 45954 then
		warnSubmerged:Show()
		timerEmerge:Start()
		specWarnAttack:Show()
		specWarnAttack:Play("changetarget")
	end
end

function mod:CHAT_MSG_SAY(msg)
	if msg == L.Pull then
		timerCombatStart:Start()
		self:Schedule(10, DBM.StartCombat, DBM, self, 0)
	end
end
end
loadModule(pack.modId, pack.private)
end

-- CorenDirebrew.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("CorenDirebrew", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(23872)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 47376 47340 47442 51413",
	"SPELL_CAST_START 47310"
)

local warnBarrel			= mod:NewTargetAnnounce(51413, 4)
local timerBarrel			= mod:NewTargetTimer(8, 51413)

local specWarnDisarm		= mod:NewSpecialWarningRun(47310, mod:IsMelee())
local specWarnBrew			= mod:NewSpecialWarning("specWarnBrew")
local specWarnBrewStun		= mod:NewSpecialWarning("specWarnBrewStun")

local timerBrew				= mod:NewTargetTimer(10, 47376)
local timerBrewStun			= mod:NewTargetTimer(6, 47340)

mod:AddBoolOption("YellOnBarrel", true, "yell")

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23872, "Coren Direbrew")
end

function mod:OnCombatEnd(delay)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23872, "Coren Direbrew")
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(47310) then
		specWarnDisarm:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(47376) then
		timerBrew:Start(args.destName)
		if args:IsPlayer() then
			specWarnBrew:Show()
		end
	elseif args:IsSpellID(47340) then
		timerBrewStun:Start(args.destName)
		if args:IsPlayer() then
			specWarnBrewStun:Show()
		end
	elseif args:IsSpellID(47442, 51413) then
		warnBarrel:Show(args.destName)
		timerBarrel:Start(args.destName)
		if self.Options.YellOnBarrel and args:IsPlayer() then
			SendChatMessage(L.YellBarrel, "SAY")
		end
	end
end
end
loadModule(pack.modId, pack.private)
end

-- HeadlessHorseman.lua
do
local function loadModule(...)
local addon = ...
local mod	= DBM:NewMod("HeadlessHorseman", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(23682, 23775)

mod:RegisterCombat("combat")
mod:RegisterKill("say", L.SayCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 42380 42514",
	"CHAT_MSG_MONSTER_SAY"
)

local warnConflag				= mod:NewTargetAnnounce(42380, 3)
local warnSquashSoul			= mod:NewTargetAnnounce(42514, 2)
local timerConflag				= mod:NewTargetTimer(4, 42380)
local timerSquashSoul			= mod:NewTargetTimer(15, 42514)
local warnHorsemanSoldiers		= mod:NewAnnounce("warnHorsemanSoldiers")
local specWarnHorsemanHead		= mod:NewSpecialWarning("specWarnHorsemanHead")

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(42380) then
		warnConflag:Show(args.destName)
		timerConflag:Start(args.destName)
	elseif args:IsSpellID(42514) then
		warnSquashSoul:Show(args.destName)
		timerSquashSoul:Start(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_SAY(msg)
	if msg == L.HorsemanHead then
		specWarnHorsemanHead:Show()
	elseif msg == L.HorsemanSoldiers then
		warnHorsemanSoldiers:Show()
	end
end
end
loadModule(pack.modId, pack.private)
end
