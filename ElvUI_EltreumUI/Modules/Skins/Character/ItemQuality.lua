local E = unpack(ElvUI)
local _G = _G
local pairs = _G.pairs
local CreateFrame = _G.CreateFrame
local InCombatLockdown = _G.InCombatLockdown
local GetItemInfo = _G.C_Item and _G.C_Item.GetItemInfo or _G.GetItemInfo
local GetItemQualityColor = _G.C_Item and _G.C_Item.GetItemQualityColor or _G.GetItemQualityColor

local C = ElvUI_EltreumUI.CharacterPanelHelpers
local CharacterFrame = C.CharacterFrame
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

local pendingUnit
local qualityUpdatePending = false

local function HidePlayerItemQuality()
	for _, InvSlotName in pairs(InvSlotIdTable) do
		local qualityFrame = _G["EltruismItemQuality"..InvSlotName]
		if qualityFrame then
			qualityFrame:Hide()
		end
	end
end

local function ApplyQualitySlotLayout(qualityAnchor, InvSlotId, InvSlotName, classicarmory)
	local frame = qualityAnchor.Frame
	if frame.eltruismLayoutClassicArmory == classicarmory then return end
	frame.eltruismLayoutClassicArmory = classicarmory

	local qualityTex = frame.Quality
	local slotButton = _G["Character"..InvSlotName]
	local slotHeight = slotButton:GetHeight() + 2

	if E.Modern or E.Mists or E.Forever then
		frame:SetFrameLevel(2)
		frame:SetSize(classicarmory and 200 or 135, slotHeight)
	elseif E.Classic or E.TBC or E.Wrath then
		frame:SetFrameLevel(_G["CharacterModelFrame"]:GetFrameLevel()) --do not overlap sockets/enchants
		frame:SetSize(classicarmory and 200 or 115, slotHeight)
	end

	frame:ClearAllPoints()
	if leftSlots[InvSlotId] then
		frame:SetPoint("LEFT", slotButton, "RIGHT", -slotButton:GetWidth() - 4, 0)
	elseif rightSlots[InvSlotId] then
		frame:SetPoint("RIGHT", slotButton, "LEFT", slotButton:GetWidth() + 3, 0)
		qualityTex:SetTexCoord(1, 0, 0, 1)
	elseif InvSlotId == 17 then --offhand sits in the center in classic/cata
		if not E.Retail then
			local offhandHeight = _G["CharacterSecondaryHandSlot"]:GetHeight() + 2
			local yOff = classicarmory and 35 or 51
			frame:SetSize(classicarmory and 120 or 115, offhandHeight)
			frame:SetPoint("BOTTOM", slotButton, "BOTTOM", 0, yOff)
			qualityTex:SetRotation(1.57079633)
		else
			frame:SetPoint("LEFT", slotButton, "RIGHT", -slotButton:GetWidth() - 4, 0)
		end
	end

	qualityTex:SetTexture('Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Statusbar\\EltreumFade')
	qualityTex:ClearAllPoints()
	qualityTex:SetInside(frame)
end

local function RunPlayerItemQuality()
	qualityUpdatePending = false
	local unit = pendingUnit
	local skinsDB = E.db.ElvUI_EltreumUI.skins
	if not skinsDB.itemquality then
		HidePlayerItemQuality()
		return
	end

	local classicarmory = skinsDB.classicarmory and true or false
	local hasQualityCount = false
	if not E.Modern then
		qualitytable[0] = 0
		qualitytable[1] = 0
		qualitytable[2] = 0
		qualitytable[3] = 0
		qualitytable[4] = 0
	end

	for InvSlotId, InvSlotName in pairs(InvSlotIdTable) do
		local qualityAnchor = _G["Character"..InvSlotName]
		if qualityAnchor then
			if not qualityAnchor.Frame then
				qualityAnchor.Frame = _G["EltruismItemQuality"..InvSlotName] or CreateFrame('Frame', "EltruismItemQuality"..InvSlotName, qualityAnchor)
			end
			if not qualityAnchor.Frame.Quality then
				qualityAnchor.Frame.Quality = _G["EltruismItemQualityTexture"..InvSlotName] or qualityAnchor.Frame:CreateTexture("EltruismItemQualityTexture"..InvSlotName, "OVERLAY")
			end

			qualityAnchor.Frame:Show()
			ApplyQualitySlotLayout(qualityAnchor, InvSlotId, InvSlotName, classicarmory)

			local itemLink = _G.GetInventoryItemLink(unit, InvSlotId)
			if itemLink ~= nil then
				local _, _, quality, _, _, _, _, _, _, _, _, _, _, _, _, isSetItem = GetItemInfo(itemLink)
				if quality ~= nil then
					local r, g, b = C.GetItemQualityColorRGB(quality, isSetItem, skinsDB)
					qualityAnchor.Frame.Quality:SetVertexColor(r, g, b)
					qualityAnchor.Frame.Quality:SetAlpha(1)

					if E.Modern then
						if qualityAnchor.IconBorder then
							qualityAnchor.BottomEdge:SetVertexColor(r, g, b)
							qualityAnchor.TopEdge:SetVertexColor(r, g, b)
							qualityAnchor.RightEdge:SetVertexColor(r, g, b)
							qualityAnchor.LeftEdge:SetVertexColor(r, g, b)
							qualityAnchor.BottomLeftCorner:SetVertexColor(r, g, b)
							qualityAnchor.BottomRightCorner:SetVertexColor(r, g, b)
							qualityAnchor.TopLeftCorner:SetVertexColor(r, g, b)
							qualityAnchor.TopRightCorner:SetVertexColor(r, g, b)
						end
					else
						qualityAnchor.BottomEdge:Hide()
						qualityAnchor.TopEdge:Hide()
						qualityAnchor.RightEdge:Hide()
						qualityAnchor.LeftEdge:Hide()
						qualityAnchor.BottomLeftCorner:Hide()
						qualityAnchor.BottomRightCorner:Hide()
						qualityAnchor.TopLeftCorner:Hide()
						qualityAnchor.TopRightCorner:Hide()

						if qualitytable[quality] ~= nil then
							qualitytable[quality] = qualitytable[quality] + 1
							hasQualityCount = true
						end
					end
				end
			else
				qualityAnchor.Frame.Quality:SetAlpha(0)
			end
		end
	end

	if not E.Modern and hasQualityCount and CharacterFrame.EltruismText2 and CharacterFrame.EltruismText2:GetText() ~= nil then
		local maxquality, numberquality = 0, 0
		for k = 0, 4 do
			local count = qualitytable[k]
			if count > numberquality then
				maxquality, numberquality = k, count
			end
		end
		local rc, gc, bc = GetItemQualityColor(maxquality)
		CharacterFrame.EltruismText2:SetTextColor(rc, gc, bc)
	end
end

local refreshplayer = CreateFrame("FRAME")

local function RegisterItemQualityEvents()
	refreshplayer:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
	refreshplayer:RegisterUnitEvent("UNIT_FLAGS", "player")
	refreshplayer:RegisterEvent("SPELL_UPDATE_COOLDOWN")
end

--Player Item Quality Texture
function ElvUI_EltreumUI:PlayerItemQuality(unit)
	if not E.private.skins.blizzard.enable then return end
	if not E.private.skins.blizzard.character then return end
	if ElvUI_EltreumUI:SLCheck('char') then return end

	if not E.db.ElvUI_EltreumUI.skins.itemquality then
		refreshplayer:UnregisterAllEvents()
		HidePlayerItemQuality()
		return
	end

	if CharacterFrame:IsShown() then
		RegisterItemQualityEvents()
	end

	pendingUnit = unit
	if not qualityUpdatePending then
		qualityUpdatePending = true
		E:Delay(0, RunPlayerItemQuality)
	end
end

refreshplayer:SetScript("OnEvent", function(_, event)
	if event ~= "SPELL_UPDATE_COOLDOWN" or not InCombatLockdown() then
		ElvUI_EltreumUI:PlayerItemQuality("player")
	end
end)
CharacterFrame:HookScript("OnShow", function()
	if E.db.ElvUI_EltreumUI.skins.itemquality then
		RegisterItemQualityEvents()
		ElvUI_EltreumUI:PlayerItemQuality("player")
	end
end)
CharacterFrame:HookScript("OnHide", function()
	refreshplayer:UnregisterAllEvents()
end)
