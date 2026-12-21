local _, BC = ...
local mod = BC.New("568", 3, 16809)
mod:SetModelOffset(0, 0, -0.1)
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 30618 30584 39001",
	"SPELL_AURA_APPLIED 30599",
	"SPELL_AURA_REMOVED 30599"
)

local aggro = mod:NewTargetAnnounce(30618, 3)
local fear = mod:NewSpellAnnounce(30584, 3)
local blast = mod:NewSpellAnnounce(39001, 2)
local hammer = mod:NewBuffActiveTimer(18, 30599, nil, nil, nil, 5)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 30618 then
		aggro:Show(args.destName or DBM_COMMON_L.UNKNOWN)
	elseif args.spellId == 30584 then
		fear:Show()
	else
		blast:Show()
	end
end

function mod:SPELL_AURA_APPLIED()
	hammer:Start()
end

function mod:SPELL_AURA_REMOVED()
	hammer:Stop()
end
