local _, P = ...
local mod = P.New("UtgardeKeepTrash", 10)
mod:SetModelID(23956)

P.Trash(mod, {
	{59685, 7, 23956},
	{60227, 13, 23956},
	{43935, 15, 24069},
	{59692, 11, 24083}
}, "SPELL_CAST_START 59685 60227", "SPELL_CAST_SUCCESS 43935 59692 60227")

local warnDagger = mod:NewTargetAnnounce(59685, 3)
local warnBomb = mod:NewTargetAnnounce(60227, 4)
local warnBreath = mod:NewSpellAnnounce(59692, 2)
local warnKnockdown = mod:NewSpellAnnounce(43935, 2)
local daggerYou = mod:NewSpecialWarningYou(59685, nil, nil, nil, 1, 2)
local interruptBomb = mod:NewSpecialWarningInterrupt(60227, "HasInterrupt", nil, nil, 1, 2)
local bombYou = mod:NewSpecialWarningYou(60227, nil, nil, nil, 1, 2)
local yellBomb = mod:NewYell(60227)

function mod:DaggerTarget(name)
	if name == UnitName("player") then
		daggerYou:Show()
		daggerYou:Play("targetyou")
	elseif name then
		warnDagger:Show(name)
	end
end

function mod:SPELL_CAST_START(args)
	if not self:TrashCast(args) then return end
	if args.spellId == 60227 then
		P.Interrupt(self, args, interruptBomb)
	else
		self:BossTargetScanner(args.sourceGUID, "DaggerTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self:TrashCast(args, args.spellId == 60227) then return end
	if args.spellId == 43935 then
		warnKnockdown:Show()
	elseif args.spellId == 59692 then
		warnBreath:Show()
	elseif args:IsPlayer() then
		bombYou:Show()
		bombYou:Play("targetyou")
		yellBomb:Yell()
	elseif args.destName then
		warnBomb:Show(args.destName)
	end
end
