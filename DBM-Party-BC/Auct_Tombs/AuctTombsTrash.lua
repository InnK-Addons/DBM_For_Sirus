local _, BC = ...
local mod = BC.New("AuctTombsTrash", 8)
mod:SetModelID(18313)
mod:RegisterEvents(
	"SPELL_AURA_APPLIED 34925 13323 34940 34922",
	"SPELL_CAST_START 34945 15785 34931 13323 34934",
	"SPELL_CAST_SUCCESS 32353 38065 34322 37669 38064 34940 32316",
	"SPELL_SUMMON 32316"
)

local start = BC.TrashTimers(mod, {
	[32353] = 15, [38065] = 18, [34322] = 20, [37669] = 15,
	[38064] = 11, [34940] = 12, [32316] = 15, [34934] = 10
}, {
	[18313] = { [32353] = 15 },
	[19307] = { [38065] = 9, [34322] = 15 },
	[18317] = { [37669] = 7 },
	[18315] = { [38064] = 6 },
	[18314] = { [34940] = 7 },
	[18312] = { [32316] = 15 }
})
local curse = mod:NewTargetNoFilterAnnounce(34925, 2)
local polymorph = mod:NewTargetAnnounce(13323, 3)
local gouge = mod:NewTargetAnnounce(34940, 2)
local shadows = mod:NewSpecialWarningDispel(34922, "RemoveMagic", nil, nil, 1, 2)
local dispel = mod:NewSpecialWarningDispel(13323, "RemoveMagic", nil, nil, 1, 2)
local fiend = mod:NewSpellAnnounce(32353, 3)
local wraith = mod:NewSpellAnnounce(32316, 3)
local fear = mod:NewSpellAnnounce(34322, 3)
local coil = mod:NewTargetAnnounce(38065, 2)
local burn = mod:NewSpecialWarningInterrupt(15785, "HasInterrupt", nil, nil, 1, 2)
local interrupts = {
	[34945] = mod:NewSpecialWarningInterrupt(34945, "HasInterrupt", nil, nil, 1, 2),
	[15785] = burn,
	[34931] = burn,
	[13323] = mod:NewSpecialWarningInterrupt(13323, "HasInterrupt", nil, nil, 1, 2),
	[34934] = mod:NewSpecialWarningInterrupt(34934, "HasInterrupt", nil, nil, 1, 2)
}

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	if args.spellId == 34925 then
		curse:Show(args.destName)
	elseif args.spellId == 34940 then
		gouge:Show(args.destName)
	else
		if args.spellId == 13323 then polymorph:Show(args.destName) end
		if self:CheckDispelFilter("magic") then
			local warning = args.spellId == 13323 and dispel or shadows
			warning:Show(args.destName)
			warning:Play("dispelnow")
		end
	end
end

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	if args.spellId == 34934 then start(34934, args.sourceGUID) end
	if self:CheckInterruptFilter(args.sourceGUID, false, true) then
		local warning = interrupts[args.spellId]
		warning:Show(args.sourceName)
		warning:Play("kickcast")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled or not DBM:IsNonPlayableGUID(args.sourceGUID) then return end
	start(args.spellId, args.sourceGUID)
	if args.spellId == 32353 then
		fiend:Show()
	elseif args.spellId == 32316 then
		wraith:Show()
	elseif args.spellId == 34322 then
		fear:Show()
	elseif args.spellId == 38065 and args.destName then
		coil:Show(args.destName)
	end
end

function mod:SPELL_SUMMON(args)
	if self.Options.Enabled then start(34934, args.destGUID, 5) end
end
