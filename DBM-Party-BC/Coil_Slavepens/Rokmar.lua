local _, BC = ...
local mod = BC.New("571", 4, 17991)
mod:SetModelOffset(-3, 0, -0.8)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 35008",
	"SPELL_AURA_APPLIED 31956 38801 34970"
)

local WarnFrenzy = mod:NewSpellAnnounce(34970)

local specWarnWound = mod:NewSpecialWarningTarget(38801, "Healer", nil, nil, 1, 7)

local spit = mod:NewCDTimer(16, 35008, nil, nil, nil, 3)
local wound = mod:NewCDTimer(25, 38801, nil, nil, nil, 5)

function mod:OnCombatStart(delay)
	BC.Open(wound, 10, delay)
	BC.Open(spit, 14, delay)
end

function mod:SPELL_CAST_START()
	spit:Start()
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(31956, 38801) then
		wound:Start()
		specWarnWound:Show(args.destName)
		specWarnWound:Play("healfull")
	elseif args.spellId == 34970 then
		WarnFrenzy:Show(args.destName)
	end
end
