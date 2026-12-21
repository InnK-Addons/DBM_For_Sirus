local _, P = ...
local mod = P.New("Krikthir", 2, 28684)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 52592 59368 52086 52524",
	"SPELL_CAST_START 52592 59368 52524"
)

local warnWeb = mod:NewTargetAnnounce(52086, 3)
local warnBinding = mod:NewSpellAnnounce(52524, 3)
local timerBinding = mod:NewBuffActiveTimer(4, 52524)
local warnCurse = mod:NewSpellAnnounce(52592, 2)

local specWarnCurse = mod:NewSpecialWarningYou(52592, nil, nil, nil, 1, 2)

local timerCurseCD = mod:NewCDTimer(10, 52592, nil, nil, nil, 2)

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(52592, 59368) then
		warnCurse:Show()
	else
		warnBinding:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(52592, 59368) then
		if self:AntiSpam(1, "curse") then timerCurseCD:Start() end
		if args:IsPlayer() then
			specWarnCurse:Show()
			specWarnCurse:Play("targetyou")
		end
	elseif args.spellId == 52086 then
		warnWeb:Show(args.destName)
	elseif args.spellId == 52524 and self:AntiSpam(5, "binding") then
		timerBinding:Start()
	end
end
