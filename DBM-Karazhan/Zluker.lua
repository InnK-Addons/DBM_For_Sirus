local addon = ...
local mod = DBM:NewMod("Zluker", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(10055, 100552, 100555)
mod:SetModelID(100551)
mod:RegisterCombat("yell", L.YellZluker)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_YELL"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305535"
)
local timerMagicCD     = mod:NewCDTimer(79, 305535)
local timerCombatStart = mod:NewCombatTimer(42)

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellPull or msg:find(L.YellPull) then
		timerCombatStart:Start()
	end
end

function mod:OnCombatStart()
	timerMagicCD:Start(66)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305535) then
		timerMagicCD:Start()
	end
end
