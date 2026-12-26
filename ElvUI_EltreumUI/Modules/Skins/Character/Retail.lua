local E, L = unpack(ElvUI)
if not E.Retail then return end

local _G = _G
local unpack = _G.unpack
local classcolor = E.myClassColor
local mathfloor = _G.math.floor
local mathceil = _G.math.ceil
local stringformat = _G.string.format
local format = _G.format
local CreateFrame = _G.CreateFrame
local hooksecurefunc = _G.hooksecurefunc
local GetUnitSpeed = _G.GetUnitSpeed
local canaccessvalue = _G.canaccessvalue
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local CharacterStatsPane = _G.CharacterStatsPane
local CharacterModelScene = _G.CharacterModelScene
local PaperDollFrame = _G.PaperDollFrame
local PaperDollItemsFrame = _G.PaperDollItemsFrame
local NORMAL_FONT_COLOR = _G.NORMAL_FONT_COLOR
local MANA_REGEN = _G.MANA_REGEN

local C = ElvUI_EltreumUI.CharacterPanelHelpers
local CharacterFrame = C.CharacterFrame
local CharacterFrameBackgroundTexture = C.CharacterFrameBackgroundTexture
local CharacterFrameBackgroundTextureFader = C.CharacterFrameBackgroundTextureFader
local ilvlGradColorLeft = C.ilvlGradColorLeft
local ilvlGradColorRight = C.ilvlGradColorRight

local function EnsureRetailStatsFrames()
	if CharacterFrame.EltruismExtraStats then return end
	CharacterFrame.EltruismClassResource = CharacterFrame:CreateFontString(nil, "ARTWORK")
	CharacterFrame.EltruismClassResourceDesc = CharacterFrame:CreateFontString(nil, "ARTWORK")
	CharacterFrame.EltruismClassResourceDescTooltip = CreateFrame("Frame", "EltruismClassResourceDesc")
	CharacterFrame.EltruismClassResource2 = CharacterFrame:CreateFontString(nil, "ARTWORK")
	CharacterFrame.EltruismClassResourceDesc2 = CharacterFrame:CreateFontString(nil, "ARTWORK")
	CharacterFrame.EltruismClassResourceDescTooltip2 = CreateFrame("Frame", "EltruismClassResourceDesc2")
	CharacterFrame.EltruismExtraStats = CreateFrame("StatusBar", nil, CharacterStatsPane)
	CharacterFrame.EltruismExtraStats:SetMinMaxValues(0, 100)
	CharacterFrame.EltruismExtraStats:SetValue(100)
	CharacterFrame.EltruismExtraStats2 = CreateFrame("StatusBar", nil, CharacterStatsPane)
	CharacterFrame.EltruismExtraStats2:SetMinMaxValues(0, 100)
	CharacterFrame.EltruismExtraStats2:SetValue(100)
	CharacterFrame.EltruismExtraStatsFont = CharacterFrame:CreateFontString(nil, "ARTWORK")
	CharacterFrame.EltruismSpeed = CharacterFrame:CreateFontString(nil, "ARTWORK")
	CharacterFrame.EltruismSpeedDesc = CharacterFrame:CreateFontString(nil, "ARTWORK")
	CharacterFrame.EltruismSpeedDescTooltip = CreateFrame("Frame", "EltruismSpeedDesc")
end

local extraStatsTooltipHooked = false
local extraStatsAnchored = false
local extraStatsHidden = false
local retailOnShowHooked = false
local retailSetLabelHooked = false
local retailCollapseExpandHooked = false
local frameOnHideHooked = false

local retailBgCoords = {
	class = { 0, 0.87, 0, 0.60 },
	race = { 0, 0.716, 0, 1 },
	default = { 0, 0.716, 0, 1 },
}

local function ApplyStatusBarGradient(barTexture)
	local gradDB = E.db.ElvUI_EltreumUI.unitframes.gradientmode
	if gradDB.customcolor or gradDB.npcustomcolor then
		barTexture:SetGradient(gradDB.orientation, ElvUI_EltreumUI:GradientColorsCustom(E.myclass, true, false))
	else
		barTexture:SetGradient(gradDB.orientation, ElvUI_EltreumUI:GradientColors(E.myclass, true, false))
	end
end

local function ApplyCategoryStatusLines(title, line1Name, line2Name, totalWidth)
	local width = (totalWidth - title:GetStringWidth()) / 2
	local barTex = E.LSM:Fetch("statusbar", "ElvUI Norm1")

	if not title.StatusLine then
		title.StatusLine = CreateFrame("StatusBar", line1Name, CharacterStatsPane)
		title.StatusLine:SetMinMaxValues(0, 100)
		title.StatusLine:SetValue(100)
	end
	title.StatusLine:SetSize(width, 4)
	title.StatusLine:SetPoint("RIGHT", title, "LEFT", 0, -1)
	title.StatusLine:SetStatusBarTexture(barTex)
	ApplyStatusBarGradient(title.StatusLine:GetStatusBarTexture())

	if not title.StatusLine2 then
		title.StatusLine2 = CreateFrame("StatusBar", line2Name, CharacterStatsPane)
		title.StatusLine2:SetMinMaxValues(0, 100)
		title.StatusLine2:SetValue(100)
	end
	title.StatusLine2:SetSize(width, 4)
	title.StatusLine2:SetPoint("LEFT", title, "RIGHT", -1, -1)
	title.StatusLine2:SetStatusBarTexture(barTex)
	ApplyStatusBarGradient(title.StatusLine2:GetStatusBarTexture())
end

local function ApplyRetailModelPosition()
	local camDB = E.db.ElvUI_EltreumUI.skins.charactermodelcam
	local actor = CharacterModelScene:GetPlayerActor()
	if actor then
		actor:SetPosition(0, 0, 0)
		actor:SetPosition(camDB.zoomretail, camDB.xretail, camDB.yretail)
	end
end

local function ApplyRetailCollapsedWidth()
	CharacterFrame:SetWidth(540)
	ApplyRetailModelPosition()
end

local function ApplyRetailExpandedWidth()
	CharacterFrame:SetWidth(700)
	ApplyRetailModelPosition()
end

local function SetupExtraStatsTooltipScripts()
	if extraStatsTooltipHooked then return end
	extraStatsTooltipHooked = true

	CharacterFrame.EltruismSpeedDescTooltip:SetScript("OnEnter", function()
		_G["GameTooltip"]:SetOwner(CharacterFrame.EltruismSpeedDescTooltip, 'ANCHOR_RIGHT')
		local speed = GetUnitSpeed("player")
		if ElvUI_EltreumUI:IsThisASafeSecret(speed, true) then
			_G["GameTooltip"]:AddLine(format(_G.CR_SPEED_TOOLTIP, stringformat('%.2f', speed), ((speed / 7) * 100)))
		end
		_G["GameTooltip"]:Show()
	end)
	CharacterFrame.EltruismSpeedDescTooltip:SetScript("OnLeave", function()
		_G["GameTooltip"]:Hide()
	end)

	CharacterFrame.EltruismClassResourceDescTooltip:SetScript("OnEnter", function()
		_G["GameTooltip"]:SetOwner(CharacterFrame.EltruismClassResourceDescTooltip, 'ANCHOR_RIGHT')
		if E.myclass == 'HUNTER' then
			_G["GameTooltip"]:AddLine(_G.STAT_FOCUS_REGEN_TOOLTIP)
		elseif E.myclass == 'ROGUE' or E.myclass == 'DRUID' or E.myclass == 'MONK' then
			_G["GameTooltip"]:AddLine(_G.STAT_ENERGY_REGEN_TOOLTIP)
		elseif E.myclass == 'DEATHKNIGHT' then
			_G["GameTooltip"]:AddLine(_G.STAT_RUNE_REGEN_TOOLTIP)
		elseif E.myclass == 'MAGE' or E.myclass == 'SHAMAN' or E.myclass == 'WARLOCK' or E.myclass == 'PALADIN' or E.myclass == 'PRIEST' then
			_G["GameTooltip"]:AddLine(_G.MANA_REGEN_TOOLTIP)
		end
		_G["GameTooltip"]:Show()
	end)
	CharacterFrame.EltruismClassResourceDescTooltip:SetScript("OnLeave", function()
		_G["GameTooltip"]:Hide()
	end)

	CharacterFrame.EltruismClassResourceDescTooltip2:SetScript("OnEnter", function()
		_G["GameTooltip"]:SetOwner(CharacterFrame.EltruismClassResourceDescTooltip2, 'ANCHOR_RIGHT')
		if E.myclass == 'DRUID' or E.myclass == 'MONK' then
			_G["GameTooltip"]:AddLine(_G.MANA_REGEN_TOOLTIP)
		end
		_G["GameTooltip"]:Show()
	end)
	CharacterFrame.EltruismClassResourceDescTooltip2:SetScript("OnLeave", function()
		_G["GameTooltip"]:Hide()
	end)
end

local function SetExtraStatsAlpha(alpha)
	local hidden = (alpha == 0)
	if extraStatsHidden == hidden then return end
	extraStatsHidden = hidden
	CharacterFrame.EltruismSpeed:SetAlpha(alpha)
	CharacterFrame.EltruismClassResource:SetAlpha(alpha)
	CharacterFrame.EltruismClassResource2:SetAlpha(alpha)
	CharacterFrame.EltruismSpeedDesc:SetAlpha(alpha)
	CharacterFrame.EltruismClassResourceDesc:SetAlpha(alpha)
	CharacterFrame.EltruismClassResourceDesc2:SetAlpha(alpha)
end

local function UpdateRetailStats()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if ElvUI_EltreumUI:SLCheck("stats") then
		if CharacterStatsPane.OffenseCategory and CharacterStatsPane.OffenseCategory.backdrop and CharacterStatsPane.OffenseCategory.backdrop:IsShown() then
			CharacterStatsPane.OffenseCategory.backdrop:Hide()
		end
		if CharacterStatsPane.AttributesCategory and CharacterStatsPane.AttributesCategory.backdrop and CharacterStatsPane.AttributesCategory.backdrop:IsShown() then
			CharacterStatsPane.AttributesCategory.backdrop:Hide()
		end
		if CharacterStatsPane.EnhancementsCategory and CharacterStatsPane.EnhancementsCategory.backdrop and CharacterStatsPane.EnhancementsCategory.backdrop:IsShown() then
			CharacterStatsPane.EnhancementsCategory.backdrop:Hide()
		end
		return
	end

	C.UpdateAvgItemLevelDiff(CharacterFrame.ItemLevelText, false, false, skinsDB)
	if not skinsDB.classicarmoryeltruismstats then return end

	local rawSpeed = GetUnitSpeed("player")
	if ElvUI_EltreumUI:IsThisASafeSecret(rawSpeed, true) then
		CharacterFrame.EltruismSpeed:SetText(mathceil((rawSpeed / 7) * 100).."%")
	end

	local _, manaRegen = _G.GetManaRegen()
	local powerRegen = _G.GetPowerRegen()
	local manaText, powerText
	if canaccessvalue(manaRegen) and canaccessvalue(powerRegen) then
		manaRegen = mathfloor(manaRegen * 5.0)
		manaText = _G.BreakUpLargeNumbers(manaRegen)
		powerText = _G.BreakUpLargeNumbers(powerRegen)
	else
		manaText = manaRegen
		powerText = powerRegen
	end

	if E.myclass == 'HUNTER' or E.myclass == 'ROGUE' or E.myclass == 'DRUID' or E.myclass == 'MONK' then
		CharacterFrame.EltruismClassResource:SetText(powerText)
		if E.myclass == 'DRUID' or E.myclass == 'MONK' then
			CharacterFrame.EltruismClassResource2:SetText(manaText)
		end
	elseif E.myclass == 'MAGE' or E.myclass == 'SHAMAN' or E.myclass == 'WARLOCK' or E.myclass == 'PALADIN' or E.myclass == 'PRIEST' then
		CharacterFrame.EltruismClassResource:SetText(manaText)
	elseif E.myclass == 'DEATHKNIGHT' then
		local _, regenRate = _G.GetRuneCooldown(1)
		if regenRate and regenRate > 0 then
			CharacterFrame.EltruismClassResource:SetText(format(_G.STAT_RUNE_REGEN_FORMAT, regenRate))
		end
	end

	local number = CharacterStatsPane.statsFramePool:GetNumActive()
	if E.db.ElvUI_EltreumUI.dev then
		ElvUI_EltreumUI:Print("Number of stats: "..number)
	end

	local yOffset = (number <= 7) and -90 or (-90 - (number - 7) * 10)
	CharacterFrame.EltruismExtraStatsFont:ClearAllPoints()
	CharacterFrame.EltruismExtraStatsFont:SetPoint("TOP", CharacterStatsPane.EnhancementsCategory.Title, "BOTTOM", 0, yOffset)

	if number < 13 then
		SetExtraStatsAlpha(1)
		if not extraStatsAnchored then
			CharacterFrame.EltruismSpeed:SetPoint("TOP", CharacterFrame.EltruismExtraStatsFont, "BOTTOM", 60, -10)
			CharacterFrame.EltruismSpeed:SetSize(50, 5)
			CharacterFrame.EltruismSpeed:SetJustifyH("RIGHT")
			CharacterFrame.EltruismClassResource:SetPoint("TOP", CharacterFrame.EltruismSpeed, "BOTTOM", 0, -10)
			CharacterFrame.EltruismClassResource:SetSize(50, 5)
			CharacterFrame.EltruismClassResource:SetJustifyH("RIGHT")
			CharacterFrame.EltruismClassResource2:SetPoint("TOP", CharacterFrame.EltruismClassResource, "BOTTOM", 0, -10)
			CharacterFrame.EltruismClassResource2:SetJustifyH("RIGHT")
			CharacterFrame.EltruismClassResource2:SetSize(50, 5)

			CharacterFrame.EltruismSpeedDesc:SetPoint("TOP", CharacterFrame.EltruismExtraStatsFont, "BOTTOM", -7, -10)
			CharacterFrame.EltruismSpeedDesc:SetJustifyH("LEFT")
			CharacterFrame.EltruismSpeedDesc:SetSize(150, 5)
			CharacterFrame.EltruismClassResourceDesc:SetPoint("TOP", CharacterFrame.EltruismSpeedDesc, "BOTTOM", 0, -10)
			CharacterFrame.EltruismClassResourceDesc:SetJustifyH("LEFT")
			CharacterFrame.EltruismClassResourceDesc:SetSize(150, 5)
			CharacterFrame.EltruismClassResourceDesc2:SetPoint("TOP", CharacterFrame.EltruismClassResourceDesc, "BOTTOM", 0, -10)
			CharacterFrame.EltruismClassResourceDesc2:SetJustifyH("LEFT")
			CharacterFrame.EltruismClassResourceDesc2:SetSize(150, 5)

			CharacterFrame.EltruismSpeedDescTooltip:SetPoint("TOP", CharacterFrame.EltruismExtraStatsFont, "BOTTOM", 42, -10)
			CharacterFrame.EltruismClassResourceDescTooltip:SetPoint("TOP", CharacterFrame.EltruismSpeedDesc, "BOTTOM", 0, -10)
			CharacterFrame.EltruismClassResourceDescTooltip2:SetPoint("TOP", CharacterFrame.EltruismClassResourceDesc, "BOTTOM", 0, -10)
			extraStatsAnchored = true
		end
	else
		SetExtraStatsAlpha(0)
	end
end

local function OnRetailCharacterShow()
	C.UpdateAvgItemLevelDiff(CharacterFrame.ItemLevelText, false, false, E.db.ElvUI_EltreumUI.skins)
	E:Delay(0, ApplyRetailModelPosition)
end

local function OnRetailSetLabelAndText(statFrame)
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not skinsDB.statcolors then return end
	local font = E.LSM:Fetch('font', E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	local isSLStats = ElvUI_EltreumUI:SLCheck("stats")

	if statFrame.Label then
		local text = statFrame.Label:GetText()
		if not isSLStats then
			statFrame.Label:SetFont(font, skinsDB.armoryfontsize, flag)
		end
		if text and not text:match("|r") then
			statFrame.Label:SetText(ElvUI_EltreumUI:GradientName(text, E.myclass))
		end
		if not isSLStats and statFrame.Value then
			statFrame.Value:SetFont(font, skinsDB.armoryfontsize, flag)
		end
	end
	if skinsDB.classicarmory and skinsDB.classicarmoryeltruismstats and CharacterFrame.EltruismSpeedDesc then
		if not isSLStats then
			CharacterFrame.EltruismSpeedDesc:SetFont(font, skinsDB.armoryfontsize, flag)
			local resText = CharacterFrame.EltruismClassResourceDesc:GetText()
			if resText ~= nil and not resText:match("|r") then
				CharacterFrame.EltruismClassResourceDesc:SetText(ElvUI_EltreumUI:GradientName(resText, E.myclass))
			end
			local res2Text = CharacterFrame.EltruismClassResourceDesc2:GetText()
			if res2Text ~= nil and not res2Text:match("|r") then
				CharacterFrame.EltruismClassResourceDesc2:SetText(ElvUI_EltreumUI:GradientName(res2Text, E.myclass))
			end
		end
		local speedText = CharacterFrame.EltruismSpeedDesc:GetText()
		if speedText and not speedText:match("|r") then
			CharacterFrame.EltruismSpeedDesc:SetText(ElvUI_EltreumUI:GradientName(_G.STAT_MOVEMENT_SPEED, E.myclass))
		end
	end
	if isSLStats then
		local offText = CharacterStatsPane.OffenseCategory.Title:GetText()
		if offText and not offText:match("|r") then
			CharacterStatsPane.OffenseCategory.Title:SetText(ElvUI_EltreumUI:GradientName(offText, E.myclass))
		end
		local defText = CharacterStatsPane.DefenseCategory.Title:GetText()
		if defText and not defText:match("|r") then
			CharacterStatsPane.DefenseCategory.Title:SetText(ElvUI_EltreumUI:GradientName(defText, E.myclass))
		end
	end
end

local function OnRetailCollapse()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if PaperDollFrame:IsVisible() then
		_G.CharacterFrameTitleText:SetFont(E.LSM:Fetch('font', E.db.general.font), skinsDB.armorynamefontsize - 6, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
		if skinsDB.classicarmory then
			E:Delay(0, ApplyRetailCollapsedWidth)
			C.UpdateAvgItemLevelDiff(CharacterFrame.ItemLevelText, false, false, skinsDB)
		end
		if skinsDB.expandarmorybg then
			if skinsDB.armorybgtype == "CLASS" then
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
			else
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.716, 0, 1)
			end
			if ElvUI_EltreumUI:SLCheck('char') then
				local SNL = unpack(_G.ElvUI_ShadowLight)
				SNL.ArmoryModelStyleView:Hide('Character')
			end
			C.HideCharacterModelBackground()
		end
	elseif skinsDB.expandarmorybg then
		if skinsDB.armorybgtype == "CLASS" then
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
		else
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.346, 0, 1)
		end
	end
end

local function OnRetailExpand()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if PaperDollFrame:IsVisible() then
		_G.CharacterFrameTitleText:SetFont(E.LSM:Fetch('font', E.db.general.font), skinsDB.armorynamefontsize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
		if skinsDB.classicarmory then
			C.UpdateAvgItemLevelDiff(CharacterFrame.ItemLevelText, false, false, skinsDB)
			E:Delay(0, ApplyRetailExpandedWidth)
		end
		if skinsDB.expandarmorybg then
			if skinsDB.armorybgtype == "CLASS" then
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
			else
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.716, 0, 1)
			end
			C.HideCharacterModelBackground()
			if ElvUI_EltreumUI:SLCheck('char') then
				local SNL = unpack(_G.ElvUI_ShadowLight)
				SNL.ArmoryModelStyleView:Hide('Character')
			end
		end
	elseif skinsDB.expandarmorybg then
		if skinsDB.armorybgtype == "CLASS" then
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
		else
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.346, 0, 1)
		end
	end
end

local function OnCharacterFrameHide()
	if _G.CharacterFrameInset.backdrop and _G.CharacterFrameInset.backdrop:IsVisible() then
		_G.CharacterFrameInset.backdrop:Hide()
	end
end

local function SetGradientOrClassColor(fontString, labelText, skinsDB)
	local current = fontString:GetText()
	if skinsDB.characterskingradients then
		if not current or not current:match("|r") then
			fontString:SetText(ElvUI_EltreumUI:GradientName(labelText, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		end
	else
		fontString:SetText(labelText)
		fontString:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
	end
end

function C.ApplyFlavorCharacterStats()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	local font = E.LSM:Fetch("font", E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	local isSLStats = ElvUI_EltreumUI:SLCheck("stats")
	local hasDeja = IsAddOnLoaded('DejaCharacterStats')

	--expand and skin the panel
	if skinsDB.classicarmory then
		EnsureRetailStatsFrames()
		--color the avg item level
		if CharacterStatsPane.ItemLevelFrame.leftGradient and CharacterStatsPane.ItemLevelFrame.rightGradient then
			local itemlevelcolorsleft, itemlevelcolorsright
			if E.db.ElvUI_EltreumUI.unitframes.gradientmode.customcolor or E.db.ElvUI_EltreumUI.unitframes.gradientmode.npcustomcolor then
				itemlevelcolorsleft, itemlevelcolorsright = ElvUI_EltreumUI:GetGradientCustomColor(E.myclass)
			else
				itemlevelcolorsleft, itemlevelcolorsright = ElvUI_EltreumUI:GetGradientDefaultColor(E.myclass)
			end
			ilvlGradColorLeft.r, ilvlGradColorLeft.g, ilvlGradColorLeft.b, ilvlGradColorLeft.a = itemlevelcolorsleft.r, itemlevelcolorsleft.g, itemlevelcolorsleft.b, 1
			ilvlGradColorRight.r, ilvlGradColorRight.g, ilvlGradColorRight.b, ilvlGradColorRight.a = itemlevelcolorsright.r, itemlevelcolorsright.g, itemlevelcolorsright.b, 0
			CharacterStatsPane.ItemLevelFrame.leftGradient:SetGradient('Horizontal', ilvlGradColorLeft, ilvlGradColorRight)
			CharacterStatsPane.ItemLevelFrame.rightGradient:SetGradient('Horizontal', ilvlGradColorRight, ilvlGradColorLeft)
		end

		CharacterFrame:SetHeight(455)
		_G.CharacterFrameInsetRight:SetPoint('TOPLEFT', _G.CharacterFrameInset, 'TOPRIGHT', 130, 0)
		_G.CharacterHandsSlot:SetPoint('TOPRIGHT', _G.CharacterFrameInsetRight, 'TOPLEFT', 0, -3)
		_G.CharacterMainHandSlot:SetPoint('BOTTOMLEFT', PaperDollItemsFrame, 'BOTTOMLEFT', 195, 20)
		if CharacterModelScene then
			CharacterModelScene:ClearAllPoints()
			CharacterModelScene:SetPoint('TOPLEFT', _G.CharacterHeadSlot, -5, 5)
			CharacterModelScene:SetPoint('RIGHT', _G.CharacterHandsSlot, 5, 5)
			CharacterModelScene:SetPoint('BOTTOM', _G.CharacterMainHandSlot, 0, -5)
			ApplyRetailModelPosition()
		end

		if _G.PaperDollFrame.EquipmentManagerPane then
			_G.PaperDollFrame.EquipmentManagerPane:ClearAllPoints()
			_G.PaperDollFrame.EquipmentManagerPane:SetPoint("RIGHT", CharacterFrame, "RIGHT", -30, -20)
			_G.PaperDollFrame.EquipmentManagerPane.ScrollBox:ClearAllPoints()
			_G.PaperDollFrame.EquipmentManagerPane.ScrollBox:SetPoint("TOP", _G.PaperDollFrame.EquipmentManagerPane, "TOP", 0, -30)
		end

		if _G.PaperDollFrame.TitleManagerPane then
			_G.PaperDollFrame.TitleManagerPane:ClearAllPoints()
			_G.PaperDollFrame.TitleManagerPane:SetPoint("RIGHT", CharacterFrame, "RIGHT", -40, -20)
			_G.PaperDollFrame.TitleManagerPane.ScrollBox:ClearAllPoints()
			_G.PaperDollFrame.TitleManagerPane.ScrollBox:SetPoint("RIGHT", CharacterFrame, "RIGHT", -40, -20)
		end

		if not isSLStats and not hasDeja then
			CharacterStatsPane.ItemLevelCategory.backdrop:Hide()
			CharacterStatsPane.ItemLevelCategory.Title:SetFont(font, skinsDB.armoryfontsize + 6, flag)
			CharacterStatsPane.AttributesCategory.backdrop:Hide()
			CharacterStatsPane.AttributesCategory.Title:SetFont(font, skinsDB.armoryfontsize + 6, flag)
			CharacterStatsPane.EnhancementsCategory.backdrop:Hide()
			CharacterStatsPane.EnhancementsCategory.Title:SetFont(font, skinsDB.armoryfontsize + 6, flag)
		end

		if skinsDB.classicarmoryeltruismstats then
			CharacterFrame.EltruismExtraStatsFont:SetFont(font, skinsDB.armoryfontsize + 6, flag)
			CharacterFrame.EltruismExtraStatsFont:SetPoint("TOP", CharacterStatsPane, "BOTTOM", 0, -85)
			CharacterFrame.EltruismExtraStatsFont:SetParent(CharacterStatsPane)
		end

		if isSLStats and not hasDeja then
			CharacterStatsPane.ItemLevelCategory.backdrop:Hide()
			CharacterStatsPane.OffenseCategory.backdrop:Hide()
			SetGradientOrClassColor(CharacterStatsPane.OffenseCategory.Title, CharacterStatsPane.OffenseCategory.Title:GetText(), skinsDB)
			ApplyCategoryStatusLines(CharacterStatsPane.OffenseCategory.Title, "EltruismOffenseCategory", "EltruismOffenseCategoryLine2", 300)

			CharacterStatsPane.DefenseCategory.backdrop:Hide()
			SetGradientOrClassColor(CharacterStatsPane.DefenseCategory.Title, CharacterStatsPane.DefenseCategory.Title:GetText(), skinsDB)
			ApplyCategoryStatusLines(CharacterStatsPane.DefenseCategory.Title, "EltruismDefenseCategory", "EltruismDefenseCategoryLine2", 300)

			local linewidthsle3 = ((300 - CharacterStatsPane.EnhancementsCategory.Title:GetStringWidth()) / 2)
			if CharacterStatsPane.EnhancementsCategory.Title.StatusLine then
				CharacterStatsPane.EnhancementsCategory.Title.StatusLine:SetSize(linewidthsle3 + 8, 4)
			end
			if CharacterStatsPane.EnhancementsCategory.Title.StatusLine2 then
				CharacterStatsPane.EnhancementsCategory.Title.StatusLine2:SetSize(linewidthsle3 + 8, 4)
			end
		end

		--extra stats
		if skinsDB.classicarmoryeltruismstats then
			CharacterFrame.EltruismSpeed:SetFont(font, skinsDB.armoryfontsize, flag)
			CharacterFrame.EltruismSpeed:SetTextColor(1, 1, 1)
			CharacterFrame.EltruismSpeed:SetText("PLACEHOLDER	")
			CharacterFrame.EltruismSpeed:SetPoint("CENTER", CharacterStatsPane, 70, -163)
			CharacterFrame.EltruismSpeed:SetParent(CharacterStatsPane)
			CharacterFrame.EltruismSpeed:SetJustifyH("RIGHT")
			CharacterFrame.EltruismSpeed:SetShadowColor(0, 0, 0, 1)
			CharacterFrame.EltruismSpeed:SetShadowOffset(1, 0)
			CharacterFrame.EltruismSpeedDesc:SetFont(font, skinsDB.armoryfontsize, flag)
			CharacterFrame.EltruismSpeedDesc:SetTextColor(NORMAL_FONT_COLOR.r, NORMAL_FONT_COLOR.g, NORMAL_FONT_COLOR.b)
			CharacterFrame.EltruismSpeedDesc:SetPoint("CENTER", CharacterStatsPane, "CENTER", -29, -163)
			CharacterFrame.EltruismSpeedDesc:SetParent(CharacterStatsPane)
			CharacterFrame.EltruismSpeedDesc:SetJustifyH("LEFT")
			CharacterFrame.EltruismSpeedDesc:SetShadowColor(0, 0, 0, 1)
			CharacterFrame.EltruismSpeedDesc:SetShadowOffset(1, 0)
			SetGradientOrClassColor(CharacterFrame.EltruismSpeedDesc, _G.STAT_MOVEMENT_SPEED, skinsDB)
			CharacterFrame.EltruismSpeedDescTooltip:SetSize(190, 15)
			CharacterFrame.EltruismSpeedDescTooltip:SetPoint("TOP", CharacterStatsPane, "BOTTOM", 0, -163)
			CharacterFrame.EltruismSpeedDescTooltip:SetParent(CharacterStatsPane)
			CharacterFrame.EltruismSpeedDescTooltip:Show()

			CharacterFrame.EltruismClassResource:SetFont(font, skinsDB.armoryfontsize, flag)
			CharacterFrame.EltruismClassResource:SetTextColor(1, 1, 1)
			CharacterFrame.EltruismClassResource:SetText("PLACEHOLDER")
			CharacterFrame.EltruismClassResource:SetPoint("CENTER", CharacterStatsPane, 72, -176)
			CharacterFrame.EltruismClassResource:SetParent(CharacterStatsPane)
			CharacterFrame.EltruismClassResource:SetJustifyH("RIGHT")
			CharacterFrame.EltruismClassResource:SetShadowColor(0, 0, 0, 1)
			CharacterFrame.EltruismClassResource:SetShadowOffset(1, 0)
			CharacterFrame.EltruismClassResourceDesc:SetFont(font, skinsDB.armoryfontsize, flag)
			CharacterFrame.EltruismClassResourceDesc:SetText("PLACEHOLDER")
			CharacterFrame.EltruismClassResourceDesc:SetTextColor(NORMAL_FONT_COLOR.r, NORMAL_FONT_COLOR.g, NORMAL_FONT_COLOR.b)
			CharacterFrame.EltruismClassResourceDesc:SetPoint("CENTER", CharacterStatsPane, -46, -176)
			CharacterFrame.EltruismClassResourceDesc:SetParent(CharacterStatsPane)
			CharacterFrame.EltruismClassResourceDesc:SetJustifyH("LEFT")
			CharacterFrame.EltruismClassResourceDesc:SetShadowColor(0, 0, 0, 1)
			CharacterFrame.EltruismClassResourceDesc:SetShadowOffset(1, 0)
			CharacterFrame.EltruismClassResourceDescTooltip:SetSize(190, 15)
			CharacterFrame.EltruismClassResourceDescTooltip:SetPoint("TOP", CharacterStatsPane, "BOTTOM", 0, -176)
			CharacterFrame.EltruismClassResourceDescTooltip:SetParent(CharacterStatsPane)
			if E.myclass == 'HUNTER' or E.myclass == 'ROGUE' or E.myclass == 'DRUID' or E.myclass == 'MONK' or E.myclass == 'DEATHKNIGHT' or E.myclass == 'MAGE' or E.myclass == 'SHAMAN' or E.myclass == 'WARLOCK' or E.myclass == 'PALADIN' or E.myclass == 'PRIEST' then
				CharacterFrame.EltruismClassResource:Show()
				CharacterFrame.EltruismClassResourceDesc:Show()
				CharacterFrame.EltruismClassResourceDescTooltip:Show()
				local GetSpecialization = _G.C_SpecializationInfo and _G.C_SpecializationInfo.GetSpecialization or _G.GetSpecialization
				local GetSpecializationInfo = _G.C_SpecializationInfo and _G.C_SpecializationInfo.GetSpecializationInfo or _G.GetSpecializationInfo
				local currentSpec = GetSpecialization and GetSpecialization()
				if currentSpec and GetSpecializationInfo then
					local id = GetSpecializationInfo(currentSpec)
					if id == 264 or id == 257 or id == 256 or id == 65 or id == 270 or id == 105 then
						CharacterFrame.EltruismClassResource:Hide()
						CharacterFrame.EltruismClassResourceDesc:Hide()
						CharacterFrame.EltruismClassResourceDescTooltip:Hide()
					end
				end
			else
				CharacterFrame.EltruismClassResource:Hide()
				CharacterFrame.EltruismClassResourceDesc:Hide()
				CharacterFrame.EltruismClassResourceDescTooltip:Hide()
			end

			CharacterFrame.EltruismClassResource2:SetFont(font, skinsDB.armoryfontsize, flag)
			CharacterFrame.EltruismClassResource2:SetTextColor(1, 1, 1)
			CharacterFrame.EltruismClassResource2:SetPoint("CENTER", CharacterStatsPane, 72, -189)
			CharacterFrame.EltruismClassResource2:SetParent(CharacterStatsPane)
			CharacterFrame.EltruismClassResource2:SetJustifyH("RIGHT")
			CharacterFrame.EltruismClassResource2:SetShadowColor(0, 0, 0, 1)
			CharacterFrame.EltruismClassResource2:SetShadowOffset(1, 0)
			CharacterFrame.EltruismClassResourceDesc2:SetFont(font, skinsDB.armoryfontsize, flag)
			CharacterFrame.EltruismClassResourceDesc2:SetTextColor(NORMAL_FONT_COLOR.r, NORMAL_FONT_COLOR.g, NORMAL_FONT_COLOR.b)
			CharacterFrame.EltruismClassResourceDesc2:SetPoint("CENTER", CharacterStatsPane, -44, -189)
			CharacterFrame.EltruismClassResourceDesc2:SetParent(CharacterStatsPane)
			CharacterFrame.EltruismClassResourceDesc2:SetJustifyH("LEFT")
			CharacterFrame.EltruismClassResourceDesc2:SetShadowColor(0, 0, 0, 1)
			CharacterFrame.EltruismClassResourceDesc2:SetShadowOffset(1, 0)
			CharacterFrame.EltruismClassResourceDesc2:SetText(MANA_REGEN)
			CharacterFrame.EltruismClassResourceDescTooltip2:SetSize(190, 15)
			CharacterFrame.EltruismClassResourceDescTooltip2:SetPoint("TOP", CharacterStatsPane, "BOTTOM", 0, -189)
			CharacterFrame.EltruismClassResourceDescTooltip2:SetParent(CharacterStatsPane)
			if E.myclass == 'DRUID' or E.myclass == 'MONK' then
				CharacterFrame.EltruismClassResource2:Show()
				CharacterFrame.EltruismClassResourceDesc2:Show()
				CharacterFrame.EltruismClassResourceDescTooltip2:Show()
			else
				CharacterFrame.EltruismClassResource2:Hide()
				CharacterFrame.EltruismClassResourceDesc2:Hide()
				CharacterFrame.EltruismClassResourceDescTooltip2:Hide()
			end

			SetupExtraStatsTooltipScripts()

			if E.myclass == 'HUNTER' then
				SetGradientOrClassColor(CharacterFrame.EltruismClassResourceDesc, _G.STAT_FOCUS_REGEN, skinsDB)
			elseif E.myclass == 'ROGUE' then
				SetGradientOrClassColor(CharacterFrame.EltruismClassResourceDesc, _G.STAT_ENERGY_REGEN, skinsDB)
			elseif E.myclass == 'DRUID' or E.myclass == 'MONK' then
				SetGradientOrClassColor(CharacterFrame.EltruismClassResourceDesc, _G.STAT_ENERGY_REGEN, skinsDB)
				SetGradientOrClassColor(CharacterFrame.EltruismClassResourceDesc2, MANA_REGEN, skinsDB)
			elseif E.myclass == 'DEATHKNIGHT' then
				SetGradientOrClassColor(CharacterFrame.EltruismClassResourceDesc, _G.STAT_RUNE_REGEN, skinsDB)
			elseif E.myclass == 'MAGE' or E.myclass == 'SHAMAN' or E.myclass == 'WARLOCK' or E.myclass == 'PALADIN' or E.myclass == 'PRIEST' then
				SetGradientOrClassColor(CharacterFrame.EltruismClassResourceDesc, MANA_REGEN, skinsDB)
			else
				CharacterFrame.EltruismClassResourceDesc2:SetText('')
			end
		end

		if not retailOnShowHooked then
			CharacterFrame:HookScript("OnShow", OnRetailCharacterShow)
			hooksecurefunc("PaperDollFrame_UpdateStats", UpdateRetailStats)
			retailOnShowHooked = true
		end

		if skinsDB.classicarmoryeltruismstats then
			CharacterFrame.EltruismExtraStatsFont:SetText(_G.OTHER)
			if not skinsDB.statcolors and not skinsDB.characterskingradients then
				CharacterFrame.EltruismExtraStatsFont:SetTextColor(1, 1, 1)
			end
		end
		CharacterStatsPane.ItemLevelCategory.Title:SetText(L["Item Level"])
		CharacterStatsPane.AttributesCategory.Title:SetText(_G.STAT_CATEGORY_ATTRIBUTES)
		CharacterStatsPane.EnhancementsCategory.Title:SetText(_G.STAT_CATEGORY_ENHANCEMENTS)

		if not skinsDB.characterskingradients then
			CharacterStatsPane.ItemLevelCategory.Title:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
			if skinsDB.classicarmoryeltruismstats then
				CharacterFrame.EltruismExtraStatsFont:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
			end
			CharacterStatsPane.AttributesCategory.Title:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
			CharacterStatsPane.EnhancementsCategory.Title:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		end

		ApplyCategoryStatusLines(CharacterStatsPane.ItemLevelCategory.Title, "EltruismItemLevelCategoryLine", "EltruismItemLevelCategoryLine2", isSLStats and 300 or 193)
		ApplyCategoryStatusLines(CharacterStatsPane.AttributesCategory.Title, "EltruismAttributesCategoryLine", "EltruismAttributesCategoryLine2", isSLStats and 300 or 194)
		ApplyCategoryStatusLines(CharacterStatsPane.EnhancementsCategory.Title, "EltruismEnhancementsCategoryLine", "EltruismEnhancementsCategoryLine2", isSLStats and 300 or 193)

		if skinsDB.classicarmoryeltruismstats then
			local linewidth4 = ((193 - CharacterFrame.EltruismExtraStatsFont:GetStringWidth()) / 2)
			local barTex = E.LSM:Fetch("statusbar", "ElvUI Norm1")
			CharacterFrame.EltruismExtraStats:SetSize(linewidth4, 4)
			CharacterFrame.EltruismExtraStats:SetPoint("RIGHT", CharacterFrame.EltruismExtraStatsFont, "LEFT", 0, -1)
			CharacterFrame.EltruismExtraStats:SetStatusBarTexture(barTex)
			ApplyStatusBarGradient(CharacterFrame.EltruismExtraStats:GetStatusBarTexture())
			CharacterFrame.EltruismExtraStats2:SetSize(linewidth4, 4)
			CharacterFrame.EltruismExtraStats2:SetPoint("LEFT", CharacterFrame.EltruismExtraStatsFont, "RIGHT", 0, -1)
			CharacterFrame.EltruismExtraStats2:SetStatusBarTexture(barTex)
			ApplyStatusBarGradient(CharacterFrame.EltruismExtraStats2:GetStatusBarTexture())
		end

		if isSLStats and skinsDB.classicarmoryeltruismstats then
			CharacterFrame.EltruismExtraStatsFont:Hide()
			CharacterFrame.EltruismExtraStats:Hide()
			CharacterFrame.EltruismExtraStats2:Hide()
			CharacterFrame.EltruismSpeed:Hide()
			CharacterFrame.EltruismSpeedDesc:Hide()
			CharacterFrame.EltruismSpeedDescTooltip:Hide()
			CharacterFrame.EltruismClassResource:Hide()
			CharacterFrame.EltruismClassResourceDesc:Hide()
			CharacterFrame.EltruismClassResourceDescTooltip:Hide()
			CharacterFrame.EltruismClassResource2:Hide()
			CharacterFrame.EltruismClassResourceDesc2:Hide()
			CharacterFrame.EltruismClassResourceDescTooltip2:Hide()
		end
	end

	--add gradient text to some texts
	if skinsDB.characterskingradients then
		if skinsDB.classicarmory and skinsDB.classicarmoryeltruismstats and CharacterFrame.EltruismSpeedDesc then
			CharacterFrame.EltruismExtraStatsFont:SetText(ElvUI_EltreumUI:GradientName(_G.OTHER, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		end
		CharacterStatsPane.ItemLevelCategory.Title:SetText(ElvUI_EltreumUI:GradientName(L["Item Level"], E.myclass))
		CharacterStatsPane.AttributesCategory.Title:SetText(ElvUI_EltreumUI:GradientName(_G.STAT_CATEGORY_ATTRIBUTES, E.myclass))
		CharacterStatsPane.EnhancementsCategory.Title:SetText(ElvUI_EltreumUI:GradientName(_G.STAT_CATEGORY_ENHANCEMENTS, E.myclass))
	end

	--add gradient text to stats
	if skinsDB.statcolors and not retailSetLabelHooked then
		hooksecurefunc('PaperDollFrame_SetLabelAndText', OnRetailSetLabelAndText)
		retailSetLabelHooked = true
	end

	--add and expand art
	if skinsDB.expandarmorybg then
		if ElvUI_EltreumUI:SLCheck('char') then
			local SNL = unpack(_G.ElvUI_ShadowLight)
			SNL.ArmoryModelStyleView:Hide('Character')
		end

		C.ApplyArmoryBackground(CharacterFrameBackgroundTexture, CharacterFrameBackgroundTextureFader, CharacterFrame, CharacterFrame, "ARTWORK", 6, retailBgCoords.class, retailBgCoords.race, retailBgCoords.default, nil, E.myclass, E.myrace, skinsDB)

		local overlay = _G.CharacterModelFrameBackgroundOverlay or (CharacterModelScene and CharacterModelScene.BackgroundOverlay)
		if overlay then
			overlay:SetAllPoints(CharacterModelScene)
		end
		if CharacterModelScene and CharacterModelScene.backdrop then
			CharacterModelScene.backdrop:Hide()
		end
		C.HideCharacterModelBackground()

		if not frameOnHideHooked then
			CharacterFrame:HookScript("OnHide", OnCharacterFrameHide)
			frameOnHideHooked = true
		end
	else
		C.HideArmoryBackground()
	end

	--fixing the background with expanded panel but no expanded art
	if skinsDB.classicarmory and not skinsDB.expandarmorybg then
		_G.CharacterModelFrameBackgroundTopLeft:ClearAllPoints()
		_G.CharacterModelFrameBackgroundTopRight:ClearAllPoints()
		_G.CharacterModelFrameBackgroundBotLeft:ClearAllPoints()
		_G.CharacterModelFrameBackgroundBotRight:ClearAllPoints()
		_G.CharacterModelFrameBackgroundTopLeft:SetPoint("TOPLEFT", CharacterModelScene, "TOPLEFT", 0, 0)
		_G.CharacterModelFrameBackgroundTopLeft:SetWidth(404)
		_G.CharacterModelFrameBackgroundTopLeft:SetHeight(309)
		_G.CharacterModelFrameBackgroundBotLeft:SetPoint("BOTTOMLEFT", CharacterModelScene, "BOTTOMLEFT", 0, -54)
		_G.CharacterModelFrameBackgroundBotLeft:SetWidth(404)
		_G.CharacterModelFrameBackgroundTopRight:SetPoint("TOPRIGHT", CharacterModelScene, "TOPRIGHT", 0, 0)
		_G.CharacterModelFrameBackgroundTopRight:SetWidth(60)
		_G.CharacterModelFrameBackgroundTopRight:SetHeight(309)
		_G.CharacterModelFrameBackgroundBotRight:SetPoint("BOTTOMRIGHT", CharacterModelScene, "BOTTOMRIGHT", 0, -54)
		_G.CharacterModelFrameBackgroundBotRight:SetWidth(60)
	end

	--add class crest
	C.ApplyClassCrest(CharacterModelScene, 256, nil, skinsDB)

	if not retailCollapseExpandHooked then
		hooksecurefunc(CharacterFrame, "Collapse", OnRetailCollapse)
		hooksecurefunc(CharacterFrame, "Expand", OnRetailExpand)
		retailCollapseExpandHooked = true
	end
end
