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
