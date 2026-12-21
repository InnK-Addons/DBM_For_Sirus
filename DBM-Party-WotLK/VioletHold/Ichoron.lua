local _, P = ...
local mod, L = P.New("Ichoron", 12, 29313)
mod:RegisterCombat("combat")
mod:RegisterEvents("CHAT_MSG_MONSTER_YELL")

local timerCombat = mod:NewCombatTimer(17)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.IchoronPull, 1, true) then self:SendSync("IchoronPull") end
end

function mod:OnSync(msg)
	if msg == "IchoronPull" then timerCombat:Start() end
end
