local L = DBM_GUI_L
local plates = DBM.KeyPlates
local panel = DBM_GUI.Cat_Timers:CreateNewPanel(L.KeyPlatePanel, "option")
local general = panel:CreateArea(L.KeyPlateGeneral)
local style = panel:CreateArea(L.KeyPlateStyle)
local preview = panel:CreateArea(L.KeyPlatePreview)
local controls = {}
local syncing = false

local sample = CreateFrame("Frame", nil, preview.frame)
sample.mytype = "preview"
sample:SetPoint("TOPLEFT", 10, -12)
sample:SetPoint("TOPRIGHT", -10, -12)
sample:SetHeight(166)
local health = CreateFrame("Frame", nil, sample)
health:SetSize(128, 14)
local border = health:CreateTexture(nil, "BACKGROUND")
border:SetAllPoints()
border:SetTexture(0.06, 0.06, 0.06, 1)
local fill = health:CreateTexture(nil, "ARTWORK")
fill:SetPoint("TOPLEFT", 1, -1)
fill:SetPoint("BOTTOMLEFT", 1, 1)
fill:SetWidth(103)
fill:SetTexture(0.65, 0.16, 0.16, 1)
local name = health:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
name:SetPoint("BOTTOM", health, "TOP", 0, 2)
name:SetText(L.KeyPlateEnemy)
local pct = health:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
pct:SetPoint("CENTER")
pct:SetText("82%")
local render = plates:Preview(sample, health)

local legend = preview:CreateText(L.KeyPlateHint, nil, nil, GameFontHighlightSmall, "LEFT", 48)
legend:ClearAllPoints()
legend:SetPoint("TOPLEFT", sample, "BOTTOMLEFT", 10, -4)

local function update()
	local opts = DBM.Options
	local side = opts.KeyPlatePosition
	local vertical = side ~= "TOP" and side ~= "BOTTOM"
	local shift = vertical and -opts.KeyPlateY or (side == "TOP" and -18 or 10) - opts.KeyPlateY / 2
	legend:SetText(side == "SIDES" and L.KeyPlateSidesHint or L.KeyPlateHint)
	health:ClearAllPoints()
	health:SetPoint("CENTER", sample, "CENTER", 0, shift)
	plates:Refresh()
	render()
end

local function set(key, value)
	if syncing or DBM.Options[key] == value then return end
	DBM.Options[key] = value
	update()
end

local function dropdown(area, key, title, values, right, y)
	local control = area:CreateDropdown(title, values, "DBM", key, function(value)
		set(key, value)
	end, 173)
	control:SetPoint("TOPLEFT", area.frame, right and "TOP" or "TOPLEFT", 4, -y)
	control.myheight = right and 0 or 55
	controls[key] = control
end

local function slider(key, title, low, high, right, y)
	local control = style:CreateSlider(title, low, high, 1, 174)
	control:SetPoint("TOPLEFT", style.frame, right and "TOP" or "TOPLEFT", 24, -y)
	control.myheight = right and 0 or 48
	control:HookScript("OnValueChanged", function(_, value)
		set(key, math.floor(value + 0.5))
	end)
	controls[key] = control
end

dropdown(general, "KeyPlateMode", L.KeyPlateMode, {
	{text = L.KeyPlateBars, value = "bars"},
	{text = L.KeyPlateIcons, value = "icons"},
	{text = L.KeyPlateBoth, value = "both"}
}, false, 32)
dropdown(general, "KeyPlateScope", L.KeyPlateScope, {
	{text = L.KeyPlateAllUnits, value = "all"},
	{text = L.KeyPlateTarget, value = "target"},
	{text = L.KeyPlateFocus, value = "focus"},
	{text = L.KeyPlateTargetFocus, value = "targetfocus"}
}, true, 32)
dropdown(general, "KeyPlateFilter", L.KeyPlateFilter, {
	{text = L.KeyPlateAllSpells, value = "all"},
	{text = L.KeyPlateDanger, value = "danger"},
	{text = L.KeyPlateInterrupt, value = "interrupt"}
}, false, 87)
dropdown(general, "KeyPlatePosition", L.KeyPlatePosition, {
	{text = L.KeyPlateTop, value = "TOP"},
	{text = L.KeyPlateBottom, value = "BOTTOM"},
	{text = L.KeyPlateLeft, value = "LEFT"},
	{text = L.KeyPlateRight, value = "RIGHT"},
	{text = L.KeyPlateSides, value = "SIDES"}
}, true, 87)

local fallback = general:CreateCheckButton(L.KeyPlateFallback, false, nil, "KeyPlateFallback")
fallback:SetPoint("TOPLEFT", 14, -119)
fallback.myheight = 30
fallback:HookScript("OnClick", update)
controls.KeyPlateFallback = fallback
local hint = general:CreateText(L.KeyPlateHelp, nil, nil, GameFontHighlightSmall, "LEFT", 50)
hint:ClearAllPoints()
hint:SetPoint("TOPLEFT", general.frame, "TOPLEFT", 20, -150)

local fonts = DBM_GUI:MixinSharedMedia3("font", {
	{text = DEFAULT, value = "standardFont"},
	{text = "Arial", value = "Fonts\\ARIALN.TTF"}
})
dropdown(style, "KeyPlateFont", L.FontType, fonts, false, 32)
slider("KeyPlateFontSize", L.FontSize, 8, 24, true, 34)
slider("KeyPlateSize", L.KeyPlateSize, 14, 40, false, 86)
slider("KeyPlateSpacing", L.KeyPlateSpacing, 0, 10, true, 86)
slider("KeyPlateX", L.KeyPlateX, -80, 80, false, 134)
slider("KeyPlateY", L.KeyPlateY, -50, 50, true, 134)
slider("KeyPlateGlow", L.KeyPlateGlow, 0, 10, false, 182)

local function sync()
	syncing = true
	for key, control in pairs(controls) do
		local value = DBM.Options[key]
		if control.mytype == "dropdown" then
			control:SetSelectedValue(value)
		elseif control.mytype == "slider" then
			control:SetValue(value)
		else
			control:SetChecked(value)
		end
	end
	syncing = false
	hint:SetText(plates:Available() and L.KeyPlateHelp or L.KeyPlateUnavailable)
	update()
end

local reset = style:CreateButton(L.Reset, 140, 22, function()
	for key in pairs(controls) do DBM.Options[key] = DBM.DefaultOptions[key] end
	sync()
end)
reset:SetPoint("TOPLEFT", style.frame, "TOP", 40, -174)
reset.myheight = 0

panel.frame:HookScript("OnShow", sync)
