local _, P = ...
local mod = P.New("HoLTrash", 6)
mod:SetModelID(28579)
mod.isTrashModBossFightAllowed = true

P.Trash(mod, {
	{59259, 15, 28579},
	{59183, 18, 28583, 28584},
	{59141, 12, 28583, 28584},
	{61579, 16, 28835},
	{61581, 28, 28836},
	{59155, 10, 28920}
}, "SPELL_CAST_START 59259 59183", "SPELL_CAST_SUCCESS 59141 61579 61581 59155", "SPELL_AURA_APPLIED 59183", "SPELL_AURA_REFRESH 59183")

local warnWeapon = mod:NewTargetAnnounce(59259, 3)
local warnFocus = mod:NewTargetAnnounce(61579, 3)
local warnBolt = mod:NewTargetAnnounce(59155, 3)
local warnFlurry = mod:NewSpellAnnounce(61581, 4)
local weaponYou = mod:NewSpecialWarningYou(59259, nil, nil, nil, 1, 2)
local avoidFlurry = mod:NewSpecialWarningRun(61581, "Melee", nil, nil, 1, 2)
local dispel = mod:NewSpecialWarningDispel(59183, "RemoveMagic", nil, nil, 1, 2)

function mod:WeaponTarget(name)
	if name == UnitName("player") then
		weaponYou:Show()
		weaponYou:Play("targetyou")
	elseif name then
		warnWeapon:Show(name)
	end
end

function mod:SPELL_CAST_START(args)
	if self:TrashCast(args) and args.spellId == 59259 then
		self:BossTargetScanner(args.sourceGUID, "WeaponTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if not self:TrashCast(args) then return end
	if args.spellId == 61579 then
		warnFocus:Show(args.destName)
	elseif args.spellId == 59155 then
		warnBolt:Show(args.destName)
	elseif args.spellId == 61581 then
		if self.Options.SpecWarn61581run then
			avoidFlurry:Show()
			avoidFlurry:Play("runout")
		else
			warnFlurry:Show()
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if self:TrashCast(args, true) and args:IsDestTypePlayer() and self:CheckDispelFilter("magic") then
		dispel:Show(args.destName)
		dispel:Play("helpdispel")
	end
end

mod.SPELL_AURA_REFRESH = mod.SPELL_AURA_APPLIED
