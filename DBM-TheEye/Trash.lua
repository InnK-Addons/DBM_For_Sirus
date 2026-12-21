local addon = ...
local mod = DBM:NewMod("Trash", addon)

mod:SetRevision("20261220000000")

mod:SetCreatureID(20045)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat("SPELL_AURA_APPLIED 37135")
local warnKontr = mod:NewTargetAnnounce(37135, 4)

local KontrTargets = {}

local function Kontr()
	warnKontr:Show(table.concat(KontrTargets, "<, >"))
	table.wipe(KontrTargets)
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(37135) then
		KontrTargets[#KontrTargets + 1] = args.destName
		self:Unschedule(Kontr)
		self:Schedule(0.1, Kontr, self)
	end
end
