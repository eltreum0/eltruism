local E = unpack(ElvUI)
local UF = E:GetModule('UnitFrames')
local _G = _G
local hooksecurefunc = _G.hooksecurefunc
local UnitPowerType = _G.UnitPowerType
local UnitExists = _G.UnitExists
local select = _G.select
local type = _G.type
local IsInGroup = _G.IsInGroup
local UnitInParty = _G.UnitInParty
local UnitInRaid = _G.UnitInRaid
local ipairs = _G.ipairs
local CreateColor = _G.CreateColor
local fallbackMin = CreateColor(1, 1, 1, 1)
local fallbackMax = CreateColor(1, 1, 1, 1)

local powerTypeNumToToken = {
	[0] = "MANA",
	[1] = "RAGE",
	[2] = "FOCUS",
	[3] = "ENERGY",
	[6] = "RUNIC_POWER",
	[8] = "LUNAR_POWER",
	[10] = "ALT_POWER",
	[11] = "MAELSTROM",
	[13] = "INSANITY",
	[17] = "FURY",
	[18] = "PAIN",
}

--powers there are gradients for since retail has like 100+ power types
local powertypes = {
	["MANA"] = "MANA",
	["RAGE"] = "RAGE",
	["FOCUS"] = "FOCUS",
	["POWER_TYPE_FOCUS"] = "FOCUS",
	["ENERGY"] = "ENERGY",
	["RUNIC_POWER"] = "RUNIC_POWER",
	["LUNAR_POWER"] = "LUNAR_POWER",
	["ALT_POWER"] = "ALT_POWER",
	["MAELSTROM"] = "MAELSTROM",
	["INSANITY"] = "INSANITY",
	["FURY"] = "FURY",
	["PAIN"] = "PAIN",
}

local function GetGradient(pType, inv, isTransparent, isBG, isCustom)
	if isCustom then
		--function ElvUI_EltreumUI:GradientColorsCustom(unitclass, invert, alpha, isBG, customalpha, isHealth)
		return ElvUI_EltreumUI:GradientColorsCustom(pType, inv, isTransparent, isBG)
	else
		return ElvUI_EltreumUI:GradientColors(pType, inv, isTransparent, isBG)
	end
end

local function ApplyPowerTextures(bar, ufCustom, gm, UFdb)
	local textureVersion = ElvUI_EltreumUI.EltruismTextureVersion or 0
	if bar.EltruismTextureVersion == textureVersion then return end
	local textureToUse
	if ufCustom.enable then
		textureToUse = E.LSM:Fetch("statusbar", ufCustom.powertexture)
	elseif gm.useUFtexture then
		textureToUse = E.LSM:Fetch("statusbar", UFdb.statusbar)
	else
		textureToUse = E.LSM:Fetch("statusbar", gm.texture)
	end
	bar:SetStatusBarTexture(textureToUse)
	if bar.bg then
		bar.bg:SetTexture((ufCustom.backdroptexture and E.LSM:Fetch("statusbar", ufCustom.backdroptexture)) or textureToUse)
	end
	bar.EltruismTextureVersion = textureVersion
end

--Apply Gradient Power Colors to Unit
function ElvUI_EltreumUI:ApplyUnitGradientPower(unit, name, unitframe)
	if not unit then return end
	if E:NotSecretUnit(unit) and UnitExists(unit) then --can error now in 12.0.7?
	--if ElvUI_EltreumUI:IsThisASafeSecret(unit,true) and UnitExists(unit) then
		--print(powertype,unit)
		local pTypeNum, powertype = UnitPowerType(unit)
		if not powertype and pTypeNum then
			powertype = powerTypeNumToToken[pTypeNum]
		end
		local UFdb = E.db.unitframe
		local colorDB = UFdb.colors

		unitframe = unitframe or _G["ElvUF_"..name]
		if unitframe and unitframe.Power and powertype then
			local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
			local ufCustom = E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture
			local orientation = gm.orientationpower or "HORIZONTAL"
			local isHidden = ufCustom.backdrophidden
			local rawAlpha = ufCustom.backdropalpha or 1
			local backdropAlpha = isHidden and 0 or rawAlpha
			local transparent = colorDB.transparentPower
			local isCustom = gm.enablepowercustom
			local isTarget = (unit == "target")
			local invert = isTarget and (orientation == "HORIZONTAL")

			--texture
			ApplyPowerTextures(unitframe.Power, ufCustom, gm, UFdb)
			if unitframe.Power.bg and not isHidden then
				if colorDB.custompowerbackdrop then
					unitframe.Power.bg:SetVertexColor(colorDB.power_backdrop.r, colorDB.power_backdrop.g, colorDB.power_backdrop.b, backdropAlpha)
				elseif transparent and not gm.enablebackdrop then
					unitframe.Power.bg:SetVertexColor(0, 0, 0, backdropAlpha)
				end
			end

			local alphaVer = ElvUI_EltreumUI.EltruismTextureVersion or 0
			local powerBar = unitframe.Power
			if ElvUI_EltreumUI.ApplyBackdropAlphas and (powerBar.EltruismAlphaVersion ~= alphaVer or powerBar.EltruismBackdropAlpha ~= backdropAlpha or powerBar.EltruismTransparent ~= transparent) then
				powerBar.EltruismAlphaVersion = alphaVer
				powerBar.EltruismBackdropAlpha = backdropAlpha
				powerBar.EltruismTransparent = transparent
				ElvUI_EltreumUI.ApplyBackdropAlphas(E.db.ElvUI_EltreumUI.unitframes, powerBar.bg, powerBar.backdrop, nil, transparent, nil, false, powerBar)
			end

			--gradients
			local powerKey = powertypes[powertype]
			if powerKey then
				local minC, maxC = GetGradient(powerKey, invert, transparent, false, isCustom)
				local tex = unitframe.Power:GetStatusBarTexture()
				if tex and minC and maxC then
					tex:SetGradient(orientation, minC, maxC)
				end
				if not isHidden and not colorDB.custompowerbackdrop and gm.enablebackdrop then
					local bgMin, bgMax = GetGradient(powerKey, invert, true, true, isCustom)
					if bgMin and bgMax and unitframe.Power.bg then
						unitframe.Power.bg:SetGradient(orientation, bgMin, bgMax)
					end
				end
			else
				local r, g, b = unitframe.Power:GetStatusBarColor()
				if r and ElvUI_EltreumUI:IsThisASafeSecret(r, true) then --check for it not being a secret
					if r ~= 1 and g ~= 1 and b ~= 1 then
						local barAlpha = transparent and rawAlpha or 1
						if invert then
							fallbackMin:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), barAlpha)
							fallbackMax:SetRGBA(E:Clamp(r - 0.4, 0, 1), E:Clamp(g - 0.4, 0, 1), E:Clamp(b - 0.4, 0, 1), barAlpha)
						else
							fallbackMin:SetRGBA(E:Clamp(r - 0.4, 0, 1), E:Clamp(g - 0.4, 0, 1), E:Clamp(b - 0.4, 0, 1), barAlpha)
							fallbackMax:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), barAlpha)
						end

						local tex = unitframe.Power:GetStatusBarTexture()
						if tex then
							tex:SetGradient(orientation, fallbackMin, fallbackMax)
						end

						if not isHidden and not colorDB.custompowerbackdrop and gm.enablebackdrop and unitframe.Power.bg then
							local bgfade = gm.bgfade or 0
							if invert then
								fallbackMin:SetRGBA(E:Clamp((r + 0.2) - bgfade, 0, 1), E:Clamp((g + 0.2) - bgfade, 0, 1), E:Clamp((b + 0.2) - bgfade, 0, 1), backdropAlpha)
								fallbackMax:SetRGBA(E:Clamp((r - 0.4) - bgfade, 0, 1), E:Clamp((g - 0.4) - bgfade, 0, 1), E:Clamp((b - 0.4) - bgfade, 0, 1), backdropAlpha)
							else
								fallbackMin:SetRGBA(E:Clamp((r - 0.4) - bgfade, 0, 1), E:Clamp((g - 0.4) - bgfade, 0, 1), E:Clamp((b - 0.4) - bgfade, 0, 1), backdropAlpha)
								fallbackMax:SetRGBA(E:Clamp((r + 0.2) - bgfade, 0, 1), E:Clamp((g + 0.2) - bgfade, 0, 1), E:Clamp((b + 0.2) - bgfade, 0, 1), backdropAlpha)
							end
							unitframe.Power.bg:SetGradient(orientation, fallbackMin, fallbackMax)
						end
					end
				end
			end
		end
	end
end

--Apply Gradient Power Colors to Group Unit
function ElvUI_EltreumUI:ApplyGroupGradientPower(groupunitframe)
	if not groupunitframe then return end
	local unit = groupunitframe.__unit or groupunitframe.unit
	if not unit then return end
	if not (E:NotSecretUnit(unit) and (UnitExists(unit) or groupunitframe.isForced)) then return end

	local pTypeNum, powertype = UnitPowerType(unit)
	if not powertype and pTypeNum then
		powertype = powerTypeNumToToken[pTypeNum]
	end
	local UFdb = E.db.unitframe
	local colorDB = UFdb.colors

	if groupunitframe.Power and powertype then
		local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
		local ufCustom = E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture
		local orientation = gm.orientationpower or "HORIZONTAL"
		local isHidden = ufCustom.backdrophidden
		local rawAlpha = ufCustom.backdropalpha or 1
		local backdropAlpha = isHidden and 0 or rawAlpha
		local transparent = colorDB.transparentPower
		local isCustom = gm.enablepowercustom

		--texture
		ApplyPowerTextures(groupunitframe.Power, ufCustom, gm, UFdb)
		if groupunitframe.Power.bg and not isHidden then
			if colorDB.custompowerbackdrop then
				groupunitframe.Power.bg:SetVertexColor(colorDB.power_backdrop.r, colorDB.power_backdrop.g, colorDB.power_backdrop.b, backdropAlpha)
			elseif transparent and not gm.enablebackdrop then
				groupunitframe.Power.bg:SetVertexColor(0, 0, 0, backdropAlpha)
			end
		end

		local alphaVer = ElvUI_EltreumUI.EltruismTextureVersion or 0
		local powerBar = groupunitframe.Power
		if ElvUI_EltreumUI.ApplyBackdropAlphas and (powerBar.EltruismAlphaVersion ~= alphaVer or powerBar.EltruismBackdropAlpha ~= backdropAlpha or powerBar.EltruismTransparent ~= transparent) then
			powerBar.EltruismAlphaVersion = alphaVer
			powerBar.EltruismBackdropAlpha = backdropAlpha
			powerBar.EltruismTransparent = transparent
			ElvUI_EltreumUI.ApplyBackdropAlphas(E.db.ElvUI_EltreumUI.unitframes, powerBar.bg, powerBar.backdrop, nil, transparent, nil, false, powerBar)
		end

		--gradients
		local powerKey = powertypes[powertype]
		if powerKey then
			local minC, maxC = GetGradient(powerKey, false, transparent, false, isCustom)
			local tex = groupunitframe.Power:GetStatusBarTexture()
			if tex and minC and maxC then
				tex:SetGradient(orientation, minC, maxC)
			end
			if not isHidden and not colorDB.custompowerbackdrop and gm.enablebackdrop then
				local bgMin, bgMax = GetGradient(powerKey, false, true, true, isCustom)
				if bgMin and bgMax and groupunitframe.Power.bg then
					groupunitframe.Power.bg:SetGradient(orientation, bgMin, bgMax)
				end
			end
		else
			local r, g, b = groupunitframe.Power:GetStatusBarColor()
			if r and ElvUI_EltreumUI:IsThisASafeSecret(r, true) then --check for it not being a secret
				if r ~= 1 and g ~= 1 and b ~= 1 then
					local barAlpha = transparent and rawAlpha or 1
					fallbackMin:SetRGBA(E:Clamp(r - 0.4, 0, 1), E:Clamp(g - 0.4, 0, 1), E:Clamp(b - 0.4, 0, 1), barAlpha)
					fallbackMax:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), barAlpha)

					local tex = groupunitframe.Power:GetStatusBarTexture()
					if tex then
						tex:SetGradient(orientation, fallbackMin, fallbackMax)
					end

					if not isHidden and not colorDB.custompowerbackdrop and gm.enablebackdrop and groupunitframe.Power.bg then
						local bgfade = gm.bgfade or 0
						fallbackMin:SetRGBA(E:Clamp((r - 0.4) - bgfade, 0, 1), E:Clamp((g - 0.4) - bgfade, 0, 1), E:Clamp((b - 0.4) - bgfade, 0, 1), backdropAlpha)
						fallbackMax:SetRGBA(E:Clamp((r + 0.2) - bgfade, 0, 1), E:Clamp((g + 0.2) - bgfade, 0, 1), E:Clamp((b + 0.2) - bgfade, 0, 1), backdropAlpha)
						groupunitframe.Power.bg:SetGradient(orientation, fallbackMin, fallbackMax)
					end
				end
			end
		end
	end
	if groupunitframe.AlternativePower then
		local r, g, b = groupunitframe.AlternativePower:GetStatusBarColor()
		if r and ElvUI_EltreumUI:IsThisASafeSecret(r, true) then --check for it not being a secret
			if r ~= 1 and g ~= 1 and b ~= 1 then
				local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
				local ufCustom = E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture
				local orientation = gm.orientationpower or "HORIZONTAL"
				local isHidden = ufCustom.backdrophidden
				local rawAlpha = ufCustom.backdropalpha or 1
				local backdropAlpha = isHidden and 0 or rawAlpha
				local barAlpha = colorDB.transparentPower and rawAlpha or 1
				local altBar = groupunitframe.AlternativePower
				ApplyPowerTextures(altBar, ufCustom, gm, UFdb)
				local alphaVer = ElvUI_EltreumUI.EltruismTextureVersion or 0
				if ElvUI_EltreumUI.ApplyBackdropAlphas and (altBar.EltruismAlphaVersion ~= alphaVer or altBar.EltruismBackdropAlpha ~= backdropAlpha or altBar.EltruismTransparent ~= colorDB.transparentPower) then
					altBar.EltruismAlphaVersion = alphaVer
					altBar.EltruismBackdropAlpha = backdropAlpha
					altBar.EltruismTransparent = colorDB.transparentPower
					ElvUI_EltreumUI.ApplyBackdropAlphas(E.db.ElvUI_EltreumUI.unitframes, altBar.bg, altBar.backdrop, nil, colorDB.transparentPower, nil, false, altBar)
				end
				fallbackMin:SetRGBA(E:Clamp(r - 0.4, 0, 1), E:Clamp(g - 0.4, 0, 1), E:Clamp(b - 0.4, 0, 1), barAlpha)
				fallbackMax:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), barAlpha)
				local altTex = groupunitframe.AlternativePower:GetStatusBarTexture()
				if altTex then
					altTex:SetGradient(orientation, fallbackMin, fallbackMax)
				end
				if not isHidden and not colorDB.custompowerbackdrop and gm.enablebackdrop and groupunitframe.AlternativePower.bg then
					local bgfade = gm.bgfade or 0
					fallbackMin:SetRGBA(E:Clamp((r - 0.4) - bgfade, 0, 1), E:Clamp((g - 0.4) - bgfade, 0, 1), E:Clamp((b - 0.4) - bgfade, 0, 1), backdropAlpha)
					fallbackMax:SetRGBA(E:Clamp((r + 0.2) - bgfade, 0, 1), E:Clamp((g + 0.2) - bgfade, 0, 1), E:Clamp((b + 0.2) - bgfade, 0, 1), backdropAlpha)
					groupunitframe.AlternativePower.bg:SetGradient(orientation, fallbackMin, fallbackMax)
				end
			end
		end
	end
end

--additional power gradient/combo/runes as well
local function gradientclassbar(powerbar,powerType)
	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications then
		local UFdb = E.db.unitframe
		local colorDB = UFdb.colors
		local isRunes = powerType == 'RUNES'
		local colors, powers, fallback = UF:ClassPower_GetColor(UF.db.colors, powerType)
		local orient = E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientationpower
		local isSpaced = UFdb.units.player.classbar.fill == "spaced"
		local backdropFadeA = E.db.general.backdropfadecolor.a
		for index, bar in ipairs(powerbar) do
			local r, g, b
			local color = UF:ClassPower_BarColor(bar, index, colors, powers, isRunes)
			if not color or not color.r then
				if powerbar.GetVertexColor then
					r, g, b = powerbar:GetVertexColor()
				else
					r, g, b = fallback.r, fallback.g, fallback.b
				end
			else
				r, g, b = color.r, color.g, color.b
			end
			fallbackMin:SetRGBA(E:Clamp(r - 0.3, 0, 1), E:Clamp(g - 0.3, 0, 1), E:Clamp(b - 0.3, 0, 1), 1)
			fallbackMax:SetRGBA(E:Clamp(r, 0, 1), E:Clamp(g, 0, 1), E:Clamp(b, 0, 1), 1)
			bar:GetStatusBarTexture():SetGradient(orient, fallbackMin, fallbackMax)
			if isSpaced then
				local bgA = bar.bg:GetAlpha()
				if ElvUI_EltreumUI:IsThisASafeSecret(bgA, true) and bgA ~= 0 then
					bar.bg:SetAlpha(0)
				end
				if colorDB.customclasspowerbackdrop then
					bar.backdrop.Center:SetVertexColor(colorDB.classpower_backdrop.r, colorDB.classpower_backdrop.g, colorDB.classpower_backdrop.b)
				end
			else
				local bgA = bar.bg:GetAlpha()
				if ElvUI_EltreumUI:IsThisASafeSecret(bgA, true) and bgA ~= backdropFadeA then
					bar.bg:SetAlpha(backdropFadeA)
				end
			end
		end
	end
end
function ElvUI_EltreumUI:UFClassPower_SetBarColor(_, frame)
	if not frame or type(frame) ~= "table" then return end
	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications then
		if frame and not frame.EltruismHookedGradientClassPower then
			if frame.ClassPower then
				hooksecurefunc(frame.ClassPower,"UpdateColor", function(powerbar,powerType)
					gradientclassbar(powerbar,powerType)
				end)
			end
			--[[if frame.Runes then
				hooksecurefunc(frame.Runes,"UpdateColor", function(powerbar,powerType)
					gradientclassbar(powerbar,powerType)
				end)
			end]]
			frame.EltruismHookedGradientClassPower = true
		end
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Configure_ClassBar", "UFClassPower_SetBarColor")

local individualPowerUnits = {
	player = "Player",
	target = "Target",
	pet = "Pet",
	targettarget = "TargetTarget",
	targettargettarget = "TargetTargetTarget",
	focus = "Focus",
	focustarget = "FocusTarget",
}

local function PowerBar_PostUpdatePowerColor(powerBar, unit)
	if not powerBar then return end
	if ElvUI_EltreumUI:EncounterCheck() then return end
	if not (E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablepower and E.db.ElvUI_EltreumUI.unitframes.UFmodifications) then return end

	local parent = powerBar.origParent or (powerBar.GetParent and powerBar:GetParent())
	if not parent then return end

	local frameType = parent.unitframeType
	if not frameType then
		local fUnit = unit or parent.__unit or parent.unit
		if fUnit then
			parent.__unit = fUnit
			ElvUI_EltreumUI:ApplyGroupGradientPower(parent)
		end
		return
	end

	local name = individualPowerUnits[frameType]
	if name then
		ElvUI_EltreumUI:ApplyUnitGradientPower(unit or frameType, name, parent)
	elseif frameType == "boss" or frameType == "arena" then
		local shortName = parent.EltruismShortName
		if not shortName then
			local frameName = parent:GetName()
			if frameName then
				shortName = frameName:sub(7)
				parent.EltruismShortName = shortName
			end
		end
		if shortName then
			ElvUI_EltreumUI:ApplyUnitGradientPower(unit or parent.unit or parent.__unit, shortName, parent)
		end
	else
		if unit then
			parent.__unit = unit
		elseif not parent.__unit and parent.unit then
			parent.__unit = parent.unit
		end
		ElvUI_EltreumUI:ApplyGroupGradientPower(parent)
	end
end

--apply gradient power to visible header children
local function ApplyPowerToChildren(forced, ...)
	for i = 1, select("#", ...) do
		local frame = select(i, ...)
		if frame and frame.Power and (frame.__unit or frame.unit) and (frame:IsShown() or frame.Power:IsShown() or forced) then
			ElvUI_EltreumUI:ApplyGroupGradientPower(frame)
		end
	end
end

--Gradient Power Colors
function ElvUI_EltreumUI:GradientPower(unit)
	if ElvUI_EltreumUI:EncounterCheck() then return end
	local forced = false
	local UFdb = E.db.unitframe
	local colorDB = UFdb.colors
	local transparent = colorDB.transparentPower

	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablepower and E.db.ElvUI_EltreumUI.unitframes.UFmodifications then
		ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Player")
		ElvUI_EltreumUI:ApplyUnitGradientPower("target", "Target")
		ElvUI_EltreumUI:ApplyUnitGradientPower("pet", "Pet")
		if ElvUI_EltreumUI:IsThisASafeSecret(nil,nil,true) then
			ElvUI_EltreumUI:ApplyUnitGradientPower("targettarget", "TargetTarget")
			ElvUI_EltreumUI:ApplyUnitGradientPower("targettargettarget", "TargetTargetTarget")
		end
		if not E.Classic then
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss1", "Boss1")
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss2", "Boss2")
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss3", "Boss3")
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss4", "Boss4")
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss5", "Boss5")
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss6", "Boss6")
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss7", "Boss7")
			ElvUI_EltreumUI:ApplyUnitGradientPower("boss8", "Boss8")
			ElvUI_EltreumUI:ApplyUnitGradientPower("focus", "Focus")
			if ElvUI_EltreumUI:IsThisASafeSecret(nil,nil,true) then
				ElvUI_EltreumUI:ApplyUnitGradientPower("focustarget", "FocusTarget")
			end
			ElvUI_EltreumUI:ApplyUnitGradientPower("arena1", "Arena1")
			ElvUI_EltreumUI:ApplyUnitGradientPower("arena2", "Arena2")
			ElvUI_EltreumUI:ApplyUnitGradientPower("arena3", "Arena3")
			ElvUI_EltreumUI:ApplyUnitGradientPower("arena4", "Arena4")
			ElvUI_EltreumUI:ApplyUnitGradientPower("arena5", "Arena5")
		end

		if unit == "testunit" then
			forced = true
		end

		if forced then
			if not E.Classic then
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss1")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss2")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss3")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss4")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss5")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss6")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss7")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Boss8")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Focus")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "FocusTarget")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Arena1")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Arena2")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Arena3")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Arena4")
				ElvUI_EltreumUI:ApplyUnitGradientPower("player", "Arena5")
			end
		end

		--group/raid unitframes
		if IsInGroup() or UnitInParty("player") or UnitInRaid("player") or forced then
			if _G["ElvUF_Party"] and (_G["ElvUF_Party"]:IsVisible() or _G["ElvUF_Party"]:IsShown()) and UFdb.units.party.power and UFdb.units.party.power.enable then
				local party = _G["ElvUF_PartyGroup1"]
				if party then
					ApplyPowerToChildren(forced, party:GetChildren())
				end
				if UFdb.units.party.petsGroup and UFdb.units.party.petsGroup.enable then
					if _G["ElvUF_PartyGroup1UnitButton1Pet"] and (_G["ElvUF_PartyGroup1UnitButton1Pet"]:IsVisible() or _G["ElvUF_PartyGroup1UnitButton1Pet"]:IsShown()) then
						for i = 1, 5 do
							local partypetbutton = _G["ElvUF_PartyGroup1UnitButton"..i.."Pet"]
							if partypetbutton and partypetbutton.Power and (partypetbutton.__unit or partypetbutton.unit) and (partypetbutton:IsShown() or partypetbutton.Power:IsShown() or forced) then
								ElvUI_EltreumUI:ApplyGroupGradientPower(partypetbutton)
							end
						end
					end
				end
			end
			for raidNum = 1, 3 do
				local raid = _G["ElvUF_Raid"..raidNum]
				if raid and (raid:IsVisible() or raid:IsShown()) and UFdb.units["raid"..raidNum].power and UFdb.units["raid"..raidNum].power.enable then
					for i = 1, 8 do
						local group = _G["ElvUF_Raid"..raidNum.."Group"..i]
						if group then
							ApplyPowerToChildren(forced, group:GetChildren())
						end
					end
				end
			end
		end

		--gradient additional power, transparent other frames if power tranparency is enabled
		if _G["ElvUF_Player_ClassBar"] then
			local bA = _G["ElvUF_Player_ClassBar"]:GetAlpha()
			if transparent and ElvUI_EltreumUI:IsThisASafeSecret(bA, true) and bA ~= E.db.general.backdropfadecolor.a then
				_G["ElvUF_Player_ClassBar"]:SetAlpha(E.db.general.backdropfadecolor.a)
			end
		end
		if _G["ElvUF_Player_Runes"] then
			local bA = _G["ElvUF_Player_Runes"]:GetAlpha()
			if transparent and ElvUI_EltreumUI:IsThisASafeSecret(bA, true) and bA ~= E.db.general.backdropfadecolor.a then
				_G["ElvUF_Player_Runes"]:SetAlpha(E.db.general.backdropfadecolor.a)
			end
		end
		if _G["ElvUF_Player_Stagger"] then
			local bA = _G["ElvUF_Player_Stagger"]:GetAlpha()
			if transparent and ElvUI_EltreumUI:IsThisASafeSecret(bA, true) and bA ~= E.db.general.backdropfadecolor.a then
				_G["ElvUF_Player_Stagger"]:SetAlpha(E.db.general.backdropfadecolor.a)
			end
		end
		if _G["ElvUF_Player"] and _G["ElvUF_Player"].Totems then
			local bA = _G["ElvUF_Player"].Totems:GetAlpha()
			if transparent and ElvUI_EltreumUI:IsThisASafeSecret(bA, true) and bA ~= E.db.general.backdropfadecolor.a then
				_G["ElvUF_Player"].Totems:SetAlpha(E.db.general.backdropfadecolor.a)
			end
		end
		if _G["ElvUF_Player_AdditionalPowerBar"] then
			if transparent then --make additional power follow power transparency
				local bA1 = _G["ElvUF_Player_AdditionalPowerBar"]:GetAlpha()
				if ElvUI_EltreumUI:IsThisASafeSecret(bA1, true) and bA1 ~= E.db.general.backdropfadecolor.a then
					_G["ElvUF_Player_AdditionalPowerBar"]:SetAlpha(E.db.general.backdropfadecolor.a)
				end
				local bA2 = _G["ElvUF_Player_AdditionalPowerBar"].ClipFrame:GetAlpha()
				if ElvUI_EltreumUI:IsThisASafeSecret(bA2, true) and bA2 ~= E.db.general.backdropfadecolor.a then
					_G["ElvUF_Player_AdditionalPowerBar"].ClipFrame:SetAlpha(E.db.general.backdropfadecolor.a)
				end
			end
			if E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and not _G["ElvUF_Player_AdditionalPowerBar"].isHooked then
					hooksecurefunc(_G["ElvUF_Player_AdditionalPowerBar"], "SetStatusBarColor", function(_,r,g,b) --i knew the vertex thing from details could be useful
						if not (E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications) then return end
						if not (r and g and b and E:NotSecretValue(r) and E:NotSecretValue(g) and E:NotSecretValue(b)) then return end
						fallbackMin:SetRGBA(E:Clamp(r - 0.4, 0, 1), E:Clamp(g - 0.4, 0, 1), E:Clamp(b - 0.4, 0, 1), 1)
						fallbackMax:SetRGBA(E:Clamp(r, 0, 1), E:Clamp(g, 0, 1), E:Clamp(b, 0, 1), 1)
						_G["ElvUF_Player_AdditionalPowerBar"]:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientationpower, fallbackMin, fallbackMax)
						if E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate then
							local bgA = _G["ElvUF_Player_AdditionalPowerBar"].bg:GetAlpha()
							if ElvUI_EltreumUI:IsThisASafeSecret(bgA, true) and bgA ~= E.db.general.backdropfadecolor.a then
								_G["ElvUF_Player_AdditionalPowerBar"].bg:SetAlpha(E.db.general.backdropfadecolor.a)
							end
						end
					end)
				_G["ElvUF_Player_AdditionalPowerBar"].isHooked = true
			end
		end
	end
end
function ElvUI_EltreumUI:UF_PostUpdatePowerColor(powerBar, unit)
	if powerBar then
		PowerBar_PostUpdatePowerColor(powerBar, unit)
	end
end
ElvUI_EltreumUI:SecureHook(UF, "PostUpdatePowerColor", "UF_PostUpdatePowerColor")

function ElvUI_EltreumUI:Configure_Power(_, frame)
	if frame and frame.Power then
		frame.Power.EltruismTextureVersion = nil
		PowerBar_PostUpdatePowerColor(frame.Power, frame.__unit or frame.unit)
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Configure_Power", "Configure_Power")

--gradient stagger because its special
function ElvUI_EltreumUI:GradientStagger()
	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications then
		if _G["ElvUF_Player_Stagger"] and not _G["ElvUF_Player_Stagger"].EltruismHook then
			hooksecurefunc(_G["ElvUF_Player_Stagger"], "SetStatusBarColor", function(stagger,r,g,b)
				if not (E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications) then return end
				if not (r and g and b and E:NotSecretValue(r) and E:NotSecretValue(g) and E:NotSecretValue(b)) then return end
				fallbackMin:SetRGBA(E:Clamp(r - 0.5, 0, 1), E:Clamp(g - 0.5, 0, 1), E:Clamp(b - 0.5, 0, 1), 1)
				fallbackMax:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), 1)
				stagger:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientationpower, fallbackMin, fallbackMax)
			end)
			_G["ElvUF_Player_Stagger"].EltruismHook = true
		end
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Construct_Stagger", "GradientStagger")

--gradient eclipse, also special
function ElvUI_EltreumUI:GradientEclipse()
	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications then
		if _G["ElvUF_Player_EclipsePowerBar"] then
			local UFdb = E.db.unitframe
			local colorDB = UFdb.colors
			if colorDB.transparentPower then --make eclipse follow power transparency
				local lA = _G["ElvUF_Player_EclipsePowerBar"].LunarBar:GetAlpha()
				if ElvUI_EltreumUI:IsThisASafeSecret(lA, true) and lA ~= E.db.general.backdropfadecolor.a then
					_G["ElvUF_Player_EclipsePowerBar"].LunarBar:SetAlpha(E.db.general.backdropfadecolor.a)
				end
				local sA = _G["ElvUF_Player_EclipsePowerBar"].SolarBar:GetAlpha()
				if ElvUI_EltreumUI:IsThisASafeSecret(sA, true) and sA ~= E.db.general.backdropfadecolor.a then
					_G["ElvUF_Player_EclipsePowerBar"].SolarBar:SetAlpha(E.db.general.backdropfadecolor.a)
				end
			end
			if E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and not _G["ElvUF_Player_EclipsePowerBar"].isHooked then
				hooksecurefunc(_G["ElvUF_Player_EclipsePowerBar"].LunarBar, "SetStatusBarColor", function(_,r,g,b) --i knew the vertex thing from details could be useful
					if not (E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications) then return end
					if not (r and g and b and E:NotSecretValue(r) and E:NotSecretValue(g) and E:NotSecretValue(b)) then return end
					fallbackMin:SetRGBA(E:Clamp(r - 0.4, 0, 1), E:Clamp(g - 0.4, 0, 1), E:Clamp(b - 0.4, 0, 1), 1)
					fallbackMax:SetRGBA(E:Clamp(r, 0, 1), E:Clamp(g, 0, 1), E:Clamp(b, 0, 1), 1)
					_G["ElvUF_Player_EclipsePowerBar"].LunarBar:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientationpower, fallbackMin, fallbackMax)
				end)
				hooksecurefunc(_G["ElvUF_Player_EclipsePowerBar"].SolarBar, "SetStatusBarColor", function(_,r,g,b) --i knew the vertex thing from details could be useful
					if not (E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar and E.db.ElvUI_EltreumUI.unitframes.UFmodifications) then return end
					if not (r and g and b and E:NotSecretValue(r) and E:NotSecretValue(g) and E:NotSecretValue(b)) then return end
					fallbackMin:SetRGBA(E:Clamp(r, 0, 1), E:Clamp(g, 0, 1), E:Clamp(b, 0, 1), 1)
					fallbackMax:SetRGBA(E:Clamp(r - 0.4, 0, 1), E:Clamp(g - 0.4, 0, 1), E:Clamp(b - 0.4, 0, 1), 1)
					_G["ElvUF_Player_EclipsePowerBar"].SolarBar:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientationpower, fallbackMin, fallbackMax)
				end)
				_G["ElvUF_Player_EclipsePowerBar"].isHooked = true
			end
			_G["ElvUF_Player_EclipsePowerBar"].Arrow:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\ArrowEltruism.tga")
		end
	end
end
if E.Mists then --this is only cata onwards
	ElvUI_EltreumUI:SecureHook(UF, "Construct_DruidEclipseBar", "GradientEclipse")
end

--make power pred use the same texture too
function ElvUI_EltreumUI:Configure_PowerPrediction(_, frame)
	local pred = frame and frame.PowerPrediction
	if not pred then return end
	if pred.mainBar then
		pred.mainBar:SetStatusBarTexture(E.LSM:Fetch("statusbar", E.db.unitframe.statusbar))
	end
	local altBar = pred.altBar
	if altBar then
		altBar:SetStatusBarTexture(E.LSM:Fetch("statusbar", E.db.unitframe.statusbar))
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Configure_PowerPrediction", "Configure_PowerPrediction")
