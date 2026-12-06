local E = unpack(ElvUI)
local NP = E:GetModule('NamePlates')
local _G = _G
local pairs = _G.pairs
local CreateFrame = _G.CreateFrame

local S = ElvUI_EltreumUI.ShadowHelpers
local AddShadow = S.AddShadow
local HideShadow = S.HideShadow

--benik's version
local bordercolor = E.myClassColor
local npBorderBackdrop = { edgeFile = nil, edgeSize = nil }
local targetClassPowerNames = {
	"ElvNP_TargetClassPowerClassPower",
	"ElvNP_TargetClassPowerRunes",
	"ElvNP_TargetClassPowerStagger",
	"EltruismPowerBar",
}
local targetClassPowerShadowed = false

local function HideNameplateShadows(nameplate)
	if nameplate.Health then HideShadow(nameplate.Health.backdrop) end
	if nameplate.Power then HideShadow(nameplate.Power.backdrop) end
	if nameplate.Castbar then
		HideShadow(nameplate.Castbar.backdrop)
		HideShadow(nameplate.Castbar.Button)
	end
	if nameplate.Portrait then HideShadow(nameplate.Portrait.backdrop) end
end

local function UpdateTargetClassPowerShadows(len, shadowDB, bordersDB)
	local active = shadowDB.enable and shadowDB.nppower and not bordersDB.universalborders and not shadowDB.universalshadows and not (bordersDB.borders and (bordersDB.nameplateborders or bordersDB.nameplatecastborders))
	for i = 1, #targetClassPowerNames do
		if active then
			AddShadow(_G[targetClassPowerNames[i]], len, shadowDB)
		else
			HideShadow(_G[targetClassPowerNames[i]])
		end
	end
	targetClassPowerShadowed = active and true or false
end

--apply cached nameplate border settings
local function ApplyNameplateBorderFrame(border, anchor, bordertexture, edgeSize, sizeX, sizeY, r, g, b, a)
	if not border.EltruismBackdropSet or border.EltruismTexture ~= bordertexture or border.EltruismEdgeSize ~= edgeSize then
		npBorderBackdrop.edgeFile = bordertexture
		npBorderBackdrop.edgeSize = edgeSize
		border:SetBackdrop(npBorderBackdrop)
		border.EltruismBackdropSet = true
		border.EltruismTexture = bordertexture
		border.EltruismEdgeSize = edgeSize
	end
	if border.EltruismR ~= r or border.EltruismG ~= g or border.EltruismB ~= b or border.EltruismA ~= a then
		border:SetBackdropBorderColor(r, g, b, a)
		border.EltruismR = r
		border.EltruismG = g
		border.EltruismB = b
		border.EltruismA = a
	end
	local level = anchor:GetFrameLevel() + 1
	if border.EltruismLevel ~= level then
		border:SetFrameLevel(level)
		border.EltruismLevel = level
	end
	local anchorStrata = anchor:GetFrameStrata()
	local strata = E:NotSecretValue(anchorStrata) and anchorStrata or "MEDIUM"
	if border.EltruismStrata ~= strata then
		border:SetFrameStrata(strata)
		border.EltruismStrata = strata
	end
	if not border.EltruismPositioned or border.EltruismSizeX ~= sizeX or border.EltruismSizeY ~= sizeY then
		border:ClearAllPoints()
		border:SetPoint("CENTER", anchor, "CENTER", 0, 0)
		border:SetOutside(anchor, sizeX, sizeY)
		border.EltruismPositioned = true
		border.EltruismSizeX = sizeX
		border.EltruismSizeY = sizeY
	end
end

function ElvUI_EltreumUI:NameplateShadowsAndBorders(nameplate)
	if not nameplate then return end
	if not E.private.nameplates.enable then return end

	local eltreumDB = E.db.ElvUI_EltreumUI
	local bordersDB = eltreumDB.borders
	local shadowDB = eltreumDB.skins.shadow

	if bordersDB.borders and (bordersDB.nameplateborders or bordersDB.nameplatecastborders) then
		HideNameplateShadows(nameplate)
		local bordertexture
		if bordersDB.classcolor and nameplate.__unit then
			local _, className = _G.UnitClass(nameplate.__unit)
			local isPlayer = _G.UnitIsPlayer(nameplate.__unit) or (E.Retail and _G.UnitInPartyIsAI(nameplate.__unit))
			if not E:NotSecretValue(className) then --secret class so do something else
				className = E.myclass
			end
			if isPlayer then
				bordercolor = ElvUI_EltreumUI:GetClassColorsRGB(className)
			else
				local targettype
				if ElvUI_EltreumUI.GetNameplateTargetType then
					targettype = ElvUI_EltreumUI:GetNameplateTargetType(nameplate, nameplate.__unit)
				else
					local reaction = _G.UnitReaction(nameplate.__unit, "player")
					if reaction and reaction >= 5 then
						targettype = "NPCFRIENDLY"
					elseif reaction and reaction == 4 then
						targettype = "NPCNEUTRAL"
					elseif reaction and reaction == 3 then
						targettype = "NPCUNFRIENDLY"
					elseif reaction and reaction <= 2 then
						targettype = "NPCHOSTILE"
					end
				end
				bordercolor = ElvUI_EltreumUI:GetClassColorsRGB(targettype)
			end
		end

		if bordersDB.texture then
			bordertexture = E.LSM:Fetch("border", bordersDB.texture)
			if bordertexture == nil then --the border was not found so apply the default
				bordertexture = E.LSM:Fetch("border", "Eltreum-Border-1")
				bordersDB.texture = "Eltreum-Border-1"
			end
		end

		local r, g, b
		if bordersDB.classcolor then
			if bordercolor.r then
				r, g, b = bordercolor.r, bordercolor.g, bordercolor.b
			else --fallback because color failed
				r, g, b = 1, 1, 1
			end
		else
			r, g, b = bordersDB.bordercolors.r, bordersDB.bordercolors.g, bordersDB.bordercolors.b
		end

		if bordersDB.nameplateborders and nameplate.Health then
			if not nameplate.Health.EltruismNameplateBorder then
				nameplate.Health.EltruismNameplateBorder = CreateFrame("Frame", nil, nameplate.Health, _G.BackdropTemplateMixin and "BackdropTemplate")
			end
			ApplyNameplateBorderFrame(nameplate.Health.EltruismNameplateBorder, nameplate.Health, bordertexture, bordersDB.nameplatesize, bordersDB.nameplatesizex, bordersDB.nameplatesizey, r, g, b, 1)

			if bordersDB.universalborders then
				if nameplate.backdrop and nameplate.backdrop.eltruismuniversalborders then
					nameplate.backdrop.eltruismuniversalborders:Kill()
					nameplate.backdrop.eltruismuniversalborders = nil
				end
				if nameplate.Health.backdrop and nameplate.Health.backdrop.eltruismuniversalborders then
					nameplate.Health.backdrop.eltruismuniversalborders:Kill()
					nameplate.Health.backdrop.eltruismuniversalborders = nil
				end
			end
		end
		if bordersDB.nameplatecastborders and nameplate.Castbar then
			if not nameplate.Castbar.EltruismNameplateBorder then
				nameplate.Castbar.EltruismNameplateBorder = CreateFrame("Frame", nil, nameplate.Castbar, _G.BackdropTemplateMixin and "BackdropTemplate")
			end
			ApplyNameplateBorderFrame(nameplate.Castbar.EltruismNameplateBorder, nameplate.Castbar, bordertexture, bordersDB.nameplatecastsize, bordersDB.nameplatecastsizex, bordersDB.nameplatecastsizey, r, g, b, 1)

			if bordersDB.universalborders then
				if nameplate.Castbar.backdrop and nameplate.Castbar.backdrop.eltruismuniversalborders then
					nameplate.Castbar.backdrop.eltruismuniversalborders:Kill()
					nameplate.Castbar.backdrop.eltruismuniversalborders = nil
				end
			end
		end
	elseif shadowDB.enable and not bordersDB.universalborders and not shadowDB.universalshadows then
		local len = shadowDB.length
		if shadowDB.nameplates and nameplate.Health then
			AddShadow(nameplate.Health.backdrop, len, shadowDB, true)
		elseif nameplate.Health then
			HideShadow(nameplate.Health.backdrop)
		end

		if shadowDB.nppower then
			if nameplate.Power then
				AddShadow(nameplate.Power.backdrop, len, shadowDB)
			end
			if not targetClassPowerShadowed then
				for i = 1, #targetClassPowerNames do
					AddShadow(_G[targetClassPowerNames[i]], len, shadowDB)
				end
				targetClassPowerShadowed = true
			end
		elseif nameplate.Power then
			HideShadow(nameplate.Power.backdrop)
		end

		if shadowDB.npcastbar and nameplate.Castbar then
			AddShadow(nameplate.Castbar.backdrop, len, shadowDB, true)
			AddShadow(nameplate.Castbar.Button, len, shadowDB, true)
		elseif nameplate.Castbar then
			HideShadow(nameplate.Castbar.backdrop)
			HideShadow(nameplate.Castbar.Button)
		end

		if shadowDB.npportraits and nameplate.Portrait then
			AddShadow(nameplate.Portrait.backdrop, len, shadowDB, true)
		elseif nameplate.Portrait then
			HideShadow(nameplate.Portrait.backdrop)
		end
	else
		HideNameplateShadows(nameplate)
	end
end

function S.UpdateNameplateShadows(len, shadowDB, bordersDB)
	if E.private.nameplates.enable then
		for plate in pairs(NP.Plates) do
			ElvUI_EltreumUI:NameplateShadowsAndBorders(plate)
		end
		UpdateTargetClassPowerShadows(len, shadowDB, bordersDB)
	end
end
