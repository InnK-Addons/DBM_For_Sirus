local _, BC = ...
local mod, L = BC.New("HRTrash", 1)
mod:SetModelID(17280)
mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)

local timerDogs = mod:NewTimer(16, "Dogs", 53186)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self.Options.Enabled and msg == L.yellDogs then
		timerDogs:Start()
	end
end
