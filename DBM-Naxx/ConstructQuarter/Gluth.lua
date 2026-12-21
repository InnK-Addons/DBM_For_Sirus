local addon = ...
local mod = DBM:NewMod("Gluth", addon, 2)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(15932)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED_DOSE 373412",
	"SPELL_CAST_START 373417 373411",
	"SPELL_CAST_SUCCESS 29685 28374 54426",
	"SPELL_AURA_APPLIED 28371 373412",
	"SPELL_AURA_REMOVED 28371",
	"SPELL_DAMAGE 28375 54426"
)

local warnEnrage		= mod:NewTargetNoFilterAnnounce(19451, 3, nil , "Healer|Tank|RemoveEnrage", 2)
local warnRoar			= mod:NewSpellAnnounce(29685, 2)
local warnDecimateSoon	= mod:NewSoonAnnounce(28374, 2)
local warnDecimateNow	= mod:NewSpellAnnounce(28374, 3)

local specWarnEnrage	= mod:NewSpecialWarningDispel(19451, "RemoveEnrage", nil, nil, 1, 6)

local timerEnrage		= mod:NewBuffActiveTimer(8, 19451, nil, nil, nil, 5, nil, DBM_COMMON_L.ENRAGE_ICON)
local timerRoarCD		= mod:NewCDTimer(19.4, 29685, nil, nil, nil, 2)
local timerDecimate		= mod:NewCDTimer(104, 28374, nil, nil, nil, 2)
local enrageTimer		= mod:NewBerserkTimer(480)

local timerHorror = mod:NewCDTimer(8, 373417)
local timerWave = mod:NewCDTimer(20, 373411)
local specWarnHorror = mod:NewSpecialWarningInterrupt(373417, "HasInterrupt", nil, nil, 1, 2)
local specWarnPlague = mod:NewSpecialWarningStack(373412, nil, 4, nil, nil, 1, 2)
local warnWave = mod:NewSpellAnnounce(373411, 3)

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerHorror:Start(8 - delay)
		timerWave:Start(20 - delay)
	end
	timerRoarCD:Start(19.4 - delay)
	enrageTimer:Start()
	local opening = self:IsHeroic() and 115 or 104
	timerDecimate:Start(opening - delay)
	warnDecimateSoon:Schedule(opening - delay - 4)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(28374, 54426) then self:Decimate() end
	if args.spellId == 29685 then
		warnRoar:Show()
		timerRoarCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 373412 and args:IsPlayer() and (args.amount or 0) >= 4 then
		specWarnPlague:Show(args.amount)
	end
	if args.spellId == 28371 then
		if self.Options.SpecWarn19451dispel then
			specWarnEnrage:Show(args.destName)
			specWarnEnrage:Play("enrage")
		else
			warnEnrage:Show(args.destName)
		end
		timerEnrage:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 28371 then
		timerEnrage:Stop()
	end
end

function mod:SPELL_DAMAGE(_, _, _, _, _, _, spellId)
	if spellId == 28375 or spellId == 54426 then self:Decimate() end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373417 then
		timerHorror:Start()
		specWarnHorror:Show(args.sourceName)
		specWarnHorror:Play("kickcast")
	elseif args.spellId == 373411 then
		timerWave:Start()
		warnWave:Show()
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED

function mod:Decimate()
	if self:AntiSpam(20, "decimate") then
		if self:IsHeroic() then
			timerWave:Start()
			timerHorror:Start()
		end
		warnDecimateNow:Show()
		local interval = self:IsHeroic() and 90 or 104
		timerDecimate:Start(interval)
		warnDecimateSoon:Schedule(interval - 8)
	end
end
