local _, Keys = ...
local mod = Keys.New("571", 6, 17991)
mod:SetModelOffset(-3, 0, -0.8)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 35008 199060",
	"SPELL_AURA_APPLIED 199059 199060 199058"
)

local spitCD = mod:NewCDTimer("v7.5-8.5", 35008, nil, nil, nil, 2)
local mossCD = mod:NewCDTimer("v11-11.7", 199060, nil, nil, nil, 3)
local woundCD = mod:NewCDTimer("v10-11.7", 199059, nil, "Tank|Healer", nil, 5)
local moss = mod:NewSpecialWarning("WarnMoss", "RemoveMagic", nil, nil, 1, 2, nil, 199060, 199060)
local wound = mod:NewSpecialWarningTarget(199059, "Healer", nil, nil, 1, 2)
local woundYou = mod:NewSpecialWarningYou(199059, "-Healer", nil, nil, 1, 2)
local frenzy = mod:NewSpellAnnounce(199058, 4)

function mod:OnCombatStart(delay)
	Keys.Open(spitCD, 5, delay)
	Keys.Open(woundCD, 9, delay)
	Keys.Open(mossCD, 9, delay)
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() ~= 17991 then return end
	if args.spellId == 35008 then
		spitCD:Start()
	elseif args.spellId == 199060 then
		mossCD:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 17991 then return end
	if args.spellId == 199058 then
		if args:GetDestCreatureID() == 17991 then frenzy:Show() end
	elseif args:IsDestTypePlayer() then
		if args.spellId == 199059 then
			woundCD:Start()
			if args:IsPlayer() and self.Options.SpecWarn199059you then
				woundYou:Show()
				woundYou:Play("defensive")
			else
				wound:Show(args.destName)
				wound:Play("healfull")
			end
		elseif args.spellId == 199060 and self:AntiSpam(2, 199060) and self:CheckDispelFilter("magic") then
			moss:Show()
			moss:Play("helpdispel")
		end
	end
end
