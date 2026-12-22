local addon = ...
local mod = DBM:NewMod("Nalorakk", addon)
local L   = mod:GetLocalizedStrings()

mod:SetRevision("20261222000000")

mod:SetCreatureID(23576)
mod:RegisterCombat("yell", L.YellPullNal)

mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 42389 42402 42398 42397 42395",
	"SPELL_AURA_APPLIED 42389",
	"CHAT_MSG_MONSTER_YELL"
)

local warnBear           = mod:NewAnnounce("WarnBear", 4, 39414)
local warnBearSoon       = mod:NewAnnounce("WarnBearSoon", 3, 39414)
local warnTroll          = mod:NewAnnounce("WarnTroll", 4, 39414)
local warnTrollSoon      = mod:NewAnnounce("WarnTrollSoon", 3, 39414)
local warnSilence        = mod:NewSpellAnnounce(42398, 3)

local timerNextBearForm  = mod:NewTimer(45, "TimerBear", 9634, nil, nil, 6)
local timerNextTrollForm = mod:NewTimer(30, "TimerTroll", 26297, nil, nil, 6)
local timerNextSilence   = mod:NewCDTimer(20, 42398)
local timerFleshCD       = mod:NewCDTimer("v10-11", 42397, nil, "Tank|Healer", nil, 5)
local timerSlashCD       = mod:NewCDTimer("v17-18", 42395, nil, "Tank|Healer", nil, 5)
local timerSurgeCD       = mod:NewCDTimer("v19-20", 42402)
local timerMangleCD      = mod:NewCDTimer(30, 42389, nil, "Tank|Healer", nil, 5)
local timerMangle        = mod:NewTargetTimer(60, 42389)

local berserkTimer       = mod:NewBerserkTimer(600)

local function startTrollForm(self, delay)
	self.vb.surgeCount = 0
	self.vb.mangleCount = 0
	timerMangleCD:Start(5 - delay)
	timerSurgeCD:Start(-delay)
	timerNextBearForm:Start(-delay)
	warnBearSoon:Schedule(40 - delay)
end

local function resetBearCasts(self)
	self.vb.roarCount = 0
	self.vb.fleshCount = 0
	self.vb.slashCount = 0
end

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 23576, "Nalorakk")
	resetBearCasts(self)
	startTrollForm(self, delay)
	berserkTimer:Start(-delay)
end

function mod:OnCombatEnd(wipe)
	DBM:FireCustomEvent("DBM_EncounterEnd", 23576, "Nalorakk", wipe)
end

local function nextCast(self, counter, limit, timer)
	self.vb[counter] = self.vb[counter] + 1
	if self.vb[counter] < limit then
		timer:Start()
	else
		timer:Stop()
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(42398) then
		warnSilence:Show()
		nextCast(self, "roarCount", 2, timerNextSilence)
	elseif args:IsSpellID(42397) then
		nextCast(self, "fleshCount", 3, timerFleshCD)
	elseif args:IsSpellID(42395) then
		nextCast(self, "slashCount", 2, timerSlashCD)
	elseif args:IsSpellID(42389) then
		nextCast(self, "mangleCount", 2, timerMangleCD)
	elseif args:IsSpellID(42402) then
		nextCast(self, "surgeCount", 2, timerSurgeCD)
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(42389) then
		timerMangle:Start(args.destName)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg:find(L.YellBear, 1, true) then
		resetBearCasts(self)
		timerSurgeCD:Stop()
		timerMangleCD:Stop()
		timerNextBearForm:Cancel()
		warnBearSoon:Cancel()
		warnBear:Show()
		timerNextSilence:Start(1)
		timerFleshCD:Start(2)
		timerSlashCD:Start(6)
		timerNextTrollForm:Start()
		warnTrollSoon:Schedule(25)
	elseif msg:find(L.YellTroll, 1, true) then
		timerNextTrollForm:Cancel()
		warnTrollSoon:Cancel()
		timerNextSilence:Stop()
		timerFleshCD:Stop()
		timerSlashCD:Stop()
		warnTroll:Show()
		startTrollForm(self, 0)
	end
end
