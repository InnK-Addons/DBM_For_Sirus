local _, BC = ...
local mod = BC.New("BloodFurnaceTrash", 2)
mod:SetModelID(17414)
mod:RegisterEvents(
	"SPELL_CAST_START 30851 30853 16102",
	"SPELL_CAST_SUCCESS 32784 6726 31900",
	"SPELL_AURA_APPLIED 6726"
)

local start = BC.TrashTimers(mod, {
	[32784] = 20, [6726] = 24, [31900] = 17, [30851] = 10, [16102] = 15
}, {
	[17414] = { [32784] = 5, [6726] = 10 },
	[17398] = { [31900] = 7 },
	[17395] = { [16102] = 15 }
})
local bomb = mod:NewTargetAnnounce(32784, 4)
local move = mod:NewSpecialWarningMoveAway(32784, nil, nil, nil, 1, 2)
local silence = mod:NewTargetAnnounce(6726, 3)
local flames = mod:NewSpellAnnounce(16102, 3)
local summon = mod:NewSpecialWarningInterrupt(30851, "HasInterrupt", nil, nil, 1, 2)

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	if args.spellId == 16102 then
		flames:Show()
		start(16102, args.sourceGUID)
	else
		start(30851, args.sourceGUID)
		if self:CheckInterruptFilter(args.sourceGUID, false, true) then
			summon:Show(args.sourceName)
			summon:Play("kickcast")
		end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(args.spellId, args.sourceGUID)
	if args.spellId == 32784 and args.destName then
		if args:IsPlayer() then
			move:Show()
			move:Play("runout")
		else
			bomb:Show(args.destName)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if self.Options.Enabled and args:IsDestTypePlayer() then silence:Show(args.destName) end
end
