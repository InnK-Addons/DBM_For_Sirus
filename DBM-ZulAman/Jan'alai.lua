local addon = ...
local mod	= DBM:NewMod("Janalai", addon)
local L		= mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")

mod:SetCreatureID(23578)
mod:RegisterCombat("yell", L.YellPullJan)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 43140",
	"CHAT_MSG_MONSTER_YELL"
)

local timerHatchers   = mod:NewTimer("v10-13", "Hatchers", 26297)
local timerBombs      = mod:NewTimer("v39-53", "Bombs", 42630)
local timerExplosion  = mod:NewTimer(11, "Explosion", 42630)
local timerNextBreath = mod:NewCDTimer("v8-16", 43140)
local berserkTimer    = mod:NewBerserkTimer(360)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23578, "Jan'alai")
	timerHatchers:Start(-delay)
	timerBombs:Start(-delay)
	timerNextBreath:Start(-delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23578, "Jan'alai", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(43140) then
		timerNextBreath:Start("v11-12")
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellBombs then
		timerNextBreath:Stop()
		timerExplosion:Start()
		timerBombs:Start("v32-43")
	elseif msg == L.YellHatcher then
		timerHatchers:Start(159)
	elseif msg == L.YellHatchAll then
		timerHatchers:Stop()
	end
end
