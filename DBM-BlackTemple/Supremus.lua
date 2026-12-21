local _, BT = ...
local mod = BT.New("Supremus", 22898)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 322301 322297 322294",
	"SPELL_AURA_APPLIED 322294",
	"SPELL_AURA_APPLIED_DOSE 322294"
)

local warnStack = mod:NewStackAnnounce(322294, 1, nil, "Tank")
local warnTank = mod:NewSpecialWarningSoon(322294, "Tank", nil, nil, 1, 3)
local warnMove = mod:NewSpecialWarningGTFO(322297, "SpellCaster", nil, nil, 4, 8)
local warnKick = mod:NewSpecialWarningInterrupt(322301, "HasInterrupt", nil, nil, 1, 2)
local ignition = mod:NewCDTimer(17, 322301)
local barrage = mod:NewCDTimer(17, 322297, nil, nil, nil, 2, nil, DBM_COMMON_L.DEADLY_ICON)
local mark = mod:NewCDTimer(20, 322292, nil, nil, nil, 2, nil, DBM_COMMON_L.IMPORTANT_ICON)
local strike = mod:NewCDTimer(19, 322294, nil, nil, nil, 2, nil, DBM_COMMON_L.TANK_ICON)
local berserk = mod:NewBerserkTimer(900)

function mod:OnCombatStart(delay)
	BT.Open(berserk, 900, delay)
	BT.Open(ignition, 16, delay)
	BT.Open(barrage, 15, delay)
	BT.Open(mark, 20, delay)
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 322301 then
		ignition:Start()
		warnKick:Show(args.sourceName)
	elseif args.spellId == 322297 and self:AntiSpam(2, 322297) then
		barrage:Start()
		warnMove:Show(args.spellName)
	elseif args.spellId == 322294 then
		warnTank:Cancel()
		warnTank:Schedule(18)
		strike:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	warnStack:Show(args.destName, args.amount or 1)
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
