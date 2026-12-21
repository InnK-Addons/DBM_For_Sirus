-- *********************************************************
-- **               Deadly Boss Mods - GUI                **
-- **            http://www.deadlybossmods.com            **
-- *********************************************************
--
-- This addon is written and copyrighted by:
--    * Paul Emmerich (Tandanu @ EU-Aegwynn) (DBM-Core)
--    * Martin Verges (Nitram @ EU-Azshara) (DBM-GUI)
--
-- The localizations are written by:
--    * enGB/enUS: Tandanu				http://www.deadlybossmods.com
--    * deDE: Tandanu					http://www.deadlybossmods.com
--    * zhCN: Diablohu					http://wow.gamespot.com.cn
--    * ruRU: BootWin					bootwin@gmail.com
--    * zhTW: Hman						herman_c1@hotmail.com
--    * zhTW: Azael/kc10577				kc10577@hotmail.com
--    * koKR: BlueNyx/nBlueWiz			bluenyx@gmail.com / everfinale@gmail.com
--    * esES: Interplay/1nn7erpLaY      http://www.1nn7erpLaY.com
--
-- Special thanks to:
--    * Arta (DBM-Party)
--    * Omegal @ US-Whisperwind (some patches, and DBM-Party updates)
--    * Tennberg (a lot of fixes in the enGB/enUS localization)
--
--
-- The code of this addon is licensed under a Creative Commons Attribution-Noncommercial-Share Alike 3.0 License. (see license.txt)
-- All included textures and sounds are copyrighted by their respective owners, license information for these media files can be found in the modules that make use of them.
--
--
--  You are free:
--    * to Share - to copy, distribute, display, and perform the work
--    * to Remix - to make derivative works
--  Under the following conditions:
--    * Attribution. You must attribute the work in the manner specified by the author or licensor (but not in any way that suggests that they endorse you or your use of the work). (A link to http://www.deadlybossmods.com is sufficient)
--    * Noncommercial. You may not use this work for commercial purposes.
--    * Share Alike. If you alter, transform, or build upon this work, you may distribute the resulting work only under the same or similar license to this one.
--
local L = DBM_GUI_L

local pairs, next, type, ipairs, setmetatable, mfloor, mmax = pairs, next, type, ipairs, setmetatable, math.floor, math.max
local CreateFrame, GameFontNormalSmall = CreateFrame, GameFontNormalSmall
local DBM = DBM

local defaultFont, defaultFontSize = GameFontHighlightSmall:GetFont()

local function replaceSpellLinks(id)
	local spellId = tonumber(id)
	local spellName = DBM:GetSpellInfo(spellId)
	if not spellName then
		spellName = DBM_CORE_L.UNKNOWN
		DBM:Debug("Spell ID does not exist: "..spellId)
	end
	return ("|cff71d5ff|Hspell:%d|h%s|h|r"):format(spellId, spellName)
end

function DBM_GUI:CreateListFrame(name, parent, step, update)
	local list = CreateFrame("Frame", name, parent)
	list.offset = 0
	list:SetBackdrop({
		bgFile = "Interface\\ChatFrame\\ChatFrameBackground",
		edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
		tile = true, tileSize = 16, edgeSize = 16,
		insets = { left = 3, right = 3, top = 5, bottom = 3 }
	})
	list:SetBackdropColor(0.1, 0.1, 0.1, 0.6)
	list:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)
	local track = CreateFrame("Frame", "$parentList", list)
	track:Hide()
	track:SetWidth(24)
	track:SetPoint("TOPRIGHT", -3, -3)
	track:SetPoint("BOTTOMRIGHT", -3, 3)
	track:SetBackdrop({edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12})
	track:SetBackdropBorderColor(0.6, 0.6, 0.6, 0.6)
	local slider = CreateFrame("Slider", "$parentScrollBar", track, "UIPanelScrollBarTemplate")
	slider:SetPoint("TOPRIGHT", 0, -20)
	slider:SetPoint("BOTTOMLEFT", 0, 19)
	local up = _G[slider:GetName() .. "ScrollUpButton"]
	local down = _G[slider:GetName() .. "ScrollDownButton"]
	up:SetScript("OnClick", function() slider:SetValue(slider:GetValue() - step) end)
	down:SetScript("OnClick", function() slider:SetValue(slider:GetValue() + step) end)
	local function updateButtons()
		local _, max = slider:GetMinMaxValues()
		if slider:GetValue() > 0 then up:Enable() else up:Disable() end
		if slider:GetValue() < max then down:Enable() else down:Disable() end
	end
	slider:SetScript("OnMinMaxChanged", updateButtons)
	slider:SetScript("OnValueChanged", function(_, value)
		updateButtons()
		local offset = mfloor(value / step + 0.5)
		if offset ~= list.offset then
			list.offset = offset
			update(list)
		end
	end)
	slider:SetMinMaxValues(0, 0)
	slider:SetValueStep(step)
	slider:SetValue(0)
	list:EnableMouseWheel(true)
	list:SetScript("OnMouseWheel", function(_, delta)
		if not track:IsShown() then return end
		slider:SetValue(slider:GetValue() - delta * step)
	end)
	return list, track, slider
end

local tabFrame1, tabFrame1List, tabFrame1ScrollBar = DBM_GUI:CreateListFrame("DBM_GUI_DropDown", DBM_GUI_OptionsFrame, 1, function(list)
	if list.dropdown then list:Refresh() end
end)
tabFrame1:Hide()
tabFrame1:SetFrameStrata("TOOLTIP")
tabFrame1:SetClampedToScreen(true)
tabFrame1:SetBackdropColor(0.1, 0.1, 0.1, 1)
tabFrame1:SetBackdropBorderColor(0.4, 0.4, 0.4)
tabFrame1List:SetWidth(18)
_G[tabFrame1ScrollBar:GetName() .. "ScrollUpButton"]:SetSize(12, 12)
_G[tabFrame1ScrollBar:GetName() .. "ScrollDownButton"]:SetSize(12, 12)
_G[tabFrame1ScrollBar:GetName() .. "ThumbTexture"]:SetSize(12, 16)

local ClickFrame = CreateFrame("Button", nil, UIParent)
ClickFrame:SetFrameStrata("FULLSCREEN_DIALOG")
ClickFrame:SetAllPoints(UIParent)
ClickFrame:RegisterForClicks("AnyDown")
ClickFrame:SetScript("OnClick", function()
	tabFrame1:Hide()
end)
ClickFrame:Hide()
tabFrame1:SetScript("OnHide", function()
	ClickFrame:Hide()
end)

tabFrame1.buttons = {}
for i = 1, 10 do
	local button = CreateFrame("Button", tabFrame1:GetName() .. "Button" .. i, tabFrame1, "UIDropDownMenuButtonTemplate")
	_G[button:GetName() .. "Check"]:Hide()
-- _G[button:GetName() .. "UnCheck"]:Hide()
	button:SetFrameLevel(tabFrame1ScrollBar:GetFrameLevel() - 1)
	if i == 1 then
		button:SetPoint("TOPLEFT", tabFrame1, "TOPLEFT", 11, -4) -- VERIFY
	else
		button:SetPoint("TOPLEFT", tabFrame1.buttons[i - 1]:GetName(), "BOTTOMLEFT")
	end
	button:SetScript("OnEnter", function(self)
		_G[self:GetName() .. "Highlight"]:Show()
	end)
	button:SetScript("OnLeave", function(self)
		_G[self:GetName() .. "Highlight"]:Hide()
	end)
	button:SetScript("OnClick", function(self)
		self:GetParent():Hide()
		self:GetParent().dropdown.value = self.entry.value
		self:GetParent().dropdown.text = self.entry.text
		if self.entry.sound then
			DBM:PlaySoundFile(self.entry.value)
		end
		if self.entry.func then
			self.entry.func(self.entry.value)
		end
		if self:GetParent().dropdown.callfunc then
			self:GetParent().dropdown.callfunc(self.entry.value)
		end
		_G[self:GetParent().dropdown:GetName() .. "Text"]:SetText(self.entry.text)
	end)
	function button:Reset()
		_G[self:GetName() .. "NormalText"]:SetFont(defaultFont, defaultFontSize)
		self:Hide()
		self.entry = nil
		self:SetText("")
		self:SetBackdrop(nil)
	end
	tabFrame1.buttons[i] = button
end

function tabFrame1:ShowMenu()
	for i = 1, #self.buttons do
		local button, entry = self.buttons[i], self.dropdown.values[i + self.offset]
		button:Reset()
		if entry then
			button:Show()
			button:SetHeight(16)
			button:SetText((entry.value == self.dropdown.value and "|TInterface\\Buttons\\UI-CheckBox-Check:0|t" or "   ") .. entry.text)
			button.entry = entry
			if entry.texture then
				button.backdropInfo = {
					bgFile	= entry.value
				}
				button:SetBackdrop(button.backdropInfo)
			end
		end
	end
end

function tabFrame1:ShowFontMenu()
	for i = 1, #self.buttons do
		local button, entry = self.buttons[i], self.dropdown.values[i + self.offset]
		button:Reset()
		if entry then
			button:Show()
			button:SetHeight(16)
			_G[button:GetName() .. "NormalText"]:SetFont(entry.font and entry.value or defaultFont, entry.fontsize or defaultFontSize, entry.flag and entry.value)
			button:SetText((entry.value == self.dropdown.value and "|TInterface\\Buttons\\UI-CheckBox-Check:0|t" or "   ") .. entry.text)
			button.entry = entry
		end
	end
end

function tabFrame1:Refresh()
	local count = #self.dropdown.values
	if count == 0 then self:Hide() return end
	local limit = mmax(0, count - #self.buttons)
	tabFrame1ScrollBar:SetMinMaxValues(0, limit)
	self.offset = mfloor(tabFrame1ScrollBar:GetValue() + 0.5)
	self:Show()
	if self.dropdown.values[1].font or (#self.dropdown.values > 1 and self.dropdown.values[2].flag) then
		self:ShowFontMenu()
	else
		self:ShowMenu()
	end
	self:SetHeight(math.min(count, #self.buttons) * 16 + 8)
	if limit > 0 then tabFrame1List:Show() else tabFrame1List:Hide() end
	local field = _G[self.dropdown:GetName() .. "Field"]
	local bwidth = field:GetWidth() * field:GetEffectiveScale() / self:GetEffectiveScale()
	for _, button in pairs(self.buttons) do
		bwidth = mmax(bwidth, button:GetTextWidth() + 16)
	end
	for _, button in pairs(self.buttons) do
		button:SetWidth(bwidth)
	end
	self:SetWidth(bwidth + 16 + (limit > 0 and tabFrame1List:GetWidth() or 0))
	ClickFrame:Show()
end

local dropdownPrototype = CreateFrame("Frame")

local function mediaPath(value)
	if type(value) == "string" and value:find("[/\\]") then
		return value:lower():gsub("/", "\\")
	end
end

function dropdownPrototype:SetSelectedValue(selected)
	if type(self.values) ~= "table" then return end
	local path = mediaPath(selected)
	self.value, self.text = selected, path and selected:match("[^/\\]+$")
	for _, entry in ipairs(self.values) do
		if entry.value == selected or entry.text == selected or (path and mediaPath(entry.value) == path) then
			self.value, self.text = entry.value, entry.text
			break
		end
	end
	_G[self:GetName() .. "Text"]:SetText(self.text)
end

function DBM_GUI:CreateDropdown(title, values, vartype, var, callfunc, width, height, parent)
	-- Check Values
	if type(values) == "table" then
		for _, entry in next, values do
			if entry.text then
				if entry.text:find("%$spell:") then
					entry.text = entry.text:gsub("%$spell:(%d+)", replaceSpellLinks)
				end
			else
				entry.text = "Missing entry.text"
			end
			if entry.value == nil then entry.value = entry.text end
		end
	end

	-- font strings do not support hyperlinks, so check if we need one...
	if title and title:find("%$spell:") then
		title = title:gsub("%$spell:(%d+)", replaceSpellLinks)
	end

	-- Create the Dropdown Frame
	local dropdown = CreateFrame("Frame", "DBM_GUI_DropDown" .. self:GetNewID(), parent or self.frame, "UIDropDownMenuTemplate")
	dropdown.mytype = "dropdown"
	dropdown.width = width
	dropdown.values = values
	dropdown.callfunc = callfunc
	local dropdownText = _G[dropdown:GetName() .. "Text"]
	if not width then
		width = 120 -- minimum size
		if title ~= L.FontType and title ~= L.FontStyle and title ~= L.FontShadow then --Force font menus to always be fixed 120 width
			for _, v in ipairs(values) do
				dropdownText:SetText(v.text)
				width = mmax(width, dropdownText:GetStringWidth())
			end
		end
	end
	dropdown:SetSize(width + 30, height or 32)
	dropdown:SetScript("OnHide", function(self)
		if tabFrame1.dropdown == self then tabFrame1:Hide() end
	end)
	dropdownText:SetWidth(width + 30)
	dropdownText:SetJustifyH("LEFT")
	dropdownText:SetPoint("LEFT", dropdown:GetName() .. "Left", 30, 2)
	_G[dropdown:GetName() .. "Middle"]:SetWidth(width + 30)
	local dropdownButton = _G[dropdown:GetName() .. "Button"]
	local field = CreateFrame("Button", "$parentField", dropdown)
	field:SetPoint("TOPLEFT", dropdown, "TOPLEFT", 20, -3)
	field:SetPoint("BOTTOMRIGHT", dropdownButton, "BOTTOMLEFT")
	field:SetScript("OnClick", function()
		if dropdownButton:IsEnabled() then dropdownButton:Click() end
	end)
	dropdownButton:SetScript("OnMouseDown", nil)
	dropdownButton:SetScript("OnClick", function(self)
		DBM:PlaySound(856)
		local close = tabFrame1:IsShown() and tabFrame1.dropdown == dropdown
		tabFrame1:Hide()
		tabFrame1.dropdown = nil
		if close then return end
		tabFrame1ScrollBar:SetValue(0)
		tabFrame1.dropdown = dropdown
		tabFrame1:ClearAllPoints()
		local height = math.min(#dropdown.values, #tabFrame1.buttons) * 16 + 8
		if (self:GetBottom() or 0) * self:GetEffectiveScale() < (height + 3) * tabFrame1:GetEffectiveScale() then
			tabFrame1:SetPoint("BOTTOMRIGHT", self, "TOPRIGHT", 0, 3)
		else
			tabFrame1:SetPoint("TOPRIGHT", self, "BOTTOMRIGHT", 0, -3)
		end
		tabFrame1:Refresh()
	end)
	if title ~= nil and title ~= "" then
		local titleText = dropdown:CreateFontString(dropdown:GetName() .. "TitleText", "BACKGROUND")
		titleText:SetPoint("BOTTOMLEFT", dropdown, "TOPLEFT", 21, 1)
		titleText:SetFontObject(GameFontNormalSmall)
		titleText:SetText(title)
	end
	if vartype and vartype == "DBM" and DBM.Options[var] ~= nil then
		dropdown:SetScript("OnShow", function()
			dropdown:SetSelectedValue(DBM.Options[var])
		end)
	elseif vartype and vartype == "DBT" then
		dropdown:SetScript("OnShow", function()
			dropdown:SetSelectedValue(DBT.Options[var])
		end)
	elseif vartype then
		dropdown:SetScript("OnShow", function()
			dropdown:SetSelectedValue(vartype.Options[var])
		end)
	else -- For external modules like DBM-RaidLeadTools
		dropdownPrototype.SetSelectedValue(dropdown, var)
	end
	return setmetatable(dropdown, {
		__index = dropdownPrototype
	})
end
