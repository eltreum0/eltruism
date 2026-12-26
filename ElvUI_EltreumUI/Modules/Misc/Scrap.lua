local E = unpack(ElvUI)
local B = E:GetModule('Bags')
local S = E:GetModule('Skins')
local _G = _G
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local GetContainerItemID = _G.C_Container and _G.C_Container.GetContainerItemID or _G.GetContainerItemID
local hooksecurefunc = _G.hooksecurefunc
local select = _G.select

--based on Scrap_ElvUI by RainForDays, which was removed and not updated, and is also no longer available
function ElvUI_EltreumUI:ScrapFix()
	if IsAddOnLoaded("Scrap_ElvUI") then return end

	local Scrap = _G.Scrap

	local function NewIcon(button)
		button.ScrapAddonIcon = button:CreateTexture(button:GetName().."ScrapAddonIcon", 'OVERLAY', nil, 3)
		button.ScrapAddonIcon:SetTexture('Interface/Buttons/UI-GroupLoot-Coin-Up')
		button.ScrapAddonIcon:SetPoint('TOPLEFT', 2, -2)
		button.ScrapAddonIcon:SetSize(15, 15)

		return button.ScrapAddonIcon
	end

	local function UpdateContainerElvUI(bag)
		local frame = E.Modern and _G['ElvUI_ContainerFrameBag' .. bag] or _G['ElvUI_ContainerFrameBag' .. bag - 1]
		if not frame then return end
		local name = frame:GetName()
		local size = frame.numSlots

		if not size then return end

		for i = 1, size do
			local slot = i
			local button = _G[name .. 'Slot' .. slot]
			local id = GetContainerItemID(bag, i)

			local isJunk = id and Scrap:IsJunk(id, bag, slot)
			local icon = button.ScrapAddonIcon or NewIcon(button)
			icon:SetShown(isJunk and Scrap.sets.icons)
		end
	end

	-- Update bags
	local function UpdateAll()
		for i = 0, _G.NUM_BAG_SLOTS do
			UpdateContainerElvUI(i)
		end
	end

	local function UpdateSlot(_, frame, bagID, slotID)
		if not frame then return end
		if not frame.Bags then return end
		if not frame.Bags[bagID] or not frame.Bags[bagID][slotID] then return end

		local button = frame.Bags[bagID][slotID]
		local id = _G.C_Container.GetContainerItemID(bagID, slotID)

		local isJunk = id and Scrap:IsJunk(id, bagID, slotID)
		local icon = button.ScrapAddonIcon or NewIcon(button)

		icon:SetShown(isJunk and Scrap.sets and Scrap.sets.icons)
	end

	-- Hooks
	hooksecurefunc(Scrap, 'ToggleJunk', UpdateAll)
	hooksecurefunc(B, "UpdateSlot", UpdateSlot)

	if _G.MerchantFrame then
		_G.MerchantFrame:HookScript("OnShow", function()
			if _G.ScrapVisualizer then
				if not _G.ScrapVisualizer.IsSkinned then
					S:HandleFrame(_G.ScrapVisualizer)
					if _G.ScrapVisualizer.PortraitContainer then
						_G.ScrapVisualizer.PortraitContainer:Hide()
					end
					_G.ScrapVisualizer.Center:SetAlpha(1)
					_G.ScrapVisualizer.Center:SetVertexColor(E.db.general.backdropfadecolor.r, E.db.general.backdropfadecolor.g, E.db.general.backdropfadecolor.b, 1)
					S:HandleTab(_G.ScrapVisualizerTab1)
					S:HandleTab(_G.ScrapVisualizerTab2)
					S:HandleScrollBar(_G.ScrapVisualizerScrollBar)
					_G.ScrapVisualizer.IsSkinned = true
				end
				if _G.ScrapVisualizer.ForgetButton and not _G.ScrapVisualizer.ForgetButtonIsSkinned then
					S:HandleButton(_G.ScrapVisualizer.ForgetButton)
					_G.ScrapVisualizer.ForgetButtonIsSkinned = true
				end
				if _G.ScrapVisualizer.ToggleButton and not _G.ScrapVisualizer.ToggleButtonIsSkinned then
					S:HandleButton(_G.ScrapVisualizer.ToggleButton)
					_G.ScrapVisualizer.ToggleButtonIsSkinned = true
				end
			end
		end)
		if _G.MerchantBuyBackItem and not _G.MerchantBuyBackItem.EltruismSkin then
			for i = 1, _G.MerchantBuyBackItem:GetNumChildren() do
				local v = select(i, _G.MerchantBuyBackItem:GetChildren())
				if v.Tag and v.Tag:match("Scrap") and not _G.MerchantBuyBackItem.EltruismSkin then
					S:HandleButton(v)
					_G.MerchantBuyBackItem.EltruismSkin = true
				end
			end
		end
	end

	UpdateAll()
end
S:AddCallbackForAddon('Scrap', "EltruismScrapFix", ElvUI_EltreumUI.ScrapFix)
