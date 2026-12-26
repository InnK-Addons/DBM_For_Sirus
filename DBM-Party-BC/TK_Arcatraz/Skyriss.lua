local _, BC = ...
local mod, L = BC.New("551", 15, 20912)
mod:SetModelScale(0.4)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 39019 37162 36924 36929 39017 39021",
	"SPELL_AURA_REMOVED 39019 37162 36924 36929 39017 39021",
	"UNIT_HEALTH boss1 target focus"
)

DBM.MindControl:Register(mod, 39019, 37162)
local warnSplitSoon = mod:NewAnnounce("warnSplitSoon", 2)
local warnSplit = mod:NewAnnounce("warnSplit", 3)
local warnMindControl = mod:NewTargetNoFilterAnnounce(39019, 4)
local warnMindRend = mod:NewTargetNoFilterAnnounce(39017, 2)

local timerMindControl = mod:NewTargetTimer(6, 39019, nil, nil, nil, 3)
local timerMindRend = mod:NewTargetTimer(6, 39017, nil, false, 2, 3)

mod.vb.warnedSplit1 = false
mod.vb.warnedSplit2 = false

mod:RegisterEvents("CHAT_MSG_MONSTER_YELL", "UNIT_DIED")
local prisoner = mod:NewTimer(6, "TimerNxtPrisoner", 1804, nil, nil, 6)
local arrival = mod:NewTimer(56, "TimerPullBoss", 36924, nil, nil, 6)

function mod:OnCombatStart()
	prisoner:Stop()
	arrival:Stop()
	self.vb.warnedSplit1 = false
	self.vb.warnedSplit2 = false
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(39019, 37162) then
		warnMindControl:Show(args.destName)
		timerMindControl:Start(nil, args.destName)
	elseif args:IsSpellID(36924, 36929, 39017, 39021) then
		warnMindRend:Show(args.destName)
		timerMindRend:Start(nil, args.destName)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(39019, 37162) then
		timerMindControl:Stop(args.destName)
	elseif args:IsSpellID(36924, 36929, 39017, 39021) then
		timerMindRend:Stop(args.destName)
	end
end

function mod:UNIT_DIED(args)
	if not self.Options.Enabled or self:IsInCombat() then return end
	local id = self:GetCIDFromGUID(args.destGUID)
	if id == 20911 or id == 20910 or id == 21618 then
		prisoner:Stop()
		arrival:Start()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if not self.Options.Enabled then return end
	if not self:IsInCombat() then
		if msg:find(L.Prisoner1, 1, true) then
			prisoner:Start(40)
		elseif msg:find(L.Prisoner2, 1, true) then
			prisoner:Start(12)
		elseif msg:find(L.Prisoner3, 1, true) then
			prisoner:Start(80)
		elseif msg:find(L.Prisoner4, 1, true) then
			prisoner:Start(15)
		end
		return
	end
	if msg == L.Split then
		warnSplit:Show()
	end
end

do
	local UnitHealth, UnitHealthMax = UnitHealth, UnitHealthMax

	function mod:UNIT_HEALTH(uId)
		if self:GetUnitCreatureId(uId) ~= 20912 or UnitHealthMax(uId) <= 0 then return end
		if not self.vb.warnedSplit1 and UnitHealth(uId) / UnitHealthMax(uId) <= 0.70 then
			self.vb.warnedSplit1 = true
			warnSplitSoon:Show()
		elseif not self.vb.warnedSplit2 and self:IsHeroic() and UnitHealth(uId) / UnitHealthMax(uId) <= 0.37 then
			self.vb.warnedSplit2 = true
			warnSplitSoon:Show()
		end
	end
end
