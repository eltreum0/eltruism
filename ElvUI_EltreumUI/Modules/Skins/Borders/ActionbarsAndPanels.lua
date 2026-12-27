local E = unpack(ElvUI)
local DT = E:GetModule('DataTexts')
local TT = E:GetModule('Tooltip')
local _G = _G
local pairs = _G.pairs
local select = _G.select
local CreateFrame = _G.CreateFrame
local BackdropTemplateMixin = _G.BackdropTemplateMixin
local UnitReaction = _G.UnitReaction
local UnitIsPlayer = _G.UnitIsPlayer
local UnitClass = _G.UnitClass
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local GetItemQualityColor = _G.C_Item and _G.C_Item.GetItemQualityColor or _G.GetItemQualityColor
local GetItemInfo = _G.C_Item and _G.C_Item.GetItemInfo or _G.GetItemInfo
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local ElvUF = _G.ElvUF

local B = ElvUI_EltreumUI.BorderHelpers
local GetOrCreateBorder = B.GetOrCreateBorder
local ApplyBorderBackdrop = B.ApplyBorderBackdrop
local ApplyBorderColor = B.ApplyBorderColor
local ApplyBorderLayout = B.ApplyBorderLayout
local HideBorder = B.HideBorder
local HideBorderByName = B.HideBorderByName
local KillUniversalBorder = B.KillUniversalBorder
local TrackBorder = B.TrackBorder

local rectangleminimapdetect = CreateFrame("FRAME")
local updatelocationpos = CreateFrame("Frame")
local minimapLocationHooked = false

local function RegisterMinimapLocationEvents()
	if minimapLocationHooked then return end
	updatelocationpos:RegisterEvent("ZONE_CHANGED")
	updatelocationpos:RegisterEvent("ZONE_CHANGED_INDOORS")
	updatelocationpos:RegisterEvent("ZONE_CHANGED_NEW_AREA")
	updatelocationpos:RegisterEvent("PLAYER_ENTERING_WORLD")
	updatelocationpos:RegisterEvent("MINIMAP_UPDATE_ZOOM")
	updatelocationpos:SetScript("OnEvent", function()
		if not E:HasMoverBeenMoved("MoverEltruismMinimapLocation") then
			ElvUI_EltreumUI:UpdateMinimapLocationPosition(-15)
		end
	end)
	minimapLocationHooked = true
end

local function ApplyActionButtonBarBorders(borderPrefix, buttonPrefix, count, width, height, edgeSize, strata, level, c)
	local tex = B.bordertexture
	for i = 1, count do
		local button = _G[buttonPrefix..i]
		if button then
			local border = GetOrCreateBorder(borderPrefix..i, button)
			ApplyBorderLayout(border, nil, button, 0, 0, width, height, strata, level)
			ApplyBorderBackdrop(border, tex, edgeSize)
			ApplyBorderColor(border, c.r, c.g, c.b, 1)
			KillUniversalBorder(button)
		end
	end
end

local function HideActionButtonBarBorders(borderPrefix, count)
	for i = 1, count do
		HideBorderByName(borderPrefix..i)
	end
end

local function ApplyDataBarBorder(borderName, targetFrame, holderFrame, width, height, edgeSize, strata, level, c)
	local border = GetOrCreateBorder(borderName, targetFrame)
	ApplyBorderLayout(border, nil, targetFrame, 0, 0, width, height, strata, level)
	ApplyBorderBackdrop(border, B.bordertexture, edgeSize)
	ApplyBorderColor(border, c.r, c.g, c.b, 1)
	KillUniversalBorder(targetFrame)
	KillUniversalBorder(holderFrame)
end

local function ApplyDataTextPanelBorder(panel, bordersDB)
	local border = panel.EltruismBorder
	if not border then
		border = CreateFrame("Frame", panel:GetName().."EltruismBorder", panel, BackdropTemplateMixin and "BackdropTemplate")
		panel.EltruismBorder = border
		TrackBorder(border)
	end
	local xOff = bordersDB.xdatatext
	local yOff = bordersDB.ydatatext
	border:ClearAllPoints()
	border:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", -xOff, -yOff)
	border:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", xOff, -yOff)
	border:SetPoint("TOPLEFT", panel, "TOPLEFT", -xOff, yOff)
	border:SetPoint("TOPRIGHT", panel, "TOPRIGHT", xOff, yOff)
	ApplyBorderBackdrop(border, B.bordertexture, bordersDB.datatextsize)
	local c = B.classcolor
	ApplyBorderColor(border, c.r, c.g, c.b, 1)
	border:SetFrameStrata(bordersDB.datatextstrata)
	border:SetFrameLevel(bordersDB.datatextlevel)
	border:Show()
	KillUniversalBorder(panel)
end

function B.UpdateActionBarAndPanelBorders(bordersDB)
	local c = B.classcolor
	local tex = B.bordertexture

	--elvui action bars 1-6, stance, and pet action bars
	local actionBarActive = E.private.actionbar.enable and not IsAddOnLoaded("ElvUI_ActionBarMasks")
	for barIndex = 1, 6 do
		if actionBarActive and bordersDB["bar"..barIndex.."borders"] and E.db.actionbar["bar"..barIndex].enabled then
			ApplyActionButtonBarBorders("EltruismAB"..barIndex.."Border", "ElvUI_Bar"..barIndex.."Button", 12, bordersDB["bar"..barIndex.."xborder"], bordersDB["bar"..barIndex.."yborder"], bordersDB.baredgesize, bordersDB["bar"..barIndex.."strata"], bordersDB["bar"..barIndex.."level"], c)
		else
			HideActionButtonBarBorders("EltruismAB"..barIndex.."Border", 12)
		end
	end

	if actionBarActive and bordersDB.stanceborders and E.db.actionbar.stanceBar.enabled then
		ApplyActionButtonBarBorders("EltruismStanceBorder", "ElvUI_StanceBarButton", 10, bordersDB.stancexborder, bordersDB.stanceyborder, bordersDB.stanceedgesize, bordersDB.stancestrata, bordersDB.stancelevel, c)
	else
		HideActionButtonBarBorders("EltruismStanceBorder", 10)
	end

	if actionBarActive and bordersDB.petactionborders and E.db.actionbar.barPet.enabled then
		ApplyActionButtonBarBorders("EltruismPetActionBorder", "PetActionButton", 10, bordersDB.petactionxborder, bordersDB.petactionyborder, bordersDB.petactionedgesize, bordersDB.petabstrata, bordersDB.petablevel, c)
	else
		HideActionButtonBarBorders("EltruismPetActionBorder", 10)
	end

	--nameplate power bar
	local npPowerBar = _G.EltruismPowerBar
	if bordersDB.powerbarborder and npPowerBar then
		local border = GetOrCreateBorder("EltruismNameplatePowerBarBorder", npPowerBar)
		ApplyBorderLayout(border, nil, npPowerBar, 0, 0, bordersDB.xpowerbar, bordersDB.ypowerbar, bordersDB.powerbarstrata, bordersDB.powerbarlevel)
		ApplyBorderBackdrop(border, tex, bordersDB.powerbarsize)
		ApplyBorderColor(border, c.r, c.g, c.b, 1)
		KillUniversalBorder(npPowerBar)
	else
		HideBorderByName("EltruismNameplatePowerBarBorder")
	end

	--minimap
	local cardinal = E.db.ElvUI_EltreumUI.otherstuff.minimapcardinaldirections
	if E.private.general.minimap.enable ~= false and bordersDB.minimapborder and not (cardinal.circle and cardinal.rotate) then
		local minimap = _G["Minimap"]
		local border = GetOrCreateBorder("EltruismMiniMapBorderFrame", minimap)
		local minimapPanelDB = E.db.datatexts.panels.MinimapPanel
		local anchor = (not minimapPanelDB.backdrop or not minimapPanelDB.enable) and _G["MinimapBackdrop"] or _G["ElvUI_MinimapHolder"]

		if IsAddOnLoaded("ElvUI_ShadowLight") and E.private.snl.minimap.rectangle then --Shadow and Light Rectangle Minimap
			rectangleminimapdetect:ClearAllPoints()
			rectangleminimapdetect:SetPoint("TOPRIGHT", minimap.backdrop, "TOPRIGHT", 0, 0)
			rectangleminimapdetect:SetPoint("BOTTOMLEFT", _G["MinimapPanel"], "BOTTOMLEFT", 0, 0)
			anchor = (not minimapPanelDB.backdrop or not minimapPanelDB.enable) and minimap.backdrop.Center or rectangleminimapdetect
			RegisterMinimapLocationEvents()
		elseif IsAddOnLoaded("ElvUI_WindTools") and E.db.WT.maps.rectangleMinimap.enable then --Windtools rectangle minimap
			anchor = _G["MinimapBackdrop"]
			RegisterMinimapLocationEvents()
		end

		ApplyBorderLayout(border, minimap, anchor, 0, 0, bordersDB.minimapsizex, bordersDB.minimapsizey, bordersDB.minimapstrata, bordersDB.minimaplevel)
		ApplyBorderBackdrop(border, tex, bordersDB.minimapsize)
		ApplyBorderColor(border, c.r, c.g, c.b, 1)
		KillUniversalBorder(minimap)
	else
		HideBorderByName("EltruismMiniMapBorderFrame")
	end

	--chat
	if E.private.chat.enable and bordersDB.chatborder then
		local leftPanel = _G["LeftChatPanel"]
		local rightPanel = _G["RightChatPanel"]
		local leftBorder = GetOrCreateBorder("EltruismLeftChatBorderFrame", leftPanel)
		ApplyBorderLayout(leftBorder, leftPanel.backdrop, _G["LeftChatMover"], 0, 0, bordersDB.leftchatborderx, bordersDB.leftchatbordery, bordersDB.leftchatstrata, bordersDB.leftchatlevel)
		ApplyBorderBackdrop(leftBorder, tex, bordersDB.chatsize)
		ApplyBorderColor(leftBorder, c.r, c.g, c.b, 1)

		local rightBorder = GetOrCreateBorder("EltruismRightChatBorderFrame", rightPanel)
		ApplyBorderLayout(rightBorder, rightPanel.backdrop, _G["RightChatMover"], 0, 0, bordersDB.rightchatborderx, bordersDB.rightchatbordery, bordersDB.rightchatstrata, bordersDB.rightchatlevel)
		ApplyBorderBackdrop(rightBorder, tex, bordersDB.chatsize)
		ApplyBorderColor(rightBorder, c.r, c.g, c.b, 1)

		local panelBackdrop = E.db.chat.panelBackdrop
		if panelBackdrop == "RIGHT" then
			leftBorder:Hide()
			rightBorder:Show()
		elseif panelBackdrop == "LEFT" then
			rightBorder:Hide()
			leftBorder:Show()
		elseif panelBackdrop == "HIDEBOTH" then
			leftBorder:Hide()
			rightBorder:Hide()
		else
			leftBorder:Show()
			rightBorder:Show()
		end

		KillUniversalBorder(leftPanel)
		KillUniversalBorder(rightPanel)
	else
		HideBorderByName("EltruismLeftChatBorderFrame")
		HideBorderByName("EltruismRightChatBorderFrame")
	end

	--databars
	if E.db.databars.experience.enable and bordersDB.experiencebar and _G.ElvUI_ExperienceBar then
		ApplyDataBarBorder("EltruismExperienceBorder", _G.ElvUI_ExperienceBar, _G["ElvUI_ExperienceBarHolder"], bordersDB.experiencebarsizex, bordersDB.experiencebarsizey, bordersDB.databarsize, bordersDB.experiencebarstrata, bordersDB.experiencebarlevel, c)
	else
		HideBorderByName("EltruismExperienceBorder")
	end
	if E.db.databars.reputation.enable and bordersDB.reputationbar and _G.ElvUI_ReputationBar then
		ApplyDataBarBorder("EltruismReputationBorder", _G.ElvUI_ReputationBar, _G["ElvUI_ReputationBarHolder"], bordersDB.reputationbarsizex, bordersDB.reputationbarsizey, bordersDB.databarsize, bordersDB.reputationbarstrata, bordersDB.reputationbarlevel, c)
	else
		HideBorderByName("EltruismReputationBorder")
	end
	if E.db.databars.threat.enable and bordersDB.threatbar and _G.ElvUI_ThreatBar then
		ApplyDataBarBorder("EltruismThreatBorder", _G.ElvUI_ThreatBar, _G["ElvUI_ThreatBarHolder"], bordersDB.threatbarsizex, bordersDB.threatbarsizey, bordersDB.databarsize, bordersDB.threatbarstrata, bordersDB.threatbarlevel, c)
	else
		HideBorderByName("EltruismThreatBorder")
	end

	--altpowerbar
	if E.db.general.altPowerBar.enable and bordersDB.altpowerbar and _G.ElvUI_AltPowerBar then
		ApplyDataBarBorder("EltruismAltPowerBorder", _G.ElvUI_AltPowerBar, nil, bordersDB.altpowerbarsizex, bordersDB.altpowerbarsizey, bordersDB.altpowerbarsize, bordersDB.altpowerbarstrata, bordersDB.altpowerbarlevel, c)
	else
		HideBorderByName("EltruismAltPowerBorder")
	end

	--tooltip
	if bordersDB.tooltipborders and E.private.tooltip.enable and not bordersDB.universalborders then
		ElvUI_EltreumUI:TooltipBorder()
	else
		HideBorderByName("EltruismTooltipBorder")
	end
end

local lastTTX, lastTTY, lastTTHPY, lastStatusShown, lastStatusPos, lastTTSizeX, lastTTSizeY

local function FixTooltipBorderSize(tooltipborder, bordersDB)
	local gameTooltip = _G.GameTooltip
	local curX, curY = gameTooltip:GetSize()
	if not ElvUI_EltreumUI:IsThisASafeSecret(curX, true) or not ElvUI_EltreumUI:IsThisASafeSecret(curY, true) then return end
	local statusBar = _G.GameTooltipStatusBar
	local statusShown = statusBar and statusBar:IsShown() and (statusBar:GetAlpha() ~= 0) and true or false
	local statusPos = E.db.tooltip.healthBar.statusPosition
	local curHP = statusShown and select(2, statusBar:GetSize()) or nil
	local hpSafe = (not statusShown) or ElvUI_EltreumUI:IsThisASafeSecret(curHP, true)
	local cachedHP = hpSafe and curHP or false
	if curX == lastTTX and curY == lastTTY and cachedHP == lastTTHPY and statusShown == lastStatusShown and statusPos == lastStatusPos and bordersDB.tooltipsizex == lastTTSizeX and bordersDB.tooltipsizey == lastTTSizeY then
		return
	end
	lastTTX, lastTTY, lastTTHPY = curX, curY, cachedHP
	lastStatusShown, lastStatusPos = statusShown, statusPos
	lastTTSizeX, lastTTSizeY = bordersDB.tooltipsizex, bordersDB.tooltipsizey

	tooltipborder:ClearAllPoints()
	if statusShown then --isshown and isvisible always return true
		if not hpSafe then
			tooltipborder:SetOutside(gameTooltip)
		else
			if statusPos == "TOP" then
				tooltipborder:SetPoint("CENTER", gameTooltip, "CENTER", 0, curHP / 2)
			else
				tooltipborder:SetPoint("CENTER", gameTooltip, "CENTER", 0, -curHP / 2)
			end
			tooltipborder:SetSize(curX + bordersDB.tooltipsizex, curY + curHP + bordersDB.tooltipsizey)
		end
	else
		tooltipborder:SetPoint("CENTER", gameTooltip, "CENTER", 0, 0)
		tooltipborder:SetSize(curX + bordersDB.tooltipsizex, curY + bordersDB.tooltipsizey)
	end
end

local function FixTooltipBorderColor(tooltipborder, bordersDB)
	local gameTooltip = _G.GameTooltip
	local c = B.classcolor
	local unittp = TT:GetDisplayedUnit(gameTooltip)
	if unittp and bordersDB.classcolor and bordersDB.tooltipclasscolor then --has unit
		if not ElvUI_EltreumUI:IsThisASafeSecret(unittp, true) then --its a secret so consider it always an enemy
			local reactionColor = ElvUF.colors.reaction[2]
			ApplyBorderColor(tooltipborder, reactionColor.r, reactionColor.g, reactionColor.b, 1)
		else
			if UnitIsPlayer(unittp) or (E.Retail and UnitInPartyIsAI(unittp)) then
				local _, classunit = UnitClass(unittp)
				local valuecolors = classunit and E:NotSecretValue(classunit) and E:ClassColor(classunit, true)
				if valuecolors then
					ApplyBorderColor(tooltipborder, valuecolors.r, valuecolors.g, valuecolors.b, 1)
				else
					ApplyBorderColor(tooltipborder, c.r, c.g, c.b, 1)
				end
			else
				local reaction = UnitReaction(unittp, "player")
				local reactionColor = reaction and E:NotSecretValue(reaction) and ElvUF.colors.reaction[reaction]
				if reactionColor then
					ApplyBorderColor(tooltipborder, reactionColor.r, reactionColor.g, reactionColor.b, 1)
				else
					ApplyBorderColor(tooltipborder, c.r, c.g, c.b, 1)
				end
			end
		end
	elseif gameTooltip.GetItem and gameTooltip:GetItem() and bordersDB.tooltipitemquality then --has item
		local name, itemLink = gameTooltip:GetItem()
		if not name or not itemLink or not E:NotSecretValue(itemLink) then
			ApplyBorderColor(tooltipborder, c.r, c.g, c.b, 1)
			return
		end
		local _, _, itemQuality = GetItemInfo(itemLink)
		if not itemQuality then
			ApplyBorderColor(tooltipborder, c.r, c.g, c.b, 1)
			return
		end
		local itemR, itemG, itemB = GetItemQualityColor(itemQuality)
		ApplyBorderColor(tooltipborder, itemR, itemG, itemB, 1)
	else --is regular tooltip
		ApplyBorderColor(tooltipborder, c.r, c.g, c.b, 1)
	end
end

local function TooltipBorderFix()
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	local tooltipborder = _G["EltruismTooltipBorder"]
	if not tooltipborder then return end
	if not (bordersDB.borders and bordersDB.tooltipborders) or bordersDB.universalborders then
		tooltipborder:Hide()
		return
	end

	local gameTooltip = _G.GameTooltip
	if gameTooltip.shadow then
		gameTooltip.shadow:Hide()
	end
	FixTooltipBorderSize(tooltipborder, bordersDB)
	FixTooltipBorderColor(tooltipborder, bordersDB)
	tooltipborder:Show()

	if bordersDB.universalborders then
		if gameTooltip.NineSlice and gameTooltip.NineSlice.eltruismuniversalborders then
			gameTooltip.NineSlice.eltruismuniversalborders:Kill()
			gameTooltip.NineSlice.eltruismuniversalborders = nil
		end
		if _G.GameTooltipStatusBar and _G.GameTooltipStatusBar.backdrop and _G.GameTooltipStatusBar.backdrop.eltruismuniversalborders then
			_G.GameTooltipStatusBar.backdrop.eltruismuniversalborders:Kill()
			_G.GameTooltipStatusBar.backdrop.eltruismuniversalborders = nil
		end
	end
end

function ElvUI_EltreumUI:TooltipBorder()
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if bordersDB.universalborders then return end
	lastTTX = nil
	local tooltipborder = GetOrCreateBorder("EltruismTooltipBorder", _G.GameTooltip)
	ApplyBorderBackdrop(tooltipborder, B.bordertexture, bordersDB.tooltipsize)
	local c = B.classcolor
	ApplyBorderColor(tooltipborder, c.r, c.g, c.b, 1)
	tooltipborder:SetFrameStrata(bordersDB.tooltipstrata)
	tooltipborder:SetFrameLevel(bordersDB.tooltiplevel)
	tooltipborder:Show()

	if not tooltipborder.Hooks then
		local gameTooltip = _G.GameTooltip
		gameTooltip:HookScript("OnShow", TooltipBorderFix) --when it appears
		gameTooltip:HookScript("OnEvent", TooltipBorderFix) --for other events
		gameTooltip:HookScript("OnSizeChanged", TooltipBorderFix) --when comparing
		tooltipborder.Hooks = true
	end
end

function B.UpdateDataTextBorders(bordersDB)
	if not DT.PanelPool then return end
	local enabled = bordersDB.borders and bordersDB.datatexts and not bordersDB.universalborders
	for _, panel in pairs(DT.PanelPool.InUse) do
		if enabled and panel.template and panel.template ~= 'NoBackdrop' then
			ApplyDataTextPanelBorder(panel, bordersDB)
		else
			HideBorder(panel.EltruismBorder)
		end
	end
end

function B.HideDataTextBorders()
	if not DT.PanelPool then return end
	for _, panel in pairs(DT.PanelPool.InUse) do
		HideBorder(panel.EltruismBorder)
	end
end

--Datatext borders
function ElvUI_EltreumUI:DataTextBorders(panel)
	B.UpdateBorderTexture(E.db.ElvUI_EltreumUI.borders)

	E:Delay(0.5, function() --needs a delay to wait for the panel setup
		local bordersDB = E.db.ElvUI_EltreumUI.borders
		if not (bordersDB.borders and bordersDB.datatexts) or bordersDB.universalborders then
			HideBorder(panel.EltruismBorder)
			return
		end
		if not panel.template or panel.template == 'NoBackdrop' then
			HideBorder(panel.EltruismBorder)
			return
		end
		ApplyDataTextPanelBorder(panel, bordersDB)
	end)
end
