local _, BC = ...
local mod = BC.New("UnderbogTrash", 5)
mod:SetModelID(17734)
mod:RegisterEvents("SPELL_AURA_APPLIED 32065")

local rot = mod:NewTargetAnnounce(32065, 2)

function mod:SPELL_AURA_APPLIED(args)
	if self.Options.Enabled and args:IsDestTypePlayer() then rot:Show(args.destName) end
end
