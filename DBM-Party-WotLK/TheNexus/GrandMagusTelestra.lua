local _, P = ...
local mod, L = P.New("GrandMagusTelestra", 8, 26731)
mod:RegisterCombat("combat")
mod:RegisterEventsInCombat(
	"UNIT_HEALTH boss1 target focus",
	"CHAT_MSG_MONSTER_YELL",
	"SPELL_AURA_APPLIED 56935 60074 47731"
)

local warningSplitSoon = mod:NewAnnounce("WarningSplitSoon", 2)
local warningSplitNow = mod:NewAnnounce("WarningSplitNow", 3)
local warningMerge = mod:NewAnnounce("WarningMerge", 2)

local warnPolymorph = mod:NewSpecialWarningYou(47731)
local warnDebuff = mod:NewSpecialWarningYou(56935)

function mod:SPELL_AURA_APPLIED(args)
	if not args:IsPlayer() then return end
	if args.spellId == 47731 then
		warnPolymorph:Show()
	else
		warnDebuff:Show()
	end
end

mod.vb.warnedSplit1 = false
mod.vb.warnedSplit2 = false

function mod:OnCombatStart()
	self.vb.warnedSplit1 = false
	self.vb.warnedSplit2 = false
end

function mod:UNIT_HEALTH(uId)
	if not self.vb.warnedSplit1 and P.Below(uId, 26731, 0.58) then
		self.vb.warnedSplit1 = true
		warningSplitSoon:Show()
	elseif not self.vb.warnedSplit2 and not self:IsDifficulty("normal5") and P.Below(uId, 26731, 0.19) then
		self.vb.warnedSplit2 = true
		warningSplitSoon:Show()
	end
end

function mod:CHAT_MSG_MONSTER_YELL(msg)
	if msg == L.SplitTrigger1 or msg == L.SplitTrigger2 then
		warningSplitNow:Show()
	elseif msg == L.MergeTrigger then
		warningMerge:Show()
	end
end
