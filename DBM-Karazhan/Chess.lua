local addon = ...
local mod	= DBM:NewMod("Chess", addon)
local L		= mod:GetLocalizedStrings()

local playerFactoin = UnitFactionGroup("player")
mod:SetRevision("20261220000000")
if playerFactoin == "Alliance" then
	mod:SetCreatureID(21752)
else
	mod:SetCreatureID(21684)
end

mod:RegisterCombat("combat")
mod:SetWipeTime(600)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 37471 37472",
	"SPELL_AURA_APPLIED 30529",
	"CHAT_MSG_RAID_BOSS_EMOTE"
)

local timerHeroism			= mod:NewBuffActiveTimer(10, 37471)
local timerBloodlust		= mod:NewBuffActiveTimer(10, 37472)
local timerRecentlyInGame	= mod:NewBuffFadesTimer(10, 30529, nil, nil, nil, 5)
local timerNextCheat		= mod:NewTimer(108, "timerCheat", 39342, nil, nil, 3)

function mod:OnCombatStart(delay)
	timerNextCheat:Start(108-delay)
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 30529 and args:IsPlayer() then
		timerRecentlyInGame:Start()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args.spellId == 37471 then
		timerHeroism:Start()
	elseif args.spellId == 37472 then
		timerBloodlust:Start()
	end
end

function mod:CHAT_MSG_RAID_BOSS_EMOTE(msg)
	if msg:find(L.EchoCheats, 1, true) then
		timerNextCheat:Start()
	end
end
