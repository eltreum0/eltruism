local E, L, _, P = unpack(ElvUI)
local _G = _G
local select = _G.select
local tonumber = _G.tonumber
local mathfloor = _G.math.floor
local max = _G.max
local CreateFrame = _G.CreateFrame
local hooksecurefunc = _G.hooksecurefunc
local InCombatLockdown = _G.InCombatLockdown
local GetItemInfo = _G.C_Item and _G.C_Item.GetItemInfo or _G.GetItemInfo
local GetItemQualityColor = _G.C_Item and _G.C_Item.GetItemQualityColor or _G.GetItemQualityColor
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local GetNumSpecializationsForClassID = _G.C_SpecializationInfo and _G.C_SpecializationInfo.GetNumSpecializationsForClassID
local GetSpecializationInfo = _G.C_SpecializationInfo and _G.C_SpecializationInfo.GetSpecializationInfo

local C = {}
ElvUI_EltreumUI.CharacterPanelHelpers = C

C.ilvlGradColorLeft = { r = 1, g = 1, b = 1, a = 1 }
C.ilvlGradColorRight = { r = 1, g = 1, b = 1, a = 0 }

--improving character panel
local CharacterFrame = _G.CharacterFrame
local CharacterFrameBackgroundTexture = CharacterFrame:CreateTexture("EltruismCharacterBG")
local ClassCrestFrame = CreateFrame("Frame")
local ClassCrestFrameTexture = ClassCrestFrame:CreateTexture("EltruismClassCrest")
local CharacterFrameBackgroundTextureFader = ClassCrestFrame:CreateTexture("EltruismCharacterBGVignette")

C.CharacterFrame = CharacterFrame
C.CharacterFrameBackgroundTexture = CharacterFrameBackgroundTexture
C.ClassCrestFrame = ClassCrestFrame
C.ClassCrestFrameTexture = ClassCrestFrameTexture
C.CharacterFrameBackgroundTextureFader = CharacterFrameBackgroundTextureFader

if not E.Modern and not E.Mists then
	local PaperDollItemsFrame = _G.PaperDollItemsFrame
	CharacterFrame.EltruismText = CharacterFrame:CreateFontString("EltruismIlvlBanner", "OVERLAY", "GameFontNormal")
	CharacterFrame.EltruismText2 = CharacterFrame:CreateFontString("EltruismIlvlText", "OVERLAY", "GameFontNormal")
	CharacterFrame.EltruismText3 = CharacterFrame:CreateFontString("EltruismAttributes", "OVERLAY", "GameFontNormal")
	CharacterFrame.EltruismText4 = CharacterFrame:CreateFontString("EltruismSpecBanner", "OVERLAY", "GameFontNormal")
	CharacterFrame.EltruismText5 = CharacterFrame:CreateFontString("EltruismSpec", "OVERLAY", "GameFontNormal")
	CharacterFrame.EltruismText6 = CharacterFrame:CreateFontString("CombatWarningText", "OVERLAY", "GameFontNormal")
	CharacterFrame.StatusLine = CreateFrame("StatusBar", "EltruismCharacterBar1", PaperDollItemsFrame)
	CharacterFrame.StatusLine:SetMinMaxValues(0, 100)
	CharacterFrame.StatusLine:SetValue(100)
	CharacterFrame.StatusLine2 = CreateFrame("StatusBar", "EltruismCharacterBar2", PaperDollItemsFrame)
	CharacterFrame.StatusLine2:SetMinMaxValues(0, 100)
	CharacterFrame.StatusLine2:SetValue(100)
	CharacterFrame.StatusLine3 = CreateFrame("StatusBar", "EltruismCharacterBar3", PaperDollItemsFrame)
	CharacterFrame.StatusLine3:SetMinMaxValues(0, 100)
	CharacterFrame.StatusLine3:SetValue(100)
	CharacterFrame.StatusLine4 = CreateFrame("StatusBar", "EltruismCharacterBar4", PaperDollItemsFrame)
	CharacterFrame.StatusLine4:SetMinMaxValues(0, 100)
	CharacterFrame.StatusLine4:SetValue(100)
end

if E.Forever then
	CharacterFrame.EltruismText2 = CharacterFrame:CreateFontString("EltruismIlvlText", "OVERLAY", "GameFontNormal")
	CharacterFrame.EltruismText5 = CharacterFrame:CreateFontString("EltruismSpec", "OVERLAY", "GameFontNormal")
end

C.classBgs = {
	["WARRIOR"] = "Interface\\Artifacts\\ArtifactUIWarrior",
	["PALADIN"] = "Interface\\Artifacts\\ArtifactUIPaladin",
	["HUNTER"] = "Interface\\Artifacts\\ArtifactUIHunter",
	["ROGUE"] = "Interface\\Artifacts\\ArtifactUIRogue",
	["PRIEST"] = "Interface\\Artifacts\\ArtifactUIPriest",
	["DEATHKNIGHT"] = "Interface\\Artifacts\\ArtifactUIDeathKnightFrost",
	["SHAMAN"] = "Interface\\Artifacts\\ArtifactUIShaman",
	["MAGE"] = "Interface\\Artifacts\\ArtifactUIMageArcane",
	["WARLOCK"] = "Interface\\Artifacts\\ArtifactUIWarlock",
	["MONK"] = "Interface\\Artifacts\\ArtifactUIMonk",
	["DRUID"] = "Interface\\Artifacts\\ArtifactUIDruid",
	["DEMONHUNTER"] = "Interface\\Artifacts\\ArtifactUIDemonHunter",
	["EVOKER"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Evoker\\artifactuievoker",
}

--from 4k: height to 1920, resize to 1024x512, add 20 sharpen, set 30 bright 30 contrast, add vignette 0.35 (dont anymore), compress depending on size
C.raceBgs = {
	["BloodElf"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\BloodElf",
	["HighmountainTauren"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Highmountain",
	["Goblin"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Goblin",
	["Vulpera"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Vulpera",
	["Nightborne"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Nightborne",
	["MagharOrc"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\MagharOrc",
	["Orc"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Orc",
	["Scourge"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Undead",
	["Tauren"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Tauren",
	["Troll"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Troll",
	["ZandalariTroll"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Zandalari",
	["DarkIronDwarf"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\DarkIron",
	["Draenei"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Draenei",
	["Gnome"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Gnome",
	["Dwarf"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Dwarf",
	["Human"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Human",
	["KulTiran"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\KulTiran",
	["LightforgedDraenei"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Lightforged",
	["NightElf"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\NightElf",
	["Mechagnome"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Mechagnome",
	["VoidElf"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\VoidElf",
	["Pandaren"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Pandaren",
	["Worgen"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Worgen",
	["Dracthyr"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Dracthyr",
	["EarthenDwarf"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Earthen",
	["Harronir"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Harronir",
	["Skyborne"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Skyborne",
}

local classCrests = {
	["WARRIOR"] = "Artifacts-Warrior-BG-rune",
	["PALADIN"] = "Artifacts-Paladin-BG-rune",
	["HUNTER"] = "Artifacts-Hunter-BG-rune",
	["ROGUE"] = "Artifacts-Rogue-BG-rune",
	["PRIEST"] = "Artifacts-Priest-BG-rune",
	["DEATHKNIGHT"] = "Artifacts-DeathKnightFrost-BG-Rune",
	["SHAMAN"] = "Artifacts-Shaman-BG-rune",
	["MAGE"] = "Artifacts-MageArcane-BG-rune",
	["WARLOCK"] = "Artifacts-Warlock-BG-rune",
	["MONK"] = "Artifacts-Monk-BG-rune",
	["DRUID"] = "Artifacts-Druid-BG-rune",
	["DEMONHUNTER"] = "Artifacts-DemonHunter-BG-rune",
	["EVOKER"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Evoker\\evokercrest",
}

local classCrests2 = {
	["WARRIOR"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Warrior.tga",
	["PALADIN"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Paladin.tga",
	["HUNTER"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Hunter.tga",
	["ROGUE"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Rogue.tga",
	["PRIEST"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Priest.tga",
	["DEATHKNIGHT"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\DeathKnight.tga",
	["SHAMAN"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Shaman.tga",
	["MAGE"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Mage.tga",
	["WARLOCK"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Warlock.tga",
	["MONK"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Monk.tga",
	["DRUID"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Druid.tga",
	["DEMONHUNTER"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\DemonHunter.tga",
	["EVOKER"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ClassSymbols\\Evoker.tga",
}

--https://wowpedia.fandom.com/wiki/InventorySlotId
if E.Retail then
	C.InvSlotIdTable = {
		[1] = "HeadSlot", --left
		[2] = "NeckSlot", --left
		[3] = "ShoulderSlot", --left
		[5] = "ChestSlot", --left
		[6] = "WaistSlot", --right
		[7] = "LegsSlot", --right
		[8] = "FeetSlot", --right
		[9] = "WristSlot", --left
		[10] = "HandsSlot", --right
		[11] = "Finger0Slot", --right
		[12] = "Finger1Slot", --right
		[13] = "Trinket0Slot", --right
		[14] = "Trinket1Slot", --right
		[15] = "BackSlot", --left
		[16] = "MainHandSlot", --left
		[17] = "SecondaryHandSlot", --right
	}
else
	C.InvSlotIdTable = {
		[1] = "HeadSlot", --left
		[2] = "NeckSlot", --left
		[3] = "ShoulderSlot", --left
		[4] = "ShirtSlot", --left
		[5] = "ChestSlot", --left
		[6] = "WaistSlot", --right
		[7] = "LegsSlot", --right
		[8] = "FeetSlot", --right
		[9] = "WristSlot", --left
		[10] = "HandsSlot", --right
		[11] = "Finger0Slot", --right
		[12] = "Finger1Slot", --right
		[13] = "Trinket0Slot", --right
		[14] = "Trinket1Slot", --right
		[15] = "BackSlot", --left
		[16] = "MainHandSlot", --left
		[17] = "SecondaryHandSlot", --right
		[18] = "RangedSlot", --classic only
		[19] = "TabardSlot", --left
	}
end

local namedBackgrounds = {
	["RAGNAROS"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Ragnaros",
	["SPACECLOUD"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\SpaceCloud",
	["RAVNYR"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\Ravnyr",
	["BLACK"] = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Backgrounds\\black",
}

function C.HideCharacterModelBackground()
	local scene = _G.CharacterModelScene
	if scene then
		scene.BackgroundTopLeft:Hide()
		scene.BackgroundTopRight:Hide()
		scene.BackgroundBotLeft:Hide()
		scene.BackgroundBotRight:Hide()
		local overlay = _G.CharacterModelFrameBackgroundOverlay or scene.BackgroundOverlay
		if overlay then
			overlay:Hide()
		end
		if scene.PetOverlay then
			scene.PetOverlay:Hide()
		end
	end
end

function C.ApplyArmoryBackground(bgTex, faderTex, bgAnchor, parent, drawLayer, drawSubLevel, classCoord, raceCoord, defaultCoord, customCoord, classToken, raceToken, skinsDB)
	faderTex:SetAllPoints(bgAnchor)
	faderTex:SetParent(parent)
	faderTex:SetDrawLayer("ARTWORK", 7)
	faderTex:SetAlpha(skinsDB.armoryvignettealpha)
	if skinsDB.armoryvignette then
		if not faderTex.EltruismVignetteLoaded then
			faderTex:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Vignette.tga")
			faderTex.EltruismVignetteLoaded = true
		end
		faderTex:Show()
	else
		faderTex:Hide()
	end

	local bgType = skinsDB.armorybgtype
	if bgType == "CLASS" then
		bgTex:SetTexture(C.classBgs[classToken])
		bgTex:SetTexCoord(classCoord[1], classCoord[2], classCoord[3], classCoord[4])
	elseif bgType == "RACE" then
		bgTex:SetTexture(C.raceBgs[raceToken])
		bgTex:SetTexCoord(raceCoord[1], raceCoord[2], raceCoord[3], raceCoord[4])
	elseif namedBackgrounds[bgType] then
		bgTex:SetTexture(namedBackgrounds[bgType])
		if bgType ~= "BLACK" then
			bgTex:SetTexCoord(defaultCoord[1], defaultCoord[2], defaultCoord[3], defaultCoord[4])
		else
			bgTex:SetTexCoord(0, 1, 0, 1)
		end
	elseif bgType == "CUSTOM" then
		local texturefile = [[Interface\AddOns\]]..E.private.ElvUI_EltreumUI.skins.armorybgtexture
		bgTex:SetTexture(texturefile)
		if customCoord then
			bgTex:SetTexCoord(customCoord[1], customCoord[2], customCoord[3], customCoord[4])
		else
			bgTex:SetTexCoord(0, 1, 0, 1)
		end
	end

	bgTex:SetAlpha(skinsDB.expandarmorybgalpha)
	bgTex:SetAllPoints(bgAnchor)
	bgTex:SetParent(parent)
	bgTex:SetDrawLayer(drawLayer, drawSubLevel)
	bgTex:Show()
end

function C.HideArmoryBackground()
	CharacterFrameBackgroundTexture:Hide()
	CharacterFrameBackgroundTextureFader:Hide()
end

function C.ApplyClassCrest(anchor, size, drawSubLevel, skinsDB)
	if not skinsDB.expandarmorycrest then
		ClassCrestFrame:Hide()
		return
	end
	ClassCrestFrame:SetSize(size, size)
	ClassCrestFrame:SetPoint("CENTER", anchor, 0, 50)
	ClassCrestFrame:SetParent(CharacterFrame)
	if skinsDB.armorycrestversion == 1 then
		if E.myclass == "EVOKER" then
			ClassCrestFrameTexture:SetTexture(ElvUI_EltreumUI:GetClassCrest())
		else
			ClassCrestFrameTexture:SetAtlas(ElvUI_EltreumUI:GetClassCrest(), true)
		end
	else
		ClassCrestFrameTexture:SetTexture(ElvUI_EltreumUI:GetClassCrest())
	end
	ClassCrestFrameTexture:SetAllPoints(ClassCrestFrame)
	if drawSubLevel then
		ClassCrestFrameTexture:SetDrawLayer("BACKGROUND", drawSubLevel)
	else
		ClassCrestFrameTexture:SetDrawLayer("BACKGROUND")
	end
	ClassCrestFrame:Show()
end

function C.UpdateAvgItemLevelDiff(targetText, prefixWithLabel, repositionForMistsForever, skinsDB)
	if not (skinsDB.ilvltextcolordifferenceenable and not ElvUI_EltreumUI:ReforgedCheck("avgItemLevel")) then return end
	if E.Retail and ElvUI_EltreumUI:SLCheck("stats") then return end

	local bagilvl, equippedilvl = _G.GetAverageItemLevel()
	if E.Forever and (not equippedilvl or equippedilvl == 0) then
		equippedilvl = ElvUI_EltreumUI:GetUnitItemLevel("player")
		if not bagilvl or bagilvl == 0 then
			bagilvl = equippedilvl
		end
	end
	if bagilvl ~= equippedilvl then --as suggested by dlarge, inspired by SLE
		local r, g, b
		local diffDB = skinsDB.ilvltextcolordifferencecustom and skinsDB.ilvltextcolordifference or P.ElvUI_EltreumUI.skins.ilvltextcolordifference
		r, g, b = E:ColorGradient((equippedilvl / bagilvl), diffDB.badR, diffDB.badG, diffDB.badB, diffDB.mediumR, diffDB.mediumG, diffDB.mediumB, diffDB.goodR, diffDB.goodG, diffDB.goodB)
		local formatted = E:RGBToHex(r, g, b)..((mathfloor(equippedilvl * 100)) * 0.01).."|r ("..((mathfloor(bagilvl * 100)) * 0.01)..")|r"
		if targetText then
			if prefixWithLabel then
				if E.db.general.itemLevel.displayCharacterInfo then
					targetText:SetText("|cffFFCE00"..L["Item Level"]..":|r "..formatted)
				end
			else
				targetText:SetText(formatted)
			end
		end
	elseif prefixWithLabel and targetText and E.db.general.itemLevel.displayCharacterInfo then
		if repositionForMistsForever and skinsDB.ilvltextchangepoint then
			targetText:ClearAllPoints()
			if E.Forever then
				targetText:SetPoint("BOTTOM", CharacterFrame.EltruismText5, "BOTTOM", 0, -13)
			else
				targetText:SetPoint("BOTTOM", _G.CharacterLevelText, "BOTTOM", 0, -10)
			end
		end
		targetText:SetText("|cffFFCE00"..L["Item Level"]..":|r "..E:RGBToHex(1, 1, 1)..((mathfloor(equippedilvl * 100)) * 0.01).."|r")
	end
end

function C.UpdateAvgItemLevel()
	if not CharacterFrame.EltruismText2 then return end
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if E.Forever then
		if not skinsDB.classicarmory or ElvUI_EltreumUI:ReforgedCheck("avgItemLevel") then return end
		if skinsDB.ilvltextcolordifferenceenable then
			C.UpdateAvgItemLevelDiff(CharacterFrame.EltruismText2, true, true, skinsDB)
		elseif E.db.general.itemLevel.displayCharacterInfo then
			local _, equippedilvl = _G.GetAverageItemLevel()
			if not equippedilvl or equippedilvl == 0 then
				equippedilvl = ElvUI_EltreumUI:GetUnitItemLevel("player")
			end
			CharacterFrame.EltruismText2:SetText("|cffFFCE00"..L["Item Level"]..":|r "..((mathfloor(equippedilvl * 100)) * 0.01))
		else
			CharacterFrame.EltruismText2:SetText("")
		end
	else
		CharacterFrame.EltruismText2:SetText((mathfloor(ElvUI_EltreumUI:GetUnitItemLevel("player") * 100)) * 0.01)
	end
end

function C.GetItemQualityColorRGB(quality, isSetItem, skinsDB)
	if skinsDB.itemsetenable and isSetItem then
		local setColor = skinsDB.itemsetcustomcolor and skinsDB.itemsetcolor or P.ElvUI_EltreumUI.skins.itemsetcolor
		return setColor.r, setColor.g, setColor.b
	end
	return GetItemQualityColor(quality)
end

--adapted from libiteminfo to be player only
function ElvUI_EltreumUI:GetUnitItemLevel(unit)
	local total, maxlevel = 0, 0
	local level

	for i = 1, 15 do
		if i ~= 4 then
			local linkloop = _G.GetInventoryItemLink(unit, i)
			if linkloop then
				level = select(4, GetItemInfo(linkloop))
			else
				level = -1
			end
			if level == nil then
				level = -1
			end

			if level > 0 then
				total = total + level
				maxlevel = max(maxlevel, level)
			end
		end
	end

	local mainlevel = 0
	local mainlink = _G.GetInventoryItemLink(unit, 16)
	if mainlink then
		mainlevel = select(4, GetItemInfo(mainlink))
	end
	local mainhand = tonumber(mainlevel) or 0

	local offhandlink = _G.GetInventoryItemLink(unit, 17)
	local offhandlevel = 0
	if offhandlink then
		offhandlevel = select(4, GetItemInfo(offhandlink))
	end
	local offhand = tonumber(offhandlevel) or 0

	local rangedlevel = 0
	local rangedlink = _G.GetInventoryItemLink(unit, 18)
	if rangedlink then
		rangedlevel = select(4, GetItemInfo(rangedlink))
	end
	local ranged = tonumber(rangedlevel) or 0

	if mainhand <= 0 and offhand <= 0 and ranged <= 0 then
		total = 0
	elseif mainhand > 0 and offhand > 0 then
		total = total + mainhand + offhand
	elseif offhand > 0 and ranged > 0 then
		total = total + offhand + ranged
	else
		total = total + max(mainhand, offhand, ranged) * 2
	end
	return total / 16
end

local ClassID = {
	["WARRIOR"] = 1,
	["PALADIN"] = 2,
	["HUNTER"] = 3,
	["ROGUE"] = 4,
	["PRIEST"] = 5,
	["DEATHKNIGHT"] = 6,
	["SHAMAN"] = 7,
	["MAGE"] = 8,
	["WARLOCK"] = 9,
	["MONK"] = 10,
	["DRUID"] = 11,
	["DEMONHUNTER"] = 12,
	["EVOKER"] = 13,
}

--turns out classic has the functions to get number of points on talent trees
function ElvUI_EltreumUI:GetPlayerSpec()
	local points = 0
	local spec = ""
	local spent1, spent2, spent3 = 0, 0, 0

	local numTabs = (_G.GetNumTalentTabs and _G.GetNumTalentTabs()) or (GetNumSpecializationsForClassID and GetNumSpecializationsForClassID(ClassID[E.myclass])) or 3
	if GetSpecializationInfo then
		_, _, _, _, _, _, spent1 = GetSpecializationInfo(1)
		_, _, _, _, _, _, spent2 = GetSpecializationInfo(2)
		_, _, _, _, _, _, spent3 = GetSpecializationInfo(3)
		spent1, spent2, spent3 = spent1 or 0, spent2 or 0, spent3 or 0
		for i = 1, numTabs do
			local _, name, _, _, _, _, spent = GetSpecializationInfo(i)
			if spent and spent > 0 and (not points or spent > points) then
				spec, points = name, spent
			end
		end
	elseif _G.GetTalentTabInfo then
		_, _, _, _, spent1 = _G.GetTalentTabInfo(1)
		_, _, _, _, spent2 = _G.GetTalentTabInfo(2)
		_, _, _, _, spent3 = _G.GetTalentTabInfo(3)
		spent1, spent2, spent3 = spent1 or 0, spent2 or 0, spent3 or 0
		for i = 1, numTabs do
			local _, name, _, _, spent = _G.GetTalentTabInfo(i)
			if spent and spent > 0 and (not points or spent > points) then
				spec, points = name, spent
			end
		end
	end
	if spec ~= nil and not ((spent1 == spent2) or (spent2 == spent3) or (spent1 == spent3)) then
		return spec
	elseif spent1 == spent2 or spent2 == spent3 or spent1 == spent3 then
		if spent1 == spent3 and spent1 == spent2 then
			return _G.NONE
		elseif (spent1 == spent2) and (spent1 > spent3 or spent3 > spent1) then
			if spent1 > spent3 then
				return L["Hybrid"]
			elseif spent3 > spent1 then
				return spec
			end
		elseif (spent2 == spent3) and (spent1 > spent3 or spent3 > spent1) then
			if spent1 > spent3 then
				return spec
			elseif spent3 > spent1 then
				return L["Hybrid"]
			end
		elseif (spent1 == spent3) and (spent1 > spent2 or spent2 > spent1) then
			if spent1 > spent2 then
				return L["Hybrid"]
			elseif spent2 > spent1 then
				return spec
			end
		else
			return spec
		end
	elseif not E.Forever then --forever is just text so dont show this
		return _G.NONE
	end
end

--return the proper class crest/icon/symbol for the player class
function ElvUI_EltreumUI:GetClassCrest(install)
	if install then
		return classCrests2[E.myclass]
	else
		local skinsDB = E.db.ElvUI_EltreumUI.skins
		if skinsDB.expandarmorycrest and skinsDB.armorycrestversion == 1 then
			return classCrests[E.myclass]
		else
			return classCrests2[E.myclass]
		end
	end
end

if not E.Retail then
	local avgilvl = CreateFrame("FRAME")
	avgilvl:RegisterEvent("PLAYER_ENTERING_WORLD")
	avgilvl:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
	avgilvl:SetScript("OnEvent", function()
		C.UpdateAvgItemLevel()
	end)

	if E.Forever or E.Mists or E.TBC or E.Wrath then
		local function DelayedDualSpecUpdate()
			if CharacterFrame.EltruismText5 and CharacterFrame.EltruismText5:GetText() ~= nil then
				if E.Forever then
					local _, specName = ElvUI_EltreumUI:CheckForeverSpec()
					CharacterFrame.EltruismText5:SetText(specName)
				else
					CharacterFrame.EltruismText5:SetText(ElvUI_EltreumUI:GetPlayerSpec())
				end
			end
		end

		local dualspec = CreateFrame("FRAME")
		dualspec:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED")
		dualspec:RegisterEvent("PLAYER_TALENT_UPDATE")
		dualspec:SetScript("OnEvent", function()
			E:Delay(2, DelayedDualSpecUpdate)
		end)
	end
end

local sidebarHooked = false
local profileCallbackRegistered = false
local profileDirty = false
local profileRefreshPending = false
local profileCallbackTarget = {}

local function RunProfileRefresh()
	profileRefreshPending = false
	if not profileDirty then return end
	profileDirty = false
	ElvUI_EltreumUI:ExpandedCharacterStats()
	ElvUI_EltreumUI:PlayerItemQuality("player")
end

function profileCallbackTarget:OnProfileChanged()
	profileDirty = true
	if CharacterFrame:IsShown() and not profileRefreshPending then
		profileRefreshPending = true
		E:Delay(0.5, RunProfileRefresh)
	end
end

CharacterFrame:HookScript("OnShow", function()
	if profileDirty then
		profileDirty = false
		ElvUI_EltreumUI:ExpandedCharacterStats()
		ElvUI_EltreumUI:PlayerItemQuality("player")
	end
end)

--expanded armory
function ElvUI_EltreumUI:ExpandedCharacterStats()
	if not E.private.skins.blizzard.enable then return end
	if not E.private.skins.blizzard.character then return end

	if not profileCallbackRegistered and E.data then
		E.data.RegisterCallback(profileCallbackTarget, 'OnProfileChanged', 'OnProfileChanged')
		E.data.RegisterCallback(profileCallbackTarget, 'OnProfileCopied', 'OnProfileChanged')
		E.data.RegisterCallback(profileCallbackTarget, 'OnProfileReset', 'OnProfileChanged')
		profileCallbackRegistered = true
	end

	if not InCombatLockdown() then
		CharacterFrame:SetScale(E.db.ElvUI_EltreumUI.skins.characterpanelscale)
		if _G["CharacterModelFrame"] then
			_G["CharacterModelFrame"]:SetIgnoreParentScale(false)
		end
		if _G["CharacterModelScene"] then
			_G["CharacterModelScene"]:SetIgnoreParentScale(false)
		end
	end

	if IsAddOnLoaded("Pawn") and _G["PawnUI_InventoryPawnButton"] then
		_G["PawnUI_InventoryPawnButton"]:SetFrameStrata("DIALOG")
	end

	if _G.PaperDollFrame_ShowSidebar and not sidebarHooked then
		hooksecurefunc("PaperDollFrame_ShowSidebar", function()
			if E.db.ElvUI_EltreumUI.skins.expandarmorybg then
				C.HideCharacterModelBackground()
			end
		end)
		sidebarHooked = true
	end

	if C.ApplyFlavorCharacterStats then
		C.ApplyFlavorCharacterStats(self)
	end
end
