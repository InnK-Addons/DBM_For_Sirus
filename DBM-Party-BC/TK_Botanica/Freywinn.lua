local _, BC = ...
local mod = BC.New("559", 14, 17975)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 34759 34761 34762 34763",
	"SPELL_CAST_SUCCESS 34557",
	"SPELL_AURA_APPLIED 34752 34551",
	"SPELL_AURA_REMOVED 34551"
)

local seeds = mod:NewCDTimer(30, 34759, nil, nil, nil, 1)
local tree = mod:NewCDTimer(30, 34551, nil, nil, nil, 6)
local form = mod:NewBuffActiveTimer(45, 34551, nil, nil, nil, 6)
local warnForm = mod:NewSpellAnnounce(34551, 2)
local dispel = mod:NewSpecialWarningDispel(34752, "RemoveMagic", nil, nil, 1, 2)
local adds = mod:NewSpecialWarningAdds(34557, "-Healer", nil, nil, 1, 2)

function mod:OnCombatStart(delay)
	BC.Open(tree, 30, delay)
	BC.Open(seeds, 30, delay)
end

function mod:SPELL_CAST_START()
	seeds:Start()
end

function mod:SPELL_CAST_SUCCESS()
	adds:Show()
	adds:Play("killmob")
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 34551 then
		warnForm:Show()
		seeds:Stop()
		tree:Stop()
		form:Start()
	elseif self:CheckDispelFilter("magic") then
		dispel:Show(args.destName)
		dispel:Play("dispelnow")
	end
end

function mod:SPELL_AURA_REMOVED()
	form:Stop()
	tree:Start()
	seeds:Start()
end
