local _, BC = ...
local mod, L = BC.New("530", 16, 24723)
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 44320",
	"CHAT_MSG_MONSTER_EMOTE"
)

local specWarnChannel = mod:NewSpecialWarning("warningFelCrystal", "-Healer", nil, nil, 1, 2, nil, 44320, 44320)

local timerChannelCD = mod:NewTimer(47, "timerFelCrystal", 44320, nil, nil, 1)

function mod:OnCombatStart(delay)
	BC.Open(timerChannelCD, 15, delay)
end

local function channel(self)
	if self:AntiSpam(3, 1) then
		specWarnChannel:Show()
		specWarnChannel:Play("targetchange")
		timerChannelCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED()
	channel(self)
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	if msg:find(L.ChannelCrystal, 1, true) or L.ChannelCrystalRU and msg:find(L.ChannelCrystalRU, 1, true) then
		channel(self)
	end
end
