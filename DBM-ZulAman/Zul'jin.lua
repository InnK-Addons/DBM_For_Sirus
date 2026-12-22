local addon = ...
local mod = DBM:NewMod("ZulJin", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")
mod:SetCreatureID(23863)

mod:SetZone()
mod:RegisterCombat("yell", L.YellPullZul)

mod:RegisterEventsInCombat(
	"UNIT_SPELLCAST_SUCCEEDED",
	"SPELL_CAST_SUCCESS 17207 43093 43095 43215 43213",
	"SPELL_AURA_APPLIED 43093 43150 43153",
	"SPELL_AURA_REFRESH 43153",
	"SPELL_DAMAGE 43217",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_HEALTH"
)

local warnPhase         = mod:NewPhaseChangeAnnounce(2, nil, nil, nil, nil, nil, 2)
local warnNextPhaseSoon = mod:NewAnnounce("WarnNextPhaseSoon", 2, 42594)
local berserkTimer      = mod:NewBerserkTimer(600)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(1))
local timerWhirlwind = mod:NewCDTimer("v16-19", 17207)
local timerThrow     = mod:NewCDTimer(10, 43093)
local warnThrow      = mod:NewTargetNoFilterAnnounce(43093, 3, nil, "Tank|Healer")

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(2))
local timerParalyzeCD  = mod:NewCDTimer(20, 43095, nil, nil, nil, 3, nil, DBM_COMMON_L.MAGIC_ICON)
local warnParalyze     = mod:NewSpellAnnounce(43095, 4)
local warnParalyzeSoon = mod:NewPreWarnAnnounce(43095, 5, 3)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(4))
local timerClaw = mod:NewCDTimer("v23-25", 43150)
local timerJump = mod:NewCDTimer("v20-25", 43153)
local warnClaw  = mod:NewTargetNoFilterAnnounce(43150, 3, nil, "Healer")
local warnJump  = mod:NewAnnounce("WarnJump", 4, 43153)

mod:AddTimerLine(DBM_CORE_L.SCENARIO_STAGE:format(5))
local timerFlameWhirl     = mod:NewCDTimer(12, 43213)
local timerBreath         = mod:NewCDTimer(10, 43215)
local warnFlamePillar     = mod:NewAnnounce("WarnFlamePillar", 4, 43216)
local specWarnFlamePillar = mod:NewSpecialWarningRun(43216, nil, nil, 3, 2)
local specWarnFire        = mod:NewSpecialWarningGTFO(43217)

mod:AddSetIconOption("ThrowIcon", 43093, true, 0, {7})

local forms = {L.Bear, L.Hawk, L.Lynx, L.Dragon}
local voices = {"ptwo", "pthree", "pfour", "pfive"}
local formSpells = {
	[GetSpellInfo(42594)] = 2,
	[GetSpellInfo(42606)] = 3,
	[GetSpellInfo(42607)] = 4,
	[GetSpellInfo(42608)] = 5
}
local pillarSpell = GetSpellInfo(43216)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23863, "Zul'jin")
	self:SetStage(1)
	self.vb.warnedStage = 0
	timerWhirlwind:Start(7 - delay)
	timerThrow:Start(18 - delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23863, "Zul'jin", wipe)
end

local function startParalyze(duration)
	warnParalyzeSoon:Cancel()
	timerParalyzeCD:Start(duration)
	warnParalyzeSoon:Schedule(duration - 5)
end

local function changeForm(self, stage, offset)
	local previous = self:GetStage()
	if stage <= previous then return end
	if previous == 1 then
		timerWhirlwind:Stop()
		timerThrow:Stop()
	elseif previous == 2 then
		warnParalyzeSoon:Cancel()
		timerParalyzeCD:Stop()
	elseif previous == 4 then
		timerClaw:Stop()
		timerJump:Stop()
	end
	self:SetStage(stage)
	warnPhase:Show(DBM_CORE_L.AUTO_ANNOUNCE_TEXTS.stage:format(stage))
	warnPhase:Play(voices[stage - 1])
	if stage == 2 then
		startParalyze(12 - offset)
	elseif stage == 4 then
		timerClaw:Start(10 - offset)
		timerJump:Start(19 - offset)
	elseif stage == 5 then
		timerFlameWhirl:Start(9 - offset)
		timerBreath:Start(20 - offset)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.YellPhase2, 1, true) or msg == L.YellBearZul then
		changeForm(self, 2, 0)
	elseif msg:find(L.YellPhase3, 1, true) then
		changeForm(self, 3, 0)
	elseif msg:find(L.YellPhase4, 1, true) or msg == L.YellLynx then
		changeForm(self, 4, 0)
	elseif msg:find(L.YellPhase5, 1, true) then
		changeForm(self, 5, 0)
	end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	local stage = formSpells[spellName]
	if not stage and spellName ~= pillarSpell then return end
	if self:GetUnitCreatureId(unit) ~= 23863 then return end
	if stage then
		changeForm(self, stage, (stage == 2 or stage == 4) and 6 or 5)
	elseif self:GetStage(5) and self:AntiSpam(2, "pillar") then
		self:BossUnitTargetScanner(unit, "PillarTarget", 1)
	end
end

function mod:PillarTarget(name, target)
	warnFlamePillar:Show(name)
	if UnitIsUnit(target, "player") or (self:IsMelee("player") and self:IsMelee(target)) then
		specWarnFlamePillar:Show()
	end
end

function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
	if spellId == 43217 and destGUID == UnitGUID("player") and self:AntiSpam(3, "fire") then
		specWarnFire:Show(spellName)
	end
end

local function lynxRush(self, args)
	if not self:GetStage(4) then return end
	if self:AntiSpam(5, "jump") then
		timerJump:Start()
	end
	if args:IsDestTypePlayer() then
		warnJump:CombinedShow(1, args.destName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(43093) then
		warnThrow:Show(args.destName)
		if self.Options.ThrowIcon then
			self:SetIcon(args.destName, 7, 4)
		end
	elseif args:IsSpellID(43150) and self:GetStage(4) then
		if self:AntiSpam(10, "claw") then
			timerClaw:Start()
		end
		if args:IsDestTypePlayer() then
			warnClaw:Show(args.destName)
		end
	elseif args:IsSpellID(43153) then
		lynxRush(self, args)
	end
end

function mod:SPELL_AURA_REFRESH(args)
	if args:IsSpellID(43153) then
		lynxRush(self, args)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(17207) and self:GetStage(1) then
		timerWhirlwind:Start()
	elseif args:IsSpellID(43093) and self:GetStage(1) then
		timerThrow:Start()
	elseif args:IsSpellID(43095) and self:GetStage(2) then
		warnParalyze:Show()
		startParalyze(20)
	elseif args:IsSpellID(43215) and self:GetStage(5) then
		timerBreath:Start()
	elseif args:IsSpellID(43213) and self:GetStage(5) then
		timerFlameWhirl:Start()
	end
end

function mod:UNIT_HEALTH(unit)
	local stage = self:GetStage()
	if not forms[stage] or self.vb.warnedStage == stage or self:GetUnitCreatureId(unit) ~= 23863 then return end
	local hp = DBM:GetBossHPByUnitID(unit)
	if hp and hp > 0 and hp <= 101 - 20 * stage then
		self.vb.warnedStage = stage
		warnNextPhaseSoon:Show(forms[stage])
	end
end
