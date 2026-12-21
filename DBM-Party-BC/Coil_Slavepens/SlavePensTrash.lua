local _, BC = ...
local mod = BC.New("SlavePensTrash", 4)
mod:SetModelID(17957)
mod:RegisterEvents(
	"SPELL_CAST_START 31554",
	"SPELL_CAST_SUCCESS 19134",
	"SPELL_AURA_APPLIED 30923 35280"
)

local start = BC.TrashTimers(mod, {
	[19134] = 28, [31554] = 13.2, [35280] = 10
}, {
	[17957] = { [19134] = 15 },
	[17958] = { [31554] = 11 },
	[17960] = { [35280] = 10 }
})
local reflect = mod:NewSpellAnnounce(31554, 2)
local fear = mod:NewSpellAnnounce(19134, 3)
local control = mod:NewTargetAnnounce(30923, 3)

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(31554, args.sourceGUID)
	reflect:Show()
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(19134, args.sourceGUID)
	fear:Show()
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	start(35280, args.sourceGUID)
	control:Show(args.destName)
end
