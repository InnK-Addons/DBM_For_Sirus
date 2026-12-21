local addon = ...
local mod = DBM:NewMod("Razuvious", addon, 4)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16061)

mod:RegisterCombat("combat_yell", L.Yell1, L.Yell2, L.Yell3, L.Yell4)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 372066",
	"SPELL_CAST_SUCCESS 55543 29107 29060 29061 373475 26613",
	"SPELL_AURA_APPLIED 605 372081 373480 373476 372069 372070 372071 372072",
	"UNIT_DIED"
)

local warnShoutNow		= mod:NewSpellAnnounce(29107, 1)
local warnShoutSoon		= mod:NewSoonAnnounce(29107, 3)
local warnShieldWall	= mod:NewAnnounce("WarningShieldWallSoon", 3, 29061, nil, nil, nil, 29061)

local timerShout		= mod:NewNextTimer(16, 29107, nil, nil, nil, 2)
local timerTaunt		= mod:NewCDTimer(20, 29060, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerShieldWall	= mod:NewCDTimer(20, 29061, nil, nil, nil, 5, nil, DBM_COMMON_L.TANK_ICON)
local timerMindControl	= mod:NewBuffActiveTimer(60, 605, nil, nil, nil, 6)

local timerTraining = mod:NewBuffActiveTimer(25, 372066)
local timerTrainingCD = mod:NewCDTimer(50, 372066)
local timerArmy = mod:NewCDTimer(11, 372081)
local timerChains = mod:NewCDTimer(20, 373475)
local warnTraining = mod:NewSpellAnnounce(372066, 3)
local warnChains = mod:NewTargetAnnounce(373476, 2)
local warnPact = mod:NewTargetAnnounce(373480, 2)
local warnStrike = mod:NewTargetAnnounce(26613, 2, nil, "Tank")
local warnWeapon = {
	[372069] = mod:NewSpellAnnounce(372069, 3),
	[372070] = mod:NewSpellAnnounce(372070, 3),
	[372071] = mod:NewSpellAnnounce(372071, 3),
	[372072] = mod:NewSpellAnnounce(372072, 3)
}

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerTrainingCD:Start(50 - delay)
		timerArmy:Start(11 - delay)
		timerChains:Start(20 - delay)
	end
	timerShout:Start(16 - delay)
	warnShoutSoon:Schedule(11 - delay)
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 373475 then
		timerChains:Start()
	elseif args.spellId == 26613 and args.destName then
		warnStrike:Show(args.destName)
	end
	local spellId = args.spellId
	if args:IsSpellID(55543, 29107) then
		timerShout:Start()
		warnShoutNow:Show()
		warnShoutSoon:Schedule(11)
	elseif spellId == 29060 then
		timerTaunt:Start(20, args.sourceGUID)
	elseif spellId == 29061 then
		timerShieldWall:Start(20, args.sourceGUID)
		warnShieldWall:Schedule(15)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 372081 then
		if self:AntiSpam(2, "army") then timerArmy:Start() end
	elseif args.spellId == 373480 then
		warnPact:CombinedShow(0.3, args.destName)
	elseif args.spellId == 373476 then
		warnChains:CombinedShow(0.3, args.destName)
	elseif warnWeapon[args.spellId] and args:GetDestCreatureID() == 16061 then
		warnWeapon[args.spellId]:Show()
	end
	if args.spellId == 605 and args:IsSrcTypePlayer() then
		timerMindControl:Start(nil, args.sourceName)
	end
end

function mod:UNIT_DIED(args)
	local guid = args.destGUID
	local cid = self:GetCIDFromGUID(guid)
	if cid == 16803 then
		timerTaunt:Stop(args.destGUID)
		timerShieldWall:Stop(args.destGUID)
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 372066 then
		timerTraining:Start()
		timerTrainingCD:Start()
		warnTraining:Show()
	end
end
