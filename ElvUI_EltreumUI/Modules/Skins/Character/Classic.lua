local E, L = unpack(ElvUI)
if not (E.Classic or E.TBC or E.Wrath) then return end

local _G = _G
local pairs = _G.pairs
local mathfloor = _G.math.floor
local classcolor = E.myClassColor
local CreateFrame = _G.CreateFrame
local hooksecurefunc = _G.hooksecurefunc
local SetCVar = _G.C_CVar and _G.C_CVar.SetCVar or _G.SetCVar
local GetSpecializationInfo = _G.C_SpecializationInfo and _G.C_SpecializationInfo.GetSpecializationInfo
local PaperDollFrame = _G.PaperDollFrame
local PaperDollItemsFrame = _G.PaperDollItemsFrame
local CharacterModelFrame = _G.CharacterModelFrame
local CharacterNameText = _G.CharacterNameText
local CharacterTitleText = _G.CharacterTitleText
local CharacterLevelText = _G.CharacterLevelText
local SkillFrame = _G.SkillFrame

local C = ElvUI_EltreumUI.CharacterPanelHelpers
local CharacterFrame = C.CharacterFrame
local ClassCrestFrame = C.ClassCrestFrame
local CharacterFrameBackgroundTexture = C.CharacterFrameBackgroundTexture
local CharacterFrameBackgroundTextureFader = C.CharacterFrameBackgroundTextureFader
local InvSlotIdTable = C.InvSlotIdTable

if E.TBC or E.Wrath then
	local tbcStatLineDefs = {
		{ "PlayerStatFrameLeft2", "EltruismStatLine12" },
		{ "PlayerStatFrameLeft4", "EltruismStatLine22" },
		{ "PlayerStatFrameLeft6", "EltruismStatLine32" },
		{ "PlayerStatFrameRight2", "EltruismStatLine52" },
		{ "PlayerStatFrameRight4", "EltruismStatLine62" },
		{ "PlayerStatFrameRight6", "EltruismStatLine7" },
	}
	for i = 1, #tbcStatLineDefs do
		local frame = _G[tbcStatLineDefs[i][1]]
		frame.StatusLine = CreateFrame("StatusBar", tbcStatLineDefs[i][2], PaperDollItemsFrame)
		frame.StatusLine:SetMinMaxValues(0, 100)
		frame.StatusLine:SetValue(100)
	end
elseif E.Classic then
	local classicStatLineDefs = {
		{ "CharacterArmorFrame", "EltruismStatLine3" },
		{ "CharacterAttackPowerFrame", "EltruismStatLine4" },
		{ "CharacterRangedAttackFrame", "EltruismStatLine5" },
		{ "CharacterRangedDamageFrame", "EltruismStatLine6" },
		{ "CharacterStatFrame2", "EltruismStatLine1" },
		{ "CharacterStatFrame4", "EltruismStatLine2" },
	}
	for i = 1, #classicStatLineDefs do
		local frame = _G[classicStatLineDefs[i][1]]
		frame.StatusLine = CreateFrame("StatusBar", classicStatLineDefs[i][2], PaperDollItemsFrame)
		frame.StatusLine:SetMinMaxValues(0, 100)
		frame.StatusLine:SetValue(100)
	end
end

local classicUpdateStatsHooked = false
local classicToggleHooked = false
local classicResizeHooked = false

local classicBgCoords = {
	class = { 0, 0.87, 0, 0.60 },
	race = { 0, 0.716, 0, 1 },
	default = { 0, 0.716, 0, 1 },
}

local classicExtraStatNames = {
	"CharacterArmorFrame",
	"CharacterAttackFrame",
	"CharacterAttackPowerFrame",
	"CharacterDamageFrame",
	"CharacterRangedAttackFrame",
	"CharacterRangedAttackPowerFrame",
	"CharacterRangedDamageFrame",
}

local classicStatusLineNames = {
	"CharacterStatFrame2",
	"CharacterStatFrame4",
	"CharacterArmorFrame",
	"CharacterAttackPowerFrame",
	"CharacterRangedAttackFrame",
	"CharacterRangedDamageFrame",
}

local function ApplyLabelStyle(label, font, fontSize, flag, colorize, useGradient, customGradient)
	if not label then return end
	label:SetFont(font, fontSize, flag)
	if not colorize then return end
	local text = label:GetText()
	if text ~= nil and not text:match("|r") then
		if useGradient then
			label:SetText(ElvUI_EltreumUI:GradientName(text, E.myclass, nil, nil, customGradient))
		else
			label:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		end
	end
end

local function RefreshClassicStatLabels(colorize)
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	local font = E.LSM:Fetch('font', E.db.general.font)
	local fontSize = skinsDB.armoryfontsize
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	local useGradient = skinsDB.characterskingradients
	local customGradient = skinsDB.characterskingradientscustom

	if E.Wrath or E.TBC then
		for i = 1, 6 do
			ApplyLabelStyle(_G["PlayerStatFrameLeft"..i.."Label"], font, fontSize, flag, colorize, useGradient, customGradient)
			ApplyLabelStyle(_G["PlayerStatFrameRight"..i.."Label"], font, fontSize, flag, colorize, useGradient, customGradient)
		end
	elseif E.Classic then
		for i = 1, 5 do
			ApplyLabelStyle(_G["CharacterStatFrame"..i.."Label"], font, fontSize, flag, colorize, useGradient, customGradient)
		end
		for i = 1, #classicExtraStatNames do
			ApplyLabelStyle(_G[classicExtraStatNames[i].."Label"], font, fontSize, flag, colorize, useGradient, customGradient)
		end
	end
end

local function OnClassicUpdateStats()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	RefreshClassicStatLabels(skinsDB.statcolors or skinsDB.characterskingradients)
end

local function OnClassicToggleCharacter()
	if CharacterFrame.EltruismText2 then
		CharacterFrame.EltruismText2:SetText((mathfloor(ElvUI_EltreumUI:GetUnitItemLevel("player") * 100)) * 0.01)
	end
end

local function ResizeCharacterFrame()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	CharacterFrame.EltruismText4:Show()
	CharacterFrame.StatusLine4:Show()
	CharacterFrame.StatusLine2:Show()
	CharacterFrame.EltruismText6:Hide()

	for _, InvSlotName in pairs(InvSlotIdTable) do
		local qualityFrame = _G["EltruismItemQuality"..InvSlotName]
		if qualityFrame then
			qualityFrame:Show()
		end
	end

	if PaperDollFrame:IsVisible() then
		CharacterFrame:SetSize(700, 505)
		CharacterNameText:ClearAllPoints()
		CharacterNameText:SetPoint('TOP', CharacterModelFrame, 0, 40)

		if _G.PlayerTitleDropDown then
			_G.PlayerTitleDropDown:SetPoint('TOP', CharacterNameText, 0, -40)
		elseif _G.PlayerTitleDropdown then
			_G.PlayerTitleDropdown:SetPoint('TOP', CharacterNameText, 0, -40)
		end

		CharacterModelFrame:SetSize(320, 350)
		CharacterModelFrame:ClearAllPoints()
		CharacterModelFrame:SetPoint("CENTER", CharacterFrame, "CENTER", -126, 15)
		CharacterModelFrame:SetPosition(0, 0, 0)
		CharacterModelFrame:SetPosition(skinsDB.charactermodelcam.zoomclassic, skinsDB.charactermodelcam.xclassic, skinsDB.charactermodelcam.yclassic)
		ClassCrestFrame:SetPoint("CENTER", CharacterModelFrame, 0, 50)
		if skinsDB.armorybgtype == "CLASS" then
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
		else
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.716, 0, 1)
		end
	else
		CharacterNameText:ClearAllPoints()
		CharacterNameText:SetPoint('TOP', CharacterFrame, 0, -25)
		CharacterFrame:SetSize(400, 505)
		if skinsDB.armorybgtype == "CLASS" then
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.87, 0, 0.60)
		else
			CharacterFrameBackgroundTexture:SetTexCoord(0, 0.39, 0, 1)
		end
	end
end

local function OnClassicItemsHide()
	ClassCrestFrame:SetPoint("CENTER", CharacterFrame, 0, 50)
end

local function ApplyStatStatusLine(frame, parent)
	frame.StatusLine:SetSize(170, 12)
	frame.StatusLine:SetPoint("CENTER", frame, "CENTER", 25, 0)
	if parent then
		frame.StatusLine:SetParent(parent)
	end
	frame.StatusLine:SetStatusBarTexture(E.Media.Textures.Highlight)
	frame.StatusLine:SetStatusBarColor(1, 1, 1, 0.3)
	frame.StatusLine:SetFrameLevel(2)
end

function C.ApplyFlavorCharacterStats()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	local font = E.LSM:Fetch("font", E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)

	--gradient colors to categories other
	if skinsDB.characterskingradients then
		CharacterFrame.EltruismText:SetText(ElvUI_EltreumUI:GradientName(L["Item Level"], E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		CharacterFrame.EltruismText3:SetText(ElvUI_EltreumUI:GradientName(_G.STAT_CATEGORY_ATTRIBUTES, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		CharacterFrame.EltruismText4:SetText(ElvUI_EltreumUI:GradientName(_G.SPECIALIZATION, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
	end

	if not classicUpdateStatsHooked then
		hooksecurefunc("PaperDollFrame_UpdateStats", OnClassicUpdateStats)
		classicUpdateStatsHooked = true
	end

	--add class crest
	C.ApplyClassCrest(CharacterModelFrame, 150, -4, skinsDB)
	ClassCrestFrame:SetFrameLevel(1)

	--fix buttons
	if _G.PetPaperDollCloseButton then
		_G.PetPaperDollCloseButton:Hide()
	end
	if _G.SkillFrameCancelButton then
		_G.SkillFrameCancelButton:Hide()
	end
	if _G.CompanionModelFrame then
		_G.CompanionModelFrame:ClearAllPoints()
		_G.CompanionModelFrame:SetPoint("CENTER", _G.PetPaperDollFrame, "CENTER", 0, 90)
	end
	if CharacterModelFrame and CharacterModelFrame.backdrop then
		CharacterModelFrame.backdrop:Kill()
	end

	--add background from artifact weapon
	if skinsDB.expandarmorybg then
		C.ApplyArmoryBackground(CharacterFrameBackgroundTexture, CharacterFrameBackgroundTextureFader, CharacterFrame.backdrop, CharacterFrame, "BACKGROUND", -5, classicBgCoords.class, classicBgCoords.race, classicBgCoords.default, nil, E.myclass, E.myrace, skinsDB)
	else
		C.HideArmoryBackground()
	end

	--set the tabs
	if skinsDB.classicarmoryautostats and (E.TBC or E.Wrath) then
		local spent1, spent2, spent3 = 0, 0, 0
		if GetSpecializationInfo then
			spent1 = select(7, GetSpecializationInfo(1)) or 0
			spent2 = select(7, GetSpecializationInfo(2)) or 0
			spent3 = select(7, GetSpecializationInfo(3)) or 0
		elseif _G.GetTalentTabInfo then
			spent1 = select(5, _G.GetTalentTabInfo(1)) or 0
			spent2 = select(5, _G.GetTalentTabInfo(2)) or 0
			spent3 = select(5, _G.GetTalentTabInfo(3)) or 0
		end
		SetCVar("playerStatLeftDropdown", "PLAYERSTAT_BASE_STATS")
		if E.myclass == 'WARLOCK' or E.myclass == 'MAGE' or E.myclass == 'PRIEST' then
			SetCVar("playerStatRightDropdown", "PLAYERSTAT_SPELL_COMBAT")
		elseif E.myclass == 'SHAMAN' then
			if spent2 > spent1 and spent2 > spent3 then
				SetCVar("playerStatRightDropdown", "PLAYERSTAT_MELEE_COMBAT")
			else
				SetCVar("playerStatRightDropdown", "PLAYERSTAT_SPELL_COMBAT")
			end
		elseif E.myclass == 'HUNTER' then
			SetCVar("playerStatRightDropdown", "PLAYERSTAT_RANGED_COMBAT")
		elseif E.myclass == 'DRUID' then
			if spent2 > spent3 and spent2 > spent1 then
				SetCVar("playerStatRightDropdown", "PLAYERSTAT_MELEE_COMBAT")
			else
				SetCVar("playerStatRightDropdown", "PLAYERSTAT_SPELL_COMBAT")
			end
		elseif E.myclass == 'WARRIOR' or E.myclass == 'ROGUE' or E.myclass == 'DEATHKNIGHT' then
			SetCVar("playerStatRightDropdown", "PLAYERSTAT_MELEE_COMBAT")
		elseif E.myclass == 'PALADIN' then
			if spent1 > spent3 and spent1 > spent2 then
				SetCVar("playerStatRightDropdown", "PLAYERSTAT_SPELL_COMBAT")
			else
				SetCVar("playerStatRightDropdown", "PLAYERSTAT_MELEE_COMBAT")
			end
		end
	end

	--expand classic armory
	if skinsDB.classicarmory then
		if E.Wrath and _G["GearManagerToggleButton"] then
			_G["GearManagerToggleButton"]:GetNormalTexture():SetTexCoord(0.20, 0.80, 0.16, 0.85)
			_G["GearManagerToggleButton"]:GetPushedTexture():SetTexCoord(0.20, 0.80, 0.16, 0.85)
			_G["GearManagerToggleButton"]:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square")
		end

		if not skinsDB.characterskingradients then
			CharacterFrame.EltruismText:SetText(L["Item Level"])
			CharacterFrame.EltruismText:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
			CharacterFrame.EltruismText3:SetText(_G.STAT_CATEGORY_ATTRIBUTES)
			CharacterFrame.EltruismText3:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
			CharacterFrame.EltruismText4:SetText(_G.SPECIALIZATION)
			CharacterFrame.EltruismText4:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		end

		if not classicToggleHooked then
			hooksecurefunc("ToggleCharacter", OnClassicToggleCharacter)
			classicToggleHooked = true
		end

		if _G.PlayerTitleDropdown then
			_G.PlayerTitleDropdown:ClearAllPoints()
			_G.PlayerTitleDropdown:SetParent(CharacterModelFrame)
			_G.PlayerTitleDropdown:SetPoint('TOP', CharacterModelFrame, -6, 40)
		end
		if _G.PVPFrameToggleButton then
			_G.PVPFrameToggleButton:ClearAllPoints()
			_G.PVPFrameToggleButton:SetPoint('CENTER', _G.PVPHonor, 'CENTER', 90, 47)
			_G.PVPFrameToggleButton:SetParent(_G.PVPFrameHonor)
		end
		if CharacterTitleText then
			CharacterTitleText:ClearAllPoints()
			CharacterTitleText:SetPoint('TOP', CharacterModelFrame, 0, 40)
			CharacterTitleText:SetParent(CharacterModelFrame)
		end
		if _G.ReputationListScrollFrameScrollBar then
			local point, relativeTo, relativePoint, xOfs = _G.ReputationListScrollFrameScrollBar:GetPoint()
			_G.ReputationListScrollFrameScrollBarScrollDownButton:SetPoint(point, relativeTo, relativePoint, xOfs - 1, -330)
		end

		CharacterModelFrame:SetPosition(0, 0, 0)
		CharacterModelFrame:SetPosition(skinsDB.charactermodelcam.zoomclassic, skinsDB.charactermodelcam.xclassic, skinsDB.charactermodelcam.yclassic)

		CharacterFrame.EltruismText6:SetSize(418, 72)
		CharacterFrame.EltruismText6:SetPoint("TOP", CharacterFrame, "TOP", 0, -50)
		CharacterFrame.EltruismText6:SetParent(CharacterFrame)
		CharacterFrame.EltruismText6:SetTextColor(1, 0, 0, 1)
		CharacterFrame.EltruismText6:SetFont(font, skinsDB.armoryfontsize + 6, flag)
		CharacterFrame.EltruismText6:SetText("|cffFF0000".._G.ERR_NOT_IN_COMBAT.."|r")

		if not classicResizeHooked then
			CharacterFrame:HookScript("OnShow", ResizeCharacterFrame)
			hooksecurefunc("CharacterFrameTab_OnClick", ResizeCharacterFrame)
			PaperDollItemsFrame:HookScript("OnShow", ResizeCharacterFrame)
			PaperDollItemsFrame:HookScript("OnHide", OnClassicItemsHide)
			classicResizeHooked = true
		end

		_G.CharacterHeadSlot:ClearAllPoints()
		_G.CharacterHeadSlot:SetPoint('TOPLEFT', CharacterFrame, 'TOPLEFT', 20, -47)
		_G.CharacterHandsSlot:ClearAllPoints()
		_G.CharacterHandsSlot:SetPoint('CENTER', _G.CharacterHeadSlot, 'CENTER', 370, 0)
		_G.CharacterMainHandSlot:ClearAllPoints()
		_G.CharacterMainHandSlot:SetPoint('CENTER', CharacterModelFrame, 'CENTER', -42, -155)
		if _G.CharacterAmmoSlot then
			_G.CharacterAmmoSlot:ClearAllPoints()
			_G.CharacterAmmoSlot:SetPoint('CENTER', CharacterModelFrame, 'CENTER', 130, -155)
		end

		local titleDropDown = _G.PlayerTitleDropDown or _G.PlayerTitleDropdown
		if titleDropDown then
			titleDropDown:SetAlpha(0)
			titleDropDown:SetScript('OnEnter', function() titleDropDown:SetAlpha(1) end)
			titleDropDown:SetScript('OnLeave', function() titleDropDown:SetAlpha(0) end)
		end

		CharacterNameText:ClearAllPoints()
		CharacterNameText:SetPoint('TOP', CharacterModelFrame, 0, 80)
		CharacterNameText:SetFont(font, skinsDB.armorynamefontsize, flag)
		CharacterNameText:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		CharacterNameText:SetShadowColor(0, 0, 0, 0.8)
		CharacterNameText:SetShadowOffset(2, -1)

		CharacterLevelText:ClearAllPoints()
		CharacterLevelText:SetPoint('TOP', CharacterNameText, 'BOTTOM', 0, -15)
		CharacterLevelText:SetParent(CharacterModelFrame)

		--start of the stats
		CharacterFrame.EltruismText4:SetSize(418, 72)
		CharacterFrame.EltruismText4:SetPoint("TOPRIGHT", CharacterFrame, "TOPRIGHT", 50, 0)
		CharacterFrame.EltruismText4:SetParent(PaperDollItemsFrame)
		CharacterFrame.EltruismText4:SetFont(font, skinsDB.armoryfontsize + 6, flag)
		if skinsDB.characterskingradients then
			CharacterFrame.EltruismText4:SetText(ElvUI_EltreumUI:GradientName(_G.SPECIALIZATION, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		else
			CharacterFrame.EltruismText4:SetText(_G.SPECIALIZATION)
			CharacterFrame.EltruismText4:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		end
		CharacterFrame.StatusLine4:SetSize(170, 3)
		CharacterFrame.StatusLine4:SetPoint("CENTER", CharacterFrame.EltruismText4, "CENTER", 0, -15)
		CharacterFrame.StatusLine4:SetParent(PaperDollItemsFrame)
		CharacterFrame.StatusLine4:SetStatusBarTexture(E.Media.Textures.Highlight)
		CharacterFrame.StatusLine4:SetStatusBarColor(classcolor.r, classcolor.g, classcolor.b, 1)

		CharacterFrame.EltruismText5:SetSize(418, 72)
		CharacterFrame.EltruismText5:SetPoint("BOTTOM", CharacterFrame.StatusLine4, "BOTTOM", 0, -50)
		CharacterFrame.EltruismText5:SetParent(CharacterFrame.StatusLine4)
		CharacterFrame.EltruismText5:SetTextColor(1, 1, 1, 1)
		CharacterFrame.EltruismText5:SetFont(font, skinsDB.armoryfontsize + 6, flag)
		CharacterFrame.EltruismText5:SetText(ElvUI_EltreumUI:GetPlayerSpec())

		CharacterFrame.EltruismText:SetSize(418, 72)
		CharacterFrame.EltruismText:SetPoint("BOTTOM", CharacterFrame.EltruismText5, "BOTTOM", 0, -25)
		CharacterFrame.EltruismText:SetParent(CharacterFrame.StatusLine4)
		CharacterFrame.EltruismText:SetFont(font, skinsDB.armoryfontsize + 6, flag)
		if skinsDB.characterskingradients then
			CharacterFrame.EltruismText:SetText(ElvUI_EltreumUI:GradientName(L["Item Level"], E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		else
			CharacterFrame.EltruismText:SetText(L["Item Level"])
			CharacterFrame.EltruismText:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		end
		CharacterFrame.StatusLine:SetSize(170, 3)
		CharacterFrame.StatusLine:SetPoint("CENTER", CharacterFrame.EltruismText, "CENTER", 0, -15)
		CharacterFrame.StatusLine:SetParent(CharacterFrame.StatusLine4)
		CharacterFrame.StatusLine:SetStatusBarTexture(E.Media.Textures.Highlight)
		CharacterFrame.StatusLine:SetStatusBarColor(classcolor.r, classcolor.g, classcolor.b, 1)

		CharacterFrame.EltruismText2:SetSize(418, 72)
		CharacterFrame.EltruismText2:SetPoint("BOTTOM", CharacterFrame.EltruismText, "BOTTOM", 0, -35)
		CharacterFrame.EltruismText2:SetParent(CharacterFrame.StatusLine4)
		CharacterFrame.EltruismText2:SetTextColor(classcolor.r, classcolor.g, classcolor.b, 1)
		CharacterFrame.EltruismText2:SetFont(font, skinsDB.armoryfontsize + 6, flag)
		CharacterFrame.StatusLine2:SetFrameStrata("MEDIUM")
		CharacterFrame.StatusLine2:SetFrameLevel(1)
		CharacterFrame.StatusLine2:SetSize(170, 25)
		CharacterFrame.StatusLine2:SetPoint("CENTER", CharacterFrame.EltruismText2, "CENTER", 0, 0)
		CharacterFrame.StatusLine2:SetParent(PaperDollItemsFrame)
		CharacterFrame.StatusLine2:SetStatusBarTexture(E.Media.Textures.Highlight)
		CharacterFrame.StatusLine2:SetStatusBarColor(1, 1, 1, 0.5)

		CharacterFrame.EltruismText3:SetSize(418, 72)
		CharacterFrame.EltruismText3:SetPoint("TOP", CharacterFrame.EltruismText2, "TOP", 0, -27)
		CharacterFrame.EltruismText3:SetParent(CharacterFrame.StatusLine4)
		CharacterFrame.EltruismText3:SetFont(font, skinsDB.armoryfontsize + 6, flag)
		if skinsDB.characterskingradients then
			CharacterFrame.EltruismText3:SetText(ElvUI_EltreumUI:GradientName(_G.STAT_CATEGORY_ATTRIBUTES, E.myclass, nil, nil, skinsDB.characterskingradientscustom))
		else
			CharacterFrame.EltruismText3:SetText(_G.STAT_CATEGORY_ATTRIBUTES)
			CharacterFrame.EltruismText3:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
		end
		CharacterFrame.StatusLine3:SetSize(170, 3)
		CharacterFrame.StatusLine3:SetPoint("CENTER", CharacterFrame.EltruismText3, "CENTER", 0, -15)
		CharacterFrame.StatusLine3:SetParent(CharacterFrame.StatusLine4)
		CharacterFrame.StatusLine3:SetStatusBarTexture(E.Media.Textures.Highlight)
		CharacterFrame.StatusLine3:SetStatusBarColor(classcolor.r, classcolor.g, classcolor.b, 1)

		--move the model
		CharacterModelFrame:ClearAllPoints()
		CharacterModelFrame:SetPoint("RIGHT", CharacterFrame, "CENTER", -20, 0)
		CharacterModelFrame:SetSize(200, 300)
		_G.CharacterModelFrameRotateRightButton:Hide()
		_G.CharacterModelFrameRotateLeftButton:Hide()

		--magic resistance
		_G.MagicResFrame1:ClearAllPoints()
		if E.Wrath or E.TBC then
			_G.MagicResFrame1:SetParent(_G.PlayerStatFrameLeft1)
			_G.MagicResFrame1:SetPoint("TOPLEFT", _G.PlayerStatFrameLeftDropdown, "TOPLEFT", 13, 25)
		elseif E.Classic then
			_G.MagicResFrame1:SetParent(_G.CharacterStatFrame1)
			_G.MagicResFrame1:SetPoint("BOTTOM", CharacterFrame.StatusLine3, "BOTTOM", -55, -50)
		end
		for i = 2, 5 do
			local res = _G["MagicResFrame"..i]
			res:ClearAllPoints()
			res:SetPoint("RIGHT", _G["MagicResFrame"..(i - 1)], "RIGHT", 27, 0)
			res:SetParent(CharacterFrame.StatusLine4)
		end

		if E.Wrath or E.TBC then
			_G.PlayerStatFrameLeftDropdown:ClearAllPoints()
			_G.PlayerStatFrameLeftDropdown:SetPoint("CENTER", CharacterFrame.StatusLine3, "CENTER", 0, -45)
			_G.PlayerStatFrameLeftDropdown:SetParent(CharacterFrame.StatusLine4)

			_G.PlayerStatFrameLeft1:ClearAllPoints()
			_G.PlayerStatFrameLeft1:SetPoint("BOTTOM", _G.PlayerStatFrameLeftDropdown, "BOTTOM", -22, -15)
			_G.PlayerStatFrameLeft1:SetParent(CharacterFrame.StatusLine4)
			_G.PlayerStatFrameLeft1Stat:ClearAllPoints()
			_G.PlayerStatFrameLeft1Stat:SetPoint("CENTER", _G.PlayerStatFrameLeft1, "CENTER", 95, 0)
			_G.PlayerStatFrameLeft1StatText:SetFont(font, skinsDB.armoryfontsize, flag)
			_G.PlayerStatFrameLeft1Stat:SetParent(CharacterFrame.StatusLine4)

			for i = 2, 6 do
				local frame = _G["PlayerStatFrameLeft"..i]
				frame:ClearAllPoints()
				frame:SetPoint("BOTTOM", _G["PlayerStatFrameLeft"..(i - 1)], "BOTTOM", 0, -13)
				frame:SetParent(CharacterFrame.StatusLine4)
				if frame.StatusLine then
					ApplyStatStatusLine(frame, (i == 6) and frame or CharacterFrame.StatusLine4)
				end
				local stat = _G["PlayerStatFrameLeft"..i.."Stat"]
				stat:ClearAllPoints()
				stat:SetPoint("BOTTOM", _G["PlayerStatFrameLeft"..(i - 1).."Stat"], "BOTTOM", 0, -13)
				_G["PlayerStatFrameLeft"..i.."StatText"]:SetFont(font, skinsDB.armoryfontsize, flag)
				stat:SetParent(CharacterFrame.StatusLine4)
			end

			_G.PlayerStatFrameRightDropdown:ClearAllPoints()
			_G.PlayerStatFrameRightDropdown:SetPoint("CENTER", _G.PlayerStatFrameLeftDropdown, "CENTER", 0, -115)
			_G.PlayerStatFrameRightDropdown:SetParent(CharacterFrame.StatusLine4)

			_G.PlayerStatFrameRight1:ClearAllPoints()
			_G.PlayerStatFrameRight1:SetPoint("BOTTOM", _G.PlayerStatFrameRightDropdown, "BOTTOM", -22, -15)
			_G.PlayerStatFrameRight1:SetParent(CharacterFrame.StatusLine4)
			_G.PlayerStatFrameRight1Stat:ClearAllPoints()
			_G.PlayerStatFrameRight1Stat:SetPoint("CENTER", _G.PlayerStatFrameRight1, "CENTER", 95, 0)
			_G.PlayerStatFrameRight1StatText:SetFont(font, skinsDB.armoryfontsize, flag)
			_G.PlayerStatFrameRight1Stat:SetParent(_G.PlayerStatFrameRight1)

			for i = 2, 6 do
				local frame = _G["PlayerStatFrameRight"..i]
				frame:ClearAllPoints()
				frame:SetPoint("BOTTOM", _G["PlayerStatFrameRight"..(i - 1)], "BOTTOM", 0, -13)
				frame:SetParent((i == 2 or i == 6) and CharacterFrame.StatusLine4 or _G.PlayerStatFrameRight1)
				if frame.StatusLine then
					local lineParent = (i == 2 and CharacterFrame.StatusLine4) or (i == 6 and frame) or _G.PlayerStatFrameRight1
					ApplyStatStatusLine(frame, lineParent)
				end
				local stat = _G["PlayerStatFrameRight"..i.."Stat"]
				stat:ClearAllPoints()
				stat:SetPoint("BOTTOM", _G["PlayerStatFrameRight"..(i - 1).."Stat"], "BOTTOM", 0, -13)
				_G["PlayerStatFrameRight"..i.."StatText"]:SetFont(font, skinsDB.armoryfontsize, flag)
				stat:SetParent((i == 6) and frame or _G.PlayerStatFrameRight1)
			end
		elseif E.Classic then
			local baseStat = _G.CharacterStatFrame1
			baseStat:ClearAllPoints()
			baseStat:SetPoint("CENTER", _G.MagicResFrame1, "CENTER", 28, -28)
			baseStat:SetParent(CharacterModelFrame)
			_G.CharacterStatFrame1Stat:ClearAllPoints()
			_G.CharacterStatFrame1Stat:SetPoint("CENTER", baseStat, "CENTER", 90, 0)
			_G.CharacterStatFrame1StatText:SetFont(font, skinsDB.armoryfontsize, flag)
			_G.CharacterStatFrame1Stat:SetParent(baseStat)

			local prevFrame, prevStat = baseStat, _G.CharacterStatFrame1Stat
			for i = 2, 5 do
				local frame = _G["CharacterStatFrame"..i]
				frame:ClearAllPoints()
				frame:SetParent(baseStat)
				frame:SetPoint("BOTTOM", prevFrame, "BOTTOM", 0, -13)
				local stat = _G["CharacterStatFrame"..i.."Stat"]
				stat:ClearAllPoints()
				stat:SetPoint("BOTTOM", prevStat, "BOTTOM", 0, -13)
				_G["CharacterStatFrame"..i.."StatText"]:SetFont(font, skinsDB.armoryfontsize, flag)
				stat:SetParent(baseStat)
				prevFrame, prevStat = frame, stat
			end
			for i = 1, #classicExtraStatNames do
				local name = classicExtraStatNames[i]
				local frame = _G[name]
				frame:ClearAllPoints()
				frame:SetParent(baseStat)
				frame:SetPoint("BOTTOM", prevFrame, "BOTTOM", 0, -13)
				local stat = _G[name.."Stat"]
				stat:ClearAllPoints()
				stat:SetPoint("BOTTOM", prevStat, "BOTTOM", 0, -13)
				_G[name.."StatText"]:SetFont(font, skinsDB.armoryfontsize, flag)
				stat:SetParent(baseStat)
				prevFrame, prevStat = frame, stat
			end
			for i = 1, #classicStatusLineNames do
				ApplyStatStatusLine(_G[classicStatusLineNames[i]])
			end

			SkillFrame:SetHeight(400)
			_G.SkillDetailScrollChildFrame:ClearAllPoints()
			_G.SkillDetailScrollChildFrame:SetPoint("BOTTOMLEFT", CharacterFrame, "BOTTOMLEFT", 30, 150)
			_G.SkillDetailScrollChildFrame:SetParent(SkillFrame)
			_G.SkillFrameCancelButton:Hide()
		end
	end
end
