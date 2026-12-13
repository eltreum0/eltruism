local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local CreateFrame = _G.CreateFrame
local InCombatLockdown = _G.InCombatLockdown
local hooksecurefunc = _G.hooksecurefunc

local isSkinned = false
local barButtons = {}
local gridRows = {}
local gridSyncPending = false
local barLayoutPending = false
local lastAnchorTarget
local lastTopLeftBtn
local lastBottomRightBtn

--apply elvui template while preserving pallypower status colors and native aura transparent backdrops
local function ApplyButtonTemplate(frame)
	local r, g, b, a = frame:GetBackdropColor()
	frame:SetTemplate("Transparent", E.media.normTex, true)
	if r and not (r == 1 and g == 1 and b == 1 and a == 1) then
		frame:SetBackdropColor(r, g, b, a)
	end
end

--only toggle visibility when state actually changes
local function SetIconShadowShown(shadow, hasTex)
	local shown = hasTex ~= nil and hasTex ~= ""
	if shadow.EltruismShown ~= shown then
		shadow.EltruismShown = shown
		if shown then
			shadow:Show()
		else
			shadow:Hide()
		end
	end
end

--create a shadow tightly anchored to an icon texture
local function CreateIconShadow(owner, icon, shadowLen, shadowDB, pass)
	local shadow = ElvUI_EltreumUI:CreateFastShadow(owner, shadowLen, shadowDB, nil, pass)
	shadow:ClearAllPoints()
	shadow:SetPoint("BOTTOMLEFT", icon, "BOTTOMLEFT", -3, -3)
	shadow:SetPoint("TOPLEFT", icon, "TOPLEFT", -3, 3)
	shadow:SetPoint("BOTTOMRIGHT", icon, "BOTTOMRIGHT", 3, -3)
	shadow:SetPoint("TOPRIGHT", icon, "TOPRIGHT", 3, 3)
	shadow:SetParent(owner)
	shadow.EltruismCustomAnchor = true
	SetIconShadowShown(shadow, icon:GetTexture())
	return shadow
end

--sync icon shadow automatically when its texture changes
local function HookIconTextureShadow(icon, shadow)
	if icon.EltruismShadowHook then return end
	hooksecurefunc(icon, "SetTexture", function(_, tex)
		SetIconShadowShown(shadow, tex)
	end)
	icon.EltruismShadowHook = true
end

--sync shadows for visible paladin rows in the blessings grid
local function SyncGridShadows()
	gridSyncPending = false
	for i = 1, #gridRows do
		local row = gridRows[i]
		if row.frame:IsShown() then
			SetIconShadowShown(row.auraShadow, row.auraIcon:GetTexture())
			for c = 1, #row.classShadows do
				SetIconShadowShown(row.classShadows[c], row.classIcons[c]:GetTexture())
			end
		end
	end
end

--coalesce multiple click/show events in the same frame into one delayed sync
local function ScheduleGridShadowSync()
	if gridSyncPending then return end
	gridSyncPending = true
	E:Delay(0, SyncGridShadows)
end

--apply elvui template to all bar buttons (also re-runs when pallypower reapplies its skin)
local function SkinBarButtons()
	if InCombatLockdown() then return end
	local PallyPower = _G.PallyPower
	local maxClasses = _G.PALLYPOWER_MAXCLASSES
	local maxPerClass = _G.PALLYPOWER_MAXPERCLASS

	ApplyButtonTemplate(_G.PallyPowerAura)
	ApplyButtonTemplate(_G.PallyPowerRF)
	ApplyButtonTemplate(_G.PallyPowerAuto)

	for i = 1, maxClasses do
		ApplyButtonTemplate(PallyPower.classButtons[i])
		if PallyPower.oathButtons and PallyPower.oathButtons[i] then
			ApplyButtonTemplate(PallyPower.oathButtons[i])
		end
		local pButtons = PallyPower.playerButtons[i]
		for j = 1, maxPerClass do
			ApplyButtonTemplate(pButtons[j])
		end
	end
end

--switch oath timer frame between standalone box and embedded inside aura button
local function SyncOathTimerMode(ot, hasBackdrop)
	if ot.EltruismBackdropHook then return end
	ot.EltruismBackdropHook = true

	local shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	local wantBarShadows = shadowDB.enable and not bordersDB.universalborders and not shadowDB.universalshadows

	if hasBackdrop then
		ApplyButtonTemplate(ot)
		if ot.eltruismbgtexture and E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate then
			ot.eltruismbgtexture:Show()
		end
		if not bordersDB.universalborders then
			if ot.iborder then ot.iborder:Show() end
			if ot.oborder then ot.oborder:Show() end
		end
		if wantBarShadows then
			if not ot.shadow then
				ElvUI_EltreumUI:CreateFastShadow(ot, shadowDB.length, shadowDB)
			else
				ot.shadow:Show()
			end
			if ot.iconShadow then
				ot.iconShadow:Hide()
				ot.iconShadow.EltruismShown = false
			end
		end
	else
		if ot.iborder then ot.iborder:Hide() end
		if ot.oborder then ot.oborder:Hide() end
		if ot.eltruismbgtexture then ot.eltruismbgtexture:Hide() end
		if ot.eltruismuniversalborders then ot.eltruismuniversalborders:Hide() end
		if ot.shadow then ot.shadow:Hide() end
		if wantBarShadows then
			if not ot.iconShadow then
				ot.iconShadow = CreateIconShadow(ot, ot.icon, shadowDB.length, shadowDB, true)
			else
				SetIconShadowShown(ot.iconShadow, ot.icon:GetTexture())
			end
		end
	end

	ot.EltruismBackdropHook = nil
end

--update drag handle anchor and bounding shadow across all 8 layouts
local function UpdateBarLayout()
	barLayoutPending = false
	local topLeftBtn, bottomRightBtn
	local minX, maxY, maxX, minY

	for i = 1, #barButtons do
		local btn = barButtons[i]
		if btn:IsShown() then
			local _, _, _, x, y = btn:GetPoint(1)
			x = x or 0
			y = y or 0
			if not topLeftBtn or x < minX or (x == minX and y > maxY) then
				topLeftBtn = btn
				minX = x
				maxY = y
			end
			if not bottomRightBtn or x > maxX or (x == maxX and y < minY) then
				bottomRightBtn = btn
				maxX = x
				minY = y
			end
		end
	end

	if not InCombatLockdown() and topLeftBtn and lastAnchorTarget ~= topLeftBtn then
		local anchor = _G.PallyPowerAnchor
		anchor:ClearAllPoints()
		anchor:SetPoint("TOPLEFT", topLeftBtn, "TOPLEFT", -10, 10)
		lastAnchorTarget = topLeftBtn
	end

	local shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if shadowDB.enable and not bordersDB.universalborders and not shadowDB.universalshadows then
		local frame = _G.PallyPowerFrame
		if not topLeftBtn then
			if frame.shadow and frame.shadow:IsShown() then
				frame.shadow:Hide()
			end
			lastTopLeftBtn = nil
			lastBottomRightBtn = nil
		elseif lastTopLeftBtn ~= topLeftBtn or lastBottomRightBtn ~= bottomRightBtn or not frame.shadow or not frame.shadow:IsShown() then
			local shadow = frame.shadow
			if not shadow then
				shadow = ElvUI_EltreumUI:CreateFastShadow(frame, shadowDB.length, shadowDB)
				shadow:SetParent(frame)
				shadow:SetFrameStrata("LOW")
				shadow:SetFrameLevel(1)
				shadow.EltruismCustomAnchor = true
			end
			shadow:ClearAllPoints()
			shadow:SetPoint("TOPLEFT", topLeftBtn, "TOPLEFT", -3, 3)
			shadow:SetPoint("BOTTOMRIGHT", bottomRightBtn, "BOTTOMRIGHT", 3, -3)
			shadow:Show()
			lastTopLeftBtn = topLeftBtn
			lastBottomRightBtn = bottomRightBtn
		end
	end

	if #gridRows > 0 and _G.PallyPowerBlessingsFrame:IsShown() then
		ScheduleGridShadowSync()
	end
end

--defer hover show/hide updates so all secure child class buttons finish updating first
local function ScheduleBarLayoutUpdate()
	if barLayoutPending then return end
	barLayoutPending = true
	E:Delay(0, UpdateBarLayout)
end

local function SkinPallyPower()
	if isSkinned then return end
	isSkinned = true

	local PallyPower = _G.PallyPower
	local maxClasses = _G.PALLYPOWER_MAXCLASSES
	local maxPerClass = _G.PALLYPOWER_MAXPERCLASS
	local shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	local shadowLen = shadowDB.length
	local wantGridShadows = shadowDB.enable and not bordersDB.universalborders
	local wantBarShadows = wantGridShadows and not shadowDB.universalshadows

	--blessings assignment frame
	local blessingsFrame = _G.PallyPowerBlessingsFrame
	blessingsFrame:StripTextures()
	blessingsFrame:SetTemplate("Transparent")
	S:HandleCloseButton(_G.PallyPowerBlessingsFrameCloseButton)
	S:HandleButton(_G.PallyPowerBlessingsFrameAutoAssign)
	S:HandleButton(_G.PallyPowerBlessingsFrameClear)
	S:HandleButton(_G.PallyPowerBlessingsFrameRefresh)
	S:HandleButton(_G.PallyPowerBlessingsFrameOptions)
	S:HandleButton(_G.PallyPowerBlessingsFrameReport)
	S:HandleButton(_G.PallyPowerBlessingsFramePreset)
	S:HandleCheckBox(_G.PallyPowerBlessingsFrameFreeAssign)

	if wantBarShadows and not blessingsFrame.shadow then
		ElvUI_EltreumUI:CreateFastShadow(blessingsFrame, shadowLen, shadowDB)
	end

	--main bar buttons
	SkinBarButtons()
	hooksecurefunc(PallyPower, "ApplySkin", SkinBarButtons)

	local auraBtn = _G.PallyPowerAura
	local auraIcon = _G.PallyPowerAuraIcon
	local rfBtn = _G.PallyPowerRF
	local rfIcon = _G.PallyPowerRFIcon
	local rfSealIcon = _G.PallyPowerRFIconSeal
	local autoBtn = _G.PallyPowerAuto
	local autoIcon = _G.PallyPowerAutoIcon

	auraIcon:SetTexCoords()
	rfIcon:SetTexCoords()
	rfSealIcon:SetTexCoords()
	autoIcon:SetTexCoords()

	if wantBarShadows then
		if not auraBtn.shadow then
			CreateIconShadow(auraBtn, auraIcon, shadowLen, shadowDB)
		end
		HookIconTextureShadow(auraIcon, auraBtn.shadow)

		if not autoBtn.shadow then
			CreateIconShadow(autoBtn, autoIcon, shadowLen, shadowDB)
		end

		if not rfBtn.shadow then
			CreateIconShadow(rfBtn, rfSealIcon, shadowLen, shadowDB)
		end
		if not rfBtn.rfIconShadow then
			rfBtn.rfIconShadow = CreateIconShadow(rfBtn, rfIcon, shadowLen, shadowDB, true)
		end
		hooksecurefunc(PallyPower, "RFAssign", function()
			SetIconShadowShown(rfBtn.rfIconShadow, rfIcon:GetTexture())
		end)
		hooksecurefunc(PallyPower, "SealAssign", function()
			SetIconShadowShown(rfBtn.shadow, rfSealIcon:GetTexture())
		end)
	end

	barButtons[1] = auraBtn
	barButtons[2] = rfBtn
	barButtons[3] = autoBtn

	for i = 1, maxClasses do
		local cBtn = PallyPower.classButtons[i]
		local cName = cBtn:GetName()
		local cBuffIcon = _G[cName .. "BuffIcon"]
		cBuffIcon:SetTexCoords()

		if wantBarShadows then
			if not cBtn.shadow then
				CreateIconShadow(cBtn, cBuffIcon, shadowLen, shadowDB)
			end
			HookIconTextureShadow(cBuffIcon, cBtn.shadow)
		end

		if PallyPower.oathButtons and PallyPower.oathButtons[i] then
			local oBtn = PallyPower.oathButtons[i]
			local oIcon = _G["PallyPowerO" .. i .. "BuffIcon"]
			oIcon:SetTexCoords()
			if wantBarShadows and not oBtn.shadow then
				CreateIconShadow(oBtn, oIcon, shadowLen, shadowDB)
			end
		end

		for j = 1, maxPerClass do
			_G[cName .. "P" .. j .. "BuffIcon"]:SetTexCoords()
		end

		barButtons[3 + i] = cBtn
	end

	--oath of light timer (forever)
	local oathTimer = PallyPower.oathTimer
	if oathTimer then
		oathTimer.icon:SetTexCoords()
		hooksecurefunc(oathTimer, "SetBackdrop", function(self, backdrop)
			SyncOathTimerMode(self, backdrop ~= nil)
		end)
		SyncOathTimerMode(oathTimer, oathTimer:GetBackdrop() ~= nil)
	end

	--drag handle
	local anchor = _G.PallyPowerAnchor
	anchor:SetFrameLevel(10)
	anchor:GetNormalTexture():SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\circle_mask")
	anchor:GetNormalTexture():SetVertexColor(0, 1, 0)
	anchor:GetCheckedTexture():SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\circle_mask")
	anchor:GetCheckedTexture():SetVertexColor(1, 0, 0)

	--blessings grid icons and shadows
	local auraHeader = _G.PallyPowerBlessingsFrameAuraGroup1AuraHeader
	local auraHeaderIcon = _G.PallyPowerBlessingsFrameAuraGroup1AuraHeaderIcon
	if auraHeaderIcon then
		auraHeaderIcon:SetTexCoords()
		if wantGridShadows and not auraHeader.shadow then
			CreateIconShadow(auraHeader, auraHeaderIcon, shadowLen, shadowDB)
		end
	end

	for i = 1, maxClasses do
		local classGroupPrefix = "PallyPowerBlessingsFrameClassGroup" .. i .. "PlayerButton"
		for j = 1, maxPerClass do
			local pbIcon = _G[classGroupPrefix .. j .. "Icon"]
			if pbIcon then
				pbIcon:SetTexCoords()
			end
		end
	end

	for j = 1, maxPerClass do
		local prefix = "PallyPowerBlessingsFramePlayer" .. j
		local rowFrame = _G[prefix]

		for k = 1, 6 do
			local icon = _G[prefix .. "Icon" .. k]
			if icon then
				icon:SetTexCoords()
			end
		end
		for k = 1, 3 do
			local aIcon = _G[prefix .. "AIcon" .. k]
			if aIcon then
				aIcon:SetTexCoords()
			end
		end
		for k = 1, 2 do
			local cIcon = _G[prefix .. "CIcon" .. k]
			if cIcon then
				cIcon:SetTexCoords()
			end
		end

		local rowAuraBtn = _G[prefix .. "Aura1"]
		local rowAuraIcon = _G[prefix .. "Aura1Icon"]
		rowAuraIcon:SetTexCoords()

		local rowAuraShadow
		if wantGridShadows then
			rowAuraShadow = rowAuraBtn.shadow or CreateIconShadow(rowAuraBtn, rowAuraIcon, shadowLen, shadowDB)
			rowAuraBtn:HookScript("OnClick", ScheduleGridShadowSync)
			rowAuraBtn:HookScript("OnMouseWheel", ScheduleGridShadowSync)
		end

		local classShadows = {}
		local classIcons = {}
		for i = 1, maxClasses do
			local cellBtn = _G[prefix .. "Class" .. i]
			local cellIcon = _G[prefix .. "Class" .. i .. "Icon"]
			cellIcon:SetTexCoords()

			if wantGridShadows then
				local cellShadow = cellBtn.shadow or CreateIconShadow(cellBtn, cellIcon, shadowLen, shadowDB)
				cellBtn:HookScript("OnClick", ScheduleGridShadowSync)
				cellBtn:HookScript("OnMouseWheel", ScheduleGridShadowSync)
				classShadows[i] = cellShadow
				classIcons[i] = cellIcon
			end
		end

		if wantGridShadows then
			gridRows[j] = {
				frame = rowFrame,
				auraShadow = rowAuraShadow,
				auraIcon = rowAuraIcon,
				classShadows = classShadows,
				classIcons = classIcons,
			}
		end
	end

	if wantGridShadows then
		blessingsFrame:HookScript("OnShow", ScheduleGridShadowSync)
		_G.PallyPowerBlessingsFrameClear:HookScript("OnClick", ScheduleGridShadowSync)
		_G.PallyPowerBlessingsFrameAutoAssign:HookScript("OnClick", ScheduleGridShadowSync)
		_G.PallyPowerBlessingsFramePreset:HookScript("OnClick", ScheduleGridShadowSync)
		_G.PallyPowerBlessingsFrameRefresh:HookScript("OnClick", ScheduleGridShadowSync)
	end

	--use eltruism class icons
	local classIconStyle = E.db.ElvUI_EltreumUI.skins.classiconsstyle
	local classIcons = {}
	for i = 1, maxClasses do
		local class = PallyPower.ClassID[i]
		if class == "PET" then
			classIcons[i] = "Interface\\Icons\\Ability_Mount_JungleTiger"
		else
			classIcons[i] = ElvUI_EltreumUI:GetClassIcons(classIconStyle, class, false, "128", true)
		end
	end
	PallyPower.ClassIcons = classIcons

	for i = 1, maxClasses do
		local cBtn = PallyPower.classButtons[i]
		local classID = cBtn:GetAttribute("classID")
		if classID and classID > 0 and classIcons[classID] then
			_G[cBtn:GetName() .. "ClassIcon"]:SetTexture(classIcons[classID])
		end
	end

	--hooks for main bar shadow and anchor updates
	hooksecurefunc(PallyPower, "UpdateLayout", UpdateBarLayout)
	hooksecurefunc(PallyPower, "OnDisable", function()
		if _G.PallyPowerFrame.shadow then
			_G.PallyPowerFrame.shadow:Hide()
		end
		lastTopLeftBtn = nil
		lastBottomRightBtn = nil
	end)
	PallyPower.classButtons[1]:HookScript("OnShow", ScheduleBarLayoutUpdate)
	PallyPower.classButtons[1]:HookScript("OnHide", ScheduleBarLayoutUpdate)

	UpdateBarLayout()
end

--skin pallypower
function ElvUI_EltreumUI:EltruismPallyPower()
	if E.db.ElvUI_EltreumUI.skins.pallypower and (E.Classic or E.TBC or E.Wrath or E.Forever) then
		if InCombatLockdown() then
			local combatFrame = CreateFrame("FRAME")
			combatFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
			combatFrame:SetScript("OnEvent", function(frame)
				frame:UnregisterEvent("PLAYER_REGEN_ENABLED")
				frame:SetScript("OnEvent", nil)
				SkinPallyPower()
			end)
			return
		end
		SkinPallyPower()
	end
end
S:AddCallbackForAddon('PallyPower', 'EltruismPallyPower', ElvUI_EltreumUI.EltruismPallyPower)
