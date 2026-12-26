local _, Keys = ...
local mod = Keys.New("TheMaker", 10, 17381)
mod:SetUsedIcons(6)
mod:AddSetIconOption("SetIconOnDominateMind", 30923, true, 0, {6})
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 199033",
	"SPELL_CAST_SUCCESS 199033 199035 30925",
	"SPELL_AURA_APPLIED 199033 199035 199471 30923",
	"SPELL_AURA_REMOVED 199033 199471 30923"
)

DBM.MindControl:Register(mod, 30923, 199471)
local dodgeAcid = mod:NewSpecialWarningDodge(199033, nil, nil, nil, 2, 2)
local acidCD = mod:NewCDTimer("v25-30", 199033, nil, nil, nil, 3)
local acidCast = mod:NewCastTimer(5, 199033, nil, nil, nil, 3)
local vial = mod:NewSpellAnnounce(199035, 2)
local dispel = mod:NewSpecialWarningDispel(199035, "RemovePoison", nil, nil, 1, 2)
local warnControl = mod:NewTargetAnnounce(30923, 4)
local control = mod:NewTargetTimer(10, 30923, nil, nil, nil, 3)

function mod:OnCombatStart(delay)
	Keys.Open(acidCD, 5, delay)
end

local function acid()
	if not mod:AntiSpam(6, 199033) then return end
	acidCast:Start()
	acidCD:Start()
	dodgeAcid:Show()
	dodgeAcid:Play("watchstep")
end

function mod:SPELL_CAST_START(args)
	if args:GetSrcCreatureID() == 17381 then acid() end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:GetSrcCreatureID() ~= 17381 then return end
	if args.spellId == 199033 then
		acid()
	else
		vial:Show()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:GetSrcCreatureID() ~= 17381 then return end
	if args.spellId == 199033 then
		acid()
	elseif args.spellId == 199035 then
		if args:IsDestTypePlayer() and self:CheckDispelFilter("poison") and self:AntiSpam(2, 199035) then
			dispel:Show(args.destName)
			dispel:Play("helpdispel")
		end
	elseif args.destName and args:IsDestTypePlayer() then
		warnControl:Show(args.destName)
		control:Start(nil, args.destName)
		if self.Options.SetIconOnDominateMind then self:SetIcon(args.destName, 6, 10) end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args.spellId == 199033 then
		if args:GetDestCreatureID() == 17381 then acidCast:Stop() end
	elseif args.destName and args:IsDestTypePlayer() then
		control:Stop(args.destName)
		if self.Options.SetIconOnDominateMind and self:GetIcon(args.destName) == 6 then self:RemoveIcon(args.destName) end
	end
end
