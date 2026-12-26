local addon = ...
local mod = DBM:NewMod("Nightbane", addon)
local L   = mod:GetLocalizedStrings()
local CL  = DBM_COMMON_L

mod:SetRevision("20261220000000")
mod:SetCreatureID(17225)

mod:RegisterCombat("combat", 17225)
mod:SetUsedIcons(6, 7, 8)

mod:RegisterEvents(
	"CHAT_MSG_MONSTER_EMOTE"
)
mod:RegisterEventsInCombat(
	"SPELL_CAST_START 305375 305377 305386",
	"SPELL_CAST_SUCCESS 305380",
	"SPELL_AURA_APPLIED 305382 305388",
	"SPELL_AURA_REMOVED 305388"
)
local warnPyromancer = mod:NewTargetAnnounce(305382, 3)

local specWarnPyromancer = mod:NewSpecialWarningYou(305382, nil, nil, nil, 1, 3)

local timerGrievingFireCD = mod:NewCDTimer(13, 305375, nil, nil, nil, 2)
local timerPyroCD         = mod:NewCDTimer(90, 305380, nil, nil, nil, 3)
local timerConflCD        = mod:NewCDTimer(30, 305377, nil, nil, nil, 3, nil, CL.TANK_ICON)
local timerNightbane      = mod:NewTimer(29, "timerNightbane", "Interface\\Icons\\Ability_Mount_Undeadhorse", nil, nil, 6)

local pyromancerTargets = {}
mod.vb.alivePyromancers = 0
mod.vb.groundPhase      = 0
mod.vb.conflCount       = 0
mod.vb.isPyroFirst      = true
mod.vb.isStart          = true

DBM.MindControl:Register(mod, 305388, 305389)
mod:AddSetIconOption("SetIconOnPyromancer", 305382, true, true, { 6, 7, 8 })
mod:AddBoolOption("AnnouncePyromancerIcons", true)

function mod:OnCombatStart()
	DBM:FireCustomEvent("DBM_EncounterStart", 17225, "Nightbane")
	if mod:IsDifficulty("heroic10") and self.vb.isStart then
		timerGrievingFireCD:Start()
		timerConflCD:Start()
		timerPyroCD:Start()
		table.wipe(pyromancerTargets)
		self.vb.groundPhase = 0
		self.vb.alivePyromancers = 0
		self.vb.conflCount = 0
		self.vb.isPyroFirst = true
		self.vb.isStart = false
	end
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 17225, "Nightbane", wipe)
end

function mod:SPELL_CAST_START(args)
	if args:IsSpellID(305375) then
		timerGrievingFireCD:Start()
	elseif args:IsSpellID(305377) then

		if self.vb.conflCount <= 1 then
			timerConflCD:Start()
			self.vb.conflCount = self.vb.conflCount + 1
		else
			self.vb.conflCount = 0
		end
	elseif args:IsSpellID(305386) then
		if DBM:UnitDebuff("player", 305382, 305383, 305384, 305385) then
			DBM.MindControl:Disarm(self, 305388, 5)
		end
		table.wipe(pyromancerTargets)
		self.vb.isPyroFirst = true
		self.vb.groundPhase = 0
		self.vb.alivePyromancers = 0
		self.vb.conflCount = 0
	end
end

function mod:SPELL_CAST_SUCCESS(args)
	if args:IsSpellID(305380) then
		timerPyroCD:Start()

	end
end

function mod:SPELL_AURA_APPLIED(args)
	if args:IsSpellID(305382) then
		if args:IsPlayer() then
			specWarnPyromancer:Show()
		end
		pyromancerTargets[#pyromancerTargets + 1] = args.destName
		if #pyromancerTargets >= 3 and self.vb.isPyroFirst then
			warnPyromancer:Show(table.concat(pyromancerTargets, "<, >"))
			if self.Options.SetIconOnPyromancer then
				table.sort(pyromancerTargets, function(v1, v2) return DBM:GetRaidSubgroup(v1) < DBM:GetRaidSubgroup(v2) end)
				local pyroIcons = 8
				for _, v in ipairs(pyromancerTargets) do
					if self.Options.AnnouncePyromancerIcons then
						SendChatMessage(L.PyromancerIconSet:format(pyroIcons, v), "RAID")
					end
					self:SetIcon(v, pyroIcons)
					pyroIcons = pyroIcons - 1
				end
			end
			self.vb.isPyroFirst = false
		end
	elseif args:IsSpellID(305388) then
		self.vb.alivePyromancers = self.vb.alivePyromancers + 1
	end
end

function mod:SPELL_AURA_REMOVED(args)
	if args:IsSpellID(305388) then
		if self.vb.groundPhase == self.vb.alivePyromancers - 1 then
			timerGrievingFireCD:Start(35)
			timerConflCD:Start(54)
		else
			self.vb.groundPhase = self.vb.groundPhase + 1
		end
	end
end

function mod:CHAT_MSG_MONSTER_EMOTE(msg)
	if msg == L.DBM_NB_EMOTE_PULL then
		timerNightbane:Start()
		self.vb.isStart = true
	end
end
