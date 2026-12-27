local E = unpack(ElvUI)
local valuecolors = E.myClassColor
local _G = _G
local next = _G.next
local pairs = _G.pairs
local unpack = _G.unpack
local setmetatable = _G.setmetatable
local CreateFrame = _G.CreateFrame
local IsAddOnLoaded = (_G.C_AddOns and _G.C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded

local S = {}
ElvUI_EltreumUI.ShadowHelpers = S

local trackedShadows = setmetatable({}, { __mode = "k" })
local shadowVersion = 1
S.shadowVersion = shadowVersion
local lastShadowLen
local lastShadowClassColor
local lastShadowCustomColor
local lastShadowR, lastShadowG, lastShadowB, lastShadowA
local lastAuraNP, lastAuraUF, lastAuraMinimap
local shadowsGloballyHidden = false

--seems to throw a LinkAchievementInWhisper in 12.0.7
--[[do -- Midnight API Fix. Credit: fang (WindTools)
	local BackdropTemplateMixin_SetupTextureCoordinates = _G.BackdropTemplateMixin.SetupTextureCoordinates
	function _G.BackdropTemplateMixin:SetupTextureCoordinates(...)
		if E:NotSecretValue(self:GetWidth()) then
			BackdropTemplateMixin_SetupTextureCoordinates(self, ...)
		end
	end
end]]

--simple function to set shadow color
function ElvUI_EltreumUI:ShadowColor(shadow, shadowDB, needsLowering)
	if shadow then
		if not shadowDB then
			shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
		end
		if shadow.SetBackdropBorderColor then
			if shadowDB.classcolor then
				shadow:SetBackdropBorderColor(valuecolors.r, valuecolors.g, valuecolors.b, 1)
			elseif shadowDB.customcolor then
				shadow:SetBackdropBorderColor(shadowDB.r, shadowDB.g, shadowDB.b, shadowDB.a)
			else
				shadow:SetBackdropBorderColor(0, 0, 0, 0.9)
			end
		end
		if needsLowering then
			shadow:SetFrameLevel(1)
			shadow:SetFrameStrata("LOW")
		end
	end
end

--glowtex uv coords for the 8 shadow pieces
local shadowCoords = {
	TopLeftCorner = { 0.5078125, 0.0625, 0.5078125, 0.9375, 0.6171875, 0.0625, 0.6171875, 0.9375 },
	TopRightCorner = { 0.6328125, 0.0625, 0.6328125, 0.9375, 0.7421875, 0.0625, 0.7421875, 0.9375 },
	BottomLeftCorner = { 0.7578125, 0.0625, 0.7578125, 0.9375, 0.8671875, 0.0625, 0.8671875, 0.9375 },
	BottomRightCorner = { 0.8828125, 0.0625, 0.8828125, 0.9375, 0.9921875, 0.0625, 0.9921875, 0.9375 },
	TopEdge = { 0.2578125, 0.9375, 0.3671875, 0.9375, 0.2578125, 0.0625, 0.3671875, 0.0625 },
	BottomEdge = { 0.3828125, 0.9375, 0.4921875, 0.9375, 0.3828125, 0.0625, 0.4921875, 0.0625 },
	LeftEdge = { 0.0078125, 0.0625, 0.0078125, 0.9375, 0.1171875, 0.0625, 0.1171875, 0.9375 },
	RightEdge = { 0.1328125, 0.0625, 0.1328125, 0.9375, 0.2421875, 0.0625, 0.2421875, 0.9375 },
}

--set vertex color on all 8 shadow pieces
local function SetShadowBorderColor(self, r, g, b, a)
	for piece in next, shadowCoords do
		self[piece]:SetVertexColor(r, g, b, a or 1)
	end
end

--create the 8 shadow textures without BackdropTemplate
local function CreateShadowTextures(shadow, size)
	local glowTex = E.Media.Textures.GlowTex
	for piece, coords in next, shadowCoords do
		local tex = shadow:CreateTexture(nil, "BORDER")
		tex:SetTexture(glowTex)
		tex:SetTexCoord(unpack(coords))
		shadow[piece] = tex
	end

	local topLeft, topRight = shadow.TopLeftCorner, shadow.TopRightCorner
	local bottomLeft, bottomRight = shadow.BottomLeftCorner, shadow.BottomRightCorner
	topLeft:SetSize(size, size)
	topLeft:SetPoint("TOPLEFT", shadow, "TOPLEFT")
	topRight:SetSize(size, size)
	topRight:SetPoint("TOPRIGHT", shadow, "TOPRIGHT")
	bottomLeft:SetSize(size, size)
	bottomLeft:SetPoint("BOTTOMLEFT", shadow, "BOTTOMLEFT")
	bottomRight:SetSize(size, size)
	bottomRight:SetPoint("BOTTOMRIGHT", shadow, "BOTTOMRIGHT")

	shadow.TopEdge:SetPoint("TOPLEFT", topLeft, "TOPRIGHT")
	shadow.TopEdge:SetPoint("BOTTOMRIGHT", topRight, "BOTTOMLEFT")
	shadow.BottomEdge:SetPoint("TOPLEFT", bottomLeft, "TOPRIGHT")
	shadow.BottomEdge:SetPoint("BOTTOMRIGHT", bottomRight, "BOTTOMLEFT")
	shadow.LeftEdge:SetPoint("TOPLEFT", topLeft, "BOTTOMLEFT")
	shadow.LeftEdge:SetPoint("BOTTOMRIGHT", bottomLeft, "TOPRIGHT")
	shadow.RightEdge:SetPoint("TOPLEFT", topRight, "BOTTOMLEFT")
	shadow.RightEdge:SetPoint("BOTTOMRIGHT", bottomRight, "TOPRIGHT")
end

--local shadow fallback when elvui still uses BackdropTemplate
local function CreateLocalShadow(frame, size, pass)
	if not pass and frame.shadow then return end
	if not size then size = 3 end

	local offset = (E.PixelMode and size) or (size + 1)
	local shadow = CreateFrame("Frame", nil, frame)
	shadow:SetFrameLevel(1)
	shadow:SetOutside(frame, offset, offset, nil, true)

	CreateShadowTextures(shadow, size)
	shadow.SetBackdropBorderColor = SetShadowBorderColor
	shadow:SetBackdropBorderColor(0, 0, 0, 0.9)
	shadow.isLocalShadow = true
	shadow.shadowSize = size

	local strata = frame:GetFrameStrata()
	if E:NotSecretValue(strata) then
		shadow:SetFrameStrata(strata)
	end

	if pass then
		return shadow
	else
		frame.shadow = shadow
		return shadow
	end
end

local useElvUIShadow

--check once if elvui already uses texture shadows instead of BackdropTemplate
local function CheckElvUIShadow()
	local probe = CreateFrame("Frame")
	probe:Hide()
	probe:CreateShadow(3)
	useElvUIShadow = probe.shadow and not probe.shadow.GetBackdrop and probe.shadow.SetBackdropBorderColor and true or false
	if probe.shadow then
		probe.shadow:Hide()
	end
end

local function ResizeShadow(shadow, size)
	size = size or 3
	if shadow.shadowSize == size then return end
	if shadow.isLocalShadow then
		shadow.TopLeftCorner:SetSize(size, size)
		shadow.TopRightCorner:SetSize(size, size)
		shadow.BottomLeftCorner:SetSize(size, size)
		shadow.BottomRightCorner:SetSize(size, size)
	elseif shadow.SetBackdrop then
		shadow:SetBackdrop({ edgeFile = E.Media.Textures.GlowTex, edgeSize = size })
		shadow:SetBackdropColor(0, 0, 0, 0)
	end
	shadow.shadowSize = size
end

local function ResetShadowAnchor(frame, shadow, size)
	if not (frame and shadow) then return end
	size = size or 3
	local offset = (E.PixelMode and size) or (size + 1)
	ResizeShadow(shadow, size)
	shadow:ClearAllPoints()
	shadow:SetOutside(frame, offset, offset, nil, true)
	shadow.EltruismCustomAnchor = nil
end

local function HideShadow(frame)
	if frame and frame.shadow then
		frame.shadow:Hide()
		frame.shadow.EltruismVersion = nil
	end
end

--create and color a shadow using elvui or local texture shadows
local function AddShadow(frame, length, shadowDB, needsLowering, pass)
	if not frame then return end
	if not pass and frame.shadow then
		local shadow = frame.shadow
		if shadow.EltruismVersion == shadowVersion then
			return shadow
		end
		if length and shadow.shadowSize ~= length then
			ResizeShadow(shadow, length)
			if not shadow.EltruismCustomAnchor then
				local offset = (E.PixelMode and length) or (length + 1)
				shadow:ClearAllPoints()
				shadow:SetOutside(frame, offset, offset, nil, true)
			end
		end
		ElvUI_EltreumUI:ShadowColor(shadow, shadowDB, needsLowering)
		shadow.EltruismGlobalHidden = nil
		shadow.EltruismVersion = shadowVersion
		shadow:Show()
		return shadow
	end
	if useElvUIShadow == nil then
		CheckElvUIShadow()
	end
	local shadow
	if useElvUIShadow then
		shadow = frame:CreateShadow(length, pass)
		if not pass then
			shadow = frame.shadow
		end
	else
		shadow = CreateLocalShadow(frame, length, pass)
	end
	if shadow then
		shadow.shadowSize = length or 3
		if length and shadowDB and length ~= shadowDB.length then
			shadow.EltruismCustomSize = true
		end
		shadow.EltruismVersion = shadowVersion
		trackedShadows[shadow] = true
	end
	ElvUI_EltreumUI:ShadowColor(shadow, shadowDB, needsLowering)
	return shadow
end

--public shadow helper used by other modules
function ElvUI_EltreumUI:CreateFastShadow(target, length, shadowDB, needsLowering, pass)
	return AddShadow(target, length, shadowDB, needsLowering, pass)
end

--anchor shadow around one or two frames
local function AnchorShadow(shadow, topLeft, bottomRight, left, top, right, bottom)
	shadow:ClearAllPoints()
	shadow:SetPoint("TOPLEFT", topLeft, "TOPLEFT", -left, top or left)
	shadow:SetPoint("BOTTOMRIGHT", bottomRight or topLeft, "BOTTOMRIGHT", right or left, -(bottom or top or left))
	shadow.EltruismCustomAnchor = true
end

--anchor all four shadow corners to top and bottom frames
local function AnchorShadowCorners(shadow, topFrame, bottomFrame, left, top, right, bottom)
	local topOffset = top or left
	local rightOffset = right or left
	local bottomOffset = bottom or topOffset
	local bottomTarget = bottomFrame or topFrame
	shadow:ClearAllPoints()
	shadow:SetPoint("TOPLEFT", topFrame, "TOPLEFT", -left, topOffset)
	shadow:SetPoint("TOPRIGHT", topFrame, "TOPRIGHT", rightOffset, topOffset)
	shadow:SetPoint("BOTTOMLEFT", bottomTarget, "BOTTOMLEFT", -left, -bottomOffset)
	shadow:SetPoint("BOTTOMRIGHT", bottomTarget, "BOTTOMRIGHT", rightOffset, -bottomOffset)
	shadow.EltruismCustomAnchor = true
end

--anchor shadow horizontally across two frames while matching height to one
local function AnchorHorizontalShadow(shadow, leftFrame, rightFrame, heightTarget, length)
	shadow:ClearAllPoints()
	shadow:SetPoint("LEFT", leftFrame, "LEFT", -length, 0)
	shadow:SetPoint("RIGHT", rightFrame, "RIGHT", length, 0)
	shadow:SetPoint("TOP", heightTarget, "TOP", 0, length)
	shadow:SetPoint("BOTTOM", heightTarget, "BOTTOM", 0, -length)
	shadow.EltruismCustomAnchor = true
end

--add shadows to child backdrops
local function ShadowChildren(length, shadowDB, requireShown, child, ...)
	if not child then return end
	local backdrop = child.backdrop
	if backdrop and (not requireShown or backdrop:IsShown()) then
		AddShadow(backdrop, length, shadowDB)
	end
	return ShadowChildren(length, shadowDB, requireShown, ...)
end

S.AddShadow = AddShadow
S.ResizeShadow = ResizeShadow
S.ResetShadowAnchor = ResetShadowAnchor
S.HideShadow = HideShadow
S.AnchorShadow = AnchorShadow
S.AnchorShadowCorners = AnchorShadowCorners
S.AnchorHorizontalShadow = AnchorHorizontalShadow
S.ShadowChildren = ShadowChildren

local function IsAuraShadowKindEnabled(kind, shadowDB, bordersDB)
	if not shadowDB.enable or shadowDB.universalshadows or bordersDB.universalborders then
		return false
	end
	if kind == "np" then
		return shadowDB.npauras and not (bordersDB.borders and bordersDB.aurabordernp)
	elseif kind == "uf" then
		return shadowDB.ufaura and not (bordersDB.borders and bordersDB.auraborderuf)
	elseif kind == "aura" then
		return shadowDB.aura and not (bordersDB.borders and bordersDB.auraborder)
	end
	return true
end

local function HasTrackedShadowStyleChanged(len, shadowDB, bordersDB)
	local auraNP = IsAuraShadowKindEnabled("np", shadowDB, bordersDB)
	local auraUF = IsAuraShadowKindEnabled("uf", shadowDB, bordersDB)
	local auraMinimap = IsAuraShadowKindEnabled("aura", shadowDB, bordersDB)
	if lastShadowLen ~= len
		or lastShadowClassColor ~= shadowDB.classcolor
		or lastShadowCustomColor ~= shadowDB.customcolor
		or lastShadowR ~= shadowDB.r
		or lastShadowG ~= shadowDB.g
		or lastShadowB ~= shadowDB.b
		or lastShadowA ~= shadowDB.a
		or lastAuraNP ~= auraNP
		or lastAuraUF ~= auraUF
		or lastAuraMinimap ~= auraMinimap
	then
		return true
	end
	return false
end

local function CacheTrackedShadowStyle(len, shadowDB, bordersDB)
	lastShadowLen = len
	lastShadowClassColor = shadowDB.classcolor
	lastShadowCustomColor = shadowDB.customcolor
	lastShadowR = shadowDB.r
	lastShadowG = shadowDB.g
	lastShadowB = shadowDB.b
	lastShadowA = shadowDB.a
	lastAuraNP = IsAuraShadowKindEnabled("np", shadowDB, bordersDB)
	lastAuraUF = IsAuraShadowKindEnabled("uf", shadowDB, bordersDB)
	lastAuraMinimap = IsAuraShadowKindEnabled("aura", shadowDB, bordersDB)
end

local function HideAllTrackedShadows()
	for shadow in pairs(trackedShadows) do
		shadow:Hide()
		shadow.EltruismGlobalHidden = true
		shadow.EltruismVersion = nil
	end
	shadowsGloballyHidden = true
	S.HidePanelShadows()
end

local function RefreshTrackedShadows(len, shadowDB, bordersDB)
	if not shadowsGloballyHidden and not HasTrackedShadowStyleChanged(len, shadowDB, bordersDB) then
		return
	end
	for shadow in pairs(trackedShadows) do
		local owner = shadow:GetParent()
		if shadow.EltruismAuraKind and not IsAuraShadowKindEnabled(shadow.EltruismAuraKind, shadowDB, bordersDB) then
			shadow:Hide()
			shadow.EltruismGlobalHidden = true
			shadow.EltruismVersion = nil
			if owner then
				owner.EltruismBarShadowMode = nil
				if owner.iconShadow then
					owner.iconShadow:Hide()
					owner.iconShadow.EltruismVersion = nil
				end
			end
		else
			if shadow.EltruismGlobalHidden then
				shadow.EltruismGlobalHidden = nil
				shadow:Show()
			end
			ElvUI_EltreumUI:ShadowColor(shadow, shadowDB)
			if not shadow.EltruismCustomSize and not shadow.EltruismCustomAnchor and shadow.shadowSize ~= len then
				ResetShadowAnchor(owner, shadow, len)
			end
		end
	end
	shadowsGloballyHidden = false
	CacheTrackedShadowStyle(len, shadowDB, bordersDB)
end

--Frame Shadows, turns out ElvUI includes the function
function ElvUI_EltreumUI:Shadows(forceUpdate)
	local eltreumDB = E.db.ElvUI_EltreumUI
	local shadowDB = eltreumDB.skins.shadow
	local bordersDB = eltreumDB.borders
	if not (shadowDB.enable and not bordersDB.universalborders and not shadowDB.universalshadows) then
		if forceUpdate and (not shadowDB.enable or bordersDB.universalborders) then
			HideAllTrackedShadows()
		end
		return
	end

	local len = shadowDB.length
	if forceUpdate then
		RefreshTrackedShadows(len, shadowDB, bordersDB)
	end
	local benikDetached = false
	if IsAddOnLoaded("ElvUI_BenikUI") then
		benikDetached = E.db.benikui.unitframes.player.detachPortrait
	end

	S.UpdateBlizzardShadows(len, shadowDB, forceUpdate)
	S.UpdateMinimapShadow(len, shadowDB, bordersDB, eltreumDB, forceUpdate)
	S.UpdateTooltipShadows(len, shadowDB, forceUpdate)
	S.UpdateVersionSpecificShadows(len, shadowDB, eltreumDB)
	S.UpdateElvUIShadows(len, shadowDB, forceUpdate)
	S.UpdateActionBarShadows(len, shadowDB, bordersDB, forceUpdate)
	S.UpdateCooldownManagerShadows(len, shadowDB, bordersDB, forceUpdate)
	S.UpdateUnitFrameShadows(len, shadowDB, bordersDB, eltreumDB, benikDetached, forceUpdate)
	S.UpdateBagShadows(len, shadowDB)
	S.UpdateChatShadows(len, shadowDB, bordersDB, forceUpdate)
	S.UpdateOtherAddonShadows(len, shadowDB)

	if not forceUpdate then
		CacheTrackedShadowStyle(len, shadowDB, bordersDB)
	else
		S.UpdateDataTextAndToggleShadows(len, shadowDB, eltreumDB)
	end
end

function ElvUI_EltreumUI:UpdateShadows()
	local eltreumDB = E.db.ElvUI_EltreumUI
	local shadowDB = eltreumDB.skins.shadow
	local bordersDB = eltreumDB.borders

	shadowVersion = shadowVersion + 1
	S.shadowVersion = shadowVersion
	ElvUI_EltreumUI:InvalidateAuraShadows()
	ElvUI_EltreumUI:Shadows(true)
	ElvUI_EltreumUI:RaidShadows(true)
	S.UpdateNameplateShadows(shadowDB.length, shadowDB, bordersDB)
end
