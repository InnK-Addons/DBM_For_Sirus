local _, P = ...
local mod, L = P.New("Xevoss", 12, 29266)
mod:RegisterCombat("combat")
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL")

local timerCombat = mod:NewCombatTimer(11)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.XevossPull, 1, true) then self:SendSync("XevossPull") end
end

function mod:OnSync(msg)
	if msg == "XevossPull" then timerCombat:Start() end
end
