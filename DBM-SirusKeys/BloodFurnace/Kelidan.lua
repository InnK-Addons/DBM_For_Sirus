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
