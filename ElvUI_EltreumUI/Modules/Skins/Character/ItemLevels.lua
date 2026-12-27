local E = unpack(ElvUI)
local _G = _G
local CreateFrame = _G.CreateFrame
local math = _G.math
local mathfloor = math.floor
--local tinsert = _G.table.insert
local GetItemQualityColor = _G.C_Item and _G.C_Item.GetItemQualityColor or _G.GetItemQualityColor
local GetInventoryItemLink = _G.GetInventoryItemLink
local GetInventoryItemQuality = _G.GetInventoryItemQuality
local GetDetailedItemLevelInfo = _G.C_Item and _G.C_Item.GetDetailedItemLevelInfo or _G.GetDetailedItemLevelInfo
local hooksecurefunc = _G.hooksecurefunc
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded

--Calculate ilvl and average ilvl of player items/inspect unit
local EltruismInspectilvls = CreateFrame("Frame")
local leftside = {
	["CharacterHeadSlot"] = true,
	["CharacterNeckSlot"] = true,
	["CharacterShoulderSlot"] = true,
	["CharacterBackSlot"] = true,
	["CharacterChestSlot"] = true,
	["CharacterWristSlot"] = true,
	["CharacterRangedSlot"] = true,
	["InspectHeadSlot"] = true,
	["InspectNeckSlot"] = true,
	["InspectShoulderSlot"] = true,
	["InspectBackSlot"] = true,
	["InspectChestSlot"] = true,
	["InspectWristSlot"] = true,
	["InspectRangedSlot"] = true,
}
local rightside = {
	["CharacterHandsSlot"] = true,
	["CharacterWaistSlot"] = true,
	["CharacterLegsSlot"] = true,
	["CharacterFeetSlot"] = true,
	["CharacterFinger0Slot"] = true,
	["CharacterFinger1Slot"] = true,
	["CharacterTrinket0Slot"] = true,
	["CharacterTrinket1Slot"] = true,
	["CharacterMainHandSlot"] = true,
	["InspectHandsSlot"] = true,
	["InspectWaistSlot"] = true,
	["InspectLegsSlot"] = true,
	["InspectFeetSlot"] = true,
	["InspectFinger0Slot"] = true,
	["InspectFinger1Slot"] = true,
	["InspectTrinket0Slot"] = true,
	["InspectTrinket1Slot"] = true,
	["InspectMainHandSlot"] = true,
}
local centereditem = {
	["CharacterSecondaryHandSlot"] = true,
	["InspectSecondaryHandSlot"] = true,
}
local bottomslots = {
	["CharacterMainHandSlot"] = true,
	["CharacterSecondaryHandSlot"] = true,
	["CharacterRangedSlot"] = true,
	["InspectMainHandSlot"] = true,
	["InspectSecondaryHandSlot"] = true,
	["InspectRangedSlot"] = true,
}

--Includes portions from Simple Item Levels by Kemayo (BSD 3-Clause License; see ElvUI_EltreumUI/Licenses/Simple Item Levels.txt). Eltruism modifications are All Rights Reserved.
local function PrepareItemButton(button)
	if button.eltruismilvl then
		return
	end
	local overlayFrame = CreateFrame("FRAME", nil, button)
	--overlayFrame:SetFrameLevel(9999) -- this was bugging out inspect
	overlayFrame:SetAllPoints()
	button.eltruismilvl = overlayFrame:CreateFontString('$parentItemLevel', 'OVERLAY')
	local buttonname = button:GetName()
	if E.Forever then
		if bottomslots[buttonname] then
			button.eltruismilvl:SetPoint('BOTTOM', button, 'TOP', 0, 5)
			button.eltruismilvl:SetJustifyH('CENTER')
		elseif leftside[buttonname] then
			button.eltruismilvl:SetPoint('BOTTOMLEFT', button, 'BOTTOMLEFT', 45, 3)
			button.eltruismilvl:SetJustifyH('LEFT')
		elseif rightside[buttonname] then
			button.eltruismilvl:SetPoint('BOTTOMRIGHT', button, 'BOTTOMRIGHT', -45, 3)
			button.eltruismilvl:SetJustifyH('RIGHT')
		end
	else
		if leftside[buttonname] then
			button.eltruismilvl:SetPoint(E.db.ElvUI_EltreumUI.skins.ilvlanchor, -E.db.ElvUI_EltreumUI.skins.ilvlanchorx, E.db.ElvUI_EltreumUI.skins.ilvlanchory)
		elseif rightside[buttonname] then
			button.eltruismilvl:SetPoint(E.db.ElvUI_EltreumUI.skins.ilvlanchor, E.db.ElvUI_EltreumUI.skins.ilvlanchorx, E.db.ElvUI_EltreumUI.skins.ilvlanchory)
		elseif centereditem[buttonname] then
			button.eltruismilvl:SetPoint(E.db.ElvUI_EltreumUI.skins.ilvlanchor, 0, 0) --E.db.ElvUI_EltreumUI.skins.ilvlanchory * 2.3) --ends up overlapping with sockets/enchants
		end
		button.eltruismilvl:SetJustifyH('LEFT')
	end
	button.eltruismilvl:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.ElvUI_EltreumUI.skins.ilvlfontsize, E.db.ElvUI_EltreumUI.skins.ilvlfontweight)
	button.eltruismilvl:Hide()
end

local function AddLevelToButton(button, itemLevel2, itemQuality2)
	if not itemLevel2 then
		return button.eltruismilvl and button.eltruismilvl:Hide()
	elseif itemLevel2 == 1 then
		return button.eltruismilvl and button.eltruismilvl:Hide()
	end
	PrepareItemButton(button)
	local _, _, _, hex = GetItemQualityColor(itemQuality2 or 1)
	--if hex == "ffffffff" then
		--return
	--end
	button.eltruismilvl:SetFormattedText('|c%s%s|r', hex or 'ffffffff', itemLevel2 or '?')
	button.eltruismilvl:Show()
end

local function GetItemQualityAndLevel(unit, slotID2)
	-- link is more reliably fetched than ID, for whatever reason
	local itemLink = GetInventoryItemLink(unit, slotID2)
	--local itemLink = LibItemInfo:GetUnitItemIndexLink(unit, slotID)
	if itemLink ~= nil then
		local quality = GetInventoryItemQuality(unit, slotID2)
		local level = GetDetailedItemLevelInfo(itemLink)
		---local level LibItemInfo:GetItemLevel(itemLink)
		--print(level) --level is the item level of each item
		return quality, level
	end
end

local function UpdateItemSlotButton(button, unit)
	if button.eltruismilvl then button.eltruismilvl:Hide() end
	local slotID = button:GetID()
	if (slotID >= _G.INVSLOT_FIRST_EQUIPPED and slotID <= _G.INVSLOT_LAST_EQUIPPED) then
		local itemQuality, itemLevel = GetItemQualityAndLevel(unit, slotID)
		if itemLevel then
			return AddLevelToButton(button, itemLevel, itemQuality)
		end

		--[[if unit == "player" then
			local item = Item:CreateFromEquipmentSlot(slotID)
			if item:IsItemEmpty() then
				return
			end
			return item:ContinueOnItemLoad(function()
				AddLevelToButton(button, item:GetCurrentItemLevel(), item:GetItemQuality())
			end)
		else
			local itemQuality, itemLevel = GetItemQualityAndLevel(unit, slotID)
			if itemLevel then
				return AddLevelToButton(button, itemLevel, itemQuality)
			end
		end]]
	end
	return button.eltruismilvl and button.eltruismilvl:Hide()
end

local function OnPaperDollItemSlotButtonUpdate(button)
	if E.db.ElvUI_EltreumUI.skins.ilvls then
		UpdateItemSlotButton(button, "player")
	end
end

local function OnInspectPaperDollItemSlotButtonUpdate(button)
	if E.db.ElvUI_EltreumUI.skins.ilvlsinspect and _G.InspectFrame:IsVisible() then
		if _G.InspectFrame and _G.InspectFrame.unit then
			UpdateItemSlotButton(button, _G.InspectFrame.unit)
		else
			UpdateItemSlotButton(button, "target")
		end
	end
end

local function DelayedInspectUpdateButtons()
	if _G.InspectFrame and _G.InspectFrame:IsVisible() then
		if _G.InspectPaperDollFrame and _G.InspectPaperDollFrame.UpdateButtons then
			_G.InspectPaperDollFrame:UpdateButtons()
		elseif _G.InspectPaperDollFrame_UpdateButtons then
			_G.InspectPaperDollFrame_UpdateButtons()
		end
	end
end

local function OnInspectIlvlsEvent(_,event,arg)
	if arg == "Blizzard_InspectUI" or IsAddOnLoaded("Blizzard_InspectUI") then
		EltruismInspectilvls:UnregisterEvent("ADDON_LOADED")
		if not EltruismInspectilvls.isHooked then
			hooksecurefunc("InspectPaperDollItemSlotButton_Update", OnInspectPaperDollItemSlotButtonUpdate)
			EltruismInspectilvls.isHooked = true
		end
	end
	if event == "INSPECT_READY" then
		E:Delay(0.1, DelayedInspectUpdateButtons)
	end
end

function ElvUI_EltreumUI:UpdateAvgIlvl()
	if E.db.ElvUI_EltreumUI.skins.ilvls and E.private.skins.blizzard.enable and E.private.skins.blizzard.character then
		if not EltruismInspectilvls.isPlayerHooked then
			EltruismInspectilvls.isPlayerHooked = true
			hooksecurefunc("PaperDollItemSlotButton_Update", OnPaperDollItemSlotButtonUpdate)
			EltruismInspectilvls:RegisterEvent("ADDON_LOADED")
			EltruismInspectilvls:RegisterEvent("INSPECT_READY")
			EltruismInspectilvls:SetScript("OnEvent", OnInspectIlvlsEvent)
		end

		--this loop might come in handy in the future
		--[[local ilvltable ={}
		for i=1, 20 do
			local _, i = GetItemQualityAndLevel("player", i)
			tinsert(ilvltable, i)
		end]]
		--local ilevel = E:GetUnitItemLevel() --GetAverageItemLevel() doesnt exist in tbc/classic
		if _G.CharacterFrame.EltruismText2 then
			if E.Forever and E.db.ElvUI_EltreumUI.skins.classicarmory and E.db.ElvUI_EltreumUI.skins.ilvltextcolordifferenceenable and ElvUI_EltreumUI.CharacterPanelHelpers then
				ElvUI_EltreumUI.CharacterPanelHelpers.UpdateAvgItemLevelDiff(_G.CharacterFrame.EltruismText2, true, true, E.db.ElvUI_EltreumUI.skins)
			else
				_G.CharacterFrame.EltruismText2:SetText((mathfloor(ElvUI_EltreumUI:GetUnitItemLevel("player")*100)) * 0.01)
			end
		end
	end
end
