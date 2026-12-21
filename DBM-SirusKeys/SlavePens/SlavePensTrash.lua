local _, Keys = ...
local mod = Keys.New("SlavePensTrash", 6)
mod:SetModelID(17958)
mod.isTrashModBossFightAllowed = true

Keys.Trash(mod, {
	{31554, "v13-14", 17958, 81147},
	{150691, 11.5, 17958, 81147},
	{33787, 18, 17962},
	{199715, "v19-25", 17940},
	{199714, "v17-19.2", 17938},
	{199728, 15, 21126},
	{199729, "v4.5-15", 21126},
	{199469, "v15.8-18.2", 21128},
	{199062, 10, 17817},
	{199479, "v10-13", 92305}
}, "SPELL_CAST_START 31554 150691 33787 199019 199714 199728 199729 199469",
	"SPELL_CAST_SUCCESS 199715 199062 199479 199478 19134",
	"SPELL_AURA_APPLIED 199715 199714 199469 199062 199727 199046 8269 199467 30923 35280",
	"SPELL_AURA_APPLIED_DOSE 199019 199040 199472 199480 31551 37667")

local reflect = mod:NewSpecialWarningReflect(31554, "CasterDps", nil, nil, 1, 2)
local wave = mod:NewSpecialWarningDodge(150691, "Melee", nil, nil, 1, 2)
local rain = mod:NewSpecialWarningMove(199715, nil, nil, nil, 1, 2)
local nova = mod:NewCastAnnounce(199728, 3)
local horror = mod:NewCastAnnounce(199469, 3)
local grip = mod:NewTargetAnnounce(199478, 2, nil, "Healer")
local stun = mod:NewTargetAnnounce(199467, 2, nil, "Healer")
local shield = mod:NewSpecialWarningDispel(199727, "MagicDispeller", nil, nil, 1, 2)
local fear = mod:NewSpellAnnounce(19134, 3)
local control = mod:NewTargetAnnounce(30923, 3)

local interrupts = {
	[199715] = mod:NewSpecialWarningInterrupt(199715, "HasInterrupt", nil, nil, 1, 2),
	[199019] = mod:NewSpecialWarningInterrupt(199019, false, nil, nil, 1, 2),
	[199714] = mod:NewSpecialWarningInterrupt(199714, "HasInterrupt", nil, nil, 1, 2),
	[199729] = mod:NewSpecialWarningInterrupt(199729, "HasInterrupt", nil, nil, 1, 2)
}

local dispels = {
	[199062] = {cid = 17817, kind = "disease", warn = mod:NewSpecialWarningDispel(199062, "RemoveDisease", nil, nil, 1, 2)},
	[199469] = {cid = 21128, kind = "magic", warn = mod:NewSpecialWarningDispel(199469, "RemoveMagic", nil, nil, 1, 2)},
	[199714] = {cid = 17938, kind = "magic", warn = mod:NewSpecialWarningDispel(199714, "RemoveMagic", nil, nil, 1, 2)}
}

local enrages = {
	[199046] = {cid = 17816, warn = mod:NewSpecialWarningDispel(199046, "RemoveEnrage", nil, nil, 1, 2)},
	[8269] = {cid = 17962, warn = mod:NewSpecialWarningDispel(8269, "RemoveEnrage", nil, nil, 1, 2)}
}

local function stackRule(spell, creature, threshold)
	return {
		cid = creature,
		threshold = threshold,
		personal = mod:NewSpecialWarningStack(spell, nil, threshold, nil, nil, 1, 2),
		group = mod:NewStackAnnounce(spell, 2, nil, "Healer")
	}
end

local stacks = {
	[199019] = stackRule(199019, 17940, 3),
	[199040] = stackRule(199040, 21127, 5),
	[199472] = stackRule(199472, 17817, 3),
	[199480] = stackRule(199480, 92305, 3),
	[31551] = stackRule(31551, 17816, 3),
	[37667] = stackRule(37667, 17938, 3)
}

function mod:SPELL_CAST_START(args)
	if not self.Options.Enabled then return end
	local id, cid = args.spellId, args:GetSrcCreatureID()
	if id == 199019 then
		if cid == 17940 and self.Options[interrupts[id].option] and self:AntiSpam(3, id) then
			Keys.Interrupt(self, args, interrupts[id])
		end
		return
	end
	if not self:TrashCast(args, false, id == 150691 and cid == 81147 and "v15.5-16.5" or nil) then return end
	if id == 31554 then
		if cid == 17958 then
			local firstWave = self:TrashTimer(args.sourceGUID, 150691)
			if not firstWave:IsStarted(args.sourceGUID) then firstWave:Start(10, args.sourceGUID) end
		end
		if self:AntiSpam(2, id) then
			reflect:Show(args.sourceName)
			reflect:Play("stopattack")
		end
	elseif id == 150691 and self:AntiSpam(2, id) then
		wave:Show()
		wave:Play("frontal")
	elseif interrupts[id] then
		Keys.Interrupt(self, args, interrupts[id])
	elseif id == 199728 and self:AntiSpam(2, id) then
		nova:Show()
	elseif id == 199469 and self:AntiSpam(2, id) then
		horror:Show()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled then return end
	local id = args.spellId
	if id == 199478 and args:GetSrcCreatureID() == 92304 and args:IsDestTypePlayer() then
		grip:Show(args.destName)
	elseif id == 19134 and args:GetSrcCreatureID() == 17957 and self:AntiSpam(2, id) then
		fear:Show()
	elseif self:TrashCast(args) and id == 199715 then
		Keys.Interrupt(self, args, interrupts[id])
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled then return end
	local id, cid = args.spellId, args:GetSrcCreatureID()
	local dispel, enrage = dispels[id], enrages[id]
	if id == 199715 and cid == 17940 and args:IsPlayer() and self:AntiSpam(2, id) then
		rain:Show()
		rain:Play("watchfeet")
	elseif dispel and cid == dispel.cid and args:IsDestTypePlayer() and self:CheckDispelFilter(dispel.kind) and self:AntiSpam(2, id) then
		dispel.warn:Show(args.destName)
		dispel.warn:Play("helpdispel")
	elseif enrage and args:GetDestCreatureID() == enrage.cid and self:AntiSpam(2, id) then
		enrage.warn:Show(args.destName)
		enrage.warn:Play("enrage")
	elseif id == 199727 and cid == 21126 and not args:IsDestTypePlayer() and self:AntiSpam(2, id) then
		shield:Show(args.destName)
		shield:Play("dispelboss")
	elseif id == 199467 and cid == 21127 and args:IsDestTypePlayer() and self:AntiSpam(2, id) then
		stun:Show(args.destName)
	elseif (id == 30923 or id == 35280) and cid == 17960 and args:IsDestTypePlayer() then
		control:Show(args.destName)
	end
end

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	local rule, count = stacks[args.spellId], args.amount or 0
	if not rule or args:GetSrcCreatureID() ~= rule.cid or count % rule.threshold ~= 0 or count == 0 then return end
	if args:IsPlayer() then
		rule.personal:Show(count)
		rule.personal:Play("stackhigh")
	elseif self:AntiSpam(2, args.spellId) then
		rule.group:Show(args.destName, count)
	end
end
