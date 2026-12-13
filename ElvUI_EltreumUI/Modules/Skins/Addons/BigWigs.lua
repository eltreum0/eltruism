local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local abs = _G.math.abs
local min = _G.math.min
local max = _G.math.max
local hooksecurefunc = _G.hooksecurefunc
local CreateColor = _G.CreateColor

local bwMin = CreateColor(1, 1, 1, 1)
local bwMax = CreateColor(1, 1, 1, 1)

local isBarHooked = false
local styleRegistered = false
local queueHooked = false

local colorsPlugin
local normR, normG, normB
local emphR, emphG, emphB

local function UpdateColorCache()
	if not colorsPlugin then
		colorsPlugin = _G.BigWigs and _G.BigWigs:GetPlugin("Colors", true)
	end
	if colorsPlugin and colorsPlugin.db then
		normR, normG, normB = colorsPlugin:GetColor("barColor")
		emphR, emphG, emphB = colorsPlugin:GetColor("barEmphasized")
	end
end

local function ApplyGradient(bar, r, g, b)
	if not bar.data or not bar.data["bigwigs:anchor"] then return end

	local skinsDB = E.db.ElvUI_EltreumUI.skins
	local orientation = E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientation

	if skinsDB.bigwigscustomcolor then
		if not normR then
			UpdateColorCache()
		end
		if normR and abs(r - normR) < 0.005 and abs(g - normG) < 0.005 and abs(b - normB) < 0.005 then
			bwMin:SetRGBA(skinsDB.bigwigscustomnormalr1, skinsDB.bigwigscustomnormalg1, skinsDB.bigwigscustomnormalb1, 0.7)
			bwMax:SetRGBA(skinsDB.bigwigscustomnormalr2, skinsDB.bigwigscustomnormalg2, skinsDB.bigwigscustomnormalb2, 0.7)
		elseif emphR and abs(r - emphR) < 0.005 and abs(g - emphG) < 0.005 and abs(b - emphB) < 0.005 then
			bwMin:SetRGBA(skinsDB.bigwigscustomemphasizedr1, skinsDB.bigwigscustomemphasizedg1, skinsDB.bigwigscustomemphasizedb1, 0.7)
			bwMax:SetRGBA(skinsDB.bigwigscustomemphasizedr2, skinsDB.bigwigscustomemphasizedg2, skinsDB.bigwigscustomemphasizedb2, 0.7)
		else
			bwMin:SetRGBA(max(0, r - 0.4), max(0, g - 0.4), max(0, b - 0.4), 0.7)
			bwMax:SetRGBA(min(1, r + 0.2), min(1, g + 0.2), min(1, b + 0.2), 0.7)
		end
	else
		bwMin:SetRGBA(max(0, r - 0.4), max(0, g - 0.4), max(0, b - 0.4), 0.7)
		bwMax:SetRGBA(min(1, r + 0.2), min(1, g + 0.2), min(1, b + 0.2), 0.7)
	end

	bar.candyBarBar:GetStatusBarTexture():SetGradient(orientation, bwMin, bwMax)

	local shadowDB = skinsDB.shadow
	if shadowDB.bigwigs and not E.db.ElvUI_EltreumUI.borders.universalborders and not shadowDB.universalshadows then
		if not bar.candyBarBar.shadow then
			ElvUI_EltreumUI:CreateFastShadow(bar.candyBarBar, shadowDB.length, shadowDB)
		end
		if not bar.candyBarIconFrameBackdrop.shadow then
			ElvUI_EltreumUI:CreateFastShadow(bar.candyBarIconFrameBackdrop, shadowDB.length, shadowDB)
		end
	end
end

--gradient bigwigs bars
function ElvUI_EltreumUI:EltruismBigWigs()
	if not E.db.ElvUI_EltreumUI.skins.bigwigs or isBarHooked then return end
	local candy = _G.LibStub("LibCandyBar-3.0")

	isBarHooked = true
	UpdateColorCache()

	_G.BigWigsLoader.RegisterMessage("EltruismBigWigsColors", "BigWigs_UpdateColors", UpdateColorCache)
	_G.BigWigsLoader.RegisterMessage("EltruismBigWigsColors", "BigWigs_ProfileUpdate", UpdateColorCache)

	hooksecurefunc(candy.barPrototype, "SetColor", ApplyGradient)
end
S:AddCallbackForAddon('BigWigs_Plugins', "EltruismBigWigs", ElvUI_EltreumUI.EltruismBigWigs)

local function StyleBackdrop(frame)
	if frame:IsShown() then
		frame:SetTemplate("Transparent", nil, true)
		if not E.PixelMode and not E.db.ElvUI_EltreumUI.borders.universalborders and frame.iborder then
			frame.iborder:Show()
			frame.oborder:Show()
		end
	end
end

local function HideBorders(frame)
	if frame.iborder then
		frame.iborder:Hide()
		frame.oborder:Hide()
	end
end

local function styleBar(bar)
	StyleBackdrop(bar.candyBarBackdrop)
	StyleBackdrop(bar.candyBarIconFrameBackdrop)
end

local function removeStyle(bar)
	HideBorders(bar.candyBarBackdrop)
	HideBorders(bar.candyBarIconFrameBackdrop)
end

--register custom bar styles using bigwigs barDecorationEnabled API (secret-safe)
function ElvUI_EltreumUI:BigWigsStyle()
	if styleRegistered then return end
	local BigWigsAPI = _G.BigWigsAPI

	styleRegistered = true

	if not BigWigsAPI:GetBarStyle("Eltruism") then
		BigWigsAPI:RegisterBarStyle("Eltruism", {
			apiVersion = 1,
			version = 10,
			barDecorationEnabled = true,
			barSpacing = E.PixelMode and 6 or 8,
			barHeight = 22,
			expBarHeight = 24,
			barHeightOffset = -7,
			expBarHeightOffset = -7,
			borderName = "Solid",
			borderColor = { 0, 0, 0, 1 },
			borderOffset = 1,
			borderSize = 1,
			backgroundName = "Solid",
			backgroundColor = { 0.06, 0.06, 0.06, 0.8 },
			detachedIcon = true,
			iconOffset = E.PixelMode and 4 or 6,
			spellIndicatorsOffset = E.PixelMode and 6 or 8,
			ApplyStyle = styleBar,
			BarStopped = removeStyle,
			GetStyleName = function() return "|TInterface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\tinylogo.tga:14:14:0:0|t |cff82B4ffEltruism|r" end,
		})
	end

	if not BigWigsAPI:GetBarStyle("Eltruism Top Text") then
		BigWigsAPI:RegisterBarStyle("Eltruism Top Text", {
			apiVersion = 1,
			version = 10,
			barDecorationEnabled = true,
			barSpacing = E.PixelMode and 8 or 10,
			barHeight = 22,
			expBarHeight = 24,
			barHeightOffset = -10,
			expBarHeightOffset = -10,
			borderName = "Solid",
			borderColor = { 0, 0, 0, 1 },
			borderOffset = 1,
			borderSize = 1,
			backgroundName = "Solid",
			backgroundColor = { 0.06, 0.06, 0.06, 0.8 },
			detachedIcon = true,
			iconOffset = E.PixelMode and 4 or 6,
			textOffsetY = 12,
			timeOffsetY = 12,
			spellIndicatorsOffset = E.PixelMode and 6 or 8,
			ApplyStyle = styleBar,
			BarStopped = removeStyle,
			GetStyleName = function() return "|TInterface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\tinylogo.tga:14:14:0:0|t |cff82B4ffEltruism Top Text|r" end,
		})
	end

	--also hook bars if BigWigs_Plugins is bundled (unpacked git checkout)
	if _G.BigWigs and _G.LibStub("LibCandyBar-3.0", true) then
		ElvUI_EltreumUI:EltruismBigWigs()
	end
end
S:AddCallbackForAddon('BigWigs', "EltruismBigWigsStyle", ElvUI_EltreumUI.BigWigsStyle)

--skin queue timer bar (from Tools/LFGTimer.lua)
function ElvUI_EltreumUI:BigWigsQueue()
	if not E.db.ElvUI_EltreumUI.skins.bigwigs or queueHooked then return end

	queueHooked = true
	_G.BigWigsLoader.RegisterMessage("Eltruism", "BigWigs_FrameCreated", function(_, frame, bar)
		if bar == "QueueTimer" then
			S:HandleStatusBar(frame)

			local shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
			local bordersDB = E.db.ElvUI_EltreumUI.borders
			local wantShadow = shadowDB.bigwigs and not bordersDB.universalborders and not shadowDB.universalshadows
			local width = _G.LFGDungeonReadyPopup:GetWidth()
			frame:SetSize(wantShadow and (width - 1) or width, 18)

			if E.db.ElvUI_EltreumUI.unitframes.gradientmode.customcolor then
				frame:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientation, ElvUI_EltreumUI:GradientColorsCustom(E.myclass, false, false))
			else
				frame:GetStatusBarTexture():SetGradient(E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientation, ElvUI_EltreumUI:GradientColors(E.myclass, false, false))
			end

			frame.text:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			frame.text:ClearAllPoints()
			if frame.text.GetUnboundedStringWidthForText then
				local halfWidth = frame.text:GetUnboundedStringWidthForText("|TInterface\\AddOns\\BigWigs\\Media\\Icons\\minimap_raid:0:0|t40.0") / 2
				frame.text:SetPoint("LEFT", frame, "CENTER", -halfWidth, 0)
			else
				frame.text:SetPoint("CENTER", frame, "CENTER", 0, 0)
			end

			if wantShadow and not frame.shadow then
				ElvUI_EltreumUI:CreateFastShadow(frame, shadowDB.length, shadowDB)
			end
		end
	end)
end
S:AddCallbackForAddon('BigWigs', "EltruismBigWigsQueue", ElvUI_EltreumUI.BigWigsQueue)

--skin elwigo
--[[function ElvUI_EltreumUI:ElWigo()
	if not E.db.ElvUI_EltreumUI.skins.bigwigs or elWigoHooked then return end
	local ElWigoAddon = E.Libs.AceAddon:GetAddon("ElWigo", true)
	if not ElWigoAddon then return end

	elWigoHooked = true
	local tc1, tc2, tc3, tc4 = unpack(E.TexCoords)

	hooksecurefunc(ElWigoAddon, "spawnIcon", function()
		local shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
		local bordersDB = E.db.ElvUI_EltreumUI.borders
		local wantShadow = shadowDB.bigwigs and not bordersDB.universalborders and not shadowDB.universalshadows

		for i = 1, 4 do
			local frame = _G["ElWigoBar" .. i]
			if frame then
				if not frame.EltruismSkin then
					S:HandleFrame(frame)
					if wantShadow and not frame.shadow then
						ElvUI_EltreumUI:CreateFastShadow(frame, shadowDB.length, shadowDB)
					end
					frame.EltruismSkin = true
				end

				if frame.frames then
					for j = 1, #frame.frames do
						local iconparent = frame.frames[j]
						if iconparent and not iconparent.EltruismSkin then
							iconparent:CreateBackdrop()
							if iconparent.icon then
								iconparent.icon:SetTexCoord(tc1, tc2, tc3, tc4)
							end
							if wantShadow and not iconparent.shadow then
								ElvUI_EltreumUI:CreateFastShadow(iconparent, shadowDB.length, shadowDB)
							end
							iconparent.EltruismSkin = true
						end
					end
				end
			end
		end
	end)
end
S:AddCallbackForAddon('elWigo', "EltruismElWigo", ElvUI_EltreumUI.ElWigo)
]]
