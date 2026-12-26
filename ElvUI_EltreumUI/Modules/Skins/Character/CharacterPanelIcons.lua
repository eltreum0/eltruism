local E = unpack(ElvUI)
local _G = _G
local classcolor = E.myClassColor
local CreateFrame = _G.CreateFrame
local hooksecurefunc = _G.hooksecurefunc
local CharacterLevelText = _G.CharacterLevelText
local CharacterFrameTitleText = _G.CharacterFrameTitleText
local CharacterNameText = _G.CharacterNameText
local CharacterFrame = _G.CharacterFrame
local string = _G.string
local stringlen = string.len
local classsymbolonframe
local CharacterModelScene = _G.CharacterModelScene
local numCharacters = 3 --number of letters in the name

if E.Modern then
	CharacterLevelText:SetWidth(300) --new
elseif E.Classic or E.Mists or E.TBC or E.Wrath then
	CharacterLevelText:SetWidth(280) --new
end

local function StyleCharacterName(fontString, setShadow, skipFont)
	local text = fontString and fontString:GetText()
	if not text or text:match("|T") then return end
	if not skipFont then
		fontString:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.ElvUI_EltreumUI.skins.armorynamefontsize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	end
	if setShadow then
		fontString:SetShadowColor(0, 0, 0, 0.8)
		fontString:SetShadowOffset(2, -1)
	end
	if stringlen(text) >= numCharacters and E.db.ElvUI_EltreumUI.skins.characterskingradients then
		fontString:SetText(classsymbolonframe.." "..ElvUI_EltreumUI:GradientName(text, E.myclass))
	else
		fontString:SetText(classsymbolonframe.." "..text)
		fontString:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
	end
end

local function ApplyClassicNameGradient()
	StyleCharacterName(CharacterNameText, true)
end

local function ApplyRetailNameGradient()
	if _G.PaperDollFrame and not _G.PaperDollFrame:IsShown() then return end
	CharacterFrameTitleText:ClearAllPoints()
	CharacterFrameTitleText:SetPoint('TOP', CharacterModelScene, 0, 50)
	CharacterFrameTitleText:SetParent(CharacterFrame)
	CharacterFrameTitleText:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.ElvUI_EltreumUI.skins.armorynamefontsize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	CharacterFrameTitleText:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
	CharacterFrameTitleText:SetShadowColor(0, 0, 0, 0.8)
	CharacterFrameTitleText:SetShadowOffset(2, -1)
	CharacterFrameTitleText:SetWidth(380)

	if not E.Forever then
		CharacterLevelText:ClearAllPoints()
		CharacterLevelText:SetPoint('TOP', CharacterFrameTitleText, 'BOTTOM', 0, 0)
		CharacterLevelText:SetDrawLayer("OVERLAY")
	end

	StyleCharacterName(CharacterFrameTitleText, false, true)
end

local function DelayedClassicNameGradient()
	--without delay for some reason it does not work since the text returns as just... Name for some reason
	E:Delay(0, ApplyClassicNameGradient)
end

local function DelayedRetailNameGradient()
	E:Delay(0, ApplyRetailNameGradient)
end

function ElvUI_EltreumUI:ClassIconsOnCharacterPanel()
	if E.db.ElvUI_EltreumUI.skins.classiconsoncharacterpanel and E.private.skins.blizzard.enable and E.private.skins.blizzard.character then
		classsymbolonframe = ElvUI_EltreumUI:GetClassIcons(E.db.ElvUI_EltreumUI.skins.classiconsstyle,E.myclass,false,"32")

		if E.Classic or E.TBC or E.Wrath then
			StyleCharacterName(CharacterNameText, true)
			if not self.ischarpanelClassicHooked then
				hooksecurefunc('PaperDollFrame_SetLevel', DelayedClassicNameGradient)
				self.ischarpanelClassicHooked = true
			end
		else
			if not self.ischarpanelHooked then
				hooksecurefunc('PaperDollFrame_SetLevel', DelayedRetailNameGradient)
				hooksecurefunc('PaperDollTitlesPane_Update', DelayedRetailNameGradient)
				self.ischarpanelHooked = true
			end
			DelayedRetailNameGradient()
		end
	end
end

local EltruismCharacterPanelEventFrame = CreateFrame("FRAME")
EltruismCharacterPanelEventFrame:SetScript("OnEvent", function()
	ElvUI_EltreumUI:ClassIconsOnCharacterPanel()
end)

CharacterFrame:HookScript("OnShow", function()
	if E.db.ElvUI_EltreumUI.skins.classiconsoncharacterpanel and E.private.skins.blizzard.enable and E.private.skins.blizzard.character then
		EltruismCharacterPanelEventFrame:RegisterUnitEvent("UNIT_NAME_UPDATE", "player")
		ElvUI_EltreumUI:ClassIconsOnCharacterPanel()
	end
end)

CharacterFrame:HookScript("OnHide", function()
	EltruismCharacterPanelEventFrame:UnregisterAllEvents()
end)
