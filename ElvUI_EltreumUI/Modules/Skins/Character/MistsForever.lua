local E = unpack(ElvUI)
if not (E.Mists or E.Forever) then return end

local M = E:GetModule('Misc')
local _G = _G
local next = _G.next
local gsub = _G.gsub
local classcolor = E.myClassColor
local hooksecurefunc = _G.hooksecurefunc
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local PaperDollFrame = _G.PaperDollFrame
local PaperDollItemsFrame = _G.PaperDollItemsFrame
local CharacterModelScene = _G.CharacterModelScene

local C = ElvUI_EltreumUI.CharacterPanelHelpers
local CharacterFrame = C.CharacterFrame
local CharacterFrameBackgroundTexture = C.CharacterFrameBackgroundTexture
local CharacterFrameBackgroundTextureFader = C.CharacterFrameBackgroundTextureFader

local mistsOnShowHooked = false
local mistsSetLabelHooked = false
local mistsUpdateStatsHooked = false
local mistsCollapseExpandHooked = false
local mistsAvgStringHooked = false

local mistsBgCoords = {
	class = { 0, 0.87, 0, 0.60 },
	race = E.Forever and { 0, 0.64, 0, 1 } or { 0, 0.716, 0, 1 },
	default = { 0, 0.716, 0, 1 },
}

local schoolNames = {
	_G.STRING_SCHOOL_ARCANE,
	_G.STRING_SCHOOL_FIRE,
	_G.STRING_SCHOOL_FROST,
	_G.STRING_SCHOOL_NATURE,
	_G.STRING_SCHOOL_SHADOW,
}

local function ApplyMistsModelPosition()
	local camDB = E.db.ElvUI_EltreumUI.skins.charactermodelcam
	local actor = CharacterModelScene:GetPlayerActor()
	if actor then
		actor:SetPosition(0, 0, 0)
		actor:SetPosition(camDB.zoomretail, camDB.xretail, camDB.yretail)
	end
end

local function HandleDelayedFrames()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	local isExpanded = (CharacterFrame.IsRightPaneCollapsed and not CharacterFrame:IsRightPaneCollapsed()) or (not CharacterFrame.IsRightPaneCollapsed and CharacterFrame.Expanded)
	if not E.Forever then
		if _G.ReputationFrame:IsVisible() then
			if skinsDB.classicarmory then
				CharacterFrame:SetHeight(455)
				CharacterFrame:SetWidth(400)
			end
			if skinsDB.expandarmorybg then
				if skinsDB.armorybgtype == "CLASS" then
					CharacterFrameBackgroundTexture:SetTexCoord(0, 0.523, 0, 0.60)
				else
					CharacterFrameBackgroundTexture:SetTexCoord(0, 0.431, 0, 1)
				end
			end
		elseif _G.TokenFrame:IsVisible() then
			if skinsDB.classicarmory then
				CharacterFrame:SetHeight(455)
				CharacterFrame:SetWidth(338)
			end
			if skinsDB.expandarmorybg then
				if skinsDB.armorybgtype == "CLASS" then
					CharacterFrameBackgroundTexture:SetTexCoord(0, 0.442, 0, 0.60)
				else
					CharacterFrameBackgroundTexture:SetTexCoord(0, 0.3645, 0, 1)
				end
			end
		elseif PaperDollFrame:IsVisible() then
			if isExpanded then
				if skinsDB.classicarmory then
					CharacterFrame:SetHeight(455)
					CharacterFrame:SetWidth(665)
					_G.CharacterMainHandSlot:ClearAllPoints()
					_G.CharacterMainHandSlot:SetPoint('CENTER', CharacterFrame, 'CENTER', -145, -202)
				end
				if skinsDB.expandarmorybg then
					if skinsDB.armorybgtype == "CLASS" then
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
					else
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.716, 0, 1)
					end
					C.HideCharacterModelBackground()
				end
			else
				if skinsDB.classicarmory then
					CharacterFrame:SetHeight(455)
					CharacterFrame:SetWidth(470)
					_G.CharacterMainHandSlot:ClearAllPoints()
					_G.CharacterMainHandSlot:SetPoint('CENTER', CharacterFrame, 'CENTER', -47.5, -202) --if not .5 then the item slightly moves
				end
				if skinsDB.expandarmorybg then
					if skinsDB.armorybgtype == "CLASS" then
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.615, 0, 0.60)
					else
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.5062, 0, 1)
					end
					C.HideCharacterModelBackground()
				end
			end
			_G.CharacterFrameTitleText:SetFont(E.LSM:Fetch('font', E.db.general.font), skinsDB.armorynamefontsize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			if skinsDB.classicarmory then
				C.UpdateAvgItemLevelDiff(CharacterFrame.EltruismText2 or CharacterFrame.ItemLevelText, true, true, skinsDB)
				ApplyMistsModelPosition()
			end
		elseif _G.PetModelFrame and _G.PetModelFrame:IsVisible() then
			if isExpanded then
				if skinsDB.classicarmory then
					CharacterFrame:SetHeight(455)
					CharacterFrame:SetWidth(665)
				end
				if skinsDB.expandarmorybg then
					if skinsDB.armorybgtype == "CLASS" then
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
					else
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.716, 0, 1)
					end
					C.HideCharacterModelBackground()
				end
			else
				if skinsDB.classicarmory then
					CharacterFrame:SetHeight(455)
					CharacterFrame:SetWidth(470)
				end
				if skinsDB.expandarmorybg then
					if skinsDB.armorybgtype == "CLASS" then
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.614, 0, 0.60)
					else
						CharacterFrameBackgroundTexture:SetTexCoord(0, 0.5062, 0, 1)
					end
					_G.PetModelFrame.backdrop:Hide()
				end
			end
			if _G.PetPaperDollPetModelBg then
				_G.PetPaperDollPetModelBg:SetAlpha(0)
			end
		end
	elseif skinsDB.expandarmorybg then --forever texture coords fix
		if isExpanded then
			if skinsDB.armorybgtype == "CLASS" then
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
			else
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.64, 0, 1)
			end
		else
			if skinsDB.armorybgtype == "CLASS" then
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.615, 0, 0.60)
			else
				CharacterFrameBackgroundTexture:SetTexCoord(0, 0.404, 0, 1)
			end
		end
	end
end

local function HandleCharacterPanelSize()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if skinsDB.classicarmory then
		if E.Forever then
			C.UpdateAvgItemLevel()
		else
			C.UpdateAvgItemLevelDiff(CharacterFrame.ItemLevelText, true, true, skinsDB)
		end
	end

	--add gradient text to some texts
	if skinsDB.characterskingradients then
		for i = 1, 7 do
			if _G["CharacterStatsPaneCategory"..i.."NameText"] and _G["CharacterStatsPaneCategory"..i].Category then
				_G["CharacterStatsPaneCategory"..i.."NameText"]:SetText(ElvUI_EltreumUI:GradientName(_G["STAT_CATEGORY_".._G["CharacterStatsPaneCategory"..i].Category], E.myclass, nil, nil, skinsDB.characterskingradientscustom))
			end
		end
	elseif skinsDB.statcolors then
		for i = 1, 7 do
			if _G["CharacterStatsPaneCategory"..i.."NameText"] and _G["CharacterStatsPaneCategory"..i].Category then
				_G["CharacterStatsPaneCategory"..i.."NameText"]:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
			end
		end
	end

	HandleDelayedFrames()
	E:Delay(0, HandleDelayedFrames)
	if E.Forever and _G.CharacterFrameRightPaneHost and _G.CharacterFrameRightPaneHost.backdrop then
		_G.CharacterFrameRightPaneHost.backdrop:SetBackdropBorderColor(0, 0, 0, 0)
	end
end

local function OnMistsCharacterShow()
	HandleCharacterPanelSize()
	if CharacterFrame.SetRightPaneCollapsed then
		if PaperDollFrame:IsShown() and CharacterFrame:IsRightPaneCollapsed() then
			CharacterFrame:SetRightPaneCollapsed(false)
		end
	elseif not E.Forever and PaperDollFrame:IsShown() then
		CharacterFrame:Expand() --start expanded
	end
	if IsAddOnLoaded("ElvUI_CataArmory") or IsAddOnLoaded("ReforgedArmory") then --reset the points since cataarmory adjusts and makes the skin look incorrect
		if _G.CharacterFrameTab1 then
			_G.CharacterFrameTab1:ClearAllPoints()
			_G.CharacterFrameTab1:SetPoint('TOPLEFT', CharacterFrame, 'BOTTOMLEFT', 0, 0)
		end
		CharacterFrame.BottomLeftCorner:ClearAllPoints()
		CharacterFrame.BottomLeftCorner:SetPoint('BOTTOMLEFT', CharacterFrame, 'BOTTOMLEFT', 0, 0)
		CharacterFrame.BottomRightCorner:ClearAllPoints()
		CharacterFrame.BottomRightCorner:SetPoint('BOTTOMRIGHT', CharacterFrame, 'BOTTOMRIGHT', 0, 0)
	end
end

local function OnMistsSetLabelAndText(statFrame)
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not (skinsDB.statcolors or skinsDB.characterskingradients) then return end
	if not statFrame.Label then return end

	local font = E.LSM:Fetch('font', E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	local isSLStats = ElvUI_EltreumUI:SLCheck("stats")
	local text = statFrame.Label:GetText()
	if not isSLStats then
		statFrame.Label:SetFont(font, skinsDB.armoryfontsize, flag)
	end
	if text and not text:match("|r") then
		if skinsDB.statcolors then
			statFrame.Label:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		elseif skinsDB.characterskingradients then
			statFrame.Label:SetText(ElvUI_EltreumUI:GradientName(text, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		end
	end
	if not isSLStats and statFrame.Value then
		statFrame.Value:SetFont(font, skinsDB.armoryfontsize, flag)
	end
end

local function OnMistsUpdateStatCategory(categoryFrame)
	if not categoryFrame then return end
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not (skinsDB.statcolors or skinsDB.characterskingradients) then return end

	local categoryInfo = _G.PAPERDOLL_STATCATEGORIES[categoryFrame.Category]
	if not categoryInfo then return end

	local font = E.LSM:Fetch('font', E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	local numVisible = 0
	for _, stat in next, categoryInfo.stats do
		if _G.PAPERDOLL_STATINFO[stat] then
			local statFrame = _G[categoryFrame:GetName().."Stat"..(numVisible + 1)]
			if statFrame and statFrame.Label then
				local text = statFrame.Label:GetText()
				statFrame.Label:SetFont(font, skinsDB.armoryfontsize, flag)
				if text ~= nil and not text:match("|r") then
					if skinsDB.characterskingradients then
						if text:match("|T") then
							for i = 1, #schoolNames do
								local school = schoolNames[i]
								if school and text:match(school) then
									statFrame.Label:SetText(gsub(text, school..":", ElvUI_EltreumUI:GradientName(school..":", E.myclass, nil, nil, skinsDB.characterskingradientscustom)))
									break
								end
							end
						else
							statFrame.Label:SetText(ElvUI_EltreumUI:GradientName(text, E.myclass))
						end
					else
						statFrame.Label:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
					end
				end
				statFrame.Value:SetFont(font, skinsDB.armoryfontsize, flag)
			end
			if statFrame and statFrame:IsShown() then
				numVisible = numVisible + 1
			end
		end
	end
end

local function OnForeverCategoryInit(frame, elementData)
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not (skinsDB.statcolors or skinsDB.characterskingradients) then return end
	if frame.Title and elementData and elementData.name then
		if not ElvUI_EltreumUI:SLCheck("stats") then
			frame.Title:SetFont(E.LSM:Fetch("font", E.db.general.font), skinsDB.armoryfontsize + 2, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
		end
		if skinsDB.characterskingradients then
			frame.Title:SetText(ElvUI_EltreumUI:GradientName(elementData.name, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		elseif skinsDB.statcolors then
			frame.Title:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		end
	end
end

local function OnForeverStatInit(frame)
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not (skinsDB.statcolors or skinsDB.characterskingradients) then return end
	local isSLStats = ElvUI_EltreumUI:SLCheck("stats")
	local font = E.LSM:Fetch('font', E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	if frame.Label then
		if not isSLStats then
			frame.Label:SetFont(font, skinsDB.armoryfontsize, flag)
		end
		local text = frame.Label:GetText()
		if text and not text:match("|r") then
			if skinsDB.characterskingradients then
				frame.Label:SetText(ElvUI_EltreumUI:GradientName(text, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
			elseif skinsDB.statcolors then
				frame.Label:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
			end
		end
	end
	if frame.Value and not isSLStats then
		frame.Value:SetFont(font, skinsDB.armoryfontsize, flag)
	end
end

local function OnMistsUpdateStats()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if skinsDB.classicarmory then
		if E.Forever then
			C.UpdateAvgItemLevel()
		else
			C.UpdateAvgItemLevelDiff(CharacterFrame.ItemLevelText, true, true, skinsDB)
		end
	end
end

function C.ApplyFlavorCharacterStats()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	local font = E.LSM:Fetch("font", E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

	--expand and skin the panel
	if skinsDB.classicarmory then
		if _G["GearManagerToggleButton"] then
			_G["GearManagerToggleButton"]:GetNormalTexture():SetTexCoord(0.20, 0.80, 0.16, 0.85)
			_G["GearManagerToggleButton"]:GetPushedTexture():SetTexCoord(0.20, 0.80, 0.16, 0.85)
			_G["GearManagerToggleButton"]:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square")
		end

		CharacterFrame:SetHeight(455)
		CharacterFrame:SetWidth(665)
		if _G.CharacterFrameInsetRight and _G.CharacterFrameInset then
			_G.CharacterFrameInsetRight:SetPoint('TOPLEFT', _G.CharacterFrameInset, 'TOPRIGHT', 130, 0)
			_G.CharacterHandsSlot:SetPoint('TOPRIGHT', _G.CharacterFrameInsetRight, 'TOPLEFT', 0, -3)
		end
		_G.CharacterMainHandSlot:ClearAllPoints()
		_G.CharacterMainHandSlot:SetPoint('BOTTOMLEFT', PaperDollItemsFrame, 'BOTTOMLEFT', 195, 20)
		if CharacterModelScene then
			CharacterModelScene:ClearAllPoints()
			CharacterModelScene:SetPoint('TOPLEFT', _G.CharacterHeadSlot, -5, 5)
			CharacterModelScene:SetPoint('RIGHT', _G.CharacterHandsSlot, 5, 5)
			CharacterModelScene:SetPoint('BOTTOM', _G.CharacterMainHandSlot, 0, -5)
			ApplyMistsModelPosition()
		end

		if not E.Forever and _G.PaperDollFrame.EquipmentManagerPane then
			_G.PaperDollFrame.EquipmentManagerPane:ClearAllPoints()
			_G.PaperDollFrame.EquipmentManagerPane:SetPoint("RIGHT", CharacterFrame, "RIGHT", -30, -20)
			_G.PaperDollFrame.EquipmentManagerPane.ScrollBox:ClearAllPoints()
			_G.PaperDollFrame.EquipmentManagerPane.ScrollBox:SetPoint("TOP", _G.PaperDollFrame.EquipmentManagerPane, "TOP", 0, -30)
		end

		if _G.CharacterFrameExpandButton then
			_G.CharacterFrameExpandButton:ClearAllPoints()
			_G.CharacterFrameExpandButton:SetPoint("BOTTOMRIGHT", CharacterFrame, "BOTTOMRIGHT", 0, 0)
		end

		if not E.Forever and _G.PaperDollFrame.TitleManagerPane then
			_G.PaperDollFrame.TitleManagerPane:ClearAllPoints()
			_G.PaperDollFrame.TitleManagerPane:SetPoint("RIGHT", CharacterFrame, "RIGHT", -40, -20)
			_G.PaperDollFrame.TitleManagerPane.ScrollBox:ClearAllPoints()
			_G.PaperDollFrame.TitleManagerPane.ScrollBox:SetPoint("RIGHT", CharacterFrame, "RIGHT", -40, -20)
		end

		if not mistsOnShowHooked then
			CharacterFrame:HookScript("OnShow", OnMistsCharacterShow)
			PaperDollFrame:HookScript("OnShow", HandleCharacterPanelSize)
			PaperDollFrame:HookScript("OnHide", HandleCharacterPanelSize)
			_G.ReputationFrame:HookScript("OnShow", HandleCharacterPanelSize)
			_G.TokenFrame:HookScript("OnShow", HandleCharacterPanelSize)
			if _G.PetModelFrame then
				_G.PetModelFrame:HookScript("OnShow", HandleCharacterPanelSize)
			end
			mistsOnShowHooked = true
		end

		if not E.Forever then
			_G.CharacterMainHandSlot:ClearAllPoints()
			_G.CharacterMainHandSlot:SetPoint('CENTER', CharacterFrame, 'CENTER', -145, -202)
		end

		if E.Forever then
			if _G.CharacterFrameTitleText then
				if _G.PaperDollLevelInfo then
					CharacterFrame.EltruismText5:SetPoint("BOTTOM", _G.PaperDollLevelInfo, "BOTTOM", 0, -10)
					CharacterFrame.EltruismText5:SetParent(_G.PaperDollLevelInfo)
				else
					CharacterFrame.EltruismText5:SetPoint("BOTTOM", _G.CharacterFrameTitleText, "BOTTOM", 0, -20)
					CharacterFrame.EltruismText5:SetParent(PaperDollFrame)
				end
			else
				CharacterFrame.EltruismText5:SetPoint("TOP", CharacterModelScene, "TOP", 0, 20)
				CharacterFrame.EltruismText5:SetParent(PaperDollFrame)
			end

			CharacterFrame.EltruismText2:SetPoint("BOTTOM", CharacterFrame.EltruismText5, "BOTTOM", 0, -13)
			CharacterFrame.EltruismText2:SetParent(_G.PaperDollLevelInfo)
			CharacterFrame.EltruismText2:SetTextColor(classcolor.r, classcolor.g, classcolor.b, 1)
			CharacterFrame.EltruismText2:SetFont(font, skinsDB.armoryfontsize, flag)

			CharacterFrame.EltruismText5:SetTextColor(1, 1, 1, 1)
			CharacterFrame.EltruismText5:SetFont(font, skinsDB.armoryfontsize, flag)
			local _, specName = ElvUI_EltreumUI:CheckForeverSpec()
			CharacterFrame.EltruismText5:SetText(specName)

			if CharacterModelScene.ControlFrame and not CharacterModelScene.ControlFrame.EltruismAdjusted then
				local point, relativeTo, relativePoint, xOfs, yOfs = CharacterModelScene.ControlFrame:GetPoint()
				if point then
					CharacterModelScene.ControlFrame:ClearAllPoints()
					CharacterModelScene.ControlFrame:SetPoint(point, relativeTo, relativePoint, xOfs, yOfs - 15)
					CharacterModelScene.ControlFrame.EltruismAdjusted = true
				end
			end
		end
	end

	--add gradient text to stats
	if (skinsDB.statcolors or skinsDB.characterskingradients) and not mistsSetLabelHooked then
		hooksecurefunc('PaperDollFrame_SetLabelAndText', OnMistsSetLabelAndText)
		if _G.PaperDollFrame_UpdateStatCategory then
			hooksecurefunc('PaperDollFrame_UpdateStatCategory', OnMistsUpdateStatCategory)
		end
		local CategoryMixin = _G.CharacterStatFrameCategoryScrollBoxElementMixin
		local StatMixin = _G.CharacterStatFrameScrollBoxBaseElementMixin
		if CategoryMixin and CategoryMixin.Init then
			hooksecurefunc(CategoryMixin, 'Init', OnForeverCategoryInit)
		end
		if StatMixin and StatMixin.Init then
			hooksecurefunc(StatMixin, 'Init', OnForeverStatInit)
		end
		mistsSetLabelHooked = true
	end

	--add and expand art
	if skinsDB.expandarmorybg then
		CharacterModelScene.BackgroundTopRight:Hide()
		CharacterModelScene.BackgroundBotLeft:Hide()
		CharacterModelScene.BackgroundBotRight:Hide()
		CharacterModelScene.BackgroundTopLeft:SetAllPoints(CharacterModelScene)
		local overlay = _G.CharacterModelFrameBackgroundOverlay or CharacterModelScene.BackgroundOverlay
		if overlay then
			overlay:SetAllPoints(CharacterModelScene)
		end

		C.ApplyArmoryBackground(CharacterFrameBackgroundTexture, CharacterFrameBackgroundTextureFader, CharacterFrame, CharacterFrame, "ARTWORK", 6, mistsBgCoords.class, mistsBgCoords.race, mistsBgCoords.default, nil, E.myclass, E.myrace, skinsDB)

		if CharacterModelScene.backdrop then
			CharacterModelScene.backdrop:Hide()
		end
		C.HideCharacterModelBackground()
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

		if E.Forever then
			CharacterFrame.EltruismText2:SetPoint("BOTTOM", CharacterFrame.EltruismText5, "BOTTOM", 0, -13)
			CharacterFrame.EltruismText2:SetParent(_G.PaperDollLevelInfo)
			CharacterFrame.EltruismText2:SetTextColor(classcolor.r, classcolor.g, classcolor.b, 1)
			CharacterFrame.EltruismText2:SetFont(font, skinsDB.armoryfontsize, flag)
		end
	end

	if not mistsUpdateStatsHooked then
		hooksecurefunc("PaperDollFrame_UpdateStats", OnMistsUpdateStats)
		mistsUpdateStatsHooked = true
	end

	--add class crest
	C.ApplyClassCrest(CharacterModelScene, 256, nil, skinsDB)

	if not mistsCollapseExpandHooked then
		hooksecurefunc(CharacterFrame, "Collapse", HandleCharacterPanelSize)
		hooksecurefunc(CharacterFrame, "Expand", HandleCharacterPanelSize)
		if CharacterFrame.SetRightPaneCollapsed then
			hooksecurefunc(CharacterFrame, "SetRightPaneCollapsed", HandleCharacterPanelSize)
		end
		mistsCollapseExpandHooked = true
	end

	if IsAddOnLoaded("ElvUI_CataArmory") or IsAddOnLoaded("ReforgedArmory") then
		E.db["cataarmory"]["character"]["enchant"]["MainHandSlot"]["anchorPoint"] = "TOPLEFT"
		E.db["cataarmory"]["character"]["enchant"]["MainHandSlot"]["growthDirection"] = "UP_LEFT"
		E.db["cataarmory"]["character"]["enchant"]["MainHandSlot"]["xOffset"] = 0
		E.db["cataarmory"]["character"]["enchant"]["MainHandSlot"]["yOffset"] = 2
		E.db["cataarmory"]["character"]["enchant"]["RangedSlot"]["anchorPoint"] = "TOPRIGHT"
		E.db["cataarmory"]["character"]["enchant"]["RangedSlot"]["xOffset"] = 0
		E.db["cataarmory"]["character"]["enchant"]["SecondaryHandSlot"]["anchorPoint"] = "TOPLEFT"
		E.db["cataarmory"]["character"]["enchant"]["SecondaryHandSlot"]["growthDirection"] = "UP_RIGHT"
		E.db["cataarmory"]["character"]["enchant"]["SecondaryHandSlot"]["yOffset"] = 2
	end

	if not mistsAvgStringHooked then
		hooksecurefunc(M, "UpdateAverageString", OnMistsUpdateStats)
		mistsAvgStringHooked = true
	end
end
