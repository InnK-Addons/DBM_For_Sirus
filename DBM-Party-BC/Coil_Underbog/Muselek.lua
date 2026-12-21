local _, BC = ...
local mod = BC.New("578", 5, 17826)
mod:SetModelOffset(-0.4, 0, 0.3)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 39435",
	"SPELL_AURA_APPLIED 31429 34971"
)

local warnRoar = mod:NewSpellAnnounce(31429, 2)
local warnFrenzy = mod:NewSpellAnnounce(34971, 4)

local charge = mod:NewTargetAnnounce(39435, 2)

function mod:SPELL_CAST_SUCCESS(args)
	if args.destName then charge:Show(args.destName) end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 31429 then
		warnRoar:Show()
	elseif args.spellId == 34971 then
		warnFrenzy:Show()
	end
end
