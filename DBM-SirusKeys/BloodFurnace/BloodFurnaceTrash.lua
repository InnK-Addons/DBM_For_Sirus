local _, Keys = ...
local mod = Keys.New("BloodFurnaceTrash", 10)
mod:SetModelID(17414)
mod.isTrashModBossFightAllowed = true

Keys.Trash(mod, {
	{150691, "v11-15", 17398}
}, "SPELL_CAST_START 150691 199048 16102 199706 199707 30851 30853 199724 32863",
	"SPELL_CREATE 199756 32784 30846",
	"SPELL_CAST_SUCCESS 32784 30846 31900",
	"SPELL_AURA_APPLIED 199703 6726 199724 32863")

local interruptWave = mod:NewSpecialWarningInterrupt(150691, "HasInterrupt", nil, nil, 1, 2)
local stomp = mod:NewSpellAnnounce(31900, 3)
local flames = mod:NewSpecialWarningDodge(199048, nil, nil, nil, 2, 2)
local interrupts = {
	[199706] = mod:NewSpecialWarningInterrupt(199706, "HasInterrupt", nil, nil, 1, 2),
	[199707] = mod:NewSpecialWarningInterrupt(199707, "HasInterrupt", nil, nil, 1, 2),
	[199724] = mod:NewSpecialWarningInterrupt(199724, "HasInterrupt", nil, nil, 1, 2)
}
local seed = mod:NewSpecialWarningMoveAway(199724, nil, nil, nil, 1, 2)
local warnSeed = mod:NewTargetAnnounce(199724, 3)
local silence = mod:NewTargetAnnounce(199703, 3)
local mine = mod:NewSpecialWarning("WarnMine", nil, nil, nil, 2, 2, nil, 199756, 199756)
local arming = mod:NewTimer(4.2, "TimerMine", 199756, nil, nil, 3)

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled then return end
	local id, source = args.spellId, args:GetSrcCreatureID()
	if id == 150691 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptWave)
	elseif source == 17395 then
		if id == 199048 or id == 16102 then
			if self:AntiSpam(2, 199048) then
				flames:Show()
				flames:Play("watchstep")
			end
		else
			local warn = interrupts[id == 30851 and 199706 or id == 30853 and 199707 or id]
			if warn then Keys.Interrupt(self, args, warn) end
		end
	elseif source == 17371 and (id == 199724 or id == 32863) then
		Keys.Interrupt(self, args, interrupts[199724])
	end
end

function mod:SPELL_CREATE(args)
	if not self.Options.Enabled or args:GetSrcCreatureID() ~= 17414 or arming:IsStarted(args.sourceGUID) then return end
	arming:Start(nil, args.sourceGUID)
	if self:AntiSpam(2, 199756) then
		mine:Show()
		mine:Play("watchfeet")
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 31900 then
		if self.Options.Enabled and args:GetSrcCreatureID() == 17398 then stomp:Show() end
	else
		self:SPELL_CREATE(args)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	if args:IsSpellID(199703, 6726) and args:GetSrcCreatureID() == 17414 then
		silence:Show(args.destName)
	elseif args:IsSpellID(199724, 32863) and args:GetSrcCreatureID() == 17371 then
		if args:IsPlayer() then
			seed:Show()
			seed:Play("runout")
		else
			warnSeed:Show(args.destName)
		end
	end
end
