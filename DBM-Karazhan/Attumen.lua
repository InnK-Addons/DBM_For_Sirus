local addon = ...
local mod = DBM:NewMod("Attumen", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(15550, 34972, 100507)
mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 43127 29833 305265 305253",
	"SPELL_AURA_REMOVED 305265 305253",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_CAST_START 305258 305263 305251 305259 305264",
	"UNIT_HEALTH"
)

local warnPhase2     = mod:NewPhaseAnnounce(2)
local warnPhase3     = mod:NewPhaseAnnounce(3)
local warnPhase2Soon = mod:NewPrePhaseAnnounce(2)

local warningCurseSoon = mod:NewSoonAnnounce(43127, 2)
local warningCurse     = mod:NewSpellAnnounce(43127, 3)

local timerCurseCD = mod:NewNextTimer(31, 43127, nil, nil, nil, 3)

local specWarnMezair 	= mod:NewSpecialWarningDodge(305258, nil, nil, nil, 2, 2)
local warningTramp		= mod:NewCastAnnounce(305264, 3)

local timerInvCD       = mod:NewCDTimer(21, 305251, nil, nil, nil, 3)
local timerChargeCD    = mod:NewCDTimer(11, 305258, nil, nil, nil, 2)
local timerCharge2CD   = mod:NewCDTimer(15, 305263, nil, nil, nil, 2)
local timerChargeCast  = mod:NewCastTimer(3, 305258, nil, nil, nil, 2)
local timerSufferingCD = mod:NewCDTimer(21, 305259, nil, nil, nil, 3)
local timerTrampCD     = mod:NewCDTimer(15, 305264, nil, nil, nil, 3)

local TrampTimers = {
	[2] = 17,
	[3] = 16,
	[4] = 15,
	[5] = 14,
	[6] = 13,
	[7] = 13,
	[8] = 13
}

mod:AddSetIconOption("InvIcons", 305253, true, true, { 8 })

mod.vb.phase = 0
mod.vb.lastCurse = 0
mod.vb.phaseCounter = true
local cast = 1

function mod:OnCombatStart(delay)
	self:RegisterKill("kill", self:IsHeroic() and 100507 or 15550)
	DBM:FireCustomEvent("DBM_EncounterStart", 100507, "Attumen the Huntsman")
	self:SetStage(1)
	self.vb.phaseCounter = true
	cast = 1
	if self:IsHeroic() then
		if delay < 20 then timerInvCD:Start(20 - delay) end
		cast = 2
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 100507, "Attumen the Huntsman", wipe)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 305253 and self.Options.InvIcons then
		self:SetIcon(args.destName, 8)
	elseif args:IsSpellID(43127, 29833) and GetTime() - self.vb.lastCurse > 5 then
		warningCurse:Show()
		warningCurseSoon:Cancel()
		if self.vb.phase == 2 then
			timerCurseCD:Start(41)
			warningCurseSoon:Schedule(36)
		else
			timerCurseCD:Start()
			warningCurseSoon:Schedule(26)
		end
		mod.vb.lastCurse = GetTime()
	elseif args:IsSpellID(305265) then
		timerChargeCD:Start()
		timerSufferingCD:Start()
		timerInvCD:Cancel()
		warnPhase2:Show()

	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 305253 and self.Options.InvIcons then
		self:RemoveIcon(args.destName)
	elseif args:IsSpellID(305265) then
		timerCharge2CD:Start()
		timerTrampCD:Start(20)
		warnPhase3:Show()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305258) then
		timerChargeCD:Start()
		timerChargeCast:Start()
		specWarnMezair:Show()
	elseif args:IsSpellID(305263) then
		timerCharge2CD:Start()
		timerChargeCast:Start()
		specWarnMezair:Show()
	elseif args:IsSpellID(305264) then
		warningTramp:Show()
		if cast >= 2 then
			timerTrampCD:Start(TrampTimers[cast])
			cast = math.min(cast + 1, 8)
		end
	elseif args:IsSpellID(305251) then
		timerInvCD:Start()
	elseif args:IsSpellID(305259) then
		timerSufferingCD:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.DBM_ATH_YELL_1 then
		self.vb.phase = 2
		warnPhase2:Show()
		warningCurseSoon:Cancel()
		timerCurseCD:Start(25)
	end
end

function mod:UNIT_HEALTH(uId)
	if (self:GetUnitCreatureId(uId) == 15550 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.52 and self.vb.phaseCounter) then
		self.vb.phaseCounter = false
		warnPhase2Soon:Show()
	end
end
