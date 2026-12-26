local E = unpack(ElvUI)
local _G = _G
local tostring = _G.tostring
local IsAddOnLoaded = (_G.C_AddOns and _G.C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded

local S = ElvUI_EltreumUI.ShadowHelpers
local AddShadow = S.AddShadow
local HideShadow = S.HideShadow
local ResetShadowAnchor = S.ResetShadowAnchor
local AnchorShadow = S.AnchorShadow
local AnchorShadowCorners = S.AnchorShadowCorners
local AnchorHorizontalShadow = S.AnchorHorizontalShadow

local unitframeBorderShadowPairs = {
	{ "ElvUF_Player_HealthBar", "playerborder" },
	{ "ElvUF_Player_PowerBar", "playerpower" },
	{ "ElvUF_Pet_HealthBar", "petborder" },
	{ "ElvUF_Pet_PowerBar", "petpower" },
	{ "ElvUF_Target_HealthBar", "targetborder" },
	{ "ElvUF_Target_PowerBar", "targetpower" },
	{ "ElvUF_TargetTarget_HealthBar", "targettargetborder" },
	{ "ElvUF_TargetTarget_PowerBar", "targettargetpower" },
	{ "ElvUF_Focus_HealthBar", "focusborder" },
	{ "ElvUF_Focus_PowerBar", "focuspower" },
	{ "ElvUF_Player_Stagger", "staggerclassbar" },
	{ "ElvUF_Player_CastBar", "playercastborder" },
	{ "ElvUF_Target_CastBar", "targetcastborder" },
	{ "ElvUF_Focus_CastBar", "focuscastborder" },
}

local unitframeExtraShadowFrames = {
	"ElvUF_TargetTargetTarget_HealthBar", "ElvUF_TargetTargetTarget_PowerBar",
	"ElvUF_FocusTarget_HealthBar", "ElvUF_FocusTarget_PowerBar",
	"ElvUF_Arena1", "ElvUF_Arena2", "ElvUF_Arena3", "ElvUF_Arena4", "ElvUF_Arena5",
	"ElvUF_Player_EclipsePowerBar",
}

local mainUnitFrameNames = {
	"ElvUF_Player", "ElvUF_Target", "ElvUF_TargetTarget", "ElvUF_TargetTargetTarget",
	"ElvUF_Pet", "ElvUF_Focus", "ElvUF_FocusTarget",
}

local unitframeBorderHidePairs = {
	{ "ElvUF_Player", "playerborder" },
	{ "ElvUF_Target", "targetborder" },
	{ "ElvUF_TargetTarget", "targettargetborder" },
	{ "ElvUF_Pet", "petborder" },
	{ "ElvUF_Focus", "focusborder" },
	{ "ElvUF_FocusTarget", "focustargetborder" },
}

local castbarFrameNames = {
	"ElvUF_Player_CastBar",
	"ElvUF_Target_CastBar",
	"ElvUF_Focus_CastBar",
}

local function ApplyStandardUnitPowerShadow(unitKey, prefix, isTargetStyle, benikDetached, len, shadowDB)
	local unitDB = E.db.unitframe.units[unitKey]
	local powerDB = unitDB.power
	if powerDB.width == "spaced" or not powerDB.enable then return end

	local frame = _G[prefix]
	local health = _G[prefix.."_HealthBar"]
	local power = _G[prefix.."_PowerBar"]

	if not powerDB.detachFromFrame then
		if not (powerDB.width == "offset" and powerDB.offset > 0) then
			if power and power.shadow then
				power.shadow:Hide()
			end
		end
		if health and health.shadow then
			health.shadow:Hide()
		end
		AddShadow(frame, len, shadowDB)
		if not (frame and frame.shadow) then return end

		if unitDB.portrait.enable and unitDB.portrait.style ~= "3D" and not benikDetached then
			frame.shadow:ClearAllPoints()
			frame.shadow.EltruismCustomAnchor = true
			if isTargetStyle then
				if powerDB.width == "offset" and powerDB.offset ~= 0 then
					if unitDB.orientation == "LEFT" then
						frame.shadow:SetPoint("BOTTOMLEFT", frame.Portrait, "BOTTOMLEFT", -len, -len)
						frame.shadow:SetPoint("TOPRIGHT", health, "TOPRIGHT", len, len)
					elseif unitDB.orientation == "RIGHT" then
						frame.shadow:SetPoint("BOTTOMLEFT", health, "BOTTOMLEFT", -len, -len)
						frame.shadow:SetPoint("TOPRIGHT", frame.Portrait, "TOPRIGHT", len, len)
					else
						frame.shadow:SetPoint("BOTTOMLEFT", health, "BOTTOMLEFT", -len, -len)
						frame.shadow:SetPoint("TOPRIGHT", health, "TOPRIGHT", len, len)
					end
				else
					if unitDB.orientation == "LEFT" then
						frame.shadow:SetPoint("BOTTOMLEFT", frame.Portrait, "BOTTOMLEFT", -len, -len)
						frame.shadow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", len, len)
					elseif unitDB.orientation == "RIGHT" then
						frame.shadow:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", -len, -len)
						frame.shadow:SetPoint("TOPRIGHT", frame.Portrait, "TOPRIGHT", len, len)
					else
						frame.shadow:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", -len, -len)
						frame.shadow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", len, len)
					end
				end
			else
				frame.shadow:SetPoint("BOTTOMLEFT", frame.Portrait, "BOTTOMLEFT", -len, -len)
				frame.shadow:SetPoint("TOPLEFT", frame.Portrait, "TOPLEFT", -len, len)
				frame.shadow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", len, len)
				frame.shadow:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", len, -len)
			end
		else
			if powerDB.width == "inset" then
				AnchorShadow(frame.shadow, health, frame, len, len)
			elseif powerDB.width == "fill" then
				AnchorShadow(frame.shadow, health, power, len, len)
			else
				local bottomTarget = (powerDB.offset == 0) and power or health
				if powerDB.offset ~= 0 and power and power.shadow then
					power.shadow:Show()
				end
				if unitDB.portrait.enable and not unitDB.portrait.overlay then
					if unitDB.orientation == "RIGHT" then
						frame.shadow:ClearAllPoints()
						frame.shadow:SetPoint("TOPRIGHT", frame.Portrait, "TOPRIGHT", len, len)
						frame.shadow:SetPoint("BOTTOMLEFT", power, "BOTTOMLEFT", -len, -len)
						frame.shadow.EltruismCustomAnchor = true
					elseif unitDB.orientation == "LEFT" then
						frame.shadow:ClearAllPoints()
						frame.shadow:SetPoint("BOTTOMLEFT", frame.Portrait, "BOTTOMLEFT", -len, -len)
						frame.shadow:SetPoint("TOPRIGHT", health, "TOPRIGHT", len, len)
						frame.shadow.EltruismCustomAnchor = true
					else
						AnchorShadow(frame.shadow, health, bottomTarget, len, len)
					end
				else
					AnchorShadow(frame.shadow, health, bottomTarget, len, len)
				end
			end
		end
	else
		AddShadow(frame, len, shadowDB)
		if health and health.shadow then
			health.shadow:Hide()
		end
		if frame and frame.shadow then
			AnchorShadow(frame.shadow, health, (unitKey == "target") and health or frame, len, len)
		end
	end
end

local function ApplyUnitPortraitShadow(unitKey, prefix, borderKey, hasStagger, len, shadowDB, bordersDB)
	local unitDB = E.db.unitframe.units[unitKey]
	if not (unitDB.enable and unitDB.portrait.enable and not unitDB.portrait.overlay) then return end

	local frame = _G[prefix]
	if not frame or (frame.shadow and frame.shadow:IsShown()) then return end
	if bordersDB[borderKey] and bordersDB.borders then return end

	AddShadow(frame, len, shadowDB)
	frame.shadow:ClearAllPoints()
	frame.shadow.EltruismCustomAnchor = true
	local bottomAnchor = (unitDB.infoPanel.enable and frame.USE_INFO_PANEL) and _G[prefix.."_InfoPanel"] or _G[prefix.."_HealthBar"]
	if unitDB.orientation == "RIGHT" then
		frame.shadow:SetPoint("TOPRIGHT", frame.Portrait, "TOPRIGHT", len, len)
		frame.shadow:SetPoint("BOTTOMLEFT", bottomAnchor, "BOTTOMLEFT", -len, -len)
	elseif unitDB.orientation == "LEFT" then
		frame.shadow:SetPoint("TOPLEFT", frame.Portrait, "TOPLEFT", -len, len)
		frame.shadow:SetPoint("BOTTOMRIGHT", bottomAnchor, "BOTTOMRIGHT", len, -len)
	else
		frame.shadow:SetPoint("TOPRIGHT", _G[prefix.."_HealthBar"], "TOPRIGHT", len, len)
		frame.shadow:SetPoint("BOTTOMLEFT", bottomAnchor, "BOTTOMLEFT", -len, -len)
	end

	local health = _G[prefix.."_HealthBar"]
	if health and health.shadow then
		health.shadow:Hide()
	end
	if unitDB.power.width ~= "spaced" and not (unitDB.power.width == "offset" and unitDB.power.offset > 0) then
		local power = _G[prefix.."_PowerBar"]
		if power and power.shadow then
			power.shadow:Hide()
		end
	end
	if hasStagger and E.Modern then
		local stagger = _G[prefix.."_Stagger"]
		if stagger and stagger.shadow then
			stagger.shadow:Hide()
		end
	end
end

local function ApplyCastbarShadow(unitKey, frameName, borderKey, len, shadowDB, bordersDB)
	local bar = _G[frameName]
	if bar and bar.Holder then
		HideShadow(bar.Holder)
	end

	local unitDB = E.db.unitframe.units[unitKey]
	local cbDB = unitDB.castbar
	if not (unitDB.enable and cbDB.enable and cbDB.overlayOnFrame == "None" and cbDB.icon and not (bordersDB[borderKey] and bordersDB.borders)) then
		return
	end

	if not (bar and bar.shadow) then return end

	if not cbDB.iconAttached then
		if cbDB.iconAttachedTo == "Castbar" and (cbDB.height == cbDB.iconSize or cbDB.iconXOffset == 0) then
			--use the shorter frame so the shadow stays flush without a gap
			local heightTarget = (cbDB.iconSize <= cbDB.height) and bar.Icon.bg or bar.backdrop
			if cbDB.iconPosition == "RIGHT" then
				AnchorHorizontalShadow(bar.shadow, bar.backdrop, bar.Icon.bg, heightTarget, len)
			else
				AnchorHorizontalShadow(bar.shadow, bar.Icon.bg, bar.backdrop, heightTarget, len)
			end
		elseif bar.Holder then
			local holderShadow = AddShadow(bar.Holder, len, shadowDB)
			if holderShadow then
				AnchorShadow(holderShadow, bar.Icon, bar.Icon, len, len)
				holderShadow:SetParent(bar)
			end
		end
	else
		if unitDB.orientation == "RIGHT" then
			AnchorHorizontalShadow(bar.shadow, bar.backdrop, bar.Icon, bar.Icon, len)
		else
			AnchorHorizontalShadow(bar.shadow, bar.Icon, bar.backdrop, bar.Icon, len)
		end
	end
	ElvUI_EltreumUI:ShadowColor(bar.shadow, shadowDB)
end

local function ApplyPartyOrBossShadows(unitKey, prefix, count, borderKey, infoOnTop, len, shadowDB, bordersDB, forceUpdate)
	local unitDB = E.db.unitframe.units[unitKey]
	local hideForBorder = bordersDB[borderKey] and bordersDB.borders
	local powerDB = unitDB.power

	for i = 1, count do
		local frame = _G[prefix..i]
		if frame then
			if hideForBorder or not unitDB.enable then
				if forceUpdate then
					HideShadow(frame)
					HideShadow(frame.Power)
				end
			elseif forceUpdate or not frame.shadow then
				HideShadow(frame.Power)
				local shadow = AddShadow(frame, len, shadowDB)
				ResetShadowAnchor(frame, shadow, len)
				local useInfoOnTop = infoOnTop and unitDB.infoPanel.enable and frame.USE_INFO_PANEL
				local anchorTop, anchorBottom
				if useInfoOnTop then
					anchorTop = frame.InfoPanel
					anchorBottom = powerDB.enable and frame.Power or frame.Health
				end

				if powerDB.enable then
					if powerDB.width == "spaced" then
						anchorBottom = frame.Health
						if not useInfoOnTop then
							anchorTop = frame.Health
						end
						AddShadow(frame.Power, len, shadowDB)
					elseif powerDB.width == "offset" and powerDB.offset >= 0 then
						AddShadow(frame.Power, len, shadowDB)
						anchorBottom = frame.Health
						if not useInfoOnTop then
							anchorTop = frame.Health
						end
					end
				end

				if anchorTop then
					AnchorShadowCorners(shadow, anchorTop, anchorBottom, len, len)
				end
			end
		end
	end
end

local function ApplyGroupUnitShadows(prefix, count, suffix, infoOnTop, len, shadowDB, forceUpdate)
	for i = 1, count do
		local frame = _G[prefix..i..(suffix or "")]
		if frame and (forceUpdate or not frame.shadow) then
			local shadow = AddShadow(frame, len, shadowDB)
			if infoOnTop and frame.USE_INFO_PANEL and frame.InfoPanel then
				local bottomTarget = (frame.Power and frame.Power:IsShown()) and frame.Power or frame.Health
				AnchorShadowCorners(shadow, frame.InfoPanel, bottomTarget, len, len)
			else
				ResetShadowAnchor(frame, shadow, len)
			end
		end
	end
end

local function HideGroupUnitShadows(prefix, count, suffix)
	for i = 1, count do
		HideShadow(_G[prefix..i..(suffix or "")])
	end
end

local function AnchorPlayerOffsetPortrait(frame, shadow, health, power, classbar, playerDB, powerDB, classDB, hasNonOverlayPortrait, len)
	if powerDB.width == "inset" then
		AnchorShadow(shadow, health, frame, len, len)
		if not classDB.detachFromFrame and classbar and classbar:IsShown() then
			AnchorShadow(shadow, frame, frame, len, len - (classDB.height / 2), len, len)
		end
	elseif powerDB.width == "fill" then
		AnchorShadow(shadow, health, power, len, len)
		if not classDB.detachFromFrame and classbar and classbar:IsShown() then
			AnchorShadow(shadow, frame, frame, len, len - (classDB.height / 2), len, len)
		end
	else
		local bottomTarget = (powerDB.offset == 0) and power or health
		if powerDB.offset ~= 0 and power and power.shadow then
			power.shadow:Show()
		end
		if hasNonOverlayPortrait then
			if playerDB.orientation == "RIGHT" then
				shadow:ClearAllPoints()
				shadow:SetPoint("TOPRIGHT", frame.Portrait, "TOPRIGHT", len, len)
				shadow:SetPoint("BOTTOMLEFT", power, "BOTTOMLEFT", -len, -len)
				shadow.EltruismCustomAnchor = true
			elseif playerDB.orientation == "LEFT" then
				shadow:ClearAllPoints()
				shadow:SetPoint("BOTTOMLEFT", frame.Portrait, "BOTTOMLEFT", -len, -len)
				shadow:SetPoint("TOPRIGHT", health, "TOPRIGHT", len, len)
				shadow.EltruismCustomAnchor = true
			else
				AnchorShadow(shadow, health, bottomTarget, len, len)
			end
		else
			AnchorShadow(shadow, health, bottomTarget, len, len)
		end
	end
end

local function ApplyPlayerPowerShadow(benikDetached, len, shadowDB)
	local playerDB = E.db.unitframe.units.player
	local powerDB = playerDB.power
	if powerDB.width == "spaced" or not powerDB.enable then return end

	local frame = _G["ElvUF_Player"]
	local health = _G["ElvUF_Player_HealthBar"]
	local power = _G["ElvUF_Player_PowerBar"]
	local classbar = _G["ElvUF_Player_ClassBar"]
	local classDB = playerDB.classbar

	if not powerDB.detachFromFrame then
		if not (powerDB.width == "offset" and powerDB.offset > 0) then
			if power and power.shadow then
				power.shadow:Hide()
			end
		end
		if health and health.shadow then
			health.shadow:Hide()
		end
		AddShadow(frame, len, shadowDB)
		if not (frame and frame.shadow) then return end

		local shadow = frame.shadow
		local hasPortrait = playerDB.portrait.enable and playerDB.portrait.style ~= "3D" and not benikDetached
		local hasNonOverlayPortrait = playerDB.portrait.enable and not playerDB.portrait.overlay

		if classDB.enable then
			if not classDB.detachFromFrame then
				if classDB.fill == "spaced" then
					AnchorPlayerOffsetPortrait(frame, shadow, health, power, classbar, playerDB, powerDB, classDB, hasNonOverlayPortrait, len)
				else
					if powerDB.width == "inset" then
						AnchorShadow(shadow, health, frame, len, len + (classDB.height / 1.2), len, len)
						if classbar and classbar:IsShown() then
							AnchorShadow(shadow, frame, frame, len, len - (classDB.height / 2), len, len)
						end
					else
						AnchorShadow(shadow, health, power, len, len)
					end
				end
			else
				if powerDB.width == "inset" then
					AnchorShadow(shadow, health, health, len, len)
				elseif powerDB.width == "fill" then
					AnchorShadow(shadow, health, power, len, len)
				elseif powerDB.offset == 0 then
					AnchorShadow(shadow, health, power, len, len)
				else
					AnchorShadow(shadow, health, health, len, len)
					if power and power.shadow then
						power.shadow:Show()
					end
				end
			end
		else
			if hasPortrait then
				shadow:ClearAllPoints()
				shadow.EltruismCustomAnchor = true
				shadow:SetPoint("BOTTOMLEFT", frame.Portrait, "BOTTOMLEFT", -len, -len)
				shadow:SetPoint("TOPLEFT", frame.Portrait, "TOPLEFT", -len, len)
				shadow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", len, len)
				shadow:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", len, -len)
			else
				AnchorPlayerOffsetPortrait(frame, shadow, health, power, classbar, playerDB, powerDB, classDB, hasNonOverlayPortrait, len)
			end
		end
	else
		AddShadow(frame, len, shadowDB)
		if health and health.shadow then
			health.shadow:Hide()
		end
		if not (frame and frame.shadow) then return end

		if classDB.enable then
			if not classDB.detachFromFrame then
				AnchorShadow(frame.shadow, frame, frame, len, len)
				if (classbar and classbar:IsShown())
					or (_G["ElvUF_Player_AdditionalPowerBar"] and _G["ElvUF_Player_AdditionalPowerBar"]:IsShown())
					or (_G["ElvUF_Player_Stagger"] and _G["ElvUF_Player_Stagger"]:IsShown())
					or (frame.Totems and frame.Totems:IsVisible())
					or (_G.ElvUF_Player_Runes and _G.ElvUF_Player_Runes:IsVisible())
				then
					AnchorShadow(frame.shadow, frame, frame, len, len - (classDB.height / 2), len, len)
				end
			else
				AnchorShadow(frame.shadow, health, health, len, len)
			end
		else
			AnchorShadow(frame.shadow, health, frame, len, len)
		end
	end
end

local function ApplyBottomInfoPanelShadow(unitKey, prefix, portraitSide, hasClassbar, benikDetached, len, shadowDB)
	local unitDB = E.db.unitframe.units[unitKey]
	local frame = _G[prefix]
	if not (frame and unitDB.infoPanel.enable and frame.USE_INFO_PANEL) then return end

	local health = _G[prefix.."_HealthBar"]
	local infoPanel = _G[prefix.."_InfoPanel"]

	if health and health.shadow then
		health.shadow:Hide()
	end
	local shadow = AddShadow(frame, len, shadowDB)
	if not shadow then return end

	shadow:Show()
	local thin = E.db.unitframe.thinBorders
	local pad = thin and len or (len + 1)
	AnchorShadowCorners(shadow, health, infoPanel, pad, pad)

	if unitDB.portrait.enable and unitDB.portrait.style ~= "3D" and not benikDetached then
		if portraitSide == "LEFT" then
			if not frame.USE_PORTRAIT_OVERLAY then
				shadow:SetPoint("TOPLEFT", frame.Portrait, "TOPLEFT", -pad, pad)
				shadow:SetPoint("BOTTOMLEFT", infoPanel, "BOTTOMLEFT", -pad, -pad)
			end
		else
			shadow:SetPoint("TOPRIGHT", frame.Portrait, "TOPRIGHT", pad, pad)
			shadow:SetPoint("BOTTOMRIGHT", infoPanel, "BOTTOMRIGHT", pad, -pad)
		end
	end

	if hasClassbar then
		local classDetached = unitDB.classbar.detachFromFrame and unitDB.classbar.enable
		local powerDetached = unitDB.power.detachFromFrame and unitDB.power.enable
		if classDetached or powerDetached then
			if classDetached and not unitDB.power.detachFromFrame then
				shadow:ClearAllPoints()
				shadow.EltruismCustomAnchor = true
				if thin then
					shadow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", len, len)
					shadow:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", -len, -len)
				else
					shadow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", len - 1, len)
					shadow:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", -len, -(len - 1))
				end
			else
				AnchorShadowCorners(shadow, health, infoPanel, len, len)
			end
		end
	elseif unitDB.power.detachFromFrame and unitDB.power.enable then
		AnchorShadowCorners(shadow, health, infoPanel, len, len)
	end

	if unitDB.portrait.enable and not unitDB.portrait.overlay then
		if unitDB.orientation == "RIGHT" then
			shadow:ClearAllPoints()
			shadow.EltruismCustomAnchor = true
			shadow:SetPoint("TOPRIGHT", frame.Portrait, "TOPRIGHT", len, len)
			shadow:SetPoint("BOTTOMLEFT", infoPanel, "BOTTOMLEFT", -len, -len)
		elseif unitDB.orientation == "LEFT" then
			shadow:ClearAllPoints()
			shadow.EltruismCustomAnchor = true
			shadow:SetPoint("TOPLEFT", frame.Portrait, "TOPLEFT", -len, len)
			shadow:SetPoint("BOTTOMRIGHT", infoPanel, "BOTTOMRIGHT", len, -len)
		end
	end
end

local function HideAllUnitFrameShadows(resetAnchors, len)
	for i = 1, #mainUnitFrameNames do
		local frame = _G[mainUnitFrameNames[i]]
		if frame and frame.shadow then
			frame.shadow:Hide()
			frame.shadow.EltruismVersion = nil
			if resetAnchors then
				ResetShadowAnchor(frame, frame.shadow, len)
			end
		end
	end
	for i = 1, #unitframeBorderShadowPairs do
		local frame = _G[unitframeBorderShadowPairs[i][1]]
		if frame and frame.shadow then
			frame.shadow:Hide()
			frame.shadow.EltruismVersion = nil
			if resetAnchors then
				ResetShadowAnchor(frame, frame.shadow, len)
			end
		end
	end
	for i = 1, #unitframeExtraShadowFrames do
		local frame = _G[unitframeExtraShadowFrames[i]]
		if frame and frame.shadow then
			frame.shadow:Hide()
			frame.shadow.EltruismVersion = nil
			if resetAnchors then
				ResetShadowAnchor(frame, frame.shadow, len)
			end
		end
	end
	for i = 1, 4 do
		local totem = _G["ElvUF_PlayerTotem"..i]
		local backdrop = totem and totem.backdrop
		if backdrop and backdrop.shadow then
			backdrop.shadow:Hide()
			backdrop.shadow.EltruismVersion = nil
			if resetAnchors then
				ResetShadowAnchor(backdrop, backdrop.shadow, len)
			end
		end
	end
	for i = 1, #castbarFrameNames do
		local bar = _G[castbarFrameNames[i]]
		if bar and bar.Holder then
			HideShadow(bar.Holder)
		end
	end
	HideShadow(_G["ElvUF_Player_Runes"])
	local classbar = _G["ElvUF_Player_ClassBar"]
	if classbar and classbar.shadow then
		classbar.shadow:Hide()
		classbar.shadow.EltruismVersion = nil
		if resetAnchors then
			ResetShadowAnchor(classbar, classbar.shadow, len)
		end
	end
	HideShadow(_G["ElvUF_Player_AdditionalPowerBar"])
	HideShadow(_G["ElvUF_Player_Stagger"])
	for i = 1, 6 do
		HideShadow(_G["ElvUF_PlayerRuneButton"..i])
	end
	for i = 1, 10 do
		local icon = _G["ElvUF_PlayerClassIconButton"..i]
		if icon then
			HideShadow(icon.backdrop)
		end
	end
end

local function HideDisabledUnitFrameShadows()
	for i = 1, 5 do
		local party = _G["ElvUF_PartyGroup1UnitButton"..i]
		if party then
			HideShadow(party)
			HideShadow(party.Power)
		end
		HideShadow(_G["ElvUF_PartyGroup1UnitButton"..i.."Pet"])
	end
	for i = 1, 8 do
		local boss = _G["ElvUF_Boss"..i]
		if boss then
			HideShadow(boss)
			HideShadow(boss.Power)
		end
	end
	for i = 1, 40 do
		HideShadow(_G["ElvUF_RaidpetGroup1UnitButton"..i])
	end
	HideGroupUnitShadows("ElvUF_TankUnitButton", 8, "Target")
	HideGroupUnitShadows("ElvUF_AssistUnitButton", 8, "Target")
end

local function ApplyPlayerClassbarShadows(mode, classDB, len, shadowDB)
	if mode == "all" then
		AddShadow(_G["ElvUF_Player_Runes"], len, shadowDB)
		local classbar = _G["ElvUF_Player_ClassBar"]
		if classbar then
			local shadow = AddShadow(classbar, len, shadowDB)
			if shadow and E.myclass == 'ROGUE' and classDB.detachFromFrame and classDB.spacing < 1 then --rogue combo point issue in retail
				local maxRoguePoints = tostring(classbar.__max)
				local firstBtn = _G["ElvUF_PlayerClassIconButton1"]
				local lastBtn = _G["ElvUF_PlayerClassIconButton"..maxRoguePoints]
				if firstBtn and lastBtn then
					AnchorShadow(shadow, firstBtn, lastBtn, len, len)
				end
			end
		end
		AddShadow(_G["ElvUF_Player_AdditionalPowerBar"], len, shadowDB)
		AddShadow(_G["ElvUF_Player_Stagger"], len, shadowDB)
	elseif mode == "extra" then
		AddShadow(_G["ElvUF_Player_AdditionalPowerBar"], len, shadowDB)
		AddShadow(_G["ElvUF_Player_Stagger"], len, shadowDB)
	elseif mode == "spaced" then
		if E.myclass == 'DEATHKNIGHT' then --runes
			if classDB.fill == "spaced" or classDB.detachFromFrame then
				for i = 1, 6 do
					local button = _G["ElvUF_PlayerRuneButton"..i]
					if not button then break end
					AddShadow(button, len, shadowDB)
				end
			end
		elseif E.myclass == 'ROGUE' and classDB.detachFromFrame and classDB.spacing < 1 then --rogue combo point issue in retail
			local classbar = _G["ElvUF_Player_ClassBar"]
			if classbar then
				local shadow = AddShadow(classbar, len, shadowDB)
				local maxRoguePoints = tostring(classbar.__max)
				local firstBtn = _G["ElvUF_PlayerClassIconButton1"]
				local lastBtn = _G["ElvUF_PlayerClassIconButton"..maxRoguePoints]
				if shadow and firstBtn and lastBtn then
					AnchorShadow(shadow, firstBtn, lastBtn, len, len)
				end
			end
		else --other class bar
			for i = 1, 10 do
				local icon = _G["ElvUF_PlayerClassIconButton"..i]
				if not (icon and icon.backdrop) then break end
				AddShadow(icon.backdrop, len, shadowDB)
			end
		end
	end
end

function S.UpdateUnitFrameShadows(len, shadowDB, bordersDB, eltreumDB, benikDetached, forceUpdate)
	if shadowDB.unitframes and E.private.unitframe.enable then
		if forceUpdate then
			HideAllUnitFrameShadows(true, len)
		end
		if bordersDB.borders then
			for i = 1, #unitframeBorderShadowPairs do
				local pair = unitframeBorderShadowPairs[i]
				local frame = _G[pair[1]]
				if frame then
					if not bordersDB[pair[2]] then
						AddShadow(frame, len, shadowDB)
					elseif frame.shadow then
						frame.shadow:Hide()
					end
				end
			end
			for i = 1, 4 do
				local totem = _G["ElvUF_PlayerTotem"..i]
				local backdrop = totem and totem.backdrop
				if backdrop then
					if not bordersDB.totembar then
						AddShadow(backdrop, len, shadowDB)
					elseif backdrop.shadow then
						backdrop.shadow:Hide()
					end
				end
			end
		else
			for i = 1, #unitframeBorderShadowPairs do
				AddShadow(_G[unitframeBorderShadowPairs[i][1]], len, shadowDB)
			end
			for i = 1, #unitframeExtraShadowFrames do
				AddShadow(_G[unitframeExtraShadowFrames[i]], len, shadowDB)
			end
			for i = 1, 4 do
				local totem = _G["ElvUF_PlayerTotem"..i]
				if totem then
					AddShadow(totem.backdrop, len, shadowDB)
				end
			end
		end

		if not E.Classic then
			ApplyStandardUnitPowerShadow("focus", "ElvUF_Focus", false, benikDetached, len, shadowDB)
			ApplyUnitPortraitShadow("focus", "ElvUF_Focus", "focusborder", true, len, shadowDB, bordersDB)
			ApplyStandardUnitPowerShadow("focustarget", "ElvUF_FocusTarget", false, benikDetached, len, shadowDB)
			ApplyUnitPortraitShadow("focustarget", "ElvUF_FocusTarget", "focustargetborder", true, len, shadowDB, bordersDB)
		end

		ApplyUnitPortraitShadow("player", "ElvUF_Player", "playerborder", true, len, shadowDB, bordersDB)
		ApplyUnitPortraitShadow("target", "ElvUF_Target", "targetborder", false, len, shadowDB, bordersDB)
		ApplyUnitPortraitShadow("targettarget", "ElvUF_TargetTarget", "targettargetborder", false, len, shadowDB, bordersDB)

		--castbars
		ApplyCastbarShadow("player", "ElvUF_Player_CastBar", "playercastborder", len, shadowDB, bordersDB)
		ApplyCastbarShadow("target", "ElvUF_Target_CastBar", "targetcastborder", len, shadowDB, bordersDB)
		ApplyCastbarShadow("focus", "ElvUF_Focus_CastBar", "focuscastborder", len, shadowDB, bordersDB)

		local infoOnTopAll = eltreumDB.unitframes.infopanelontop and eltreumDB.unitframes.infopanelontopallframes

		--party
		ApplyPartyOrBossShadows("party", "ElvUF_PartyGroup1UnitButton", 5, "partyborders", infoOnTopAll, len, shadowDB, bordersDB, forceUpdate)

		--party pets
		if E.db.unitframe.units.party.enable and E.db.unitframe.units.party.petsGroup.enable then
			for i = 1, 5 do
				AddShadow(_G["ElvUF_PartyGroup1UnitButton"..i.."Pet"], len, shadowDB)
			end
		elseif forceUpdate then
			for i = 1, 5 do
				HideShadow(_G["ElvUF_PartyGroup1UnitButton"..i.."Pet"])
			end
		end

		--raidpets
		if E.db.unitframe.units.raidpet.enable then
			for i = 1, 40 do
				AddShadow(_G["ElvUF_RaidpetGroup1UnitButton"..i], len, shadowDB)
			end
		elseif forceUpdate then
			for i = 1, 40 do
				HideShadow(_G["ElvUF_RaidpetGroup1UnitButton"..i])
			end
		end

		--boss
		ApplyPartyOrBossShadows("boss", "ElvUF_Boss", 8, "bossborder", infoOnTopAll, len, shadowDB, bordersDB, forceUpdate)

		--tank & assist targets
		if E.db.unitframe.units.tank.enable and E.db.unitframe.units.tank.targetsGroup.enable then
			ApplyGroupUnitShadows("ElvUF_TankUnitButton", 8, "Target", infoOnTopAll, len, shadowDB, forceUpdate)
		elseif forceUpdate then
			HideGroupUnitShadows("ElvUF_TankUnitButton", 8, "Target")
		end
		if E.db.unitframe.units.assist.enable and E.db.unitframe.units.assist.targetsGroup.enable then
			ApplyGroupUnitShadows("ElvUF_AssistUnitButton", 8, "Target", infoOnTopAll, len, shadowDB, forceUpdate)
		elseif forceUpdate then
			HideGroupUnitShadows("ElvUF_AssistUnitButton", 8, "Target")
		end

		--player classbar
		local classDB = E.db.unitframe.units.player.classbar
		if classDB.enable and not (bordersDB.comboclassbar and bordersDB.borders) then
			if classDB.detachFromFrame then
				if classDB.spacing > 0 then
					ApplyPlayerClassbarShadows("spaced", classDB, len, shadowDB)
				else
					ApplyPlayerClassbarShadows("all", classDB, len, shadowDB)
				end
			else
				if classDB.fill ~= "spaced" then
					ApplyPlayerClassbarShadows("all", classDB, len, shadowDB)
				else
					ApplyPlayerClassbarShadows("extra", classDB, len, shadowDB)
					ApplyPlayerClassbarShadows("spaced", classDB, len, shadowDB)
				end
			end
		end

		--unit power layouts
		ApplyPlayerPowerShadow(benikDetached, len, shadowDB)
		ApplyStandardUnitPowerShadow("target", "ElvUF_Target", true, benikDetached, len, shadowDB)
		ApplyStandardUnitPowerShadow("targettarget", "ElvUF_TargetTarget", true, benikDetached, len, shadowDB)

		--info panel on top vs bottom
		if eltreumDB.unitframes.infopanelontop then
			local player = _G["ElvUF_Player"]
			if player and (E.db.unitframe.units.player.infoPanel.enable and player.USE_INFO_PANEL) and not (bordersDB.playerborder and bordersDB.borders) then
				if _G["ElvUF_Player_HealthBar"].shadow then
					_G["ElvUF_Player_HealthBar"].shadow:Hide()
				end
				local shadow = AddShadow(player, len, shadowDB)
				if shadow then
					shadow:Show()
					local rightPad = E.db.unitframe.thinBorders and len or (len + 1)
					AnchorShadowCorners(shadow, _G["ElvUF_Player_InfoPanel"], _G["ElvUF_Player_HealthBar"], len, len, rightPad, len)
					if E.db.unitframe.units.player.portrait.enable and E.db.unitframe.units.player.portrait.style ~= "3D" and not benikDetached and not player.USE_PORTRAIT_OVERLAY then
						shadow:SetPoint("BOTTOMLEFT", player.Portrait, "BOTTOMLEFT", -len, -len)
						shadow:SetPoint("TOPLEFT", player.Portrait, "TOPLEFT", -len, len)
					end
					if E.db.unitframe.units.player.power.enable and E.db.unitframe.units.player.power.width == "fill" then
						local bottomPad = E.db.unitframe.thinBorders and len or (len + 2)
						shadow:SetPoint("BOTTOMLEFT", _G["ElvUF_Player_PowerBar"], "BOTTOMLEFT", -len, -bottomPad)
						shadow:SetPoint("BOTTOMRIGHT", _G["ElvUF_Player_PowerBar"], "BOTTOMRIGHT", len, -bottomPad)
					end
					if (classDB.detachFromFrame and classDB.enable) or (E.db.unitframe.units.player.power.detachFromFrame and E.db.unitframe.units.player.power.enable) then
						local bottomBar = (classDB.detachFromFrame and not E.db.unitframe.units.player.power.detachFromFrame) and _G["ElvUF_Player_PowerBar"] or _G["ElvUF_Player_HealthBar"]
						AnchorShadowCorners(shadow, _G["ElvUF_Player_InfoPanel"], bottomBar, len, len)
					end
				end
			end

			local target = _G["ElvUF_Target"]
			if target and (E.db.unitframe.units.target.infoPanel.enable and target.USE_INFO_PANEL) and not (bordersDB.targetborder and bordersDB.borders) then
				if _G["ElvUF_Target_HealthBar"].shadow then
					_G["ElvUF_Target_HealthBar"].shadow:Hide()
				end
				local shadow = AddShadow(target, len, shadowDB)
				if shadow then
					if E.db.unitframe.thinBorders then
						AnchorShadowCorners(shadow, _G["ElvUF_Target_InfoPanel"], _G["ElvUF_Target_HealthBar"], len, len)
					else
						AnchorShadowCorners(shadow, _G["ElvUF_Target_InfoPanel"], _G["ElvUF_Target_HealthBar"], len + 2, len + 2, len, len)
					end
					local benikDetachedTarget = IsAddOnLoaded("ElvUI_BenikUI") and E.db.benikui.unitframes.target.detachPortrait or false
					if E.db.unitframe.units.target.portrait.enable and E.db.unitframe.units.target.portrait.style ~= "3D" and not benikDetachedTarget and not target.USE_PORTRAIT_OVERLAY then
						shadow:SetPoint("BOTTOMRIGHT", target.Portrait, "BOTTOMRIGHT", len, -len)
						shadow:SetPoint("TOPRIGHT", target.Portrait, "TOPRIGHT", len, len)
					end
					if E.db.unitframe.units.target.power.enable and E.db.unitframe.units.target.power.width == "fill" then
						local bottomPad = E.db.unitframe.thinBorders and len or (len + 2)
						shadow:SetPoint("BOTTOMRIGHT", _G["ElvUF_Target_PowerBar"], "BOTTOMRIGHT", len, -bottomPad)
						shadow:SetPoint("BOTTOMLEFT", _G["ElvUF_Target_PowerBar"], "BOTTOMLEFT", -len, -bottomPad)
					end
					if E.db.unitframe.units.target.power.detachFromFrame then
						AnchorShadowCorners(shadow, _G["ElvUF_Target_InfoPanel"], _G["ElvUF_Target_HealthBar"], len, len)
					end
				end
			end

			local targettarget = _G["ElvUF_TargetTarget"]
			if targettarget and (E.db.unitframe.units.targettarget.infoPanel.enable and targettarget.USE_INFO_PANEL) and not (bordersDB.targettargetborder and bordersDB.borders) then
				if _G["ElvUF_TargetTarget_HealthBar"].shadow then
					_G["ElvUF_TargetTarget_HealthBar"].shadow:Hide()
				end
				local shadow = AddShadow(targettarget, len, shadowDB)
				if shadow then
					local bottomBar = (E.db.unitframe.units.targettarget.power.enable and E.db.unitframe.units.targettarget.power.width ~= "inset") and _G["ElvUF_TargetTarget_PowerBar"] or _G["ElvUF_TargetTarget_HealthBar"]
					AnchorShadowCorners(shadow, _G["ElvUF_TargetTarget_InfoPanel"], bottomBar, len, len)
					ElvUI_EltreumUI:ShadowColor(shadow, shadowDB)
				end
			end

			local pet = _G["ElvUF_Pet"]
			if pet and (E.db.unitframe.units.pet.infoPanel.enable and pet.USE_INFO_PANEL) and not (bordersDB.petborder and bordersDB.borders) then
				if _G["ElvUF_Pet_HealthBar"].shadow then
					_G["ElvUF_Pet_HealthBar"].shadow:Hide()
				end
				local shadow = AddShadow(pet, len, shadowDB)
				if shadow then
					shadow:Show()
					AnchorShadowCorners(shadow, _G["ElvUF_Pet_InfoPanel"], _G["ElvUF_Pet_HealthBar"], len, len)
					if E.db.unitframe.units.pet.portrait.enable then
						shadow:SetPoint("BOTTOMLEFT", pet.Portrait, "BOTTOMLEFT", -len, -len)
						shadow:SetPoint("TOPLEFT", pet.Portrait, "TOPLEFT", -len, len)
					end
					if E.db.unitframe.units.pet.power.enable and E.db.unitframe.units.pet.power.width ~= "inset" then
						if not E.db.unitframe.units.pet.portrait.enable then
							shadow:SetPoint("BOTTOMLEFT", _G["ElvUF_Pet_PowerBar"], "BOTTOMLEFT", -len, -len)
						end
						shadow:SetPoint("BOTTOMRIGHT", _G["ElvUF_Pet_PowerBar"], "BOTTOMRIGHT", len, -len)
					end
					ElvUI_EltreumUI:ShadowColor(shadow, shadowDB)
				end
			end

			if bordersDB.playerborder and bordersDB.borders and player and player.shadow then
				player.shadow:Hide()
			end
			if bordersDB.targetborder and bordersDB.borders and target and target.shadow then
				target.shadow:Hide()
			end
		else
			ApplyBottomInfoPanelShadow("player", "ElvUF_Player", "LEFT", true, benikDetached, len, shadowDB)
			ApplyBottomInfoPanelShadow("target", "ElvUF_Target", "RIGHT", false, benikDetached, len, shadowDB)
			ApplyBottomInfoPanelShadow("targettarget", "ElvUF_TargetTarget", "RIGHT", false, benikDetached, len, shadowDB)
			ApplyBottomInfoPanelShadow("pet", "ElvUF_Pet", "RIGHT", false, benikDetached, len, shadowDB)
			if not E.Classic then
				ApplyBottomInfoPanelShadow("focus", "ElvUF_Focus", "LEFT", false, benikDetached, len, shadowDB)
			end
		end

		--detached power
		if E.db.unitframe.units.player.power.enable and E.db.unitframe.units.player.power.detachFromFrame and not (bordersDB.borders and bordersDB.playerpower) then
			local powerBar = _G["ElvUF_Player_PowerBar"]
			if powerBar and powerBar.shadow then
				powerBar.shadow:Show()
				ElvUI_EltreumUI:ShadowColor(powerBar.shadow, shadowDB)
			end
		end
		if E.db.unitframe.units.target.power.enable and E.db.unitframe.units.target.power.detachFromFrame and not (bordersDB.borders and bordersDB.targetpower) then
			local powerBar = _G["ElvUF_Target_PowerBar"]
			if powerBar and powerBar.shadow then
				powerBar.shadow:Show()
				ElvUI_EltreumUI:ShadowColor(powerBar.shadow, shadowDB)
			end
		end

		if bordersDB.borders then
			for i = 1, #unitframeBorderHidePairs do
				local pair = unitframeBorderHidePairs[i]
				if bordersDB[pair[2]] then
					HideShadow(_G[pair[1]])
				end
			end
		end
	elseif forceUpdate and E.private.unitframe.enable then
		HideAllUnitFrameShadows(false, len)
		HideDisabledUnitFrameShadows()
	end
end

local function HideAllRaidShadows()
	for i = 1, 3 do
		for k = 1, 8 do
			for l = 1, 5 do
				local button = _G["ElvUF_Raid"..i..'Group'..k..'UnitButton'..l]
				if button then
					HideShadow(button)
					HideShadow(button.Health)
					HideShadow(button.Power)
				end
			end
		end
	end
	HideGroupUnitShadows("ElvUF_TankUnitButton", 8)
	HideGroupUnitShadows("ElvUF_AssistUnitButton", 8)
end

function ElvUI_EltreumUI:RaidShadows(forceUpdate)
	local eltreumDB = E.db.ElvUI_EltreumUI
	local shadowDB = eltreumDB.skins.shadow
	local bordersDB = eltreumDB.borders
	if not (E.private.unitframe.enable and shadowDB.enable and shadowDB.raid and not (bordersDB.borders and bordersDB.raidborders) and not bordersDB.universalborders and not shadowDB.universalshadows) then
		if forceUpdate and E.private.unitframe.enable then
			HideAllRaidShadows()
		end
		return
	end

	local len = shadowDB.length
	local infoOnTop = eltreumDB.unitframes.infopanelontop and eltreumDB.unitframes.infopanelontopallframes

	--raid
	for i = 1, 3 do
		if E.db.unitframe.units["raid"..i].enable then
			for k = 1, 8 do
				for l = 1, 5 do
					local button = _G["ElvUF_Raid"..i..'Group'..k..'UnitButton'..l]
					if button and (forceUpdate or (not button.shadow and not (button.Health and button.Health.shadow))) then
						if forceUpdate then
							HideShadow(button)
							HideShadow(button.Health)
							HideShadow(button.Power)
						end
						local powerDB = button.db and button.db.power
						if powerDB and powerDB.enable then
							if powerDB.width == "spaced" then
								local healthShadow = AddShadow(button.Health, len, shadowDB)
								ResetShadowAnchor(button.Health, healthShadow, len)
								healthShadow:SetParent(button)
								local powerShadow = AddShadow(button.Power, len, shadowDB)
								ResetShadowAnchor(button.Power, powerShadow, len)
								powerShadow:SetParent(button)
							elseif powerDB.width == "offset" then
								local shadow = AddShadow(button, len, shadowDB)
								ResetShadowAnchor(button, shadow, len)
								shadow:SetParent(button)
								if powerDB.offset > 0 then
									local powerShadow = AddShadow(button.Power, len, shadowDB)
									ResetShadowAnchor(button.Power, powerShadow, len)
									powerShadow:SetParent(button)
									AnchorShadowCorners(shadow, button.Health, button.Health, len, len)
								end
							else
								local shadow = AddShadow(button, len, shadowDB)
								ResetShadowAnchor(button, shadow, len)
								if infoOnTop and button.db.infoPanel.enable and button.USE_INFO_PANEL then
									AnchorShadowCorners(shadow, button.InfoPanel, button.Health, len, len)
								end
								shadow:SetParent(button)
							end
						else
							local shadow = AddShadow(button, len, shadowDB)
							ResetShadowAnchor(button, shadow, len)
							if infoOnTop and button.db and button.db.infoPanel.enable and button.USE_INFO_PANEL then
								AnchorShadowCorners(shadow, button.InfoPanel, button.Health, len, len)
							end
							shadow:SetParent(button)
						end
					end
				end
			end
		elseif forceUpdate then
			for k = 1, 8 do
				for l = 1, 5 do
					local button = _G["ElvUF_Raid"..i..'Group'..k..'UnitButton'..l]
					if button then
						HideShadow(button)
						HideShadow(button.Health)
						HideShadow(button.Power)
					end
				end
			end
		end
	end

	--tanks & assists
	if E.db.unitframe.units.tank.enable then
		ApplyGroupUnitShadows("ElvUF_TankUnitButton", 8, nil, infoOnTop, len, shadowDB, forceUpdate)
	elseif forceUpdate then
		HideGroupUnitShadows("ElvUF_TankUnitButton", 8)
	end
	if E.db.unitframe.units.assist.enable then
		ApplyGroupUnitShadows("ElvUF_AssistUnitButton", 8, nil, infoOnTop, len, shadowDB, forceUpdate)
	elseif forceUpdate then
		HideGroupUnitShadows("ElvUF_AssistUnitButton", 8)
	end
end
