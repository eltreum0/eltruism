local E = unpack(ElvUI)
local DT = E:GetModule('DataTexts')
local M = E:GetModule('Misc')
local AB = E:GetModule('ActionBars')
local _G = _G
local pairs = _G.pairs
local type = _G.type
local CreateFrame = _G.CreateFrame
local hooksecurefunc = _G.hooksecurefunc
local IsAddOnLoaded = (_G.C_AddOns and _G.C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded
local isActionBarMasksLoaded = IsAddOnLoaded("ElvUI_ActionBarMasks")
local isMasqueLoaded = IsAddOnLoaded("Masque")

local S = ElvUI_EltreumUI.ShadowHelpers
local AddShadow = S.AddShadow
local HideShadow = S.HideShadow
local ResetShadowAnchor = S.ResetShadowAnchor
local AnchorShadow = S.AnchorShadow

local MinimapShadow
local RightChatShadow
local LeftChatShadow
local extraButtonsShadowHooked = false
local zoneAbilityShadowHooked = false

local microbarButtonNames = {
	"CharacterMicroButton", "SpellbookMicroButton", "TalentMicroButton", "QuestLogMicroButton",
	"SocialsMicroButton", "MainMenuMicroButton", "HelpMicroButton", "LFGMicroButton",
	"WorldMapMicroButton", "AchievementMicroButton", "GuildMicroButton", "LFDMicroButton",
	"EJMicroButton", "CollectionsMicroButton", "StoreMicroButton",
}

local function UpdateExtraButtonShadow(button, len, shadowDB)
	if not button then return end
	local eltreumDB = E.db.ElvUI_EltreumUI
	local bordersDB = eltreumDB.borders
	local active = E.private.actionbar.enable and E.db.actionbar.extraActionButton.clean and shadowDB.enable and shadowDB.actionbars and not shadowDB.universalshadows and not bordersDB.universalborders and not isActionBarMasksLoaded and not isMasqueLoaded
	if active and button.IsSkinned then
		AddShadow(button, len, shadowDB)
	else
		HideShadow(button)
	end
end

local function UpdateZoneAbilityShadows(len, shadowDB)
	local zoneFrame = _G.ZoneAbilityFrame
	if not (zoneFrame and zoneFrame.SpellButtonContainer) then return end
	local eltreumDB = E.db.ElvUI_EltreumUI
	local bordersDB = eltreumDB.borders
	local active = E.private.actionbar.enable and E.db.actionbar.zoneActionButton.clean and shadowDB.enable and shadowDB.actionbars and not shadowDB.universalshadows and not bordersDB.universalborders and not isActionBarMasksLoaded and not isMasqueLoaded
	for spellButton in zoneFrame.SpellButtonContainer:EnumerateActive() do
		if active and spellButton.IsSkinned then
			AddShadow(spellButton, len, shadowDB)
		else
			HideShadow(spellButton)
		end
	end
end

local function HideDisabledActionBarShadows()
	for i = 1, 15 do
		local bar = _G["ElvUI_Bar"..i]
		if bar then
			HideShadow(bar.backdrop)
		end
		for k = 1, 12 do
			HideShadow(_G["ElvUI_Bar"..i..'Button'..k])
		end
	end
	if _G["ElvUI_BarPet"] then
		HideShadow(_G["ElvUI_BarPet"].backdrop)
	end
	for i = 1, 12 do
		HideShadow(_G["PetActionButton"..i])
		HideShadow(_G["ElvUI_StanceBarButton"..i])
	end
	if _G["ElvUI_StanceBar"] then
		HideShadow(_G["ElvUI_StanceBar"].backdrop)
	end
	for i = 1, 3 do
		HideShadow(_G["ExtraActionButton"..i])
	end
	local zoneFrame = _G.ZoneAbilityFrame
	if zoneFrame and zoneFrame.SpellButtonContainer then
		for spellButton in zoneFrame.SpellButtonContainer:EnumerateActive() do
			HideShadow(spellButton)
		end
	end
	for i = 1, 15 do
		HideShadow(_G["LABFlyoutButton"..i])
	end
	for i = 1, _G.MAX_TOTEMS do
		HideShadow(_G['ElvUI_TotemTrackerTotem'..i])
	end
	if _G.ElvUI_MicroBar then
		HideShadow(_G.ElvUI_MicroBar.backdrop)
	end
	for i = 1, #microbarButtonNames do
		HideShadow(_G[microbarButtonNames[i]])
	end
end

function S.HidePanelShadows()
	if MinimapShadow then
		MinimapShadow:Hide()
	end
	if RightChatShadow then
		RightChatShadow:Hide()
	end
	if LeftChatShadow then
		LeftChatShadow:Hide()
	end
end

function S.UpdateMinimapShadow(len, shadowDB, bordersDB, eltreumDB, forceUpdate)
	if E.private.general.minimap.enable and not (bordersDB.borders and bordersDB.minimapborder) and shadowDB.minimap then
		if not MinimapShadow then
			MinimapShadow = CreateFrame("Frame", "EltruismMiniMapShadowFrame")
		end
		MinimapShadow:SetParent(_G["Minimap"])
		if forceUpdate or not MinimapShadow.minimapIsSkinned then
			local minimap = _G["Minimap"]
			local mmSizeX, mmSizeY = minimap:GetSize()
			MinimapShadow:SetSize(mmSizeX, mmSizeY)
			MinimapShadow:ClearAllPoints()
			HideShadow(_G["MinimapPanel"])
			local shadow = AddShadow(MinimapShadow, len, shadowDB)
			ResetShadowAnchor(MinimapShadow, shadow, len)
			if eltreumDB.otherstuff.rectangleMinimap.enable or (IsAddOnLoaded("ElvUI_ShadowLight") and E.private.snl.minimap.rectangle) then --Eltruism or Shadow and Light Rectangle Minimap
				MinimapShadow:SetPoint("TOPRIGHT", minimap.backdrop, "TOPRIGHT", 0, 0)
				if E.db.datatexts.panels.MinimapPanel.backdrop and E.db.datatexts.panels.MinimapPanel.enable then
					MinimapShadow:SetPoint("BOTTOMLEFT", _G["MinimapPanel"], "BOTTOMLEFT", 0, 0)
				else
					MinimapShadow:SetPoint("BOTTOMLEFT", minimap.backdrop, "BOTTOMLEFT", 0, 0)
				end
			elseif IsAddOnLoaded("ElvUI_WindTools") and E.db.WT.maps.rectangleMinimap.enable then --Windtools rectangle minimap
				MinimapShadow:SetAllPoints(minimap.backdrop)
				if E.db.datatexts.panels.MinimapPanel.backdrop and E.db.datatexts.panels.MinimapPanel.enable then
					AddShadow(_G["MinimapPanel"], len, shadowDB)
				end
			else
				MinimapShadow:SetPoint("TOPRIGHT", minimap, "TOPRIGHT", 0, 0)
				if not E.db.datatexts.panels.MinimapPanel.backdrop or not E.db.datatexts.panels.MinimapPanel.enable then
					MinimapShadow:SetPoint("BOTTOMLEFT", minimap, "BOTTOMLEFT", 0, 0)
				else
					MinimapShadow:SetPoint("BOTTOMLEFT", _G["MinimapPanel"], "BOTTOMLEFT", 0, 0)
				end
			end
			if eltreumDB.otherstuff.minimapcardinaldirections.circle then
				MinimapShadow:Hide()
			else
				MinimapShadow:Show()
			end
			MinimapShadow.minimapIsSkinned = true
		end
	elseif forceUpdate then
		if MinimapShadow then
			MinimapShadow:Hide()
		end
		HideShadow(_G["MinimapPanel"])
	end
end

function S.UpdateTooltipShadows(len, shadowDB, forceUpdate)
	if shadowDB.tooltip then
		if E.private.tooltip.enable then
			AddShadow(_G.GameTooltip, len, shadowDB)
			AddShadow(_G.LibDBIconTooltip, len, shadowDB)
			if forceUpdate and _G.GameTooltip and _G.GameTooltip.shadow and not (_G.GameTooltipStatusBar and _G.GameTooltipStatusBar:IsShown()) then
				ResetShadowAnchor(_G.GameTooltip, _G.GameTooltip.shadow, len)
			end

			--finally fix gametooltip shadow
			if _G.GameTooltipStatusBar and not _G.GameTooltipStatusBar.EltruismHookShadow then
				_G.GameTooltipStatusBar:HookScript("OnShow", function()
					local tooltip = _G.GameTooltip
					if tooltip.shadow then
						local db = E.db.ElvUI_EltreumUI.skins.shadow
						local shadowLength = db.length
						local position = E.db.tooltip.healthBar.statusPosition
						local height = E.db.tooltip.healthBar.height
						if position == "TOP" then
							AnchorShadow(tooltip.shadow, tooltip, tooltip, shadowLength, height + shadowLength, shadowLength, shadowLength)
						elseif position == "BOTTOM" then
							AnchorShadow(tooltip.shadow, tooltip, tooltip, shadowLength, shadowLength, shadowLength, height + shadowLength)
						end
						ElvUI_EltreumUI:ShadowColor(tooltip.shadow, db)
					end
				end)
				_G.GameTooltipStatusBar:HookScript("OnHide", function()
					local tooltip = _G.GameTooltip
					local db = E.db.ElvUI_EltreumUI.skins.shadow
					if tooltip.shadow then
						local shadowLength = db.length
						AnchorShadow(tooltip.shadow, tooltip, tooltip, shadowLength, shadowLength)
					end
					ElvUI_EltreumUI:ShadowColor(tooltip.shadow, db)
				end)
				_G.GameTooltipStatusBar.EltruismHookShadow = true
			end
		end

		--datatexts
		AddShadow(DT.tooltip, len, shadowDB)
	elseif forceUpdate then
		HideShadow(_G.GameTooltip)
		HideShadow(_G.LibDBIconTooltip)
		HideShadow(DT.tooltip)
	end
end

function S.UpdateActionBarShadows(len, shadowDB, bordersDB, forceUpdate)
	if shadowDB.actionbars then
		if E.private.actionbar.enable and not isActionBarMasksLoaded and not isMasqueLoaded then
			--elvui action bars
			for i = 1, 15 do
				local barDB = E.db.actionbar["bar"..i]
				local bar = _G["ElvUI_Bar"..i]
				if barDB and barDB.backdrop then
					if bar then
						AddShadow(bar.backdrop, len, shadowDB)
					end
					if forceUpdate then
						for k = 1, 12 do
							HideShadow(_G["ElvUI_Bar"..i..'Button'..k])
						end
					end
				elseif not (bordersDB.borders and bordersDB["bar"..i.."borders"]) then
					if forceUpdate and bar then
						HideShadow(bar.backdrop)
					end
					for k = 1, 12 do
						AddShadow(_G["ElvUI_Bar"..i..'Button'..k], len, shadowDB)
					end
				elseif forceUpdate then
					if bar then
						HideShadow(bar.backdrop)
					end
					for k = 1, 12 do
						HideShadow(_G["ElvUI_Bar"..i..'Button'..k])
					end
				end
			end

			--pet bars
			if E.db.actionbar.barPet and E.db.actionbar.barPet.backdrop then
				if _G["ElvUI_BarPet"] then
					AddShadow(_G["ElvUI_BarPet"].backdrop, len, shadowDB)
				end
				if forceUpdate then
					for i = 1, 12 do
						HideShadow(_G["PetActionButton"..i])
					end
				end
			elseif not (bordersDB.borders and bordersDB.petactionborders) then
				if forceUpdate and _G["ElvUI_BarPet"] then
					HideShadow(_G["ElvUI_BarPet"].backdrop)
				end
				for i = 1, 12 do
					local button = _G["PetActionButton"..i]
					if not button then break end
					AddShadow(button, len, shadowDB)
				end
			elseif forceUpdate then
				if _G["ElvUI_BarPet"] then
					HideShadow(_G["ElvUI_BarPet"].backdrop)
				end
				for i = 1, 12 do
					HideShadow(_G["PetActionButton"..i])
				end
			end

			--stances
			if E.db.actionbar.stanceBar and E.db.actionbar.stanceBar.backdrop then
				if _G["ElvUI_StanceBar"] then
					AddShadow(_G["ElvUI_StanceBar"].backdrop, len, shadowDB)
				end
				if forceUpdate then
					for i = 1, 12 do
						HideShadow(_G["ElvUI_StanceBarButton"..i])
					end
				end
			elseif not (_G["EltruismStanceBorder1"] and _G["EltruismStanceBorder1"]:IsShown()) and not (bordersDB.borders and bordersDB.stanceborders) then
				if forceUpdate and _G["ElvUI_StanceBar"] then
					HideShadow(_G["ElvUI_StanceBar"].backdrop)
				end
				for i = 1, 12 do
					local button = _G["ElvUI_StanceBarButton"..i]
					if not button then break end
					AddShadow(button, len, shadowDB)
				end
			elseif forceUpdate then
				if _G["ElvUI_StanceBar"] then
					HideShadow(_G["ElvUI_StanceBar"].backdrop)
				end
				for i = 1, 12 do
					HideShadow(_G["ElvUI_StanceBarButton"..i])
				end
			end

			--boss and zone ability buttons
			if E.Retail or E.Mists then
				for i = 1, 3 do
					UpdateExtraButtonShadow(_G["ExtraActionButton"..i], len, shadowDB)
				end
				UpdateZoneAbilityShadows(len, shadowDB)

				if not extraButtonsShadowHooked then
					hooksecurefunc(AB, "ExtraButtons_BossStyle", function(_, button)
						local db = E.db.ElvUI_EltreumUI.skins.shadow
						UpdateExtraButtonShadow(button, db.length, db)
					end)
					hooksecurefunc(AB, "ExtraButtons_UpdateAlpha", function()
						local db = E.db.ElvUI_EltreumUI.skins.shadow
						for i = 1, 3 do
							UpdateExtraButtonShadow(_G["ExtraActionButton"..i], db.length, db)
						end
						UpdateZoneAbilityShadows(db.length, db)
					end)
					extraButtonsShadowHooked = true
				end
				if _G.ZoneAbilityFrame and not zoneAbilityShadowHooked then
					hooksecurefunc(_G.ZoneAbilityFrame, "UpdateDisplayedZoneAbilities", function()
						local db = E.db.ElvUI_EltreumUI.skins.shadow
						UpdateZoneAbilityShadows(db.length, db)
					end)
					zoneAbilityShadowHooked = true
				end
			end

			--flyouts
			for i = 1, 15 do
				local flyout = _G["LABFlyoutButton"..i]
				if flyout then
					AddShadow(flyout.backdrop or flyout, len, shadowDB)
				end
			end
		end

		--class totems
		for i = 1, _G.MAX_TOTEMS do
			AddShadow(_G['ElvUI_TotemTrackerTotem'..i], len, shadowDB)
		end

		--microbar shadow
		if E.db.actionbar.microbar.enabled then
			if E.db.actionbar.microbar.backdrop then
				if _G.ElvUI_MicroBar then
					AddShadow(_G.ElvUI_MicroBar.backdrop, len, shadowDB)
				end
				if forceUpdate then
					for i = 1, #microbarButtonNames do
						HideShadow(_G[microbarButtonNames[i]])
					end
				end
			else
				if forceUpdate and _G.ElvUI_MicroBar then
					HideShadow(_G.ElvUI_MicroBar.backdrop)
				end
				for i = 1, #microbarButtonNames do
					AddShadow(_G[microbarButtonNames[i]], len, shadowDB)
				end
			end
		elseif forceUpdate then
			if _G.ElvUI_MicroBar then
				HideShadow(_G.ElvUI_MicroBar.backdrop)
			end
			for i = 1, #microbarButtonNames do
				HideShadow(_G[microbarButtonNames[i]])
			end
		end
	elseif forceUpdate then
		HideDisabledActionBarShadows()
	end
end

function S.UpdateChatShadows(len, shadowDB, bordersDB, forceUpdate)
	local rightPanel = _G["RightChatPanel"]
	local leftPanel = _G["LeftChatPanel"]
	if shadowDB.chat and not (bordersDB.chatborder and bordersDB.borders) then
		if E.db.datatexts.panels.EltruismDataText and E.db.datatexts.panels.EltruismDataText.enable then
			if RightChatShadow then RightChatShadow:Hide() end
			if LeftChatShadow then LeftChatShadow:Hide() end
			if rightPanel and rightPanel.backdrop and (forceUpdate or not rightPanel.backdrop.shadow) then
				local shadow = AddShadow(rightPanel.backdrop, len, shadowDB)
				ResetShadowAnchor(rightPanel.backdrop, shadow, len)
				shadow.BottomEdge:Hide()
				shadow.BottomRightCorner:Hide()
				shadow.BottomLeftCorner:Hide()
			end
			if leftPanel and leftPanel.backdrop and (forceUpdate or not leftPanel.backdrop.shadow) then
				local shadow = AddShadow(leftPanel.backdrop, len, shadowDB)
				ResetShadowAnchor(leftPanel.backdrop, shadow, len)
				shadow.BottomEdge:Hide()
				shadow.BottomRightCorner:Hide()
				shadow.BottomLeftCorner:Hide()
			end
		else
			if rightPanel then HideShadow(rightPanel.backdrop) end
			if leftPanel then HideShadow(leftPanel.backdrop) end
			if not RightChatShadow then
				RightChatShadow = CreateFrame("Frame", "EltruismRightChatShadowFrame")
			end
			if not LeftChatShadow then
				LeftChatShadow = CreateFrame("Frame", "EltruismLeftChatShadowFrame")
			end
			if rightPanel and rightPanel.backdrop and _G["RightChatMover"] then
				RightChatShadow:SetSize(_G["RightChatMover"]:GetSize())
				RightChatShadow:SetParent(rightPanel.backdrop)
				if forceUpdate or not rightPanel.RightChatIsSkinned then
					RightChatShadow:ClearAllPoints()
					local shadow = AddShadow(RightChatShadow, len, shadowDB)
					ResetShadowAnchor(RightChatShadow, shadow, len)
					RightChatShadow:SetPoint("TOPRIGHT", rightPanel, "TOPRIGHT", 0, 0)
					RightChatShadow:SetPoint("BOTTOMLEFT", E.db.datatexts.panels.RightChatDataPanel.enable and _G["RightChatDataPanel"] or rightPanel, "BOTTOMLEFT", 0, 0)
					rightPanel.RightChatIsSkinned = true
				end
			end
			if leftPanel and leftPanel.backdrop and _G["LeftChatMover"] then
				LeftChatShadow:SetSize(_G["LeftChatMover"]:GetSize())
				LeftChatShadow:SetParent(leftPanel.backdrop)
				if forceUpdate or not leftPanel.LeftChatIsSkinned then
					LeftChatShadow:ClearAllPoints()
					local shadow = AddShadow(LeftChatShadow, len, shadowDB)
					ResetShadowAnchor(LeftChatShadow, shadow, len)
					LeftChatShadow:SetPoint("TOPLEFT", leftPanel, "TOPLEFT", 0, 0)
					LeftChatShadow:SetPoint("BOTTOMRIGHT", E.db.datatexts.panels.LeftChatDataPanel.enable and _G["LeftChatDataPanel"] or leftPanel, "BOTTOMRIGHT", 0, 0)
					leftPanel.LeftChatIsSkinned = true
				end
			end

			if E.db.chat.panelBackdrop == "LEFT" then
				if RightChatShadow then RightChatShadow:Hide() end
				if LeftChatShadow then LeftChatShadow:Show() end
			elseif E.db.chat.panelBackdrop == "RIGHT" then
				if LeftChatShadow then LeftChatShadow:Hide() end
				if RightChatShadow then RightChatShadow:Show() end
			elseif E.db.chat.panelBackdrop == "HIDEBOTH" then
				if LeftChatShadow then LeftChatShadow:Hide() end
				if RightChatShadow then RightChatShadow:Hide() end
			else
				if LeftChatShadow then LeftChatShadow:Show() end
				if RightChatShadow then RightChatShadow:Show() end
			end
		end
	elseif forceUpdate then
		if RightChatShadow then RightChatShadow:Hide() end
		if LeftChatShadow then LeftChatShadow:Hide() end
		if rightPanel then HideShadow(rightPanel.backdrop) end
		if leftPanel then HideShadow(leftPanel.backdrop) end
	end
end

function S.UpdateDataTextAndToggleShadows(len, shadowDB, eltreumDB)
	if DT.PanelPool then
		for _, panel in pairs(DT.PanelPool.InUse) do
			if shadowDB.datatexts and panel.template and panel.template ~= 'NoBackdrop' then
				AddShadow(panel, len, shadowDB)
			else
				HideShadow(panel)
			end
		end
	end
	if not (E.db.datatexts.panels.EltruismDataText and E.db.datatexts.panels.EltruismDataText.enable and eltreumDB.chat.chattoggles) then
		HideShadow(_G.LeftChatToggleButton)
		HideShadow(_G.RightChatToggleButton)
	end
end

--from elvui chat bubbles
function ElvUI_EltreumUI:ChatBubblesShadows(_, bubble, holder)
	local eltreumDB = E.db.ElvUI_EltreumUI
	local shadowDB = eltreumDB.skins.shadow
	if not shadowDB.enable or shadowDB.universalshadows or eltreumDB.borders.universalborders then return end
	if not holder or holder:IsForbidden() then return end

	local style = E.private.general.chatBubbles
	local len = shadowDB.length
	if style == "backdrop" then
		AddShadow(bubble, len, shadowDB)
	elseif style == "backdrop_noborder" then
		if not holder.shadow then
			local shadow = AddShadow(holder, len, shadowDB)
			if shadow and holder.Center then
				AnchorShadow(shadow, holder.Center, holder.Center, len, len)
			end
		end
	end
end
ElvUI_EltreumUI:SecureHook(M, "SkinBubble", "ChatBubblesShadows")

--datatexts
function ElvUI_EltreumUI:DataTextShadowsAndBorders(_, name)
	local eltreumDB = E.db.ElvUI_EltreumUI
	if not (eltreumDB and eltreumDB.skins and eltreumDB.skins.shadow and eltreumDB.borders) then return end
	local shadowDB = eltreumDB.skins.shadow
	if eltreumDB.borders.universalborders or shadowDB.universalshadows then return end
	if not name or type(name) ~= "string" then return end
	local panel = DT:FetchFrame(name)
	if not panel then return end

	if shadowDB.enable and shadowDB.datatexts then
		E:Delay(0.5, function() --needs a delay to wait for the panel setup
			if not panel.template then return end
			if panel.template ~= 'NoBackdrop' then
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				AddShadow(panel, db.length, db)
			end
		end)
	end
	if eltreumDB.borders.borders and eltreumDB.borders.datatexts then
		ElvUI_EltreumUI:DataTextBorders(panel)
	end
end
ElvUI_EltreumUI:SecureHook(DT, "BuildPanelFrame", "DataTextShadowsAndBorders")
