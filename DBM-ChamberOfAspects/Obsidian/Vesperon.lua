local addon = ...
local mod = DBM:NewMod("Vesperon", addon, 1)
local L = mod:GetLocalizedStrings()

mod.statTypes = "normal,normal25"

mod:SetRevision("20261219000000")
mod:SetCreatureID(30449)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
    "SPELL_CAST_SUCCESS 57579 59127"
)

local warnShadowFissure		= mod:NewSpellAnnounce(59127, nil, nil, nil, nil, nil, 2)
local timerShadowFissure	= mod:NewCastTimer(5, 59128, nil, nil, nil, 3)

mod:GroupSpells(59127, 59128)

function mod:SPELL_CAST_SUCCESS(args)
    if args:IsSpellID(57579, 59127) then
        warnShadowFissure:Show()
        warnShadowFissure:Play("watchstep")
        timerShadowFissure:Start()
    end
end
