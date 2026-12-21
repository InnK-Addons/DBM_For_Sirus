local _, P = ...
local mod, L = P.New("Trollgore", 4, 26630)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 49555",
	"SPELL_CAST_SUCCESS 59803",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local warnConsume = mod:NewSpellAnnounce(59803, 1)

local timerExplosionCD = mod:NewCDTimer(16, 49555)
local timerNextConsume = mod:NewNextTimer(15, 59803)

function mod:OnCombatStart(delay)
	P.Open(timerExplosionCD, 3, delay)
	P.Open(timerNextConsume, 15, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 49555 then
		timerExplosionCD:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59803 and self:AntiSpam(1) then
		warnConsume:Show()
		timerNextConsume:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.YellExplosion, 1, true) then
		timerExplosionCD:Start()
	end
end
