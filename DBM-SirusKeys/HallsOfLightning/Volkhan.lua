local _, Keys = ...
local mod = Keys.New("Volkhan", 9, 28587)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 59529 52237 52238 199069",
	"SPELL_AURA_APPLIED_DOSE 199070"
)

local warningStomp = mod:NewSpellAnnounce(52237, 3)
local warningGolems = mod:NewAnnounce("WarnGolems", 2, 52238)
local warningMagma = mod:NewStackAnnounce(199070, 2, nil, "Tank|Healer")
local warnShatter = mod:NewSpecialWarning("WarnShatter", nil, nil, nil, 4, 2, nil, 52237, 52237)
local interruptHeat = mod:NewSpecialWarningInterrupt(199069, "HasInterrupt", nil, nil, 1, 2)

local timerStompCD = mod:NewCDTimer(42.5, 52237, nil, nil, nil, 2)
local timerStompCast = mod:NewCastTimer(3, 52237, nil, nil, nil, 2)
local timerGolems = mod:NewTimer("v19-24.5", "TimerGolems", 52238, nil, nil, 1)
local timerHeat = mod:NewCDTimer("v11.5-17.5", 199069, nil, "HasInterrupt", nil, 4)

function mod:OnCombatStart(delay)
	self.vb.nextStomp = GetTime() + 42.5 - delay
	Keys.Open(timerGolems, 5, delay)
	Keys.Open(timerHeat, 13.5, delay)
	Keys.Open(timerStompCD, 42.5, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 28587 then return end
	if args:IsSpellID(59529, 52237) then
		if self.Options.WarnShatter then
			warnShatter:Show()
			warnShatter:Play("watchstep")
		else
			warningStomp:Show()
		end
		self.vb.nextStomp = GetTime() + 42.5
		timerStompCast:Start()
		timerStompCD:Start()
	elseif args.spellId == 52238 then
		warningGolems:Show()
		local beforeStomp = self.vb.nextStomp - GetTime()
		timerGolems:Start(beforeStomp > 20 and "v19-19.6" or "v22-24.5")
	elseif args.spellId == 199069 then
		timerHeat:Start()
		Keys.Interrupt(self, args, interruptHeat)
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if not args:IsDestTypePlayer() then return end
	local count = args.amount or 0
	if count >= 3 and count % 2 == 1 then
		warningMagma:Show(args.destName, count)
	end
end
