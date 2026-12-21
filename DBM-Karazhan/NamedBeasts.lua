local addon = ...
local mod1	= DBM:NewMod("Shadikith", addon)
mod1:SetCreatureID(16180)
mod1:RegisterCombat("combat")

local mod2	= DBM:NewMod("Hyakiss", addon)
mod2:SetCreatureID(16179)
mod2:RegisterCombat("combat")

local mod3	= DBM:NewMod("Rokad", addon)
mod3:SetCreatureID(16181)
mod3:RegisterCombat("combat")
