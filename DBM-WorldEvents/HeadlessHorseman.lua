local addon = ...
local mod	= DBM:NewMod("HeadlessHorseman", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(23682, 23775)

mod:RegisterCombat("combat")
mod:RegisterKill("say", L.SayCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 42380 42514",
	"CHAT_MSG_MONSTER_SAY"
)

local warnConflag				= mod:NewTargetAnnounce(42380, 3)
local warnSquashSoul			= mod:NewTargetAnnounce(42514, 2)
local timerConflag				= mod:NewTargetTimer(4, 42380)
local timerSquashSoul			= mod:NewTargetTimer(15, 42514)
local warnHorsemanSoldiers		= mod:NewAnnounce("warnHorsemanSoldiers")
local specWarnHorsemanHead		= mod:NewSpecialWarning("specWarnHorsemanHead")

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(42380) then
		warnConflag:Show(args.destName)
		timerConflag:Start(args.destName)
	elseif args:IsSpellID(42514) then
		warnSquashSoul:Show(args.destName)
		timerSquashSoul:Start(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_SAY(msg)
	if msg == L.HorsemanHead then
		specWarnHorsemanHead:Show()
	elseif msg == L.HorsemanSoldiers then
		warnHorsemanSoldiers:Show()
	end
end
