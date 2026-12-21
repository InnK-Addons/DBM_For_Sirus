local addon = ...
local mod	= DBM:NewMod("Moam", addon)

mod:SetRevision("20261220000000")
mod:SetCreatureID(15340)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 25685",
	"SPELL_AURA_REMOVED 25685"
)

local warnEnergize		= mod:NewSpellAnnounce(25685, 3)

local timerEnergize		= mod:NewNextTimer(90, 25685, nil, nil, nil, 6)
local timerEnergizeDur	= mod:NewBuffActiveTimer(90, 25685, nil, nil, nil, 6)

function mod:OnCombatStart(delay)
	timerEnergize:Start(-delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 25685 and args:IsDestTypeHostile() then
		warnEnergize:Show()
		timerEnergizeDur:Start()
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 25685 and args:IsDestTypeHostile() then
		timerEnergizeDur:Stop()
		timerEnergize:Start()
	end
end
