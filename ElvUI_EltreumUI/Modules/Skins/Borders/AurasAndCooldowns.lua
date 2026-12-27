local E = unpack(ElvUI)
local A = E:GetModule('Auras')
local UF = E:GetModule('UnitFrames')
local NP = E:GetModule('NamePlates')
local _G = _G
local pairs = _G.pairs
local select = _G.select
local strfind = _G.strfind or _G.string.find
local tostring = _G.tostring
local type = _G.type
local CreateFrame = _G.CreateFrame
local BackdropTemplateMixin = _G.BackdropTemplateMixin
local UnitExists = _G.UnitExists
local UnitReaction = _G.UnitReaction
local UnitIsPlayer = _G.UnitIsPlayer
local UnitClass = _G.UnitClass
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local hooksecurefunc = _G.hooksecurefunc
local setmetatable = _G.setmetatable
local C_Timer = _G.C_Timer
local ShouldAurasBeSecret = _G.C_Secrets and _G.C_Secrets.ShouldAurasBeSecret
local ShouldCooldownsBeSecret = _G.C_Secrets and _G.C_Secrets.ShouldCooldownsBeSecret
local GetClassColor = _G.C_ClassColor and _G.C_ClassColor.GetClassColor or _G.GetClassColor

local B = ElvUI_EltreumUI.BorderHelpers
local classcolorreaction = B.classcolorreaction
local ApplyBorderBackdrop = B.ApplyBorderBackdrop
local ApplyBorderColor = B.ApplyBorderColor
local KillUniversalBorder = B.KillUniversalBorder

local cooldownViewerNames = {
	"EssentialCooldownViewer",
	"UtilityCooldownViewer",
	"BuffIconCooldownViewer",
	"BuffBarCooldownViewer",
}
local BORDER_PIECES = { 'TopEdge', 'BottomEdge', 'LeftEdge', 'RightEdge', 'TopLeftCorner', 'TopRightCorner', 'BottomLeftCorner', 'BottomRightCorner' }
local hookedCooldownBorderViewers = {}
local cooldownManagerBorders = setmetatable({}, { __mode = "k" })
local cooldownManagerBordersPending = false
local cooldownManagerBorderEvents

local trackedAuraBorders = setmetatable({}, { __mode = "k" })
local auraBorderVersion = 1

local raidFrames = {
	["raid1"] = true,
	["raid2"] = true,
	["raid3"] = true,
	["raidpet"] = true,
}

local function IsCooldownManagerRestricted()
	return (ShouldCooldownsBeSecret and ShouldCooldownsBeSecret()) or (ShouldAurasBeSecret and ShouldAurasBeSecret())
end

local function RegisterCooldownManagerRestrictionEvent()
	if cooldownManagerBorderEvents or not (ShouldCooldownsBeSecret or ShouldAurasBeSecret) then return end
	cooldownManagerBorderEvents = CreateFrame("Frame")
	cooldownManagerBorderEvents:RegisterEvent("ADDON_RESTRICTION_STATE_CHANGED")
	cooldownManagerBorderEvents:SetScript("OnEvent", function()
		if not cooldownManagerBordersPending or IsCooldownManagerRestricted() then return end
		cooldownManagerBordersPending = false
		--delay one tick so ElvUI's CooldownManager restriction handler creates backdrops first
		C_Timer.After(0, function()
			if IsCooldownManagerRestricted() then
				cooldownManagerBordersPending = true
				return
			end
			ElvUI_EltreumUI:CooldownManagerBorders()
		end)
	end)
end

local function FindBackdropRegion(...)
	for i = 1, select("#", ...) do
		local region = select(i, ...)
		if region and region.backdrop then
			return region.backdrop
		end
	end
end

local function GetCooldownBarBackdrop(bar)
	if bar.BarBG and bar.BarBG.backdrop then
		return bar.BarBG.backdrop
	end
	return FindBackdropRegion(bar:GetRegions())
end

local function ApplyCooldownManagerBorderTarget(backdrop, levelAnchor, bordersDB, tex, edgeSize, sizeX, sizeY, r, g, b)
	if not backdrop then return end
	local border = backdrop.EltruismCDMBorder
	if not (bordersDB.borders and bordersDB.cooldownmanager) then
		if border then
			border:Hide()
		end
		return
	end

	if not border then
		border = CreateFrame("Frame", nil, backdrop, BackdropTemplateMixin and "BackdropTemplate")
		border:EnableMouse(false)
		backdrop.EltruismCDMBorder = border
		cooldownManagerBorders[border] = true
		backdrop.EltruismRegularBorder = true
	end

	ApplyBorderBackdrop(border, tex, edgeSize)
	ApplyBorderColor(border, r, g, b, 1)

	if not border.eltruismPositioned or border.eltruismSizeX ~= sizeX or border.eltruismSizeY ~= sizeY then
		border:ClearAllPoints()
		border:SetOutside(backdrop, sizeX, sizeY)
		border.eltruismPositioned = true
		border.eltruismSizeX = sizeX
		border.eltruismSizeY = sizeY
	end

	local anchorStrata = levelAnchor:GetFrameStrata()
	local strata = E:NotSecretValue(anchorStrata) and anchorStrata or "MEDIUM"
	if border.eltruismStrata ~= strata then
		border:SetFrameStrata(strata)
		border.eltruismStrata = strata
	end

	local level = levelAnchor:GetFrameLevel() + 1
	if border.eltruismLevel ~= level then
		border:SetFrameLevel(level)
		border.eltruismLevel = level
	end

	border:Show()

	if backdrop.shadow then
		backdrop.shadow:Hide()
	end
	KillUniversalBorder(backdrop)
end

local function UpdateCooldownManagerItemBorder(frame)
	if not frame then return end
	if not (E.Modern and E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager) then return end
	if IsCooldownManagerRestricted() then
		cooldownManagerBordersPending = true
		return
	end

	local bordersDB = E.db.ElvUI_EltreumUI.borders
	local tex = B.bordertexture or B.UpdateBorderTexture(bordersDB)
	local edgeSize = bordersDB.cooldownmanagersize
	local sizeX = bordersDB.cooldownmanagersizex
	local sizeY = bordersDB.cooldownmanagersizey
	local c = B.classcolor
	local r, g, b = c.r, c.g, c.b

	if frame.Bar then
		if frame.Icon and frame.Icon.Icon and frame.Icon.Icon.backdrop then
			ApplyCooldownManagerBorderTarget(frame.Icon.Icon.backdrop, frame.Icon, bordersDB, tex, edgeSize, sizeX, sizeY, r, g, b)
		end
		local barBackdrop = GetCooldownBarBackdrop(frame.Bar)
		if barBackdrop then
			ApplyCooldownManagerBorderTarget(barBackdrop, frame.Bar, bordersDB, tex, edgeSize, sizeX, sizeY, r, g, b)
		end
	elseif frame.Icon and frame.Icon.backdrop then
		ApplyCooldownManagerBorderTarget(frame.Icon.backdrop, frame, bordersDB, tex, edgeSize, sizeX, sizeY, r, g, b)
	end
end

function ElvUI_EltreumUI:CooldownManagerBorders()
	if not (E.Modern and E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager) then return end
	RegisterCooldownManagerRestrictionEvent()
	local isRestricted = IsCooldownManagerRestricted()
	local cdmEnabled = E.db.ElvUI_EltreumUI.borders.cooldownmanager
	for i = 1, #cooldownViewerNames do
		local viewer = _G[cooldownViewerNames[i]]
		if viewer and viewer.itemFramePool then
			if cdmEnabled and not hookedCooldownBorderViewers[viewer] then
				hooksecurefunc(viewer, "OnAcquireItemFrame", function(_, itemFrame)
					UpdateCooldownManagerItemBorder(itemFrame)
				end)
				hookedCooldownBorderViewers[viewer] = true
			end
			if isRestricted then
				cooldownManagerBordersPending = true
			else
				for frame in viewer.itemFramePool:EnumerateActive() do
					UpdateCooldownManagerItemBorder(frame)
				end
			end
		end
	end
end

function B.HideCooldownManagerBorders()
	for border in pairs(cooldownManagerBorders) do
		border:Hide()
	end
end

function B.SetupAuraBorderHooks(bordersDB)
	if bordersDB.auraborder or bordersDB.auraborderuf or bordersDB.aurabordernp then
		if not ElvUI_EltreumUI:IsHooked(A, 'UpdateAura') then
			ElvUI_EltreumUI:SecureHook(A, 'UpdateAura', 'AuraBordersColorDebuff') --debuff colors update
		end
		if not E.Modern and not ElvUI_EltreumUI:IsHooked(UF, 'PostUpdateAura') and (bordersDB.auraborderuf or bordersDB.aurabordernp) then
			ElvUI_EltreumUI:SecureHook(UF, 'PostUpdateAura', 'PostUpdateAura')
		end
	end
end

local function SetAuraBorderShown(auraborder, shown)
	if auraborder and auraborder.eltruismShown ~= shown then
		if shown then
			auraborder:Show()
		else
			auraborder:Hide()
		end
		auraborder.eltruismShown = shown
	end
end

local function IsAuraBorderKindEnabled(auraborder, bordersDB)
	if not bordersDB.borders then return false end
	local kind = auraborder.eltruismAuraKind
	if kind == "np" then
		return bordersDB.aurabordernp
	elseif kind == "uf" then
		if bordersDB.disableRaidAuraBorder and auraborder.eltruismIsRaidUF then
			return false
		end
		return bordersDB.auraborderuf
	elseif kind == "aura" then
		return bordersDB.auraborder and E.private.auras.enable
	end
	return false
end

function ElvUI_EltreumUI:UpdateAuraBorder(container, button)
	if not button or not container then return end
	if button.isAuraBar or container.isAuraBar then return end

	local bordersDB = E.db.ElvUI_EltreumUI.borders
	local auraborder = button.EltruismAuraBorder
	if not auraborder and not E.Modern then
		local btnName = button.GetName and button:GetName()
		if btnName then auraborder = _G["EltruismAuraBorder"..btnName] end
		if auraborder then
			button.EltruismAuraBorder = auraborder
			trackedAuraBorders[auraborder] = true
		end
	end

	if not bordersDB.borders then
		SetAuraBorderShown(auraborder, false)
		return
	end

	local isNP, isUF, isGeneral, ufType
	local cachedKind = container.EltruismAuraKind
	if cachedKind and not button.isNameplate and not button.isUnitframe then
		isNP = cachedKind == "np"
		isUF = cachedKind == "uf"
		isGeneral = cachedKind == "aura"
		ufType = container.EltruismUFType
	else
		isNP = container.isNameplate or button.isNameplate or (NP.AuraContainersCreated and NP.AuraContainersCreated[container])
		isUF = false
		if not isNP then --likely UF
			ufType = container.unitframeType or (container.parent and container.parent.unitframeType)
			if not ufType and container.GetParent then
				local parentFrame = container:GetParent()
				if parentFrame then
					ufType = parentFrame.unitframeType
				end
			end
			if ufType == "nameplate" then
				isNP = true
			else
				isUF = container.isUnitframe or button.isUnitframe or (ufType and true) or false
			end
		end
		isGeneral = not isUF and not isNP -- Minimap Auras
		if not button.isNameplate and not button.isUnitframe then
			container.EltruismAuraKind = isNP and "np" or (isUF and "uf" or "aura")
			container.EltruismUFType = ufType
		end
	end
	local shouldEnable = false

	if isGeneral then
		shouldEnable = bordersDB.auraborder and E.private.auras.enable
	elseif isNP then
		shouldEnable = bordersDB.aurabordernp
	elseif isUF then
		if bordersDB.disableRaidAuraBorder and ufType and raidFrames[ufType] then
			shouldEnable = false
		else
			shouldEnable = bordersDB.auraborderuf
		end
	end

	if not shouldEnable then
		SetAuraBorderShown(auraborder, false)
		return
	end

	local isDebuff = false
	if button.isDebuff ~= nil then
		isDebuff = button.isDebuff
	elseif button.filter then
		isDebuff = (strfind(button.filter, "HARMFUL") ~= nil)
	elseif container.auraType == "debuffs" or button.auraType == "debuffs" then
		isDebuff = true
	end

	local auraType = isDebuff and "debuffs" or "buffs"
	local kind = isNP and "np" or (isUF and "uf" or "aura")

	--in 12.1.5 throws this when swapping profiles, but not on PEW or aura created (even in combat)
	--Blizzard_SharedXML/Backdrop.lua:226: attempt to perform arithmetic on local 'width' (a secret number value, while execution tainted by 'ElvUI_EltreumUI')
	if not auraborder then
		if E.Modern then
			auraborder = CreateFrame("Frame", nil, button, BackdropTemplateMixin and "BackdropTemplate")
		else
			local btnName = button.GetName and button:GetName()
			auraborder = CreateFrame("Frame", "EltruismAuraBorder"..(btnName or tostring(button)), button, BackdropTemplateMixin and "BackdropTemplate")
		end
		button.EltruismAuraBorder = auraborder
		auraborder:SetPoint("CENTER", button, "CENTER", 0, 0)
		trackedAuraBorders[auraborder] = true
	end

	SetAuraBorderShown(auraborder, true)

	if auraborder.EltruismBorderVersion ~= auraBorderVersion or auraborder.eltruismAuraType ~= auraType or auraborder.eltruismAuraKind ~= kind then
		local edgeSize, strata, level, sizeX, sizeY = ElvUI_EltreumUI:GetBorderDB(isUF, isNP, auraType, bordersDB)
		local tex = B.bordertexture or B.UpdateBorderTexture(bordersDB)

		auraborder.eltruismAuraKind = kind
		auraborder.eltruismAuraType = auraType
		auraborder.eltruismIsRaidUF = (isUF and ufType and raidFrames[ufType]) and true or false
		auraborder.EltruismBorderVersion = auraBorderVersion

		if auraborder.eltruismSizeX ~= sizeX or auraborder.eltruismSizeY ~= sizeY then
			auraborder:SetSize(sizeX, sizeY)
			auraborder.eltruismSizeX = sizeX
			auraborder.eltruismSizeY = sizeY
		end
		ApplyBorderBackdrop(auraborder, tex, edgeSize)
		if auraborder.eltruismStrata ~= strata then
			auraborder:SetFrameStrata(strata)
			auraborder.eltruismStrata = strata
		end
		if auraborder.eltruismLevel ~= level then
			auraborder:SetFrameLevel(level)
			auraborder.eltruismLevel = level
		end

		if bordersDB.universalborders and button.eltruismuniversalborders then
			button.eltruismuniversalborders:Kill()
			button.eltruismuniversalborders = nil
		end

		local count = (button.textFrame and button.textFrame.count) or button.Count or button.count
		if count and count.GetParent then
			local countParent = count:GetParent()
			if countParent then
				if countParent.eltruismStrata ~= strata then
					countParent:SetFrameStrata(strata)
					countParent.eltruismStrata = strata
				end
				local countLevel = level + 1
				if countParent.eltruismLevel ~= countLevel then
					countParent:SetFrameLevel(countLevel)
					countParent.eltruismLevel = countLevel
				end
			end
		end
	end

	local c = B.classcolor
	local r, g, b, a = 0.8, 0, 0, 1
	local useDispelTex = E.Modern and auraType == "debuffs" and button.AddDispelTypeTexture and E.AuraDispel and container.colorByType
	if auraType == "debuffs" then
		local debuffColors = E.db.general.debuffColors
		local debuffType = (button.aura and button.aura.dispelName) or button.debuffType or button.dispelType or 'None'
		if not E:NotSecretValue(debuffType) then
			if not useDispelTex and button.GetBackdropBorderColor then
				local br, bg, bb = button:GetBackdropBorderColor()
				if br then
					r, g, b = br, bg, bb
				end
			end
		else
			if debuffType == "" or not debuffColors[debuffType] then
				debuffType = 'None'
			end
			local debuffColor = debuffColors[debuffType]
			if debuffColor and debuffColor.r then
				r, g, b = debuffColor.r * 0.6, debuffColor.g * 0.6, debuffColor.b * 0.6
			elseif not E.Modern and button.GetBackdropBorderColor then
				local br, bg, bb = button:GetBackdropBorderColor()
				if br then
					r, g, b = br, bg, bb
				end
			end
		end
	else
		if isGeneral then
			r, g, b = c.r, c.g, c.b
		else
			local classcolor2check = false
			if bordersDB.classcolor then
				local unit = button.aura and button.aura.sourceUnit
				if not unit or not E:NotSecretValue(unit) then
					unit = container.unit or (container.parent and (container.parent.unit or container.parent.__unit)) or button.unit
				end
				if unit and E:NotSecretValue(unit) and UnitExists(unit) then
					classcolor2check = true
					if UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit)) then
						local _, classUnit = UnitClass(unit)
						local colorTable
						if classUnit and E:NotSecretValue(classUnit) then
							colorTable = classcolorreaction[classUnit] or GetClassColor(classUnit)
						elseif classUnit then
							colorTable = GetClassColor(classUnit)
						end
						if colorTable then
							r, g, b = colorTable.r, colorTable.g, colorTable.b
						else
							r, g, b = c.r, c.g, c.b
						end
					else
						local reaction = UnitReaction(unit, "player")
						if reaction and E:NotSecretValue(reaction) then
							if reaction >= 5 then
								r, g, b = classcolorreaction["NPCFRIENDLY"].r, classcolorreaction["NPCFRIENDLY"].g, classcolorreaction["NPCFRIENDLY"].b
							elseif reaction == 4 then
								r, g, b = classcolorreaction["NPCNEUTRAL"].r, classcolorreaction["NPCNEUTRAL"].g, classcolorreaction["NPCNEUTRAL"].b
							elseif reaction <= 3 then
								r, g, b = classcolorreaction["NPCHOSTILE"].r, classcolorreaction["NPCHOSTILE"].g, classcolorreaction["NPCHOSTILE"].b
							end
						else
							classcolor2check = false
						end
					end
				end
			end

			if not classcolor2check then
				r, g, b = c.r, c.g, c.b
			end
		end
	end

	ApplyBorderColor(auraborder, r, g, b, a)
	if useDispelTex then
		for i = 1, #BORDER_PIECES do
			local piece = auraborder[BORDER_PIECES[i]]
			if piece then
				button:AddDispelTypeTexture(piece, E.AuraDispel)
			end
		end
		auraborder.eltruismUsedDispelTex = true
		auraborder.eltruismR = nil
		auraborder.eltruismG = nil
		auraborder.eltruismB = nil
		auraborder.eltruismA = nil
	elseif auraborder.eltruismUsedDispelTex then
		for i = 1, #BORDER_PIECES do
			local piece = auraborder[BORDER_PIECES[i]]
			if piece then
				button:RemoveDispelTypeTexture(piece)
				piece:Show()
			end
		end
		auraborder.eltruismUsedDispelTex = nil
	end
end

function B.HideAllAuraBorders()
	for auraborder in pairs(trackedAuraBorders) do
		SetAuraBorderShown(auraborder, false)
	end
end

function B.RefreshAuraBorders(bordersDB)
	local tex = B.bordertexture
	local c = B.classcolor
	for auraborder in pairs(trackedAuraBorders) do
		if not IsAuraBorderKindEnabled(auraborder, bordersDB) then
			SetAuraBorderShown(auraborder, false)
		elseif auraborder.EltruismBorderVersion ~= auraBorderVersion then
			local kind = auraborder.eltruismAuraKind
			local edgeSize, strata, level, sizeX, sizeY = ElvUI_EltreumUI:GetBorderDB(kind == "uf", kind == "np", auraborder.eltruismAuraType or "buffs", bordersDB)
			SetAuraBorderShown(auraborder, true)
			if auraborder.eltruismSizeX ~= sizeX or auraborder.eltruismSizeY ~= sizeY then
				auraborder:SetSize(sizeX, sizeY)
				auraborder.eltruismSizeX = sizeX
				auraborder.eltruismSizeY = sizeY
			end
			ApplyBorderBackdrop(auraborder, tex, edgeSize)
			if auraborder.eltruismStrata ~= strata then
				auraborder:SetFrameStrata(strata)
				auraborder.eltruismStrata = strata
			end
			if auraborder.eltruismLevel ~= level then
				auraborder:SetFrameLevel(level)
				auraborder.eltruismLevel = level
			end
			if auraborder.eltruismAuraType == "buffs" and (kind == "aura" or not bordersDB.classcolor) then
				ApplyBorderColor(auraborder, c.r, c.g, c.b, 1)
			end
			auraborder.EltruismBorderVersion = auraBorderVersion
		end
	end
end

function ElvUI_EltreumUI:InvalidateAuraBorders()
	auraBorderVersion = auraBorderVersion + 1
end

function ElvUI_EltreumUI:AuraBordersColorDebuff(_, button)
	if not button or type(button) ~= "table" or not button.GetParent then return end
	local container = button:GetParent()
	ElvUI_EltreumUI:UpdateAuraBorder(container, button)
end

if not E.Modern then
	function ElvUI_EltreumUI:PostUpdateAura(_, _, button) --uf/np aura borders and debuff colors update
		if not button or not button.GetParent then return end
		local container = button:GetParent()
		ElvUI_EltreumUI:UpdateAuraBorder(container, button)
	end
end
