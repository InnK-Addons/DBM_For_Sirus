local addon = ...
local mod = DBM:NewMod("Akilzon", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")
mod:SetCreatureID(23574)

mod:SetUsedIcons(1)

mod:RegisterCombat("yell", L.YellPullAKil)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 43622",
	"SPELL_CAST_SUCCESS 43621",
	"SPELL_AURA_APPLIED 43648 44008",
	"SPELL_AURA_APPLIED_DOSE 44008",
	"SPELL_AURA_REMOVED 43648"
)

local warnStorm          = mod:NewTargetNoFilterAnnounce(43648, 4)
local warnStormSoon      = mod:NewPreWarnAnnounce(43648, 10, 3)
local warnWind           = mod:NewAnnounce("WarnWind", 4, 43621)

local specWarnDisrupt    = mod:NewSpecialWarningRun(43622, nil, nil, nil, 1, 2)
local specWarnStorm      = mod:NewSpecialWarningSpell(43648, nil, nil, nil, 2, 2)

local timerNextDisrupt   = mod:NewCDTimer(15, 43622)
local timerStorm         = mod:NewCastTimer(8, 43648, nil, nil, nil, 2, nil, DBM_COMMON_L.HEALER_ICON)
local timerStormCD       = mod:NewCDTimer(60, 43648, nil, nil, nil, 3, nil, DBM_COMMON_L.DEADLY_ICON, nil, 1)
local sayOnElectricStorm = mod:NewYellMe(43648)

local berserkTimer       = mod:NewBerserkTimer(480)

mod:AddRangeFrameOption(12, 44008)
mod:AddSetIconOption("SetIconOnElectricStorm", 43648, true, false, { 1 })

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23574, "Akil'zon")
	warnStormSoon:Schedule(50 - delay)
	timerStormCD:Start(-delay)
	berserkTimer:Start(-delay)
	timerNextDisrupt:Start(10 - delay)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Show(12)
	end
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23574, "Akil'zon", wipe)
	if self.Options.RangeFrame then
		DBM.RangeCheck:Hide()
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(43622) then
		timerNextDisrupt:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(43648) then
		warnStorm:Show(args.destName)
		specWarnStorm:Show()
		specWarnStorm:Play("specialsoon")
		timerStorm:Start()
		timerNextDisrupt:DelayUntilCastEnds(13)
		warnStormSoon:Schedule(50)
		timerStormCD:Start()
		if self.Options.RangeFrame then
			DBM.RangeCheck:Hide()
		end
		if self.Options.SetIconOnElectricStorm then
			self:SetIcon(args.destName, 1)
		end
		if args:IsPlayer() then
			sayOnElectricStorm:Yell()
		end
	elseif args:IsSpellID(44008) and args:IsPlayer() then
		specWarnDisrupt:Show()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(43648) then
		timerStorm:Stop()
		if self.Options.SetIconOnElectricStorm then
			self:RemoveIcon(args.destName)
		end
		if self.Options.RangeFrame then
			DBM.RangeCheck:Show(12)
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(43621) then
		warnWind:Show(args.destName)
	end
end
