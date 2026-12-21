local _, P = ...
local mod, L = P.New("IngvarThePlunderer", 10, 23980, 23954)
mod:RegisterCombat("combat")
mod:SetUsedIcons(8)

mod:RegisterKill("kill", 23980)
mod:RegisterKill("yell", L.YellCombatEnd)

mod:RegisterEventsInCombat(
	"SPELL_CAST_START 42723 42669 59706 59709 42708 42729 59708 59734",
	"SPELL_AURA_APPLIED 42730 59735",
	"SPELL_AURA_REMOVED 42730 59735",
	"CHAT_MSG_MONSTER_YELL",
	"UNIT_SPELLCAST_SUCCEEDED boss1"
)

local warningWoeStrike = mod:NewTargetNoFilterAnnounce(42730, 2, nil, "RemoveCurse", 2)

local specWarnSpelllock = mod:NewSpecialWarningCast(42729, "SpellCaster", nil, 2, 1, 2)
local specWarnSmash = mod:NewSpecialWarningDodge(42723, "Tank", nil, nil, 1, 2)

local timerSmash = mod:NewCastTimer(3, 42723)
local timerSmashCD = mod:NewCDTimer(13, 42723)
local timerWoeStrike = mod:NewTargetTimer(10, 42730, nil, "RemoveCurse", nil, 5, nil, DBM_COMMON_L.CURSE_ICON)

mod:AddSetIconOption("WoeStrikeIcon", 42730, true, 0, {8})

function mod:OnCombatStart(delay)
	self:SetStage(1)
	P.Open(timerSmashCD, 15, delay)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(42723, 42669, 59706, 59709) then
		specWarnSmash:Show()
		specWarnSmash:Play("shockwave")
		timerSmash:Start()
		timerSmashCD:Start()
	elseif args:IsSpellID(42708, 42729, 59708, 59734) then
		specWarnSpelllock:Show()
		specWarnSpelllock:Play("stopcast")
	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(42730, 59735) then
		warningWoeStrike:Show(args.destName)
		timerWoeStrike:Start(args.destName)
		if self.Options.WoeStrikeIcon then
			self:SetIcon(args.destName, 8, 10)
		end
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(42730, 59735) then
		timerWoeStrike:Stop(args.destName)
		if self.Options.WoeStrikeIcon then
			self:RemoveIcon(args.destName)
		end
	end
end

local warningAxe = mod:NewTargetAnnounce(42748, 4)
local warningAxeYou = mod:NewSpecialWarningMove(42748, nil, nil, nil, 1, 2)
local timerAxe = mod:NewCDTimer(30, 42748)
local yellAxe = mod:NewYell(42748)

function mod:AxeTarget(name)
	if name == UnitName("player") then
		warningAxeYou:Show()
		warningAxeYou:Play("watchstep")
		yellAxe:Yell()
	elseif name then
		warningAxe:Show(name)
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if self:GetStage(1) and msg:find(L.YellIngvarPhase2, 1, true) then self:SetStage(2) end
end

function mod:UNIT_SPELLCAST_SUCCEEDED(unit, spellName)
	if spellName == GetSpellInfo(42748) then
		timerAxe:Start()
		self:BossTargetScanner(UnitGUID(unit), "AxeTarget", 0.1, 10, nil, nil, nil, nil, nil, true)
	elseif spellName == GetSpellInfo(42863) and self:GetStage(1) then
		self:SetStage(2)
	end
end
