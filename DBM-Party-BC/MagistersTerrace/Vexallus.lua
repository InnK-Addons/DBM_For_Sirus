local _, BC = ...
local mod, L = BC.New("531", 16, 24744)
mod:RegisterEventsInCombat(
	"CHAT_MSG_RAID_BOSS_EMOTE",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_SUMMON 44335"
)

local energy = mod:NewSpecialWarning("warnEnergy", "-Healer", nil, nil, 1, 2, nil, 44335, 44335)

local function warn(self)
	if self:AntiSpam(5, 1) then
		energy:Show()
		energy:Play("killmob")
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE()
	warn(self)
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.Discharge, 1, true) or L.DischargeRU and msg:find(L.DischargeRU, 1, true) then warn(self) end
end

mod.SPELL_SUMMON = warn
