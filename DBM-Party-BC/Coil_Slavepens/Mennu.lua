local _, BC = ...
local mod = BC.New("570", 4, 17941)
mod:SetModelOffset(-0.4, 0, -0.3)
mod:RegisterEventsInCombat(
	"SPELL_SUMMON 31991 31985 34980 31981 31983",
	"SPELL_CAST_SUCCESS 31991 31985 34980 31981 31983 35010",
	"SPELL_DAMAGE 35010"
)

local skin = mod:NewSpellAnnounce(31985, 2)
local heal = mod:NewSpellAnnounce(34980, 3)
local nova = mod:NewSpecialWarningMove(31991, false, nil, nil, 1, 2)
local lightning = mod:NewCDTimer(7, 35010, nil, nil, nil, 3)
local totem = mod:NewCDTimer(10, 31985, nil, nil, nil, 1)

function mod:OnCombatStart(delay)
	BC.Open(lightning, 8, delay)
	BC.Open(totem, 20, delay)
end

function mod:SPELL_DAMAGE(sourceGUID)
	if self:GetCIDFromGUID(sourceGUID) == 17941 and self:AntiSpam(2, 1) then lightning:Start() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 35010 then
		self:SPELL_DAMAGE(args.sourceGUID)
	elseif self:AntiSpam(1, args.spellId) then
		totem:Start()
		if args.spellId == 31991 then
			nova:Show()
			nova:Play("runaway")
		elseif args.spellId == 31985 then
			skin:Show()
		elseif args.spellId == 34980 then
			heal:Show()
		end
	end
end
mod.SPELL_SUMMON = mod.SPELL_CAST_SUCCESS
