local addon = ...
local mod = DBM:NewMod("Curator", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261220000000")
mod:SetCreatureID(99973, 99972, 99974, 15691)

mod:RegisterCombat("combat")

mod:RegisterEventsInCombat(
	"SPELL_AURA_APPLIED 305309 305305",
	"SPELL_AURA_REMOVED 305313 305309 305305",
	"SPELL_CAST_START 305296 305312",
	"CHAT_MSG_MONSTER_YELL"
)

local timerEvo = mod:NewNextTimer(101, 30254)

local warnUnstableTar = mod:NewAnnounce("WarnUnstableTar", 3, 305309)

local specWarnCond  = mod:NewSpecialWarningYou(305305, nil, nil, nil, 1, 2)
local specWarnRunes = mod:NewSpecialWarningRun(305296, nil, nil, nil, 1, 2)

local timerAnnihilationCD = mod:NewCDTimer(23, 305312, nil, nil, nil, 2)
local timerCondCD         = mod:NewCDTimer(11, 305305, nil, nil, nil, 2)
local timerRunesCD        = mod:NewCDTimer(25, 305296, nil, nil, nil, 1)
local timerRunesBam       = mod:NewTimer(8, "TimerRunesBam", 305314, nil, nil, 2)

mod:AddNamePlateOption("Nameplate1", 305305, true)

local function startActiveTimers()
	for i = 1, 3 do
		if not DBM:UnitDebuff("boss" .. i, 305313) then
			if i == 3 then
				timerAnnihilationCD:Start()
				timerCondCD:Start()
			elseif i == 1 then
				timerRunesCD:Start()
			end
		end
	end
end

function mod:OnCombatStart()
	self:RegisterKill("kill", self:IsHeroic() and 99974 or 15691)
	if self:IsDifficulty("normal10") then
		DBM:FireCustomEvent("DBM_EncounterStart", 15691, "The Curator")
		timerEvo:Start()
	elseif self:IsDifficulty("heroic10") then
		DBM:FireCustomEvent("DBM_EncounterStart", 99974, "The Curator")
		startActiveTimers()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.DBM_CURA_YELL_OOM then
		timerEvo:Start(101)
	end
end

function mod:OnCombatEnd(wipe)
	if self:IsDifficulty("normal10") then
		DBM:FireCustomEvent("DBM_EncounterEnd", 15691, "The Curator", wipe)
	elseif self:IsDifficulty("heroic10") then
		DBM:FireCustomEvent("DBM_EncounterEnd", 99974, "The Curator", wipe)
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(305313) then

		startActiveTimers()
	elseif args:IsSpellID(305305) then
		if self.Options.Nameplate1 then
			DBM.Nameplate:Hide(args.destGUID, 305305)
		end
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(305305) then
		timerCondCD:Start()
		if args:IsPlayer() then
			specWarnCond:Show()
		end
		if self.Options.Nameplate1 then
			DBM.Nameplate:Show(args.destGUID, 305305)
		end
	elseif args:IsSpellID(305309) then
		warnUnstableTar:CombinedShow(0.3, args.destName)
	end
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305296) then
		specWarnRunes:Show()
		timerRunesCD:Start()
		timerRunesBam:Start()
	elseif args:IsSpellID(305312) then
		timerAnnihilationCD:Start()
	end
end
