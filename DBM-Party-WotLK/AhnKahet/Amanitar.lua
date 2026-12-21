local _, P = ...
local mod = P.New("Amanitar", 1, 30258)
mod:RegisterCombat("combat")
mod.statTypes = "heroic,mythic"

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 57055 57088",
	"SPELL_AURA_APPLIED 57095"
)

local warningMini = mod:NewSpellAnnounce(57055, 3)

local timerMiniCD = mod:NewCDTimer(30, 57055, nil, nil, nil, 2)

local warningPoison = mod:NewSpellAnnounce(57088, 2)
local warningRoots = mod:NewTargetAnnounce(57095, 2)
local dispelRoots = mod:NewSpecialWarningDispel(57095, "RemoveMagic", nil, nil, 1, 2)
local timerPoison = mod:NewCDTimer(16, 57088)
local timerRoots = mod:NewCDTimer(10, 57095)

function mod:OnCombatStart(delay)
	P.Open(timerMiniCD, 17, delay)
	P.Open(timerPoison, 10, delay)
	P.Open(timerRoots, 8, delay)
end

function mod:SPELL_AURA_APPLIED(args)
	timerRoots:Start()
	if self.Options.SpecWarn57095dispel and self:CheckDispelFilter("magic") then
		dispelRoots:Show(args.destName)
		dispelRoots:Play("helpdispel")
	else
		warningRoots:Show(args.destName)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 57055 then
		warningMini:Show()
		timerMiniCD:Start()
	else
		warningPoison:Show()
		timerPoison:Start()
	end
end
