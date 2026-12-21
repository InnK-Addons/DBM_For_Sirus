local _, P = ...
local mod = P.New("Eck", 5, 29932)
mod:RegisterCombat("combat")
local enrageTimer = mod:NewBerserkTimer(120)

function mod:OnCombatStart(delay)
	P.Open(enrageTimer, 120, delay)
end
