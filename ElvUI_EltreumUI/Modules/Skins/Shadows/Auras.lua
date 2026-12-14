local E = unpack(ElvUI)
local NP = E:GetModule('NamePlates')
local UF = E:GetModule('UnitFrames')
local A = E:GetModule('Auras')
local _G = _G
local type = _G.type
local IsAddOnLoaded = (_G.C_AddOns and _G.C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded
local isMasqueLoaded = IsAddOnLoaded("Masque") or false

local S = ElvUI_EltreumUI.ShadowHelpers
local AddShadow = S.AddShadow
local ResizeShadow = S.ResizeShadow
local AnchorShadow = S.AnchorShadow

local auraShadowVersion = 1

--check whether shadows are enabled for this aura container
local function ResolveAuraShadowEnabled(container, target, shadowDB, bordersDB)
	local isBar = (container and container.isAuraBar) or target.isAuraBar
	local kind = container and not target.isNameplate and not target.isUnitframe and container.EltruismShadowKind
	if not kind then
		local isNP = target.isNameplate or (container and (container.isNameplate or container.nameplateType or (container.parent and (container.parent.nameplateType or container.parent.unitframeType == "nameplate")) or (NP.AuraContainersCreated and NP.AuraContainersCreated[container])))
		local isUF
		if not isNP then
			isUF = target.isUnitframe or (container and (container.isUnitframe or (container.parent and container.parent.unitframeType and container.parent.unitframeType ~= "nameplate") or (container.unitframeType and container.unitframeType ~= "nameplate")))
		end
		kind = isNP and "np" or (isUF and "uf" or "aura")
		if container and not target.isNameplate and not target.isUnitframe then
			container.EltruismShadowKind = kind
		end
	end

	if kind == "np" then
		return isBar, shadowDB.npauras and not (bordersDB.borders and bordersDB.aurabordernp), "np"
	elseif kind == "uf" then
		return isBar, shadowDB.ufaura and not (bordersDB.borders and bordersDB.auraborderuf), "uf"
	else --minimap auras or aurabars
		return isBar, shadowDB.aura and not (bordersDB.borders and bordersDB.auraborder), "aura"
	end
end

local function HideAuraShadow(target)
	if target then
		target.EltruismBarShadowMode = nil
		if target.shadow then
			target.shadow:Hide()
			target.shadow.EltruismVersion = nil
			target.shadow.EltruismGlobalHidden = true
		end
		if target.iconShadow then
			target.iconShadow:Hide()
			target.iconShadow.EltruismVersion = nil
		end
	end
end

function ElvUI_EltreumUI:Construct_AuraIcon(_, button)
	if not button or type(button) ~= "table" then return end
	if button.EltruismShadowVersion == auraShadowVersion then return end
	if isMasqueLoaded then return end

	local eltreumDB = E.db.ElvUI_EltreumUI
	local shadowDB = eltreumDB.skins.shadow
	if not shadowDB.enable or not shadowDB.npauras or shadowDB.universalshadows then
		if not shadowDB.universalshadows then
			HideAuraShadow(button)
		end
		button.EltruismShadowVersion = auraShadowVersion
		return
	end
	local bordersDB = eltreumDB.borders
	if bordersDB.universalborders or (bordersDB.borders and bordersDB.aurabordernp) then
		HideAuraShadow(button)
		button.EltruismShadowVersion = auraShadowVersion
		return
	end

	if not E:NotSecretValue(button) then return end

	local shadow = AddShadow(button, shadowDB.length, shadowDB)
	if shadow then
		shadow.EltruismAuraKind = "np"
	end
	button.EltruismShadowVersion = auraShadowVersion
end
if not isMasqueLoaded then
	ElvUI_EltreumUI:SecureHook(NP, 'Construct_AuraIcon', 'Construct_AuraIcon') --nameplate buffs/debuffs shadows
end

local function ApplyAuraShadowInternal(button, button2)
	local target = button2 or button
	if not target or type(target) ~= "table" then return end

	local container = (button2 and button) or target.container or (target.GetParent and target:GetParent())
	if container and container.isHighlight then
		target.EltruismShadowVersion = auraShadowVersion
		return
	end

	local eltreumDB = E.db.ElvUI_EltreumUI
	local shadowDB = eltreumDB.skins.shadow
	if not shadowDB.enable or shadowDB.universalshadows then
		if not shadowDB.universalshadows then
			HideAuraShadow(target)
		end
		target.EltruismShadowVersion = auraShadowVersion
		return
	end

	local bordersDB = eltreumDB.borders
	if bordersDB.universalborders then
		HideAuraShadow(target)
		target.EltruismShadowVersion = auraShadowVersion
		return
	end

	local isBar, shadowEnabled, auraKind = ResolveAuraShadowEnabled(container, target, shadowDB, bordersDB)
	if not shadowEnabled then
		HideAuraShadow(target)
		target.EltruismShadowVersion = auraShadowVersion
		return
	end

	if not E:NotSecretValue(target) then return end

	local shadow = AddShadow(target, shadowDB.length, shadowDB)
	if shadow then
		shadow.EltruismAuraKind = auraKind
	end

	if not isBar then
		target.EltruismShadowVersion = auraShadowVersion
	elseif target.shadow then
		local barContainer = (button2 and button) or container
		if barContainer and barContainer.isAuraBar then
			local len = shadowDB.length
			if eltreumDB.unitframes.thinmodeaurabars then
				if target.statusbar and (target.EltruismBarShadowMode ~= "thin" or target.EltruismBarShadowLen ~= len) then
					AnchorShadow(target.shadow, target.statusbar, target.statusbar, len, len)
				end
				if target.backdrop then
					if not target.iconShadow then
						target.iconShadow = AddShadow(target, len, shadowDB, nil, true)
					elseif target.iconShadow.EltruismVersion ~= S.shadowVersion then
						ResizeShadow(target.iconShadow, len)
						ElvUI_EltreumUI:ShadowColor(target.iconShadow, shadowDB)
						target.iconShadow.EltruismVersion = S.shadowVersion
					end
					if target.iconShadow then
						local level = target:GetFrameLevel()
						local iconLevel = level > 1 and (level - 1) or 1
						if target.EltruismIconShadowLevel ~= iconLevel then
							target.iconShadow:SetFrameLevel(iconLevel)
							target.EltruismIconShadowLevel = iconLevel
						end
						if target.EltruismBarShadowMode ~= "thin" or target.EltruismBarShadowLen ~= len then
							target.iconShadow:Show()
							AnchorShadow(target.iconShadow, target.backdrop, target.backdrop, len, len)
						end
					end
				end
				target.EltruismBarShadowMode = "thin"
				target.EltruismBarShadowLen = len
			else
				if target.iconShadow and target.EltruismBarShadowMode ~= "normal" then
					target.iconShadow:Hide()
				end
				if target.backdrop and target.statusbar and (target.EltruismBarShadowMode ~= "normal" or target.EltruismBarShadowLen ~= len) then
					AnchorShadow(target.shadow, target.backdrop, target.statusbar, len, len)
				end
				target.EltruismBarShadowMode = "normal"
				target.EltruismBarShadowLen = len
			end
		end
	end
end

function ElvUI_EltreumUI:AuraShadows(button, button2) --button can be container or the bar, so check for the second arg, which then will be the bar itself
	if isMasqueLoaded then return end
	if not button then return end
	ApplyAuraShadowInternal(button, button2)
end

if not isMasqueLoaded then
	if E.Modern then
		function ElvUI_EltreumUI:Auras_UpdateButton(_, container, button)
			if not button and container and type(container) == "table" and container.GetParent then
				button = container
				container = button:GetParent()
			end
			if not button or type(button) ~= "table" then return end

			local isAuraBar = type(container) == "table" and container.isAuraBar
			if isAuraBar or button.EltruismShadowVersion ~= auraShadowVersion then
				if container then
					ApplyAuraShadowInternal(container, button)
				end
			end

			local bordersDB = E.db.ElvUI_EltreumUI.borders
			if bordersDB.borders or button.EltruismAuraBorder then
				ElvUI_EltreumUI:UpdateAuraBorder(container, button)
			end

			if isAuraBar and button.statusbar then
				ElvUI_EltreumUI:AuraBarRetail(container, button)
			end
		end
		ElvUI_EltreumUI:SecureHook(E, 'Auras_UpdateButton', 'Auras_UpdateButton')

		function ElvUI_EltreumUI:Auras_CreateButton(_, button)
			if not button or type(button) ~= "table" then return end
			if button.EltruismShadowVersion == auraShadowVersion then return end

			local container = button.container or (button.GetParent and button:GetParent())
			if not container then return end
			ApplyAuraShadowInternal(container, button)
		end
		ElvUI_EltreumUI:SecureHook(E, 'Auras_CreateButton', 'Auras_CreateButton')
	else
		function ElvUI_EltreumUI:CreateIcon(_, button)
			if not button or type(button) ~= "table" or not button.GetParent then return end
			local parent = button:GetParent()
			ElvUI_EltreumUI:UpdateAuraBorder(parent, button)
			ApplyAuraShadowInternal(button)
		end
		ElvUI_EltreumUI:SecureHook(A, 'CreateIcon', 'CreateIcon') --aura (minimap)
	end

	function ElvUI_EltreumUI:UFAuraShadows(_, button)
		if not button or type(button) ~= "table" then return end
		if button.EltruismShadowVersion == auraShadowVersion then return end

		local eltreumDB = E.db.ElvUI_EltreumUI
		local shadowDB = eltreumDB.skins.shadow
		if not shadowDB.enable or not shadowDB.ufaura or shadowDB.universalshadows then
			if not shadowDB.universalshadows then
				HideAuraShadow(button)
			end
			button.EltruismShadowVersion = auraShadowVersion
			return
		end
		local bordersDB = eltreumDB.borders
		if bordersDB.universalborders or (bordersDB.borders and bordersDB.auraborderuf) then
			HideAuraShadow(button)
			button.EltruismShadowVersion = auraShadowVersion
			return
		end

		if not E:NotSecretValue(button) then return end

		local shadow = AddShadow(button, shadowDB.length, shadowDB)
		if shadow then
			shadow.EltruismAuraKind = "uf"
		end
		button.EltruismShadowVersion = auraShadowVersion
	end
	ElvUI_EltreumUI:SecureHook(UF, 'Construct_AuraIcon', 'UFAuraShadows') --uf aura shadows
elseif not E.Modern then
	function ElvUI_EltreumUI:CreateIcon(_, button)
		if not button or type(button) ~= "table" or not button.GetParent then return end
		ElvUI_EltreumUI:UpdateAuraBorder(button:GetParent(), button)
	end
	ElvUI_EltreumUI:SecureHook(A, 'CreateIcon', 'CreateIcon') --aura (minimap)
end

function ElvUI_EltreumUI:InvalidateAuraShadows()
	auraShadowVersion = auraShadowVersion + 1
end
