local _, P = ...
local mod, L = P.New("Galdarah", 5, 29306)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 59824 59829 59827",
	"CHAT_MSG_MONSTER_YELL"
)

local warnPhase1 = mod:NewAnnounce("WarnPhase1", 4, "Interface\\Icons\\Spell_Shadow_ShadesOfDarkness")
local warnPhase2 = mod:NewAnnounce("WarnPhase2", 4, "Interface\\Icons\\Spell_Shadow_ShadesOfDarkness")

local specWarnSlash = mod:NewSpecialWarningMove(59824)

local timerStomp = mod:NewCDTimer(20, 59829)
local timerSlash = mod:NewCDTimer(21, 59824)
local timerCharge = mod:NewCDTimer(21, 59827)
local timerPhase1 = mod:NewTimer(52, "TimerPhase1", 72262)
local timerPhase2 = mod:NewTimer(52, "TimerPhase2", 72262)

function mod:OnCombatStart(delay)
	self:SetStage(1)
	P.Open(timerSlash, 21, delay)
	P.Open(timerPhase2, 52, delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 59824 then
		timerSlash:Start()
		specWarnSlash:Show()
	elseif args.spellId == 59829 then
		timerStomp:Start()
	elseif args.spellId == 59827 then
		timerCharge:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.YellPhase2_1, 1, true) or msg:find(L.YellPhase2_2, 1, true) then
		if self.vb.phase == 1 then
			self:SetStage(2)
			timerPhase2:Stop()
			warnPhase2:Show()
			timerPhase1:Start(52)
			timerSlash:Stop()
			timerStomp:Stop()
			timerCharge:Stop()
			timerStomp:Start(25)
			timerCharge:Start(21)
		elseif self.vb.phase == 2 then
			self:SetStage(1)
			timerPhase1:Stop()
			warnPhase1:Show()
			timerPhase2:Start(52)
			timerSlash:Stop()
			timerStomp:Stop()
			timerCharge:Stop()
			timerSlash:Start()
		end
	end
end
