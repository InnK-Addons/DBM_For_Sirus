local _, BC = ...
local mod = BC.New("549", 15, 20885)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 39013 36144 36175 36142 39016",
	"SPELL_CAST_SUCCESS 36142 36175",
	"SPELL_AURA_APPLIED 39009 36173",
	"SPELL_AURA_REMOVED 39009 36173"
)

local warnGift = mod:NewTargetNoFilterAnnounce(39009, 3, nil, "Healer")

local specwarnWhirlwind = mod:NewSpecialWarningRun(36175, "Melee", nil, nil, 4, 6)
local specwarnHeal = mod:NewSpecialWarningInterrupt(39013, "HasInterrupt", nil, nil, 1, 2)

local timerGift = mod:NewTargetTimer(10, 39009, nil, "Healer", nil, 5, nil, DBM_COMMON_L.HEALER_ICON)

local gift = mod:NewCDTimer(20, 39009, nil, nil, nil, 3)
local whirl = mod:NewCDTimer(20, 36142, nil, nil, nil, 3)
local wave = mod:NewCDTimer(16, 39016, nil, nil, nil, 2)
local heal = mod:NewCDTimer(20, 39013, nil, nil, nil, 4)

function mod:OnCombatStart(delay)
	BC.Open(gift, 3, delay)
	BC.Open(whirl, 8, delay)
	if not self:IsNormal() then BC.Open(wave, 15, delay) end
	BC.Open(heal, 17, delay)
end

function mod:SPELL_CAST_SUCCESS()
	whirl:Start()
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 39016 then
		wave:Start()
	elseif args:IsSpellID(39013, 36144) then
		heal:Start()
	end
	if args:IsSpellID(39013, 36144) and self:CheckInterruptFilter(args.sourceGUID, false, true) then
		specwarnHeal:Show(args.sourceName)
		specwarnHeal:Play("kickcast")
	elseif args:IsSpellID(36175, 36142) then
		specwarnWhirlwind:Show()
		specwarnWhirlwind:Play("whirlwind")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39009, 36173) then
		gift:Start()
		warnGift:Show(args.destName)
		timerGift:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39009, 36173) then
		timerGift:Stop(args.destName)
	end
end
