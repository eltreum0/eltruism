local E = unpack(ElvUI)
local _G = _G
local pairs = _G.pairs
local CreateFrame = _G.CreateFrame
local BackdropTemplateMixin = _G.BackdropTemplateMixin
local setmetatable = _G.setmetatable
local GetClassColor = _G.C_ClassColor and _G.C_ClassColor.GetClassColor or _G.GetClassColor

local B = {}
ElvUI_EltreumUI.BorderHelpers = B

B.classcolorreaction = {
	["WARRIOR"] = { r = 0.77646887302399, g = 0.60784178972244, b = 0.4274500310421 },
	["PALADIN"] = { r = 0.95686066150665, g = 0.54901838302612, b = 0.72941017150879 },
	["HUNTER"] = { r = 0.66666519641876, g = 0.82744914293289, b = 0.44705784320831 },
	["ROGUE"] = { r = 0.99999779462814, g = 0.95686066150665, b = 0.40784224867821 },
	["PRIEST"] = { r = 0.99999779462814, g = 0.99999779462814, b = 0.99999779462814 },
	["DEATHKNIGHT"] = { r = 0.76862573623657, g = 0.11764679849148, b = 0.2274504750967 },
	["SHAMAN"] = { r = 0, g = 0.4392147064209, b = 0.86666476726532 },
	["MAGE"] = { r = 0.24705828726292, g = 0.78039044141769, b = 0.92156660556793 },
	["WARLOCK"] = { r = 0.52941060066223, g = 0.53333216905594, b = 0.93333131074905 },
	["MONK"] = { r = 0, g = 0.99999779462814, b = 0.59607714414597 },
	["DRUID"] = { r = 0.99999779462814, g = 0.48627343773842, b = 0.039215601980686 },
	["DEMONHUNTER"] = { r = 0.63921427726746, g = 0.1882348805666, b = 0.78823357820511 },
	["EVOKER"] = { r = 0.19607843137255, g = 0.46666666666667, b = 0.53725490196078 },
	["NPCFRIENDLY"] = { r = 0.2, g = 1, b = 0.2 },
	["NPCNEUTRAL"] = { r = 0.89, g = 0.89, b = 0 },
	["NPCUNFRIENDLY"] = { r = 0.94, g = 0.37, b = 0 },
	["NPCHOSTILE"] = { r = 0.8, g = 0, b = 0 },
	["DEBUG"] = { r = 1, g = 0, b = 0 },
}

B.PowerReadjust = {
	["offset"] = true,
	["spaced"] = true,
}

B.classcolor = E.myClassColor
B.bordertexture = nil

local classColorTable1 = {}
local classColorTable4A = {}
local classColorTable4B = {}
local customBorderColor = { r = 1, g = 1, b = 1 }

local trackedBorders = setmetatable({}, { __mode = "k" })
local sharedBackdrop = { edgeFile = nil, edgeSize = nil }

function B.UpdateBorderTexture(bordersDB)
	local tex = bordersDB.texture and E.LSM:Fetch("border", bordersDB.texture)
	if not tex then --the border was not found so apply the default
		tex = E.LSM:Fetch("border", "Eltreum-Border-1")
		bordersDB.texture = "Eltreum-Border-1"
	end
	B.bordertexture = tex
	return tex
end

function B.TrackBorder(border)
	if border then
		trackedBorders[border] = true
	end
end

function B.GetOrCreateBorder(name, parent)
	local border = _G[name]
	if not border then
		border = CreateFrame("Frame", name, parent, BackdropTemplateMixin and "BackdropTemplate")
	end
	trackedBorders[border] = true
	return border
end

function B.ApplyBorderBackdrop(border, texture, edgeSize)
	if border.eltruismTexture ~= texture or border.eltruismEdgeSize ~= edgeSize then
		sharedBackdrop.edgeFile = texture
		sharedBackdrop.edgeSize = edgeSize
		border:SetBackdrop(sharedBackdrop)
		border.eltruismTexture = texture
		border.eltruismEdgeSize = edgeSize
	end
end

function B.ApplyBorderColor(border, r, g, b, a)
	a = a or 1
	if not (E:NotSecretValue(r) and E:NotSecretValue(g) and E:NotSecretValue(b) and E:NotSecretValue(a)) then
		border:SetBackdropBorderColor(r, g, b, a)
		border.eltruismR = nil
		border.eltruismG = nil
		border.eltruismB = nil
		border.eltruismA = nil
		return
	end
	if border.eltruismR ~= r or border.eltruismG ~= g or border.eltruismB ~= b or border.eltruismA ~= a then
		border:SetBackdropBorderColor(r, g, b, a)
		border.eltruismR = r
		border.eltruismG = g
		border.eltruismB = b
		border.eltruismA = a
	end
end

function B.ApplyBorderLayout(border, parent, anchor, xOff, yOff, width, height, strata, level)
	if parent and border:GetParent() ~= parent then
		border:SetParent(parent)
	end
	border:SetSize(width, height)
	border:ClearAllPoints()
	border:SetPoint("CENTER", anchor, "CENTER", xOff or 0, yOff or 0)
	if strata then
		border:SetFrameStrata(strata)
	end
	if level then
		border:SetFrameLevel(level)
	end
	border:Show()
end

function B.HideBorder(border)
	if border then
		border:Hide()
	end
end

function B.HideBorderByName(name)
	local border = _G[name]
	if border then
		border:Hide()
	end
end

function B.KillUniversalBorder(frame)
	if E.db.ElvUI_EltreumUI.borders.universalborders and frame then
		if frame.eltruismuniversalborders then
			frame.eltruismuniversalborders:Kill()
			frame.eltruismuniversalborders = nil
		end
		if frame.backdrop and frame.backdrop.eltruismuniversalborders then
			frame.backdrop.eltruismuniversalborders:Kill()
			frame.backdrop.eltruismuniversalborders = nil
		end
	end
end

function B.HideAllTrackedBorders()
	for border in pairs(trackedBorders) do
		border:Hide()
	end
	B.HideCooldownManagerBorders()
	B.HideAllAuraBorders()
	B.HideDataTextBorders()
end

function ElvUI_EltreumUI:GetClassColorsRGB(unitclass, tableType)
	--secret
	if not E:NotSecretValue(unitclass) then
		local classColor = GetClassColor(unitclass)

		if classColor then
			if tableType == 2 or tableType == 4 then
				return classColor, classColor
			elseif tableType == 3 or not tableType then
				return classColor
			end
		end

		local fallback = B.classcolorreaction["DEBUG"]
		if tableType == 1 then
			classColorTable1.r1 = fallback.r
			classColorTable1.g1 = fallback.g
			classColorTable1.b1 = fallback.b
			return classColorTable1
		elseif tableType == 2 or tableType == 4 then
			return fallback, fallback
		else
			return fallback
		end
	end

	--normal
	local c = unitclass and B.classcolorreaction[unitclass]
	if not c and unitclass then
		local blizzColor = GetClassColor(unitclass)
		if blizzColor and E:NotSecretTable(blizzColor) then
			c = blizzColor
		end
	end
	c = c or B.classcolorreaction["DEBUG"]

	if tableType then
		if tableType == 1 then
			classColorTable1.r1 = c.r
			classColorTable1.g1 = c.g
			classColorTable1.b1 = c.b
			return classColorTable1
		elseif tableType == 2 then
			return c, c
		elseif tableType == 3 then
			return c
		elseif tableType == 4 then
			local alpha = ElvUI_EltreumUI:GetCachedBackdropAlpha()
			classColorTable4A.r = c.r
			classColorTable4A.g = c.g
			classColorTable4A.b = c.b
			classColorTable4A.a = alpha
			classColorTable4B.r = c.r
			classColorTable4B.g = c.g
			classColorTable4B.b = c.b
			classColorTable4B.a = alpha
			return classColorTable4A, classColorTable4B
		end
	else
		return c
	end
end

function ElvUI_EltreumUI:GetBorderClassColors()
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if bordersDB.classcolor then
		B.classcolor = E.myClassColor
	else
		customBorderColor.r = bordersDB.bordercolors.r
		customBorderColor.g = bordersDB.bordercolors.g
		customBorderColor.b = bordersDB.bordercolors.b
		B.classcolor = customBorderColor
	end
end

function ElvUI_EltreumUI:GetBorderDB(isUnitframe, isNamePlate, auraType, bordersDB)
	bordersDB = bordersDB or E.db.ElvUI_EltreumUI.borders

	local edgeSize, strata, level, sizeX, sizeY

	if isUnitframe then
		edgeSize = bordersDB.ufaurasize
		strata = bordersDB.auraufstrata
		level = bordersDB.aurauflevel
		if auraType == "buffs" then
			sizeX = bordersDB.ufbuffsizex
			sizeY = bordersDB.ufbuffsizey
		else
			sizeX = bordersDB.ufdebuffsizex
			sizeY = bordersDB.ufdebuffsizey
		end
	elseif isNamePlate then
		edgeSize = bordersDB.npaurasize
		strata = bordersDB.auranpstrata
		level = bordersDB.auranplevel
		if auraType == "buffs" then
			sizeX = bordersDB.npbuffsizex
			sizeY = bordersDB.npbuffsizey
		else
			sizeX = bordersDB.npdebuffsizex
			sizeY = bordersDB.npdebuffsizey
		end
	else
		if auraType == "buffs" then
			sizeX = bordersDB.aurasizex
			sizeY = bordersDB.aurasizey
		else
			sizeX = bordersDB.debuffaurasizex
			sizeY = bordersDB.debuffaurasizey
		end
		edgeSize = bordersDB.aurasize
		strata = bordersDB.aurastrata
		level = bordersDB.auralevel
	end

	return edgeSize, strata, level, sizeX, sizeY
end

--Borders on frames
function ElvUI_EltreumUI:Borders()
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if not bordersDB.borders then
		B.SetupTargetBorderMonitor(bordersDB)
		return
	end

	if E.Classic and not E.db.ElvUI_EltreumUI.skins.classicblueshaman then
		B.classcolorreaction["SHAMAN"].r = 0.95686066150665
		B.classcolorreaction["SHAMAN"].g = 0.54901838302612
		B.classcolorreaction["SHAMAN"].b = 0.72941017150879
	else
		B.classcolorreaction["SHAMAN"].r = 0
		B.classcolorreaction["SHAMAN"].g = 0.4392147064209
		B.classcolorreaction["SHAMAN"].b = 0.86666476726532
	end
	ElvUI_EltreumUI:GetBorderClassColors()

	--borders not nice with transparent power
	if B.PowerReadjust[E.db.unitframe.units.player.power.width] then
		E.db.unitframe.colors.transparentPower = false
	end

	B.UpdateBorderTexture(bordersDB)
	B.UpdateUnitFrameBorders(bordersDB)
	ElvUI_EltreumUI:PartyBorders()
	ElvUI_EltreumUI:PetBorders()
	B.UpdateActionBarAndPanelBorders(bordersDB)
	ElvUI_EltreumUI:CooldownManagerBorders()
	B.SetupAuraBorderHooks(bordersDB)
	B.SetupTargetBorderMonitor(bordersDB)
end

--Function to toggle borders during install
function ElvUI_EltreumUI:ShowHideBorders(install)
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	ElvUI_EltreumUI:GetBorderClassColors()
	if install or not E.private.ElvUI_EltreumUI.install_version then
		if not bordersDB.borders then
			bordersDB.borders = true
			bordersDB.borderautoadjust = true
			ElvUI_EltreumUI:BorderAdjust()
			ElvUI_EltreumUI:Borders()
			ElvUI_EltreumUI:UpdateShadows()
			ElvUI_EltreumUI:Print("Borders Enabled")
		else
			bordersDB.borders = false
			ElvUI_EltreumUI:BorderAdjust()
			bordersDB.borderautoadjust = false
			B.HideAllTrackedBorders()
			ElvUI_EltreumUI:UpdateShadows()
			ElvUI_EltreumUI:Print("Borders Disabled")
		end
	else
		if not bordersDB.borders then
			B.HideAllTrackedBorders()
		else
			ElvUI_EltreumUI:Borders()
		end
	end
end

function ElvUI_EltreumUI:UpdateBorders()
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	ElvUI_EltreumUI:InvalidateAuraBorders()
	if not bordersDB.borders then
		B.HideAllTrackedBorders()
		B.SetupTargetBorderMonitor(bordersDB)
		return
	end

	ElvUI_EltreumUI:Borders()
	B.UpdateDataTextBorders(bordersDB)
	B.RefreshAuraBorders(bordersDB)
	ElvUI_EltreumUI:GroupBorderColorUpdate()
	ElvUI_EltreumUI:BordersTargetChanged()
end
