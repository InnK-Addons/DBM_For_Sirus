local _, Keys = ...
local mod = Keys.New("Broggok", 10, 17380)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199036",
	"SPELL_CAST_SUCCESS 30916 30913",
	"SPELL_AURA_APPLIED 199036 30917 38459",
	"SPELL_AURA_APPLIED_DOSE 199036"
)

local barrageCD = mod:NewCDTimer("v7-8", 199036, nil, nil, nil, 4)
local interrupt = mod:NewSpecialWarningInterrupt(199036, "HasInterrupt", nil, nil, 1, 2)
local dispelBarrage = mod:NewSpecialWarningDispel(199036, "RemovePoison", nil, nil, 1, 2)
local dispelBolt = mod:NewSpecialWarningDispel(30917, "RemovePoison", nil, nil, 1, 2)
local cloud = mod:NewSpecialWarningMove(30916, nil, nil, nil, 1, 2)
local spray = mod:NewSpellAnnounce(30913, 2)

function mod:OnCombatStart(delay)
	Keys.Open(barrageCD, 4, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17380 then return end
	barrageCD:Start()
	Keys.Interrupt(self, args, interrupt)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 17380 then return end
	if args.spellId == 30916 then
		cloud:Show()
		cloud:Play("watchfeet")
	else
		spray:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() == 17380 and args:IsDestTypePlayer() and self:CheckDispelFilter("poison") and self:AntiSpam(2, args.spellId) then
		local dispel = args.spellId == 199036 and dispelBarrage or dispelBolt
		dispel:Show(args.destName)
		dispel:Play("helpdispel")
	end
end

mod.SPELL_AURA_APPLIED_DOSE = mod.SPELL_AURA_APPLIED
