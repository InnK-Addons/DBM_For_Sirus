local _, BC = ...
local mod = BC.New("TrashSethek", 9)
mod:SetModelID(18326)
mod:SetUsedIcons(8)
mod:AddSetIconOption("TotemIcons", 32764, true, 5, {8})
mod:RegisterEvents(
	"SPELL_SUMMON 32764",
	"SPELL_CAST_SUCCESS 35120",
	"SPELL_AURA_APPLIED 35120 35013"
)

local totem = mod:NewSpellAnnounce(32764, 4)
local control = mod:NewTargetAnnounce(35120, 3)
local shrink = mod:NewTargetAnnounce(35013, 2)

function mod:SPELL_SUMMON(args)
	if not self.Options.Enabled then return end
	totem:Show()
	if self.Options.TotemIcons and args.destGUID then
		self:ScanForMobs(args.destGUID, 2, 8, 1, nil, 8, "TotemIcons", false, false, true)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if not self.Options.Enabled or not args.destName then return end
	if args.spellId == 35013 then
		shrink:Show(args.destName)
	elseif self:AntiSpam(1, args.destName) then
		control:Show(args.destName)
	end
end
mod.SPELL_CAST_SUCCESS = mod.SPELL_AURA_APPLIED
