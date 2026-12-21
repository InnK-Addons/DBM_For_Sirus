local _, BC = ...
local mod = BC.New("560", 14, 17978)
mod:RegisterEventsInCombat(
	"SPELL_DAMAGE 34660 39131",
	"SPELL_MISSED 34660 39131",
	"SPELL_PERIODIC_DAMAGE 34660 39131",
	"SPELL_PERIODIC_MISSED 34660 39131",
	"SPELL_AURA_APPLIED 34661 34670 39131 34659",
	"SPELL_AURA_REMOVED 34661 34670"
)

local warnSacrifice = mod:NewTargetNoFilterAnnounce(34661, 2)
local warnEnrage = mod:NewSpellAnnounce(34670, 2, nil, "Healer|Tank")

local specWarnGTFO = mod:NewSpecialWarningGTFO(34660, nil, nil, nil, 1, 8)

local timerSacrifice = mod:NewTargetTimer(8, 34661, nil, nil, nil, 3)
local timerFrenzy = mod:NewBuffActiveTimer(10, 34670, nil, "Healer|Tank")

local hellfire = mod:NewCDTimer(18, 39131, nil, nil, nil, 3)
local run = mod:NewSpecialWarningRun(39131, "Melee", nil, nil, 4, 2)

function mod:OnCombatStart(delay)
	BC.Open(hellfire, 18, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39131, 34659) then
		hellfire:Start()
		run:Show()
		run:Play("justrun")
	elseif args.spellId == 34661 then
		warnSacrifice:Show(args.destName)
		timerSacrifice:Start(nil, args.destName)
	elseif args.spellId == 34670 then
		warnEnrage:Show(args.destName)
		timerFrenzy:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 34661 then
		timerSacrifice:Stop(args.destName)
	elseif args.spellId == 34670 then
		timerFrenzy:Stop(args.destName)
	end
end

do
	local player = UnitGUID("player")

	function mod:SPELL_DAMAGE(_, _, _, destGUID, _, _, spellId, spellName)
		if (spellId == 34660 or spellId == 39131) and destGUID == player and self:AntiSpam(4, 1) then
			specWarnGTFO:Show(spellName)
			specWarnGTFO:Play("watchfeet")
		end
	end
	mod.SPELL_MISSED = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_DAMAGE = mod.SPELL_DAMAGE
	mod.SPELL_PERIODIC_MISSED = mod.SPELL_DAMAGE
end
