local addon = ...
local mod = DBM:NewMod("Halazzi", addon)
local L = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")
mod:SetCreatureID(23577)
mod:RegisterCombat("combat", 23577)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 43302",
	"SPELL_AURA_APPLIED 43139 43142 43303",
	"CHAT_MSG_MONSTER_YELL"
)

local _, class = UnitClass("player")
local warnSpirit          = mod:NewAnnounce("WarnSpirit", 3, 43142)
local warnNormal          = mod:NewAnnounce("WarnNormal", 3, 43142)
local specWarnFrenzy      = mod:NewSpecialWarningDispel(43139, "RemoveEnrage")
local specWarnDispelShock = mod:NewSpecialWarningDispel(43303, class == "PRIEST" or class == "PALADIN")
local specWarnTotem       = mod:NewSpecialWarningSwitch(43302, "Dps", nil, nil, 1, 2)
local timerTotemCD        = mod:NewCDTimer(16, 43302)
local timerFrenzyCD       = mod:NewCDTimer(17, 43139, nil, "Tank|RemoveEnrage")
local berserkTimer        = mod:NewBerserkTimer(300)

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23577, "Halazzi")
	self.vb.spirit = false
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23577, "Halazzi", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(43302) then
		specWarnTotem:Show()
		specWarnTotem:Play("attacktotem")
		if self.vb.spirit then
			timerTotemCD:Start()
		end
	end
end

local function startSpirit(self)
	if self.vb.spirit then return end
	self.vb.spirit = true
	timerFrenzyCD:Stop()
	warnSpirit:Show()
	timerTotemCD:Start(6)
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(43142) then
		startSpirit(self)
	elseif args:IsSpellID(43139) then
		timerFrenzyCD:Stop()
		specWarnFrenzy:Show(args.destName)
	elseif args:IsSpellID(43303) then
		specWarnDispelShock:Show(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.YellSpirit then
		startSpirit(self)
	elseif msg == L.YellNormal then
		self.vb.spirit = false
		timerTotemCD:Stop()
		warnNormal:Show()
		timerFrenzyCD:Start()
	end
end
