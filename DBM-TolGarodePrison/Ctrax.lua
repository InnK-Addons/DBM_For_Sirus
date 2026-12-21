local addon = ...
local mod = DBM:NewMod("Ctrax", addon)

local CL = DBM_COMMON_L

mod:SetRevision("20261219000000")
mod:SetCreatureID(84002)
mod:RegisterCombat("combat", 84002)
mod:SetUsedIcons(4, 5, 6, 7, 8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 317579 317596 317571 317604",

	"SPELL_AURA_APPLIED 317593 317594 317737 317738 317595 317565",
	"SPELL_AURA_APPLIED_DOSE 317594 317595 317565",
	"SPELL_AURA_REMOVED 317593 317594 317737 317738 317565",
	"SPELL_SUMMON 317567",
	"UNIT_HEALTH"
)

local warnPhase2Soon   = mod:NewPrePhaseAnnounce(2)
local warnPhase2       = mod:NewPhaseAnnounce(2)
local warnAncientCurse = mod:NewTargetAnnounce(317594, 3)
local warnSphere       = mod:NewSpellAnnounce(317567, 2)
local warnBreath       = mod:NewSpellAnnounce(317571, 2, nil, "Healer")

local specwarnEscapingDarkness = mod:NewSpecialWarningCast(317579, nil, nil, nil, 2, 2)
local specWarnAncientCurseYou  = mod:NewSpecialWarningMoveAway(317594, nil, nil, nil, 3, 2)
local specWarnWell             = mod:NewSpecialWarningMove(317595, nil, nil, nil, 2, 1)
local yellAncientCurse         = mod:NewYell(317594)
local yellAncientCurseFade     = mod:NewShortFadesYell(317594)
local specWarnImmersion        = mod:NewSpecialWarning("Immersion", nil, nil, nil, 2, 1)

local timerBreathCD         = mod:NewCDTimer(24, 317571, nil, nil, nil, 2)
local timerEscapingDarkness = mod:NewCDTimer(35, 317579, nil, nil, nil, 2, nil, CL.DEADLY_ICON)
local timerdar              = mod:NewCDTimer(8, 317601, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local timerRegionofDarkness = mod:NewCDTimer(35, 317596, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local timerCurse            = mod:NewTargetTimer(5, 317594, nil, nil, nil, 2)
local timerAncientCurse     = mod:NewCDTimer(23, 317594, nil, nil, nil, 2, nil, CL.IMPORTANT_ICON)
local timerMark             = mod:NewTargetTimer(10, 317565, nil, nil, nil, 2)
local timerImmersion        = mod:NewCastTimer(5, 317604, nil, nil, nil, 7)

local warned_P1 = false
local warned_P2 = false
local CurseTargets = {}
mod.vb.CurseIcon = 7

mod:AddInfoFrameOption(317579, false)
mod:AddSetIconOption("SetIconOnMark", 317565, true, true, { 8 })
mod:AddSetIconOption("SetIconOnCurse", 317594, true, true, { 4, 5, 6, 7 })
mod:AddNamePlateOption("Nameplate1", 317594, true)

local function CurseIcons(self)
	table.wipe(CurseTargets)
	self.vb.CurseIcon = 7
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 84002, "Ctrax")
	warned_P1, warned_P2 = false, false
	CurseIcons(self)
	timerEscapingDarkness:Start(35 - delay)
	if self.Options.InfoFrame then DBM.InfoFrame:Show(1, "enemypower", 1) end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 84002, "Ctrax", wipe)
	if self.Options.InfoFrame then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(317579) then
		specwarnEscapingDarkness:Show()
		timerEscapingDarkness:Start()
	elseif args:IsSpellID(317596) then
		timerRegionofDarkness:Start()
	elseif args:IsSpellID(317571) then
		warnBreath:Show()
		timerBreathCD:Start()
	elseif args:IsSpellID(317604) then
		specWarnImmersion:Show()
		timerImmersion:Start()
		specWarnImmersion:Play("runaway")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	local spellId = args.spellId
	if args:IsSpellID(317593, 317594, 317737, 317738) then
		CurseTargets[#CurseTargets + 1] = args.destName
		if self.Options.SetIconOnCurse and self.vb.CurseIcon > 0 then
			self:SetIcon(args.destName, self.vb.CurseIcon)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 317594)
		end
		warnAncientCurse:Show(args.destName)
		timerAncientCurse:Start()
		if args:IsPlayer() then
			timerCurse:Start(args.destName)
			specWarnAncientCurseYou:Show()
			yellAncientCurse:Yell()
			yellAncientCurseFade:Countdown(spellId)
		end
		self.vb.CurseIcon = self.vb.CurseIcon - 1
		self:Unschedule(CurseIcons)
		self:Schedule(0.1, CurseIcons, self)
	elseif args:IsSpellID(317595) and self:AntiSpam(3) then
		if args:IsPlayer() then
			specWarnWell:Show()
		end
	elseif args:IsSpellID(317565) then
		timerMark:Start(args.destName)
		if self.Options.SetIconOnMark then
			self:SetIcon(args.destName, 8, 10)
		end
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_SUMMON(args)
	if args:IsSpellID(317567) then
		warnSphere:Show()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(317593, 317594, 317737, 317738) then
		if self.Options.SetIconOnCurse then
			self:RemoveIcon(args.destName)
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 317594)
		end
	elseif args:IsSpellID(317565) then
		if self.Options.SetIconOnMark then
			self:RemoveIcon(args.destName)
		end
	end
end

function mod:UNIT_HEALTH(uId)
	if not warned_P1 and self:GetUnitCreatureId(uId) == 84002 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.53 and
		mod:IsDifficulty("heroic25") then
		warned_P1 = true
		warnPhase2Soon:Show()
	elseif not warned_P2 and self:GetUnitCreatureId(uId) == 84002 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.50 and
		mod:IsDifficulty("heroic25") then
		warned_P2 = true
		warnPhase2:Show()
		self:SetStage(2)
		timerEscapingDarkness:Cancel()
		timerdar:Start()
		timerRegionofDarkness:Start(15)
		timerAncientCurse:Start()
	end
end
