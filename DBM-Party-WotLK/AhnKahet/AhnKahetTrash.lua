local _, P = ...
local mod = P.New("AhnKahetTrash", 1)
mod:SetModelID(30279)

P.Trash(mod, {
	{59108, 10, 30279},
	{61568, 10, 30111},
	{60848, 20, 30414},
	{60851, 20, 30414},
	{34322, 20, 30414},
	{59116, 17, 30329},
	{59106, 18, 30276},
	{59103, 14, 30278},
	{59107, 10, 30284},
	{19134, 20, 30284},
	{61462, 20, 30286}
}, "SPELL_CAST_START 59108 61568 60848 59103", "SPELL_CAST_SUCCESS 60851 34322 59116 59106 59103 59107 61462", "SPELL_AURA_APPLIED 19134 59116")

local warnPoison = mod:NewSpellAnnounce(59108, 2)
local warnWeb = mod:NewTargetAnnounce(59106, 3)
local warnCrash = mod:NewTargetAnnounce(60848, 4)
local warnCloud = mod:NewSpellAnnounce(59116, 3)
local warnTrample = mod:NewSpellAnnounce(59107, 3)
local warnFear = mod:NewSpellAnnounce(19134, 2)
local warnScream = mod:NewSpellAnnounce(34322, 2)
local warnNova = mod:NewSpellAnnounce(60851, 3)
local interruptPillar = mod:NewSpecialWarningInterrupt(61568, "HasInterrupt", nil, nil, 1, 2)
local interruptSickle = mod:NewSpecialWarningInterrupt(59103, "HasInterrupt", nil, nil, 1, 2)
local moveCloud = mod:NewSpecialWarningMove(59116, nil, nil, nil, 1, 8)
local moveCrash = mod:NewSpecialWarningDodge(60848, nil, nil, nil, 1, 2)
local nearCrash = mod:NewSpecialWarningClose(60848, nil, nil, nil, 1, 2)
local yellCrash = mod:NewYell(60848)

function mod:CrashTarget(name)
	if not name or not self:AntiSpam(2, name) then return end
	if name == UnitName("player") then
		moveCrash:Show()
		moveCrash:Play("watchstep")
		yellCrash:Yell()
	elseif self:CheckNearby(5, name) then
		nearCrash:Show(name)
		nearCrash:Play("watchstep")
	else
		warnCrash:Show(name)
	end
end

function mod:SPELL_CAST_START(args)
	local spell = args.spellId
	if not self:TrashCast(args, spell == 59103) then return end
	if spell == 59108 then
		warnPoison:Show()
	elseif spell == 61568 then
		P.Interrupt(self, args, interruptPillar)
	elseif spell == 59103 then
		P.Interrupt(self, args, interruptSickle)
	elseif spell == 60848 then
		self:BossTargetScanner(args.sourceGUID, "CrashTarget", 0.1, 12, nil, nil, nil, nil, nil, true)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self:TrashCast(args) then return end
	local spell = args.spellId
	if spell == 60851 then
		warnNova:Show()
	elseif spell == 34322 then
		warnScream:Show()
	elseif spell == 59116 then
		warnCloud:Show()
	elseif spell == 59106 then
		warnWeb:Show(args.destName)
	elseif spell == 59107 then
		warnTrample:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 19134 and self:AntiSpam(1, "fear") and self:TrashCast(args) then
		warnFear:Show()
	elseif args.spellId == 59116 and args:IsPlayer() and self:TrashCast(args, true) then
		moveCloud:Show()
		moveCloud:Play("watchfeet")
	end
end
