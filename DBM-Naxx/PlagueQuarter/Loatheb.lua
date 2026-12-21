local addon = ...
local mod = DBM:NewMod("Loatheb", addon, 3)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261219000000")
mod:SetCreatureID(16011)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 373490",
	"SPELL_CAST_SUCCESS 29234 29204 55052 30281 55593 373497",
	"SPELL_AURA_APPLIED 29185 29194 29196 29198 373486 373593",
	"SPELL_AURA_REMOVED 29185 29194 29196 29198 373486 373593",
	"SPELL_DAMAGE",
	"SWING_DAMAGE",
	"UNIT_DIED"
)

local warnSporeNow	= mod:NewSpellAnnounce(32329, 2)
local warnSporeSoon	= mod:NewSoonAnnounce(32329, 1)
local warnDoomNow	= mod:NewSpellAnnounce(29204, 3)
local warnRemoveCurse		= mod:NewSpellAnnounce(30281, 3)
local warnHealSoon	= mod:NewAnnounce("WarningHealSoon", 4, 48071, nil, nil, nil, 55593)
local warnHealNow	= mod:NewAnnounce("WarningHealNow", 1, 48071, false, nil, nil, 55593)

local timerSpore	= mod:NewNextTimer(36, 32329, nil, nil, nil, 5, 42524, DBM_COMMON_L.DAMAGE_ICON)
local timerDoom		= mod:NewNextTimer(180, 29204, nil, nil, nil, 2)

local timerAura		= mod:NewBuffActiveTimer(17, 55593, nil, nil, nil, 5, nil, DBM_COMMON_L.HEALER_ICON)

mod:AddInfoFrameOption(55593, "Tank|Healer")
mod:AddBoolOption("SporeDamageAlert", false)
if not DBM.Options.GroupOptionsBySpell then
	mod:AddMiscLine(DBM_CORE_L.OPTION_CATEGORY_DROPDOWNS)
end
mod:AddDropdownOption("CorruptedSorting", {"Alphabetical", "Duration"}, "Alphabetical", "misc", nil, 55593)

mod.vb.doomCounter	= 0
mod.vb.sporeTimer	= 36
mod.vb.sporeCounter = 0
local hadCorrupted	= {}

local updateInfoFrame
local timerWhip = mod:NewCDTimer(18, 373497)
local timerWrath = mod:NewCDTimer(17, 373490)
local timerShield = mod:NewCDTimer(30, 373486)
local warnWhip = mod:NewSpellAnnounce(373497, 2)
local warnWrath = mod:NewSpellAnnounce(373490, 3)
local warnShield = mod:NewSpellAnnounce(373486, 2)
local specWarnGrowth = mod:NewSpecialWarningInterrupt(373487, "HasInterrupt", nil, nil, 1, 2)

do
	local ipairs, pairs, tostring = ipairs, pairs, tostring
	local mfloor, mmax, tinsert, tsort, twipe = math.floor, math.max, table.insert, table.sort, table.wipe
	local lines, sortedLines, corruptKeys = {}, {}, {}
	local function addLine(key, value)

		lines[key] = value
		sortedLines[#sortedLines + 1] = key
	end
	updateInfoFrame = function()
		twipe(lines)
		twipe(sortedLines)
		twipe(corruptKeys)

		local refreshTime = GetTime()

		for name, _ in pairs(hadCorrupted) do
			tinsert(corruptKeys, name)
		end
		if mod.Options.CorruptedSorting == "Duration" then
			tsort(corruptKeys, function (a, b) return (hadCorrupted[a] or refreshTime) > (hadCorrupted[b] or refreshTime) end)
		else
			tsort(corruptKeys)
		end

		for _, name in ipairs(corruptKeys) do
			addLine(name, tostring(mfloor(mmax(hadCorrupted[name] - refreshTime, 0))))
		end

		return lines, sortedLines
	end
end

function mod:OnCombatStart(delay)
	if self:IsHeroic() then
		timerWhip:Start(18 - delay)
		timerWrath:Start(22 - delay)
		timerShield:Start(30 - delay)
	end
	self.vb.doomCounter = 0
	self.vb.sporeCounter = 0

	if self:IsDifficulty("heroic25") then
		self.vb.sporeTimer = 18
	elseif self:IsDifficulty("normal25") then
		self.vb.sporeTimer = 15
	else
		self.vb.sporeTimer = 36
	end
	timerSpore:Start(self.vb.sporeTimer - delay, 1)
	warnSporeSoon:Schedule(self.vb.sporeTimer - 5 - delay)
	timerDoom:Start((self:IsHeroic() and 120 or 90) - delay, self.vb.doomCounter + 1)

	local startTime = GetTime()
	table.wipe(hadCorrupted)
	for unit in DBM:GetGroupMembers() do
		local _, cls = UnitClass(unit)
		if not UnitIsDeadOrGhost(unit) and (cls == "DRUID" or cls == "PALADIN" or cls == "PRIEST" or cls == "SHAMAN") then
			hadCorrupted[UnitName(unit)] = startTime
		end
	end
	if self.Options.InfoFrame and not DBM.InfoFrame:IsShown() then
		DBM.InfoFrame:SetHeader(DBM:GetSpellInfo(55593))
		DBM.InfoFrame:Show(25, "function", updateInfoFrame, false, false)
		DBM.InfoFrame:SetColumns(2)
	end
end

function mod:OnCombatEnd()
	if DBM.InfoFrame:IsShown() then
		DBM.InfoFrame:Hide()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 373497 then
		timerWhip:Start()
		warnWhip:Show()
	end
	local spellId = args.spellId
	if spellId == 29234 then
		self.vb.sporeCounter = self.vb.sporeCounter + 1
		timerSpore:Start(self.vb.sporeTimer, self.vb.sporeCounter + 1)
		warnSporeNow:Show()
		warnSporeSoon:Schedule(self.vb.sporeTimer - 5)
	elseif args:IsSpellID(29204, 55052) then
		self.vb.doomCounter = self.vb.doomCounter + 1
		local timer = 30
		if self.vb.doomCounter >= 7 then
			if self.vb.doomCounter % 2 == 0 then timer = 17
			else timer = 12 end
		end
		warnDoomNow:Show(self.vb.doomCounter)
		timerDoom:Start(timer, self.vb.doomCounter + 1)
	elseif spellId == 30281 then
		warnRemoveCurse:Show()

	elseif spellId == 55593 then
		timerAura:Start()
		warnHealSoon:Schedule(14)
		warnHealNow:Schedule(17)
	end
end

function mod:SPELL_DAMAGE(_, sourceName, _, destGUID, destName, _, spellId, _, _, amount)
	if self.Options.SporeDamageAlert and spellId ~= 62124 and self:GetCIDFromGUID(destGUID) == 16286 and sourceName and amount and DBM:GetRaidRank() >= 1 and self:AntiSpam(3, sourceName) then
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "RAID_WARNING")
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "WHISPER", nil, sourceName)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(373486, 373593) and self:AntiSpam(2, "shield") then
		warnShield:Show()
		timerShield:Start()
	end
	if args:IsSpellID(29194, 29196, 29185, 29198) and DBM:UnitDebuff(args.destName, 29184, 29195, 29197, 29199) then
		hadCorrupted[args.destName] = GetTime() + 60
		if args:IsPlayer() then
			warnHealSoon:Schedule(55)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(373486, 373593) and self:AntiSpam(2, "growth") then
		specWarnGrowth:Show(args.destName)
		specWarnGrowth:Play("kickcast")
	end
	if args:IsSpellID(29194, 29196, 29185, 29198) and not DBM:UnitDebuff(args.destName, 29184, 29195, 29197, 29199) then
		if args:IsPlayer() then
			warnHealNow:Show()
		end
	end
end

function mod:SWING_DAMAGE(_, sourceName, _, destGUID, destName, _, amount)
	if self.Options.SporeDamageAlert and self:GetCIDFromGUID(destGUID) == 16286 and sourceName and amount and DBM:GetRaidRank() >= 1 and self:AntiSpam(3, sourceName) then
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "RAID_WARNING")
		SendChatMessage(L.SporeDamage:format(sourceName, amount), "WHISPER", nil, sourceName)
	end
end

function mod:UNIT_DIED(args)
	local cid = self:GetCIDFromGUID(args.destGUID)
	if cid == 16011 then
		warnSporeSoon:Cancel()
		warnHealSoon:Cancel()
		warnHealNow:Cancel()
	elseif hadCorrupted[args.destName] then
		hadCorrupted[args.destName] = nil
	end
end

function mod:SPELL_CAST_START(args)
	if args.spellId == 373490 then
		warnWrath:Show()
		timerWrath:Start()
	end
end
