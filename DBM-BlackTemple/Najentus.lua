local _, BT = ...
local mod, L = BT.New("Najentus", 22887)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 321595 321598",
	"SPELL_CAST_SUCCESS 321599 321596",
	"SPELL_AURA_APPLIED 321599",
	"SPELL_AURA_REMOVED 321599",
	"UNIT_HEALTH boss1 target focus"
)

local warnCurse = mod:NewTargetAnnounce(321599, 5)
local warnStrike = mod:NewSpecialWarningCount(321598, "Melee", nil, nil, 2, 2)
local warnDispel = mod:NewSpecialWarningDispel(321599, "RemoveCurse", nil, nil, 1, 5)
local strike = mod:NewCDCountTimer(9, 321598, nil, nil, nil, 1)
local tide = mod:NewCDCountTimer(20.5, 321595, nil, nil, nil, 5)
local curse = mod:NewCDTimer(30, 321599, nil, nil, nil, 2)
local spine = mod:NewCDTimer(19, 321596, nil, nil, nil, 5)
local berserk = mod:NewBerserkTimer(360)
local thresholds = {85, 70, 55, 40, 25}

mod:SetUsedIcons(8, 7, 6, 5, 4, 3, 2, 1)
mod:AddSetIconOption("SetIconCurseTargets", 321599, false, 0, {8, 7, 6, 5, 4, 3, 2, 1})
mod:AddRangeFrameOption(8)

local function resetStrike(self)
	self.vb.strike = 1
end

local function resetIcon(self)
	self.vb.curseIcon = 8
end

local function resetState(self)
	self.vb.strikes = 1
	self.vb.tide = 1
	self.vb.canAdvance = false
	resetStrike(self)
	resetIcon(self)
end

mod.OnTimerRecovery = resetState

function mod:OnCombatStart(delay)
	resetState(self)
	DBM:FireCustomEvent("DBM_EncounterStart", 22887, "High Warlord Naj'entus")
	BT.Open(berserk, 360, delay)
	BT.Open(strike, 5.5, delay, 1)
	BT.Open(tide, 21, delay, 1)
	BT.Open(curse, 30, delay)
	BT.Open(spine, 19, delay)
	if self.Options.RangeFrame then DBM.RangeCheck:Show(8) end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 22887, "High Warlord Naj'entus", wipe)
	if self.Options.RangeFrame then DBM.RangeCheck:Hide() end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 321598 then
		local count = self.vb.strike
		local remaining = self.vb.strikes - count
		warnStrike:Show(L.Strike:format(count, self.vb.strikes))
		self:Unschedule(resetStrike)
		self.vb.canAdvance = remaining == 0
		if remaining > 0 then
			self.vb.strike = count + 1
			strike:Start(3.7, count + 1)
			self:Schedule(4.5, resetStrike, self)
			local due = remaining * 3.7 + 2
			if count == 1 and curse:GetRemaining() > due then
				curse:Stop()
				curse:Start(due)
			end
		else
			resetStrike(self)
		end
	elseif args.spellId == 321595 then
		self.vb.tide = self.vb.tide + 1
		tide:Start(nil, self.vb.tide)
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 321599 then
		curse:Start()
	elseif args.spellId == 321596 and self:AntiSpam(3, 321596) then
		spine:Start()
	end
end

function mod:SPELL_AURA_APPLIED(args)
	warnCurse:CombinedShow(0.1, args.destName)
	warnDispel:Show(args.destName)
	if self.Options.SetIconCurseTargets and self.vb.curseIcon > 0 then
		self:SetIcon(args.destName, self.vb.curseIcon)
		self.vb.curseIcon = self.vb.curseIcon - 1
		self:Unschedule(resetIcon)
		self:Schedule(0.1, resetIcon, self)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if self.Options.SetIconCurseTargets then self:RemoveIcon(args.destName) end
end

function mod:UNIT_HEALTH(unit)
	local threshold = thresholds[self.vb.strikes]
	if self.vb.canAdvance and threshold and self:GetUnitCreatureId(unit) == 22887 then
		local maximum = UnitHealthMax(unit)
		if maximum > 0 and UnitHealth(unit) * 100 < threshold * maximum then
			self.vb.strikes = self.vb.strikes + 1
		end
	end
end
