local frame = CreateFrame("Frame")
local plates = {}
DBM.Nameplate = plates

local marks, indicators = {}, {}

local function detach(unit)
	local row = indicators[unit]
	if not row then return end
	row.guid = nil
	for _, icon in ipairs(row) do
		icon:Hide()
		icon:ClearAllPoints()
	end
end

local function attach(unit, plate)
	detach(unit)
	local guid = UnitGUID(unit)
	local spells = guid and marks[guid]
	if not spells or not plate then return end
	local row = indicators[unit] or {}
	indicators[unit] = row
	row.guid = guid
	local index = 0
	for spellId in pairs(spells) do
		index = index + 1
		local icon = row[index]
		if not icon then
			icon = CreateFrame("Frame", nil, UIParent)
			icon:SetSize(22, 22)
			icon.texture = icon:CreateTexture(nil, "ARTWORK")
			icon.texture:SetAllPoints()
			row[index] = icon
		end
		icon.texture:SetTexture(GetSpellTexture(spellId))
		icon:SetPoint("BOTTOM", plate, "TOP", (index - 1) * 24, 3)
		icon:Show()
	end
end

frame:SetScript("OnEvent", function(self, event, unit)
	if event == "NAME_PLATE_UNIT_ADDED" then
		attach(unit, C_NamePlate.GetNamePlateForUnit(unit))
	elseif event == "NAME_PLATE_UNIT_REMOVED" then
		detach(unit)
	else
		plates:Clear()
	end
end)

local function expire(guid, spellId)
	plates:Hide(guid, spellId)
end

function plates:Show(guid, spellId, duration)
	if not guid or not spellId or guid == UnitGUID("player") then return end
	if not next(marks) then
		frame:RegisterEvent("NAME_PLATE_UNIT_ADDED")
		frame:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
		frame:RegisterEvent("PLAYER_ENTERING_WORLD")
	end
	local spells = marks[guid] or {}
	marks[guid] = spells
	if spells[spellId] then DBM:Unschedule(expire, guid, spellId) end
	if duration and duration > 0 then DBM:Schedule(duration, expire, guid, spellId) end
	if spells[spellId] then return end
	spells[spellId] = true
	for _, plate in pairs(C_NamePlate.GetNamePlates()) do
		local unit = plate:GetUnit()
		if unit and UnitGUID(unit) == guid then
			attach(unit, plate)
			break
		end
	end
end

function plates:Hide(guid, spellId)
	local spells = marks[guid]
	if not spells or not spells[spellId] then return end
	spells[spellId] = nil
	DBM:Unschedule(expire, guid, spellId)
	if not next(spells) then marks[guid] = nil end
	for unit, row in pairs(indicators) do
		if row.guid == guid then attach(unit, C_NamePlate.GetNamePlateForUnit(unit)) end
	end
	if not next(marks) then frame:UnregisterAllEvents() end
end

function plates:Clear()
	if not next(marks) then return end
	frame:UnregisterAllEvents()
	DBM:Unschedule(expire)
	table.wipe(marks)
	for unit in pairs(indicators) do detach(unit) end
end
