local _, BC = ...
local mod, L = BC.New("529", 1, 17537, 17307)
mod:SetModelID(17307)
mod:SetModelOffset(-0.2, 0, -0.3)
mod:RegisterKill("kill", 17537, 17307)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 22686",
	"SPELL_CAST_SUCCESS 36921 33793",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local roar = mod:NewCDTimer(21, 22686, nil, nil, nil, 3)
local fire = mod:NewCDTimer(12, 36921, nil, nil, nil, 3)
local interrupt = mod:NewSpecialWarningInterrupt(22686, "HasInterrupt", nil, nil, 1, 2)
local move = mod:NewSpecialWarningMove(36921, nil, nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	roar:Start()
	if self:CheckInterruptFilter(args.sourceGUID, false, true) then
		interrupt:Show(args.sourceName)
		interrupt:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 36921 then fire:Start() end
	if args:IsPlayer() and self:AntiSpam(2, 1) then
		move:Show()
		move:Play("watchstep")
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.EmoteNazan, 1, true) then
		fire:Start()
		roar:Start(5)
	end
end
