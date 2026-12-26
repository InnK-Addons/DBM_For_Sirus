local _, BC = ...
local mod = BC.New("TheMaker", 2, 17381)
mod:SetModelOffset(-4, 0, -0.4)
mod:SetUsedIcons(6)
mod:AddSetIconOption("SetIconOnDominateMind", 30923, true, 0, {6})
mod:RegisterEventsInCombat(
	"SPELL_CAST_SUCCESS 30925",
	"SPELL_AURA_APPLIED 30923 30925",
	"SPELL_AURA_REMOVED 30923"
)

DBM.MindControl:Register(mod, 30923)
local warnControl = mod:NewTargetAnnounce(30923, 4)
local bomb = mod:NewCDTimer(10, 30925, nil, nil, nil, 2)
local controlCD = mod:NewCDTimer(30, 30923, nil, nil, nil, 2)
local control = mod:NewTargetTimer(10, 30923, nil, nil, nil, 3)
local intervals = {25.1, 30.1}

function mod:OnCombatStart(delay)
	DBM:FireCustomEvent("DBM_EncounterStart", 17381, "The Maker")
	self.vb.control = 0
	BC.Open(bomb, 5, delay)
	BC.Open(controlCD, 34.5, delay)
end

function mod:OnCombatEnd(wipe, cleanup)
	if cleanup then return end
	DBM:FireCustomEvent("DBM_EncounterEnd", 17381, "The Maker", wipe)
end

function mod:SPELL_CAST_SUCCESS()
	if self:AntiSpam(1, 1) then bomb:Start() end
end

function mod:SPELL_AURA_APPLIED(args)
	if args.spellId == 30925 then
		self:SPELL_CAST_SUCCESS()
		return
	end
	warnControl:Show(args.destName)
	control:Start(nil, args.destName)
	self.vb.control = (self.vb.control or 0) + 1
	controlCD:Start(intervals[self.vb.control])
	if self.Options.SetIconOnDominateMind then self:SetIcon(args.destName, 6, 10) end
end

function mod:SPELL_AURA_REMOVED(args)
	control:Stop(args.destName)
	if self.Options.SetIconOnDominateMind then self:RemoveIcon(args.destName) end
end
