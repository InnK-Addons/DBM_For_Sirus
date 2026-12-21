local _, Keys = ...
local mod = Keys.New("HoLTrash", 9)
mod:SetModelID(28579)
mod.isTrashModBossFightAllowed = true

Keys.Trash(mod, {
	{59259, 7, 28579},
	{150691, "v11.5-13.5", 28578},
	{312583, 6, 28578},
	{199700, 12, 28582, 29240},
	{199701, 11, 28581},
	{199702, 7, 28584},
	{199561, "v11.7-12.7", 28547},
	{59167, "v9-11.7", 28826},
	{59183, 16, 28583, 28584},
	{59141, 12, 28583, 28584},
	{199094, "v8-12.3", 28835},
	{199729, "v4.5-5.6", 28837},
	{199562, 13, 28837},
	{61579, 12, 28835},
	{61581, 18, 28836},
	{59154, 8, 28920},
	{59155, "v3-5", 28920}
}, "SPELL_CAST_START 59259 59183 150691 199700 199074 199702 199561 59167 199094 199729 59154",
	"SPELL_CAST_SUCCESS 59141 61579 61581 59155 199701 199562 53047",
	"SPELL_AURA_APPLIED 59183 59085 199046 199563 199561 59151 61579 199562 199731 199095", "SPELL_AURA_REFRESH 59085",
	"SPELL_DAMAGE 312583", "SPELL_MISSED 312583",
	"SPELL_AURA_REMOVED 59085 199561 61579", "SPELL_AURA_APPLIED_DOSE 61510 199071 59834 382506")

local warnCleave = mod:NewSpecialWarning("WarnCleave", "-Tank", nil, nil, 1, 2, nil, 312583, 312583)
local warnHeal = mod:NewCastAnnounce(199700, 3, 1.5, nil, "-HasInterrupt")
local interruptHeal = mod:NewSpecialWarningInterrupt(199700, "HasInterrupt", nil, nil, 1, 2)
local interruptBeam = mod:NewSpecialWarningInterrupt(199701, "HasInterrupt", nil, nil, 1, 2)
local interruptWave = mod:NewSpecialWarningInterrupt(150691, "HasInterrupt", nil, nil, 1, 2)
local interruptChain = mod:NewSpecialWarningInterrupt(199074, false, nil, nil, 1, 2)
local interruptLava = mod:NewSpecialWarningInterrupt(199702, "HasInterrupt", nil, nil, 1, 2)
local interruptThunder = mod:NewSpecialWarningInterrupt(59167, "HasInterrupt", nil, nil, 1, 2)
local interruptFork = mod:NewSpecialWarningInterrupt(199094, "HasInterrupt", nil, nil, 1, 2)
local avoidFork = mod:NewSpecialWarningDodge(199094, "Melee", nil, nil, 1, 2)
local interruptFlash = mod:NewSpecialWarningInterrupt(199729, "HasInterrupt", nil, nil, 1, 2)
local interruptFlurry = mod:NewSpecialWarningInterrupt(61581, "HasInterrupt", nil, nil, 1, 2)
local interruptStorm = mod:NewSpecialWarningInterrupt(59154, "HasInterrupt", nil, nil, 1, 2)
local avoidStorm = mod:NewSpecialWarningRun(59154, "Melee", nil, nil, 1, 2)
local defensiveBolt = mod:NewSpecialWarningDefensive(59155, nil, nil, nil, 1, 2)
local purgeRenew = mod:NewSpecialWarningDispel(199731, "MagicDispeller|Tank", nil, nil, 1, 2)
local timerFocus = mod:NewTargetTimer(6, 61579, nil, "Healer", nil, 3)
local timerShout = mod:NewBuffActiveTimer(10, 53047, nil, "Tank|Healer", nil, 5)
local warnShout = mod:NewSpellAnnounce(53047, 3, nil, "Tank|Healer")
local dispels = {
	[199563] = {cid = 28826, warn = mod:NewSpecialWarningDispel(199563, "RemoveMagic", nil, nil, 1, 2)},
	[59151] = {cid = 28835, warn = mod:NewSpecialWarningDispel(59151, "RemoveMagic", nil, nil, 1, 2)},
	[199095] = {cid = 28920, warn = mod:NewSpecialWarningDispel(199095, "RemoveMagic", nil, nil, 1, 2)},
	[199562] = {cid = 28837, warn = mod:NewSpecialWarningDispel(199562, "RemoveMagic", nil, nil, 1, 2)}
}
local timerCyclone = mod:NewTargetTimer(4, 199561, nil, "Healer", nil, 3)
local warnCyclone = mod:NewCastAnnounce(199561, 3, 1.5)

local function stackRule(spell, threshold, cid)
	return {
		cid = cid,
		threshold = threshold,
		personal = mod:NewSpecialWarningStack(spell, nil, threshold, nil, nil, 1, 2),
		group = mod:NewStackAnnounce(spell, 2, nil, "Healer")
	}
end

local stacks = {
	[61510] = stackRule(61510, 5, 28585),
	[199071] = stackRule(199071, 3, 28584),
	[59834] = stackRule(59834, 5, 28825),
	[382506] = {
		threshold = 3,
		personal = mod:NewSpecialWarning("WarnGrievous", nil, nil, nil, 1, 2, nil, 382506, 382506),
		group = mod:NewStackAnnounce(382506, 2, nil, "Healer")
	}
}

local stopWeld = mod:NewSpecialWarningStopMove(59085, nil, nil, nil, 1, 2)
local timerWeld = mod:NewBuffFadesTimer(10, 59085)
local soothe = mod:NewSpecialWarningDispel(199046, "RemoveEnrage", nil, nil, 1, 2)
local warnWeapon = mod:NewTargetAnnounce(59259, 3)
local warnFocus = mod:NewTargetAnnounce(61579, 3)
local warnBolt = mod:NewTargetAnnounce(59155, 3)
local warnFlurry = mod:NewSpellAnnounce(61581, 4)
local weaponYou = mod:NewSpecialWarningYou(59259, nil, nil, nil, 1, 2)
local avoidFlurry = mod:NewSpecialWarningRun(61581, "Melee", nil, nil, 1, 2)
local dispel = mod:NewSpecialWarningDispel(59183, "RemoveMagic|MagicDispeller|Tank", nil, 2, 1, 2)

local function interruptOrAvoid(args, interrupt, avoid, voice)
	if mod.Options[interrupt.option] and Keys.Interrupt(mod, args, interrupt) then return end
	if mod:AntiSpam(1, args.spellId) then
		avoid:Show()
		avoid:Play(voice)
	end
end

function mod:WeaponTarget(name)
	if name == UnitName("player") then
		weaponYou:Show()
		weaponYou:Play("targetyou")
	elseif name then
		warnWeapon:Show(name)
	end
end

function mod:SPELL_DAMAGE(sourceGUID, _, _, _, _, _, spellId)
	local timer = self:TrashTimer(sourceGUID, spellId)
	if not timer or timer:GetRemaining(sourceGUID) > 5 then return end
	timer:Start(nil, sourceGUID)
	if self:AntiSpam(20, spellId) then
		warnCleave:Show()
		warnCleave:Play("watchstep")
	end
end

mod.SPELL_MISSED = mod.SPELL_DAMAGE

function mod:SPELL_CAST_START(args)
	local spell = args.spellId
	if spell == 59259 then
		if self:TrashCast(args) then
			self:BossTargetScanner(args.sourceGUID, "WeaponTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
		end
	elseif spell == 59183 then
		self:TrashCast(args)
	elseif spell == 199700 and self:TrashCast(args, false, args:GetSrcCreatureID() == 29240 and 6 or nil) then
		if self:AntiSpam(1, spell) then warnHeal:Show() end
		Keys.Interrupt(self, args, interruptHeal)
	elseif spell == 150691 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptWave)
	elseif spell == 199702 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptLava)
	elseif spell == 59167 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptThunder)
	elseif spell == 199561 and self:TrashCast(args) and self:AntiSpam(1, spell) then
		warnCyclone:Show()
	elseif spell == 199729 and self:TrashCast(args) then
		Keys.Interrupt(self, args, interruptFlash)
	elseif spell == 199094 and self:TrashCast(args) then
		interruptOrAvoid(args, interruptFork, avoidFork, "frontal")
	elseif spell == 59154 and self:TrashCast(args) then
		interruptOrAvoid(args, interruptStorm, avoidStorm, "runout")
	elseif spell == 199074 and self.Options.Enabled then
		local cid = args:GetSrcCreatureID()
		if cid == 28582 or cid == 28547 then Keys.Interrupt(self, args, interruptChain) end
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self.Options.Enabled then return end
	if args.spellId == 53047 then
		if args:GetSrcCreatureID() == 28837 and self:AntiSpam(1, 53047) then
			warnShout:Show()
			timerShout:Start()
		end
		return
	end
	if not self:TrashCast(args) then return end
	if args.spellId == 199701 then
		Keys.Interrupt(self, args, interruptBeam)
	elseif args.spellId == 59155 then
		if args:IsPlayer() and self.Options.SpecWarn59155defensive then
			if self:AntiSpam(5, 59155) then
				defensiveBolt:Show()
				defensiveBolt:Play("defensive")
			end
		elseif self:AntiSpam(6, "boltTarget") then
			warnBolt:Show(args.destName)
		end
	elseif args.spellId == 61581 then
		if self.Options.SpecWarn61581interrupt and Keys.Interrupt(self, args, interruptFlurry) then return end
		if not self:AntiSpam(1, 61581) then return end
		if self.Options.SpecWarn61581run then
			avoidFlurry:Show()
			avoidFlurry:Play("runout")
		else
			warnFlurry:Show()
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled then return end
	if args.spellId == 59183 then
		if not self:TrashCast(args, true) then return end
		if args:IsDestTypePlayer() and self:CheckDispelFilter("magic") then
			dispel:Show(args.destName)
			dispel:Play("helpdispel")
		elseif args:GetDestCreatureID() == 28584 and (self:IsMagicDispeller() or IsSpellKnown(47488)) and self:AntiSpam(1, 59183) then
			dispel:Show(args.destName)
			dispel:Play("dispelboss")
		end
	elseif args.spellId == 59085 and args:IsPlayer() then
		local cid = args:GetSrcCreatureID()
		if cid ~= 28581 and cid ~= 29240 then return end
		timerWeld:Start()
		if self:AntiSpam(2, 59085) then
			stopWeld:Show()
			stopWeld:Play("dontmove")
		end
	elseif dispels[args.spellId] then
		local rule = dispels[args.spellId]
		if args:GetSrcCreatureID() ~= rule.cid or not args:IsDestTypePlayer() then return end
		if self:CheckDispelFilter("magic") and self:AntiSpam(1, args.spellId) then
			rule.warn:Show(args.destName)
			rule.warn:Play("helpdispel")
		end
	elseif args.spellId == 199731 and args:GetSrcCreatureID() == 28837 and not args:IsDestTypePlayer() then
		if (self:IsMagicDispeller() or IsSpellKnown(47488)) and self:AntiSpam(1, 199731) then
			purgeRenew:Show(args.destName)
			purgeRenew:Play("dispelboss")
		end
	elseif args.spellId == 61579 and args:IsDestTypePlayer() and self:TrashCast(args, true) then
		warnFocus:Show(args.destName)
		timerFocus:Start(args.destName)
	elseif args.spellId == 199561 and args:IsDestTypePlayer() and self:TrashCast(args, true) then
		timerCyclone:Start(args.destName)
	elseif args.spellId == 199046 and args:GetDestCreatureID() == 28579 then
		soothe:Show(args.destName)
		soothe:Play("enrage")
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED

function mod:SPELL_AURA_APPLIED_DOSE(args)
	if not self.Options.Enabled or not args:IsDestTypePlayer() then return end
	local rule, amount = stacks[args.spellId], args.amount or 0
	if amount < rule.threshold or (rule.cid and args:GetSrcCreatureID() ~= rule.cid) then return end
	if args:IsPlayer() then
		if self:AntiSpam(6, args.spellId) then
			rule.personal:Show(amount)
			rule.personal:Play("stackhigh")
		end
	elseif amount % rule.threshold == 0 then
		rule.group:Show(args.destName, amount)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 59085 and args:IsPlayer() then
		timerWeld:Stop()
	elseif args.spellId == 199561 and args.destName then
		timerCyclone:Stop(args.destName)
	elseif args.spellId == 61579 and args.destName then
		timerFocus:Stop(args.destName)
	end
end
