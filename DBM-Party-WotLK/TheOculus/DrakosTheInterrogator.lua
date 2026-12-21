local _, P = ...
local mod, L = P.New("DrakosTheInterrogator", 9, 27654)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat("SPELL_CAST_SUCCESS 51336")
mod:AddBoolOption("MakeitCountTimer", true, "timer")

local warningPull = mod:NewSpellAnnounce(51336, 3)

function mod:SPELL_CAST_SUCCESS()
	warningPull:Show()
end

function mod:OnCombatEnd(wipe, cleanup)
	if wipe or cleanup or self:IsDifficulty("normal5") then return end
	if self.Options.MakeitCountTimer and not DBT:GetBar(L.MakeitCountTimer) then
		DBT:CreateBar(1200, L.MakeitCountTimer)
	end
end
