local Plates = {}
DBM.KeyPlates = Plates

local glow = LibStub("LibCustomGlow-1.0")
local glowColor = {1, 0.63, 0.12, 1}
local driver = CreateFrame("Frame")
driver:Hide()

local rows, visible = {}, {}
local opposite = {TOP = "BOTTOM", BOTTOM = "TOP", LEFT = "RIGHT", RIGHT = "LEFT"}
local clearance = {TOP = 28, BOTTOM = -14, LEFT = -30, RIGHT = 4}
local layoutVersion = 0

local function setGlow(icon, enabled)
	if icon.glowing == enabled then return end
	icon.glowing = enabled
	if enabled then
		glow.PixelGlow_Start(icon, glowColor, 6, 0.3, nil, 2, 1, 1)
	else
		glow.PixelGlow_Stop(icon)
	end
end

local function createIcon(parent)
	local icon = CreateFrame("Frame", nil, parent)
	icon:EnableMouse(false)
	icon:SetFrameLevel(parent:GetFrameLevel() + 8)
	icon.edge = icon:CreateTexture(nil, "BACKGROUND")
	icon.edge:SetAllPoints()
	icon.image = icon:CreateTexture(nil, "ARTWORK")
	icon.image:SetPoint("TOPLEFT", 1, -1)
	icon.image:SetPoint("BOTTOMRIGHT", -1, 1)
	icon.image:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	icon.image:SetVertexColor(0.72, 0.72, 0.72)
	icon.text = icon:CreateFontString(nil, "OVERLAY")
	icon.text:SetPoint("CENTER")
	icon.text:SetShadowColor(0, 0, 0, 1)
	icon.text:SetShadowOffset(1, -1)
	icon.glowing = false
	return icon
end

local function layout(icon, anchor, index, count, opts)
	local side = opts.KeyPlatePosition
	local size = opts.KeyPlateSize
	local slots = count
	local x
	if side == "SIDES" then
		local left = index % 2 == 1
		side = left and "LEFT" or "RIGHT"
		index = math.ceil(index / 2)
		slots = left and math.ceil(count / 2) or math.floor(count / 2)
		local gap = math.max(0, math.max(-clearance.LEFT, clearance.RIGHT) + opts.KeyPlateX)
		x = left and -gap or gap
	end
	local horizontal = side == "TOP" or side == "BOTTOM"
	local offset = (index - (slots + 1) / 2) * (size + opts.KeyPlateSpacing)
	x = x or opts.KeyPlateX + (horizontal and offset or clearance[side])
	local y = opts.KeyPlateY + (horizontal and clearance[side] or -offset)
	icon:ClearAllPoints()
	icon:SetPoint(opposite[side], anchor, side, x, y)
	icon:SetSize(size, size)
	local font = opts.KeyPlateFont == "standardFont" and STANDARD_TEXT_FONT or opts.KeyPlateFont
	if not icon.text:SetFont(font, opts.KeyPlateFontSize, "OUTLINE") then
		icon.text:SetFont(STANDARD_TEXT_FONT, opts.KeyPlateFontSize, "OUTLINE")
	end
	icon.anchor, icon.count, icon.version = anchor, count, layoutVersion
end

local function paint(icon, texture, seconds, paused, category, opts)
	if icon.texture ~= texture then
		icon.image:SetTexture(texture)
		icon.texture = texture
	end
	local urgent = not paused and opts.KeyPlateGlow > 0 and seconds <= opts.KeyPlateGlow
	if icon.urgent ~= urgent or icon.category ~= category then
		if urgent then
			icon.edge:SetTexture(1, 0.65, 0.1, 1)
			icon.text:SetTextColor(1, 0.84, 0.24)
		else
			if category == "interrupt" then
				icon.edge:SetTexture(0.17, 0.81, 1, 1)
			elseif category == "danger" then
				icon.edge:SetTexture(1, 0.33, 0.19, 1)
			else
				icon.edge:SetTexture(0.1, 0.1, 0.1, 1)
			end
			icon.text:SetTextColor(1, 1, 1)
		end
		icon.urgent, icon.category = urgent, category
	end
	local value = paused and "||" or seconds <= 0 and "!" or math.ceil(seconds)
	if icon.value ~= value then
		icon.value = value
		icon.text:SetText(value)
	end
	icon:Show()
	setGlow(icon, urgent)
end

local function hideIcon(icon)
	setGlow(icon, false)
	icon:Hide()
end

local function bySpell(a, b)
	return a.spell < b.spell
end

local function drawRow(row, parent, anchor, opts)
	local count = #row.items
	if count > 1 then table.sort(row.items, bySpell) end
	for i, entry in ipairs(row.items) do
		local icon = row[i]
		if not icon then
			icon = createIcon(parent)
			row[i] = icon
		end
		if icon.count ~= count or icon.anchor ~= anchor or icon.version ~= layoutVersion then
			layout(icon, anchor, i, count, opts)
		end
		local bar = entry.bar
		paint(icon, entry.icon, bar.timer - (bar.varianceDuration or 0), bar.paused, entry.category, opts)
	end
	for i = count + 1, row.shown do hideIcon(row[i]) end
	row.shown = count
	table.wipe(row.items)
end

function Plates:Available()
	local engine = ElvUI and ElvUI[1]
	local np = engine and engine.GetModule and engine:GetModule("NamePlates", true)
	if np and np.Initialized and np.VisiblePlates and np:IsEnabled() and engine.private.nameplates.enable then return np end
end

local function classify(mod, spell, priority)
	local category = priority and "danger" or "normal"
	for _, warn in ipairs(mod.specwarns) do
		if warn.spellId == spell then
			if warn.announceType == "interrupt" or warn.announceType == "interruptcount" then return "interrupt" end
			category = "danger"
		end
	end
	for _, warn in ipairs(mod.announces) do
		if warn.spellId == spell and warn.announceType == "cast" then return "danger" end
	end
	return category
end

local function update()
	local opts = DBM.Options
	local np = opts.KeyPlateMode ~= "bars" and DBM:IsEnabled() and Plates:Available()
	local scope = opts.KeyPlateScope
	local target = scope ~= "all" and UnitGUID("target")
	local focus = scope ~= "all" and UnitGUID("focus")
	table.wipe(visible)
	if np then
		for frame in pairs(np.VisiblePlates) do
			local guid = frame.guid
			if guid and frame.unit and frame:IsVisible() and frame:GetEffectiveAlpha() > 0 and UnitGUID(frame.unit) == guid then
				visible[guid] = frame
			end
		end
	end
	local active = false
	for bar in DBT:GetBarIterator() do
		local entry = bar.keyPlate
		if entry then
			active = true
			local guid, filter = entry.guid, opts.KeyPlateFilter
			local match = (filter == "all" or filter == entry.category or filter == "danger" and entry.category == "interrupt")
				and (scope == "all" or scope ~= "focus" and guid == target or scope ~= "target" and guid == focus)
			local frame = match and visible[guid]
			if frame then
				local row = rows[frame]
				if not row then
					row = {items = {}, shown = 0}
					rows[frame] = row
				end
				row.items[#row.items + 1] = entry
			end
			bar:SetBarHidden(np and opts.KeyPlateMode == "icons" and (not match or frame or not opts.KeyPlateFallback))
		end
	end
	for frame, row in pairs(rows) do
		if row.shown > 0 or #row.items > 0 then
			local anchor = frame.Health and frame.Health:IsVisible() and frame.Health or frame
			drawRow(row, frame, anchor, opts)
		end
	end
	if np and active then driver:Show() else driver:Hide() end
end

function Plates:Refresh()
	layoutVersion = layoutVersion + 1
	update()
end

local interval, elapsed = 0.08, 0
driver:SetScript("OnShow", function(self)
	self:RegisterEvent("NAME_PLATE_UNIT_ADDED")
	self:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
	self:RegisterEvent("PLAYER_TARGET_CHANGED")
	self:RegisterEvent("PLAYER_FOCUS_CHANGED")
end)
driver:SetScript("OnHide", function(self)
	self:UnregisterAllEvents()
end)
driver:SetScript("OnEvent", function()
	elapsed = interval
end)
driver:SetScript("OnUpdate", function(_, dt)
	elapsed = elapsed + dt
	if elapsed < interval then return end
	elapsed = 0
	update()
end)

DBM:RegisterCallback("DBM_NameplateStart", function(_, id, _, _, icon, kind, spell, _, modID, _, _, _, guid, _, priority)
	if kind ~= "cd" or not guid or not spell or not icon then return end
	local mod = DBM:GetModByName(modID)
	if not mod or mod.modId ~= "DBM-SirusKeys" or not mod.isTrashMod then return end
	local bar = DBT:GetBar(id)
	if not bar then return end
	bar.keyPlate = {bar = bar, guid = guid, spell = spell, icon = icon, category = classify(mod, spell, priority)}
	if DBM.Options.KeyPlateMode ~= "bars" then update() end
end)

function Plates:Preview(parent, anchor)
	local icons = {createIcon(parent), createIcon(parent), createIcon(parent)}
	local textures = {31554, 199715, 33787}
	for i, spell in ipairs(textures) do
		textures[i] = select(3, DBM:GetSpellInfo(spell))
	end
	local categories = {"danger", "interrupt", "normal"}
	local function refresh()
		local opts = DBM.Options
		local count = opts.KeyPlateFilter == "all" and 3 or opts.KeyPlateFilter == "danger" and 2 or 1
		for i, icon in ipairs(icons) do
			if i <= count and parent:IsVisible() then
				local index = count == 1 and 2 or i
				layout(icon, anchor, i, count, opts)
				paint(icon, textures[index], index == 2 and 2 or index == 1 and 7 or 13, false, categories[index], opts)
			else
				hideIcon(icon)
			end
		end
	end
	parent:HookScript("OnShow", refresh)
	parent:HookScript("OnHide", refresh)
	return refresh
end
