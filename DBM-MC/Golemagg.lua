local addon = ...
local mod	= DBM:NewMod("Golemagg", addon)

mod:SetRevision("20261220000000")
mod:SetCreatureID(11988)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 20553"
)

local warnQuake		= mod:NewSpellAnnounce(20553)

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 20553 then
		warnQuake:Show()
	end
end
