local E, L = unpack(ElvUI)
local M = E:GetModule('Misc')
local _G = _G
local pairs = _G.pairs
local mathfloor = _G.math.floor
local stringlen = _G.string.len
local CreateFrame = _G.CreateFrame
local hooksecurefunc = _G.hooksecurefunc
local InCombatLockdown = _G.InCombatLockdown
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local GetItemInfo = _G.C_Item and _G.C_Item.GetItemInfo or _G.GetItemInfo
local GetItemQualityColor = _G.C_Item and _G.C_Item.GetItemQualityColor or _G.GetItemQualityColor

local C = ElvUI_EltreumUI.CharacterPanelHelpers
local InvSlotIdTable = C.InvSlotIdTable

local qualitytable = {
	[0] = 0,
	[1] = 0,
	[2] = 0,
	[3] = 0,
	[4] = 0,
}

local leftSlots = {
	[1] = true,
	[2] = true,
	[3] = true,
	[4] = true,
	[5] = true,
	[9] = true,
	[15] = true,
	[18] = true,
	[19] = true,
}

local rightSlots = {
	[6] = true,
	[7] = true,
	[8] = true,
	[10] = true,
	[11] = true,
	[12] = true,
	[13] = true,
	[14] = true,
	[16] = true,
}

local inspectBgCoords = {
	class = { 0, 0.87, 0, 0.60 },
	race = { 0.1, 0.55, 0, 1 },
	default = { 0.1, 0.50, 0, 1 },
	custom = { 0.1, 0.50, 0, 1 },
}

--inspect bg/item quality texture
local EltruismInspectBg
local EltruismInspectBgTexture
local EltruismInspectBgTextureFader

local function EnsureInspectBg()
	if not EltruismInspectBg then
		EltruismInspectBg = CreateFrame("Frame")
		EltruismInspectBgTexture = EltruismInspectBg:CreateTexture("EltruismInspectBG")
		EltruismInspectBgTextureFader = EltruismInspectBg:CreateTexture("EltruismInspectVignette")
	end
end

local inspectOnShowHideHooked = false
local inspectWrathHooked = false
local inspectClassicHooked = false
local inspectModernHooked = false
local inspectTitleHooked = false
local inspectEventHooked = false
local inspectQualityPending = false

local lastInspectClass
local lastInspectColor
local lastInspectSymbol
local lastInspectQualityHex

local function InspectViewButtonEnter()
	if _G.InspectPaperDollFrame and _G.InspectPaperDollFrame.ViewButton then
		_G.InspectPaperDollFrame.ViewButton:SetAlpha(1)
	end
end

local function InspectViewButtonLeave()
	if _G.InspectPaperDollFrame and _G.InspectPaperDollFrame.ViewButton then
		_G.InspectPaperDollFrame.ViewButton:SetAlpha(0)
	end
end

local function ApplyNonModernInspectLayout()
	if InCombatLockdown() then
		_G.UIErrorsFrame:AddMessage(_G.ERR_NOT_IN_COMBAT, 1.0, 0.2, 0.2, 1.0)
		return
	end

	_G.InspectNameText:ClearAllPoints()
	_G.InspectNameText:SetPoint("TOP", _G.InspectFrame, "TOP", 0, -20)
	if E.Mists then
		_G.InspectHandsSlot:ClearAllPoints()
		_G.InspectHandsSlot:SetPoint("TOPRIGHT", _G.InspectFrame, "TOPRIGHT", -13, -74)
		_G.InspectModelFrame:ClearAllPoints()
		_G.InspectModelFrame:SetPoint("CENTER", _G.InspectFrame, "CENTER", 0, 0)
		_G.InspectMainHandSlot:ClearAllPoints()
		_G.InspectMainHandSlot:SetPoint("CENTER", _G.InspectFrame, "CENTER", -20, -185)
	elseif E.Wrath or E.TBC then
		if not inspectWrathHooked then
			_G.InspectTalentFrame:HookScript("OnShow", function()
				_G.InspectFrame:SetWidth(376)
				_G.InspectFrame:SetHeight(780)
				_G.InspectTalentFrameTab2:ClearAllPoints()
				_G.InspectTalentFrameTab2:SetPoint("TOP", _G.InspectTalentFrame, "TOP", 0, -50)
				_G.InspectTalentFrameTab1:ClearAllPoints()
				_G.InspectTalentFrameTab1:SetPoint("RIGHT", _G.InspectTalentFrameTab2, "LEFT", 0, 0)

				_G.InspectTalentFrameScrollFrameScrollBar:SetAlpha(0)
				_G.InspectTalentFrameScrollFrame:ClearAllPoints()
				_G.InspectTalentFrameScrollFrame:SetPoint("CENTER", _G.InspectTalentFrame, "CENTER", -10, 12)
				_G.InspectTalentFrameScrollFrame:SetSize(300, 720)
				E:Delay(0, function()
					_G.InspectTalentFrameScrollFrame:SetScale(0.75)
				end)

				if _G.InspectTalentFramePointsBar then
					_G.InspectTalentFramePointsBar:ClearAllPoints()
					_G.InspectTalentFramePointsBar:SetPoint("BOTTOM", _G.InspectTalentFrame.backdrop, "BOTTOM", 0, 0)
					_G.InspectTalentFrameSpentPointsText:SetJustifyH("LEFT")
					_G.InspectTalentFrameTalentPointsText:SetJustifyH("RIGHT")
				end

				if _G.InspectTalentFrameCloseButton then
					_G.InspectTalentFrameCloseButton:Hide()
				end
				if _G.InspectTalentFrameBackgroundTopRight then
					_G.InspectTalentFrameBackgroundTopRight:Kill()
				end
				if _G.InspectTalentFrameBackgroundBottomLeft then
					_G.InspectTalentFrameBackgroundBottomLeft:Kill()
				end
				if _G.InspectTalentFrameBackgroundBottomRight then
					_G.InspectTalentFrameBackgroundBottomRight:Kill()
				end
				if _G.InspectTalentFrameBackgroundTopLeft then
					if _G.InspectTalentFrameScrollFrame.backdrop then
						_G.InspectTalentFrameScrollFrame.backdrop:Kill()
					end
					_G.InspectTalentFrameScrollFrame:SetScale(0.85)
					_G.InspectTalentFrameBackgroundTopLeft:ClearAllPoints()
					_G.InspectTalentFrameBackgroundTopLeft:SetParent(_G.InspectTalentFrame)
					_G.InspectTalentFrameBackgroundTopLeft:SetAllPoints(_G.InspectTalentFrameScrollFrame)
				end
			end)

			_G.InspectTalentFrame:HookScript("OnHide", function()
				if InCombatLockdown() then
					_G.UIErrorsFrame:AddMessage(_G.ERR_NOT_IN_COMBAT, 1.0, 0.2, 0.2, 1.0)
				else
					_G.InspectFrame:SetHeight(512)
					_G.InspectFrame:SetWidth(384)
				end
			end)
			inspectWrathHooked = true
		end
	else
		_G.InspectFrame:SetWidth(450)
		_G.InspectPaperDollItemsFrame:SetWidth(450)
		_G.InspectHandsSlot:ClearAllPoints()
		_G.InspectHandsSlot:SetPoint("TOPRIGHT", _G.InspectFrame, "TOPRIGHT", -45, -74)
		_G.InspectModelFrame:ClearAllPoints()
		_G.InspectModelFrame:SetPoint("CENTER", _G.InspectFrame, "CENTER", 0, 0)
		_G.InspectMainHandSlot:ClearAllPoints()
		_G.InspectMainHandSlot:SetPoint("CENTER", _G.InspectFrame, "CENTER", -52, -150)
		if not inspectClassicHooked then
			_G.InspectModelFrame:HookScript("OnShow", function()
				_G.InspectFrame:SetWidth(450)
			end)
			_G.InspectModelFrame:HookScript("OnHide", function()
				_G.InspectFrame:SetWidth(384)
			end)
			inspectClassicHooked = true
		end
	end

	if _G.InspectModelFrame and _G.InspectModelFrame.BackgroundBotLeft then
		_G.InspectModelFrame.BackgroundBotLeft:Hide()
		_G.InspectModelFrame.BackgroundBotRight:Hide()
		_G.InspectModelFrame.BackgroundOverlay:Hide()
		_G.InspectModelFrame.BackgroundTopLeft:Hide()
		_G.InspectModelFrame.BackgroundTopRight:Hide()
	end
end

local function ApplyInspectNameText()
	if not _G.InspectFrame then return end
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not skinsDB.classiconsoncharacterpanel then return end

	local inspectClass = lastInspectClass
	local inspectColor = lastInspectColor
	local inspectSymbol = lastInspectSymbol
	local unit = _G.InspectFrame.unit
	if unit and _G.UnitExists(unit) then
		local _, unitClass = _G.UnitClass(unit)
		if unitClass and E:NotSecretValue(unitClass) then
			inspectClass = unitClass
			inspectColor = E:ClassColor(unitClass, true)
			inspectSymbol = ElvUI_EltreumUI:GetClassIcons(skinsDB.classiconsstyle, unitClass, false, "32")
		end
	end
	if not (inspectClass and inspectColor and inspectSymbol) then return end

	local font = E.LSM:Fetch('font', E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	local label = (not E.Modern and _G.InspectNameText) or _G.InspectFrameTitleText or (_G.InspectFrame.GetTitleText and _G.InspectFrame:GetTitleText())
	if not label then return end

	label:ClearAllPoints()
	if not E.Modern then
		label:SetPoint("TOP", _G.InspectFrame, "TOP", 0, -15)
	else
		label:SetPoint("TOP", _G.InspectFrame, "TOP", 0, -5)
	end

	local text = label:GetText()
	if text and E:NotSecretValue(text) and not text:match("|T") then
		label:SetFont(font, skinsDB.armorynamefontsize, flag)
		if stringlen(text) >= 6 and skinsDB.characterskingradients and not text:match("|r") then
			label:SetText(inspectSymbol.." "..ElvUI_EltreumUI:GradientName(text, inspectClass, nil, nil, skinsDB.characterskingradientscustom))
		else
			label:SetText(inspectSymbol.." "..text)
			label:SetTextColor(inspectColor.r, inspectColor.g, inspectColor.b)
		end
		label:SetShadowColor(0, 0, 0, 0.8)
		label:SetShadowOffset(2, -1)
		label:SetWidth(E.Modern and 380 or 320)
		label:SetDrawLayer("OVERLAY")
	end
end

local function UpdateInspectIlvlText()
	if not (_G.InspectFrame and _G.InspectFrame.Ilvl) then return end
	local unit = _G.InspectFrame.unit or "target"
	local ilvl = (mathfloor(ElvUI_EltreumUI:GetUnitItemLevel(unit) * 100)) * 0.01
	if lastInspectQualityHex then
		_G.InspectFrame.Ilvl:SetText("|cffFFCE00"..L["Item Level"]..":|r ".."|c"..lastInspectQualityHex..ilvl.."|r")
	else
		_G.InspectFrame.Ilvl:SetText("|cffFFCE00"..L["Item Level"]..":|r "..ilvl)
	end
end

local function InspectIlvl()
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	local font = E.LSM:Fetch("font", E.db.general.font)
	local flag = ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle)
	if not _G.InspectFrame.Ilvl then
		_G.InspectFrame.Ilvl = _G["EltruismInspectIlvl"] or _G.InspectFrame:CreateFontString("EltruismInspectIlvl", "OVERLAY", "GameFontNormal")
	end
	_G.InspectFrame.Ilvl:SetSize(200, 32)
	_G.InspectFrame.Ilvl:SetPoint("BOTTOM", _G.InspectLevelText, "BOTTOM", 0, -25)
	_G.InspectFrame.Ilvl:SetParent(_G["InspectModelFrame"])
	if lastInspectColor then
		_G.InspectFrame.Ilvl:SetTextColor(lastInspectColor.r, lastInspectColor.g, lastInspectColor.b, 1)
	end
	_G.InspectLevelText:SetFont(font, skinsDB.armoryfontsize, flag)
	_G.InspectFrame.Ilvl:SetFont(font, skinsDB.armoryfontsize, flag)
	E:Delay(0.1, UpdateInspectIlvlText)
end

local function HideInspectItemQuality()
	for _, InvSlotName in pairs(InvSlotIdTable) do
		local frame = _G["EltruismInspectItemQuality"..InvSlotName]
		if frame then
			frame:Hide()
		end
	end
end

local function ApplyInspectQualitySlotLayout(qualityAnchorInspect, InvSlotId, InvSlotName)
	local frame = qualityAnchorInspect.Frame
	if frame.eltruismLayoutDone then return end
	frame.eltruismLayoutDone = true

	local qualityTex = frame.Quality
	local slotButton = _G["Inspect"..InvSlotName]
	local slotHeight = slotButton:GetHeight() + 2

	if E.Modern then
		frame:SetFrameLevel(2)
	else
		frame:SetFrameLevel(_G["InspectModelFrame"]:GetFrameLevel() - 1)
	end
	frame:SetSize(140, slotHeight)

	frame:ClearAllPoints()
	if leftSlots[InvSlotId] then
		frame:SetPoint("LEFT", slotButton, "RIGHT", -slotButton:GetWidth() - 4, 0)
	elseif rightSlots[InvSlotId] then
		frame:SetPoint("RIGHT", slotButton, "LEFT", slotButton:GetWidth() + 4, 0)
		qualityTex:SetTexCoord(1, 0, 0, 1)
	elseif InvSlotId == 17 then
		if not E.Retail then
			frame:SetSize(120, slotHeight)
			frame:SetPoint("BOTTOM", slotButton, "BOTTOM", 0, 37)
			qualityTex:SetRotation(1.57079633)
		else
			frame:SetPoint("LEFT", slotButton, "RIGHT", -slotButton:GetWidth() - 4, 0)
		end
	end

	qualityTex:SetTexture('Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Statusbar\\EltreumFade')
	qualityTex:ClearAllPoints()
	qualityTex:SetInside(frame)
end

local function ApplyInspectItemQuality()
	inspectQualityPending = false
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not skinsDB.itemquality then
		HideInspectItemQuality()
		return
	end

	local inspectUnit = (_G.InspectFrame and _G.InspectFrame.unit) or "target"
	local hasQualityCount = false
	if not E.Retail and skinsDB.ilvlsinspect then
		qualitytable[0] = 0
		qualitytable[1] = 0
		qualitytable[2] = 0
		qualitytable[3] = 0
		qualitytable[4] = 0
	end

	for InvSlotId, InvSlotName in pairs(InvSlotIdTable) do
		local qualityAnchorInspect = _G["Inspect"..InvSlotName]
		if qualityAnchorInspect then
			if not qualityAnchorInspect.Frame then
				qualityAnchorInspect.Frame = _G["EltruismInspectItemQuality"..InvSlotName] or CreateFrame('FRAME', "EltruismInspectItemQuality"..InvSlotName, qualityAnchorInspect)
			end
			if not qualityAnchorInspect.Frame.Quality then
				qualityAnchorInspect.Frame.Quality = _G["EltruismInspectItemQualityTexture"..InvSlotName] or qualityAnchorInspect.Frame:CreateTexture("EltruismInspectItemQualityTexture"..InvSlotName, "OVERLAY")
			end

			qualityAnchorInspect.Frame:Show()
			ApplyInspectQualitySlotLayout(qualityAnchorInspect, InvSlotId, InvSlotName)

			local itemLink = _G.GetInventoryItemLink(inspectUnit, InvSlotId)
			if itemLink ~= nil then
				local _, _, quality, _, _, _, _, _, _, _, _, _, _, _, _, isSetItem = GetItemInfo(itemLink)
				if quality then
					local r, g, b = C.GetItemQualityColorRGB(quality, isSetItem, skinsDB)
					qualityAnchorInspect.Frame.Quality:SetVertexColor(r, g, b)
					qualityAnchorInspect.Frame.Quality:SetAlpha(1)

					if E.Modern then
						if qualityAnchorInspect.IconBorder then
							qualityAnchorInspect.IconBorder:SetVertexColor(r, g, b)
						end
					elseif qualityAnchorInspect.backdrop then
						qualityAnchorInspect.backdrop.BottomEdge:Hide()
						qualityAnchorInspect.backdrop.TopEdge:Hide()
						qualityAnchorInspect.backdrop.RightEdge:Hide()
						qualityAnchorInspect.backdrop.LeftEdge:Hide()
						qualityAnchorInspect.backdrop.BottomLeftCorner:Hide()
						qualityAnchorInspect.backdrop.BottomRightCorner:Hide()
						qualityAnchorInspect.backdrop.TopLeftCorner:Hide()
						qualityAnchorInspect.backdrop.TopRightCorner:Hide()
					end

					if not E.Retail and skinsDB.ilvlsinspect and qualitytable[quality] ~= nil then
						qualitytable[quality] = qualitytable[quality] + 1
						hasQualityCount = true
					end
				end
			else
				qualityAnchorInspect.Frame.Quality:SetAlpha(0)
			end
		end
	end

	if not E.Retail and skinsDB.ilvlsinspect and hasQualityCount and _G.InspectFrame.Ilvl then
		local maxquality, numberquality = 0, 0
		for k = 0, 4 do
			local count = qualitytable[k]
			if count > numberquality then
				maxquality, numberquality = k, count
			end
		end
		local _, _, _, hex = GetItemQualityColor(maxquality)
		lastInspectQualityHex = hex
		UpdateInspectIlvlText()
	else
		lastInspectQualityHex = nil
	end
end

function ElvUI_EltreumUI:InspectBg(unit)
	if not E.private.skins.blizzard.enable then return end
	if not E.private.skins.blizzard.character then return end
	if not IsAddOnLoaded("Blizzard_InspectUI") then return end

	local skinsDB = E.db.ElvUI_EltreumUI.skins

	if skinsDB.expandarmorybg then
		EnsureInspectBg()
		EltruismInspectBg:SetParent(_G.InspectFrame)
		local _, englishClass, _, englishRace = _G.GetPlayerInfoByGUID(unit)
		if (englishClass or englishRace) and _G.InspectFrame then
			if not E.Retail and skinsDB.ilvlsinspect and not inspectOnShowHideHooked then
				_G.InspectFrame:HookScript("OnHide", function()
					EltruismInspectBg:UnregisterEvent("UNIT_MODEL_CHANGED")
					EltruismInspectBg:UnregisterEvent("INSPECT_READY")
				end)
				_G.InspectFrame:HookScript("OnShow", function()
					EltruismInspectBg:RegisterUnitEvent("UNIT_MODEL_CHANGED", "target")
					EltruismInspectBg:RegisterEvent("INSPECT_READY")
				end)
				inspectOnShowHideHooked = true
			end

			lastInspectClass = englishClass
			lastInspectColor = E:ClassColor(englishClass, true)

			if not E.Modern then
				E:Delay(0, ApplyNonModernInspectLayout)
			else
				_G.InspectFrame:SetWidth(450)
				_G.InspectPaperDollItemsFrame:SetWidth(450)
				_G.InspectHandsSlot:ClearAllPoints()
				_G.InspectHandsSlot:SetPoint("TOPRIGHT", _G.InspectFrame, "TOPRIGHT", -8, -62)
				_G.InspectModelFrame:ClearAllPoints()
				_G.InspectModelFrame:SetPoint("CENTER", _G.InspectFrame, "CENTER", 0, -20)
				_G.InspectMainHandSlot:ClearAllPoints()
				_G.InspectMainHandSlot:SetPoint("CENTER", _G.InspectFrame, "CENTER", -24, -187)

				if E.db.general.itemLevel.displayInspectInfo then
					_G.InspectFrame.ItemLevelText:ClearAllPoints()
					_G.InspectFrame.ItemLevelText:SetPoint("CENTER", _G.InspectFrame, "CENTER", 0, 165)
					_G.InspectFrame.ItemLevelText:SetTextColor(lastInspectColor.r, lastInspectColor.g, lastInspectColor.b)
					_G.InspectFrame.ItemLevelText:SetParent(_G["InspectModelFrame"])
					_G.InspectFrame.ItemLevelText:SetFont(E.LSM:Fetch('font', E.db.general.itemLevel.totalLevelFont), 12, E.db.general.itemLevel.totalLevelFontOutline)
				end

				if not _G.InspectFrame.AvgIlvlHook and E.db.general.itemLevel.displayInspectInfo then
					hooksecurefunc(M, "UpdateAverageString", function(_, _, which, iLevelDB)
						if which == "Inspect" and _G.InspectFrame and _G.InspectFrame.ItemLevelText and iLevelDB and _G.InspectFrame.unit then
							local ilvl = E:CalculateAverageItemLevel(iLevelDB, _G.InspectFrame.unit)
							if not ilvl or ilvl == 0 then
								ilvl = (mathfloor(ElvUI_EltreumUI:GetUnitItemLevel(_G.InspectFrame.unit) * 100)) * 0.01
							end
							_G.InspectFrame.ItemLevelText:SetText("|cffFFCE00"..L["Item Level"]..":|r "..ilvl)
						end
					end)
					_G.InspectFrame.AvgIlvlHook = true
				end

				if _G.InspectPaperDollFrame.ViewButton then
					local viewBtn = _G.InspectPaperDollFrame.ViewButton
					viewBtn:ClearAllPoints()
					viewBtn:SetPoint("CENTER", _G.InspectFrame, "CENTER", 0, 145)
					viewBtn:SetAlpha(0)
					if not viewBtn.EltruismHooked then
						viewBtn:HookScript('OnEnter', InspectViewButtonEnter)
						viewBtn:HookScript('OnLeave', InspectViewButtonLeave)
						_G.InspectModelFrame:HookScript('OnEnter', InspectViewButtonEnter)
						_G.InspectModelFrame:HookScript('OnLeave', InspectViewButtonLeave)
						viewBtn.EltruismHooked = true
					end
				end

				if not inspectModernHooked then
					_G.InspectModelFrame:HookScript("OnShow", function()
						_G.InspectFrame:SetWidth(450)
					end)
					_G.InspectModelFrame:HookScript("OnHide", function()
						_G.InspectFrame:SetWidth(338)
					end)
					inspectModernHooked = true
				end

				if _G.InspectPaperDollItemsFrame.InspectTalents then
					_G.InspectPaperDollItemsFrame.InspectTalents:ClearAllPoints()
					_G.InspectPaperDollItemsFrame.InspectTalents:SetPoint("RIGHT", _G.InspectFrame, "BOTTOMRIGHT", -5, 15)
				elseif _G.InspectPaperDollFrame and _G.InspectPaperDollFrame.InspectTalents then
					_G.InspectPaperDollFrame.InspectTalents:ClearAllPoints()
					_G.InspectPaperDollFrame.InspectTalents:SetPoint("RIGHT", _G.InspectFrame, "BOTTOMRIGHT", -5, 15)
				end
			end

			lastInspectSymbol = ElvUI_EltreumUI:GetClassIcons(skinsDB.classiconsstyle, englishClass, false, "32")
			if skinsDB.classiconsoncharacterpanel then
				if _G.InspectFrame.SetTitle and not inspectTitleHooked then
					hooksecurefunc(_G.InspectFrame, "SetTitle", ApplyInspectNameText)
					inspectTitleHooked = true
				end
				E:Delay(0, ApplyInspectNameText)
			end

			if not E.Retail and skinsDB.ilvlsinspect then
				E:Delay(0, InspectIlvl)
				if _G.InspectFrame.ItemLevelText then
					_G.InspectFrame.ItemLevelText:Hide()
				end
				EltruismInspectBg:RegisterUnitEvent("UNIT_MODEL_CHANGED", "target")
				EltruismInspectBg:RegisterEvent("INSPECT_READY")
				if not inspectEventHooked then
					EltruismInspectBg:SetScript("OnEvent", function()
						InspectIlvl()
						ApplyInspectNameText()
						if E.db.ElvUI_EltreumUI.skins.itemquality and not ElvUI_EltreumUI:SLCheck('inspect') and not inspectQualityPending then
							inspectQualityPending = true
							E:Delay(0, ApplyInspectItemQuality)
						end
					end)
					inspectEventHooked = true
				end
			end

			C.ApplyArmoryBackground(EltruismInspectBgTexture, EltruismInspectBgTextureFader, _G.InspectFrame, _G.InspectFrame, "ARTWORK", 6, inspectBgCoords.class, inspectBgCoords.race, inspectBgCoords.default, inspectBgCoords.custom, englishClass, englishRace, skinsDB)

			if not E.Modern then
				if _G.InspectModelFrameRotateLeftButton:IsShown() then
					_G.InspectModelFrameRotateLeftButton:Hide()
				end
				if _G.InspectModelFrameRotateRightButton:IsShown() then
					_G.InspectModelFrameRotateRightButton:Hide()
				end
			else
				_G.InspectModelFrameBackgroundBotLeft:Hide()
				_G.InspectModelFrameBackgroundBotRight:Hide()
				_G.InspectModelFrameBackgroundTopLeft:Hide()
				_G.InspectModelFrameBackgroundTopRight:Hide()
				_G.InspectModelFrameBackgroundOverlay:Hide()
				_G.InspectModelFrame.backdrop:SetParent(_G.InspectFrame)
				_G.InspectModelFrame.backdrop:SetAllPoints(_G.InspectFrame)
				_G.InspectModelFrame.backdrop:SetAlpha(0.2)
			end
		end
	elseif EltruismInspectBg then
		EltruismInspectBgTexture:Hide()
		EltruismInspectBgTextureFader:Hide()
	end

	--add a texture based on quality too, tbc needed a timer
	if skinsDB.itemquality then
		if ElvUI_EltreumUI:SLCheck('inspect') then return end
		if not inspectQualityPending then
			inspectQualityPending = true
			E:Delay(0, ApplyInspectItemQuality)
		end
	else
		HideInspectItemQuality()
	end
end
