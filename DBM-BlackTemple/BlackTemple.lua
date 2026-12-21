local addon, BT = ...

function BT.New(id, ...)
	local mod = DBM:NewMod(id, addon)
	mod:SetRevision("20261219000000")
	mod:SetCreatureID(...)
	mod:RegisterCombat("combat")
	return mod, mod:GetLocalizedStrings()
end

function BT.Open(timer, duration, delay, ...)
	if duration > delay then
		timer:Start(duration - delay, ...)
	end
end

function BT.RemoveBuffs(_, ...)
	for i = 1, select("#", ...) do
		local id = select(i, ...)
		local name = DBM:UnitBuff("player", id)
		if name then
			CancelUnitBuff("player", name)
		end
	end
end

local function report(self, total)
	local amount = total and self.vb.totalHealEnd or self.vb.totalHeal
	if amount and amount > 0 and IsInRaid() then
		local format = total and BT.HealingTotal or BT.Healing
		SendChatMessage(format:format(self.vb.healSpellName, amount, 100 * amount / self.vb.bossMaxHealth), "RAID")
	end
	self.vb.totalHeal = 0
end

function BT.ResetHealing(self, health)
	self.vb.bossMaxHealth = health
	self.vb.totalHeal = 0
	self.vb.totalHealEnd = 0
end

local function trackHeal(self, _, _, _, _, _, _, spellId, spellName, _, amount)
	if not (self.Options.RaidReportHeal or self.Options.RaidReportHealEnd) then return end
	self.vb.healSpellName = spellName or GetSpellInfo(spellId) or tostring(spellId)
	self.vb.totalHealEnd = self.vb.totalHealEnd + (amount or 0)
	if self.Options.RaidReportHeal then
		self.vb.totalHeal = self.vb.totalHeal + (amount or 0)
		self:Unschedule(report)
		self:Schedule(2, report, self)
	end
end

function BT.EndHealing(self)
	self:Unschedule(report)
	if self.Options.RaidReportHealEnd then report(self, true) end
end

function BT.TrackHealing(mod)
	mod:AddBoolOption("RaidReportHeal", false)
	mod:AddBoolOption("RaidReportHealEnd", false)
	mod.SPELL_HEAL = trackHeal
	mod.SPELL_PERIODIC_HEAL = trackHeal
end
