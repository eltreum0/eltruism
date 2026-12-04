local E = unpack(ElvUI)
local _G = _G
local A = E:GetModule('Auras')
local UF = E:GetModule('UnitFrames')
local TT = E:GetModule('Tooltip')
local NP = E:GetModule('NamePlates')
local string = _G.string
local strfind = _G.strfind or string.find
local CreateFrame = _G.CreateFrame
local BackdropTemplateMixin = _G.BackdropTemplateMixin
local table = _G.table
local tinsert = table.insert
local pairs = _G.pairs
local UnitExists = _G.UnitExists
local UnitReaction = _G.UnitReaction
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local GetClassColor = _G.C_ClassColor and _G.C_ClassColor.GetClassColor or _G.GetClassColor
local GetItemQualityColor = _G.C_Item and _G.C_Item.GetItemQualityColor or _G.GetItemQualityColor
local GetItemInfo = _G.C_Item and _G.C_Item.GetItemInfo or _G.GetItemInfo
local tostring = _G.tostring
local UnitIsPlayer = _G.UnitIsPlayer
local UnitClass = _G.UnitClass
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local UnitPowerType = _G.UnitPowerType
local classcolor = E.myClassColor
local ElvUF = _G.ElvUF
local type = _G.type
local hooksecurefunc = _G.hooksecurefunc
local select = _G.select
local setmetatable = _G.setmetatable
local C_Timer = _G.C_Timer
local ShouldAurasBeSecret = _G.C_Secrets and _G.C_Secrets.ShouldAurasBeSecret
local ShouldCooldownsBeSecret = _G.C_Secrets and _G.C_Secrets.ShouldCooldownsBeSecret
--local classcolor2 = {}
--local classcolor2check = false
local targetborder,targettargetborder,targetcastbarborder,petborder,playerborder,stanceborder,focuscastbarborder,arenaborder
local bordertexture,focusborder,bossborder,powerbarborder, playercastbarborder,petactionborder, experienceborder, threatborder
local playerclassbarborder1, playerclassbarborder2, comboborder, playerpowerborder, targetpowerborder, reputationborder
local barborder1,barborder2,barborder3,barborder4,barborder5,barborder6,partyborder, altpowerborder, tooltipborder
local MinimapBorder,LeftChatBorder,RightChatBorder,focustargetborder,targettargetpowerborder, focuspowerborder
local raid1borderholder,raid2borderholder,raid3borderholder,partyborderholder, comboborderholder, tankborderholder, assistborderholder = {},{},{},{},{},{},{}
local rectangleminimapdetect = CreateFrame("FRAME")
local updatelocationpos = CreateFrame("Frame")
local classcolorreaction = {
	["WARRIOR"] = {r = 0.77646887302399, g = 0.60784178972244, b = 0.4274500310421},
	["PALADIN"] = {r = 0.95686066150665, g = 0.54901838302612, b = 0.72941017150879},
	["HUNTER"] = {r = 0.66666519641876, g = 0.82744914293289, b = 0.44705784320831},
	["ROGUE"] = {r = 0.99999779462814, g = 0.95686066150665, b = 0.40784224867821},
	["PRIEST"] = {r = 0.99999779462814, g = 0.99999779462814, b = 0.99999779462814},
	["DEATHKNIGHT"] = {r = 0.76862573623657, g = 0.11764679849148, b = 0.2274504750967},
	["SHAMAN"] = {r = 0, g = 0.4392147064209, b = 0.86666476726532},
	["MAGE"] = {r = 0.24705828726292, g = 0.78039044141769, b = 0.92156660556793},
	["WARLOCK"] = {r = 0.52941060066223, g = 0.53333216905594, b = 0.93333131074905},
	["MONK"] = {r = 0, g = 0.99999779462814, b = 0.59607714414597},
	["DRUID"] = {r = 0.99999779462814, g = 0.48627343773842, b = 0.039215601980686},
	["DEMONHUNTER"] = {r = 0.63921427726746, g = 0.1882348805666, b = 0.78823357820511},
	["EVOKER"] = {r = 0.19607843137255, g = 0.46666666666667, b = 0.53725490196078},
	["NPCFRIENDLY"] = {r = 0.2, g = 1, b = 0.2},
	["NPCNEUTRAL"] = {r = 0.89, g = 0.89, b = 0},
	["NPCUNFRIENDLY"] = {r = 0.94, g = 0.37, b = 0},
	["NPCHOSTILE"] = {r = 0.8, g = 0, b = 0},
	["DEBUG"] = {r = 1, g = 0, b = 0},
}

local classColorTable1 = {}
local classColorTable4A = {}
local classColorTable4B = {}
local customBorderColor = {r = 1, g = 1, b = 1}

function ElvUI_EltreumUI:GetClassColorsRGB(unitclass, tableType)
	--secret
	if not E:NotSecretValue(unitclass) then
		local classColor = GetClassColor(unitclass)

		if (tableType == 2 or tableType == 4) and classColor then
			return classColor, classColor
		end

		local fallback = classcolorreaction["DEBUG"]
		if tableType == 1 then
			classColorTable1.r1 = fallback.r
			classColorTable1.g1 = fallback.g
			classColorTable1.b1 = fallback.b
			return classColorTable1
		elseif tableType == 3 then
			return fallback
		elseif not tableType then
			return fallback
		end
	end

	--normal
	local c = (unitclass and classcolorreaction[unitclass]) or classcolorreaction["DEBUG"]
	if not c and unitclass then
		local blizzColor = GetClassColor(unitclass)
		if blizzColor and E:NotSecretTable(blizzColor) then
			c = blizzColor
		end
	end
	c = c or classcolorreaction["DEBUG"]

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

local PowerReadjust = {
	["offset"] = true,
	["spaced"] = true,
}

function ElvUI_EltreumUI:GetBorderClassColors()
	if E.db.ElvUI_EltreumUI.borders.classcolor then
		classcolor = E.myClassColor
	elseif not E.db.ElvUI_EltreumUI.borders.classcolor then
		customBorderColor.r = E.db.ElvUI_EltreumUI.borders.bordercolors.r
		customBorderColor.g = E.db.ElvUI_EltreumUI.borders.bordercolors.g
		customBorderColor.b = E.db.ElvUI_EltreumUI.borders.bordercolors.b
		classcolor = customBorderColor
	end
end

function ElvUI_EltreumUI:GetBorderDB(isUnitframe, isNamePlate, auraType, bordersDB)
	if not bordersDB then
		local eltreumDB = E.db.ElvUI_EltreumUI
		bordersDB = eltreumDB and eltreumDB.borders
	end
	if not bordersDB then return end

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

--[[function ElvUI_EltreumUI:GetButtonCasterForBorderColor(button)
	if E.Modern then
		classcolor2 = {}
		classcolor2check = false
	else
		if E.db.ElvUI_EltreumUI.borders.classcolor then
			if button.aura and button.aura.sourceUnit then
				if UnitIsPlayer(button.aura.sourceUnit) or (E.Retail and UnitInPartyIsAI(button.caster)) then
					local _, classunit = UnitClass(button.aura.sourceUnit)
					classcolor2 = E:ClassColor(classunit, true)
					classcolor2check = true
				else
					local reactiontarget = UnitReaction(button.aura.sourceUnit, "player")
					if reactiontarget then
						if reactiontarget >= 5 then
							classcolor2 = ElvUI_EltreumUI:GetClassColorsRGB("NPCFRIENDLY")
						elseif reactiontarget == 4 then
							classcolor2 = ElvUI_EltreumUI:GetClassColorsRGB("NPCNEUTRAL")
						elseif reactiontarget == 3 then
							classcolor2 = ElvUI_EltreumUI:GetClassColorsRGB("NPCUNFRIENDLY")
						elseif reactiontarget == 2 or reactiontarget == 1 then
							classcolor2 = ElvUI_EltreumUI:GetClassColorsRGB("NPCHOSTILE")
						end
					else
						classcolor2 = ElvUI_EltreumUI:GetClassColorsRGB("SHAMAN")
					end
				end
			else
				classcolor2 = {}
				classcolor2check = false
			end
		else
			classcolor2check = false
		end
	end
end]]

local function BordersPart1()
	--elvui unitframes
	if E.private.unitframe.enable then

		--player
		if E.db.ElvUI_EltreumUI.borders.playerborder and E.db.unitframe.units.player.enable then
			if not _G["EltruismPlayerBorder"] then
				playerborder = CreateFrame("Frame", "EltruismPlayerBorder", _G.ElvUF_Player_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				playerborder = _G["EltruismPlayerBorder"]
			end
			playerborder:SetSize(E.db.ElvUI_EltreumUI.borders.xplayer, E.db.ElvUI_EltreumUI.borders.yplayer)
			if PowerReadjust[E.db.unitframe.units.player.power.width] then
				playerborder:SetPoint("CENTER", _G.ElvUF_Player_HealthBar, "CENTER", 0, 0)
			else
				playerborder:SetPoint("CENTER", _G.ElvUF_Player, "CENTER", 0, 0)
			end
			playerborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
			})
			playerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			playerborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.playerstrata)
			playerborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.playerlevel)
			if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.player.infoPanel.enable then
				playerborder:SetPoint("CENTER", _G.ElvUF_Player, "CENTER", 0, E.db.unitframe.units.player.infoPanel.height)
			end

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G.ElvUF_Player_HealthBar.backdrop and _G.ElvUF_Player_HealthBar.backdrop.eltruismuniversalborders then
					_G.ElvUF_Player_HealthBar.backdrop.eltruismuniversalborders:Kill()
					_G.ElvUF_Player_HealthBar.backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--player classbar
		if E.db.unitframe.units.player.classbar.enable then
			if _G["ElvUF_Player_AdditionalPowerBar"] and E.db.ElvUI_EltreumUI.borders.alternativeclassbar then
				if not _G["EltruismClassBarBorder1"] then
					playerclassbarborder1 = CreateFrame("Frame", "EltruismClassBarBorder1", _G.ElvUF_Player_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
				else
					playerclassbarborder1 = _G["EltruismClassBarBorder1"]
				end
				playerclassbarborder1:SetSize(E.db.ElvUI_EltreumUI.borders.alternativeclassbarxborder, E.db.ElvUI_EltreumUI.borders.alternativeclassbaryborder)
				playerclassbarborder1:SetPoint("CENTER", _G.ElvUF_Player_AdditionalPowerBar, "CENTER", 0, 0)
				playerclassbarborder1:SetParent(_G.ElvUF_Player_AdditionalPowerBar)
				playerclassbarborder1:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
				})
				playerclassbarborder1:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				playerclassbarborder1:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.alternativeclassbarstrata)
				playerclassbarborder1:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.alternativeclassbarlevel)

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G.ElvUF_Player_AdditionalPowerBar.backdrop and _G.ElvUF_Player_AdditionalPowerBar.backdrop.eltruismuniversalborders then
						_G.ElvUF_Player_AdditionalPowerBar.backdrop.eltruismuniversalborders:Kill()
						_G.ElvUF_Player_AdditionalPowerBar.backdrop.eltruismuniversalborders = nil
					end
				end
			end

			if _G["ElvUF_Player_Stagger"] and E.db.ElvUI_EltreumUI.borders.staggerclassbar then
				if not _G["EltruismClassBarBorder2"] then
					playerclassbarborder2 = CreateFrame("Frame", "EltruismClassBarBorder2", _G.ElvUF_Player_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
				else
					playerclassbarborder2 = _G["EltruismClassBarBorder2"]
				end
				playerclassbarborder2:SetSize(E.db.ElvUI_EltreumUI.borders.staggerclassbarxborder, E.db.ElvUI_EltreumUI.borders.staggerclassbaryborder)
				playerclassbarborder2:SetPoint("CENTER", _G.ElvUF_Player_Stagger, "CENTER", 0, 0)
				playerclassbarborder2:SetParent(_G.ElvUF_Player_Stagger)
				playerclassbarborder2:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
				})
				playerclassbarborder2:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				playerclassbarborder2:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.staggerclassbarstrata)
				playerclassbarborder2:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.staggerclassbarlevel)

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G.ElvUF_Player_Stagger.backdrop and _G.ElvUF_Player_Stagger.backdrop.eltruismuniversalborders then
						_G.ElvUF_Player_Stagger.backdrop.eltruismuniversalborders:Kill()
						_G.ElvUF_Player_Stagger.backdrop.eltruismuniversalborders = nil
					end
				end
			end

			if E.db.ElvUI_EltreumUI.borders.comboclassbar then
				if E.db.unitframe.units.player.classbar.fill == "spaced" then
					if _G["ElvUF_Player_ClassBar"] then
						for i = 1, _G["ElvUF_Player_ClassBar"].__max do
							if _G["ElvUF_PlayerClassIconButton"..i] and _G["ElvUF_PlayerClassIconButton"..i].backdrop then
								if not _G["EltruismComboClassBarBorder"..i] then
									comboborder = CreateFrame("Frame", "EltruismComboClassBarBorder"..i, _G["ElvUF_PlayerClassIconButton"..i].backdrop, BackdropTemplateMixin and "BackdropTemplate")
									tinsert(comboborderholder, comboborder)
								else
									comboborder = _G["EltruismComboClassBarBorder"..i]
								end
								comboborder:SetSize(E.db.ElvUI_EltreumUI.borders.combosizex, E.db.ElvUI_EltreumUI.borders.combosizey)
								comboborder:SetPoint("CENTER", _G["ElvUF_PlayerClassIconButton"..i].backdrop, "CENTER")
								comboborder:SetParent(_G["ElvUF_PlayerClassIconButton"..i].backdrop)
								comboborder:SetBackdrop({
									edgeFile = bordertexture,
									edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
								})
								comboborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
								comboborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.combostrata)
								comboborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.combolevel)

								if E.db.ElvUI_EltreumUI.borders.universalborders then
									if _G["ElvUF_PlayerClassIconButton"..i].backdrop and _G["ElvUF_PlayerClassIconButton"..i].backdrop.eltruismuniversalborders then
										_G["ElvUF_PlayerClassIconButton"..i].backdrop.eltruismuniversalborders:Kill()
										_G["ElvUF_PlayerClassIconButton"..i].backdrop.eltruismuniversalborders = nil
									end
								end
							end
						end
					end

					if _G["ElvUF_Player_Runes"] then
						for i = 1, 6 do
							if _G["ElvUF_PlayerRuneButton"..i] and _G["ElvUF_PlayerRuneButton"..i].backdrop then
								if not _G["EltruismRuneClassBarBorder"..i] then
									comboborder = CreateFrame("Frame", "EltruismRuneClassBarBorder"..i, _G["ElvUF_PlayerRuneButton"..i].backdrop, BackdropTemplateMixin and "BackdropTemplate")
									tinsert(comboborderholder, comboborder)
								else
									comboborder = _G["EltruismRuneClassBarBorder"..i]
								end
								comboborder:SetSize(E.db.ElvUI_EltreumUI.borders.combosizex, E.db.ElvUI_EltreumUI.borders.combosizey)
								comboborder:SetPoint("CENTER", _G["ElvUF_PlayerRuneButton"..i].backdrop, "CENTER")
								comboborder:SetParent(_G["ElvUF_PlayerRuneButton"..i].backdrop)
								comboborder:SetBackdrop({
									edgeFile = bordertexture,
									edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
								})
								comboborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
								comboborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.combostrata)
								comboborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.combolevel)

								if E.db.ElvUI_EltreumUI.borders.universalborders then
									if _G["ElvUF_PlayerRuneButton"..i].backdrop and _G["ElvUF_PlayerRuneButton"..i].backdrop.eltruismuniversalborders then
										_G["ElvUF_PlayerRuneButton"..i].backdrop.eltruismuniversalborders:Kill()
										_G["ElvUF_PlayerRuneButton"..i].backdrop.eltruismuniversalborders = nil
									end
								end
							end
						end
					end

					if _G["ElvUF_Player"] and _G["ElvUF_Player"].Totems then
						for i = 1, 4 do
							if _G["ElvUF_PlayerTotem"..i] and _G["ElvUF_PlayerTotem"..i].backdrop then
								if not _G["EltruismTotemBorder"..i] then
									comboborder = CreateFrame("Frame", "EltruismTotemBorder"..i, _G["ElvUF_PlayerTotem"..i].backdrop, BackdropTemplateMixin and "BackdropTemplate")
									tinsert(comboborderholder, comboborder)
								else
									comboborder = _G["EltruismTotemBorder"..i]
								end
								comboborder:SetSize(E.db.ElvUI_EltreumUI.borders.combosizex, E.db.ElvUI_EltreumUI.borders.combosizey)
								comboborder:SetPoint("CENTER", _G["ElvUF_PlayerTotem"..i].backdrop, "CENTER")
								comboborder:SetParent(_G["ElvUF_PlayerTotem"..i].backdrop)
								comboborder:SetBackdrop({
									edgeFile = bordertexture,
									edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
								})
								comboborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
								comboborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.combostrata)
								comboborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.combolevel)

								if E.db.ElvUI_EltreumUI.borders.universalborders then
									if _G["ElvUF_PlayerTotem"..i].backdrop and _G["ElvUF_PlayerTotem"..i].backdrop.eltruismuniversalborders then
										_G["ElvUF_PlayerTotem"..i].backdrop.eltruismuniversalborders:Kill()
										_G["ElvUF_PlayerTotem"..i].backdrop.eltruismuniversalborders = nil
									end
								end
							end
						end
					end
				else
					if E.db.unitframe.units.player.classbar.detachFromFrame then
						if _G["ElvUF_Player_ClassBar"] and _G["ElvUF_Player_ClassBar"].backdrop then
							if not _G["EltruismComboClassBarBorder"] then
								comboborder = CreateFrame("Frame", "EltruismComboClassBarBorder", _G["ElvUF_Player_ClassBar"].backdrop, BackdropTemplateMixin and "BackdropTemplate")
								tinsert(comboborderholder, comboborder)
							else
								comboborder = _G["EltruismComboClassBarBorder"]
							end
							comboborder:SetSize(E.db.ElvUI_EltreumUI.borders.combosizex, E.db.ElvUI_EltreumUI.borders.combosizey)
							comboborder:SetPoint("CENTER", _G["ElvUF_Player_ClassBar"].backdrop, "CENTER")
							comboborder:SetParent(_G["ElvUF_Player_ClassBar"].backdrop)
							comboborder:SetBackdrop({
								edgeFile = bordertexture,
								edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
							})
							comboborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
							comboborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.combostrata)
							comboborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.combolevel)

							if E.db.ElvUI_EltreumUI.borders.universalborders then
								if _G["ElvUF_Player_ClassBar"].backdrop and _G["ElvUF_Player_ClassBar"].backdrop.eltruismuniversalborders then
									_G["ElvUF_Player_ClassBar"].backdrop.eltruismuniversalborders:Kill()
									_G["ElvUF_Player_ClassBar"].backdrop.eltruismuniversalborders = nil
								end
							end
						end

						if _G["ElvUF_Player_Runes"] and _G["ElvUF_Player_Runes"].backdrop then
							if not _G["EltruismRuneClassBarBorder"] then
								comboborder = CreateFrame("Frame", "EltruismRuneClassBarBorder", _G["ElvUF_Player_Runes"].backdrop, BackdropTemplateMixin and "BackdropTemplate")
								tinsert(comboborderholder, comboborder)
							else
								comboborder = _G["EltruismRuneClassBarBorder"]
							end
							comboborder:SetSize(E.db.ElvUI_EltreumUI.borders.combosizex, E.db.ElvUI_EltreumUI.borders.combosizey)
							comboborder:SetPoint("CENTER", _G["ElvUF_Player_Runes"].backdrop, "CENTER")
							comboborder:SetParent(_G["ElvUF_Player_Runes"].backdrop)
							comboborder:SetBackdrop({
								edgeFile = bordertexture,
								edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
							})
							comboborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
							comboborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.combostrata)
							comboborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.combolevel)

							if E.db.ElvUI_EltreumUI.borders.universalborders then
								if _G["ElvUF_Player_Runes"].backdrop and _G["ElvUF_Player_Runes"].backdrop.eltruismuniversalborders then
									_G["ElvUF_Player_Runes"].backdrop.eltruismuniversalborders:Kill()
									_G["ElvUF_Player_Runes"].backdrop.eltruismuniversalborders = nil
								end
							end
						end

						if _G["ElvUF_Player"] and _G["ElvUF_Player"].Totems and _G["ElvUF_Player"].Totems.backdrop then
							if not _G["EltruismTotemBorder"] then
								comboborder = CreateFrame("Frame", "EltruismTotemBorder", _G["ElvUF_Player"].Totems.backdrop, BackdropTemplateMixin and "BackdropTemplate")
								tinsert(comboborderholder, comboborder)
							else
								comboborder = _G["EltruismTotemBorder"]
							end
							comboborder:SetSize(E.db.ElvUI_EltreumUI.borders.combosizex, E.db.ElvUI_EltreumUI.borders.combosizey)
							comboborder:SetPoint("CENTER", _G["ElvUF_Player"].Totems.backdrop, "CENTER")
							comboborder:SetParent(_G["ElvUF_Player"].Totems.backdrop)
							comboborder:SetBackdrop({
								edgeFile = bordertexture,
								edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
							})
							comboborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
							comboborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.combostrata)
							comboborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.combolevel)

							if E.db.ElvUI_EltreumUI.borders.universalborders then
								if _G["ElvUF_Player"].Totems.backdrop and _G["ElvUF_Player"].Totems.backdrop.eltruismuniversalborders then
									_G["ElvUF_Player"].Totems.backdrop.eltruismuniversalborders:Kill()
									_G["ElvUF_Player"].Totems.backdrop.eltruismuniversalborders = nil
								end
							end
						end
					end
				end
			end
		end

		--player power
		if E.db.unitframe.units.player.power.enable and (E.db.unitframe.units.player.power.width == "spaced" or E.db.unitframe.units.player.power.detachFromFrame) then
			if _G["ElvUF_Player_PowerBar"] and E.db.ElvUI_EltreumUI.borders.playerpower then
				if not _G["EltruismPlayerPowerBorder"] then
					playerpowerborder = CreateFrame("Frame", "EltruismPlayerPowerBorder", _G.ElvUF_Player_PowerBar, BackdropTemplateMixin and "BackdropTemplate")
				else
					playerpowerborder = _G["EltruismPlayerPowerBorder"]
				end
				playerpowerborder:SetSize(E.db.ElvUI_EltreumUI.borders.playerpowersizex, E.db.ElvUI_EltreumUI.borders.playerpowersizey)
				playerpowerborder:SetPoint("CENTER", _G.ElvUF_Player_PowerBar, "CENTER", 0, 0)
				playerpowerborder:SetParent(_G.ElvUF_Player_PowerBar)
				playerpowerborder:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
				})
				if E.db.ElvUI_EltreumUI.borders.classcolor then
					local _, powertype = UnitPowerType("player")
					if E.db.unitframe.colors.power[powertype] then
						playerpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertype].r, E.db.unitframe.colors.power[powertype].g, E.db.unitframe.colors.power[powertype].b, 1)
					else
						playerpowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
				else
					playerpowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				end
				playerpowerborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.playerpowerstrata)
				playerpowerborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.playerpowerlevel)

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G["ElvUF_Player_PowerBar"].backdrop and _G["ElvUF_Player_PowerBar"].backdrop.eltruismuniversalborders then
						_G["ElvUF_Player_PowerBar"].backdrop.eltruismuniversalborders:Kill()
						_G["ElvUF_Player_PowerBar"].backdrop.eltruismuniversalborders = nil
					end
				end
			end
		end

		--player castbar
		if E.db.ElvUI_EltreumUI.borders.playercastborder and E.db.unitframe.units.player.castbar.enable and E.db.unitframe.units.player.castbar.overlayOnFrame == "None" then
			if not _G["EltruismPlayerCastBarBorder"] then
				playercastbarborder = CreateFrame("Frame", "EltruismPlayerCastBarBorder", _G.ElvUF_Player_CastBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				playercastbarborder = _G["EltruismPlayerCastBarBorder"]
			end
			if E.db.unitframe.units.player.castbar.icon then
				if not E.db.unitframe.units.player.castbar.iconAttached then
					playercastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xplayercast + E.db.unitframe.units.player.castbar.iconSize, E.db.ElvUI_EltreumUI.borders.yplayercast)
					if E.db.unitframe.units.player.castbar.iconXOffset == 0 then
						if E.db.unitframe.units.player.castbar.iconPosition == "RIGHT" then
							playercastbarborder:SetPoint("CENTER", _G["ElvUF_Player_CastBar"], "CENTER", E.db.unitframe.units.player.castbar.iconSize/2, 0)
						elseif E.db.unitframe.units.player.castbar.iconPosition == "LEFT" then
							playercastbarborder:SetPoint("CENTER", _G["ElvUF_Player_CastBar"], "CENTER", -E.db.unitframe.units.player.castbar.iconSize/2, 0)
						end
					else
						playercastbarborder:SetPoint("CENTER", _G["ElvUF_Player_CastBar"], "CENTER", 0, 0)
					end
				elseif E.db.unitframe.units.player.castbar.iconAttached ~= false then
					playercastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xplayercast, E.db.ElvUI_EltreumUI.borders.yplayercast)
					--playercastbarborder:SetPoint("CENTER", _G["ElvUF_Player_CastBar"], "CENTER", -E.db.unitframe.units.player.castbar.iconSize/2, 0)
					playercastbarborder:SetPoint("CENTER", _G["ElvUF_Player_CastBar"].Holder, "CENTER", 0, 0)
				end

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G["ElvUF_Player_CastBar"].Icon and _G["ElvUF_Player_CastBar"].Icon.bg.eltruismuniversalborders then
						_G["ElvUF_Player_CastBar"].Icon.bg.eltruismuniversalborders:Kill()
						_G["ElvUF_Player_CastBar"].Icon.bg.eltruismuniversalborders = nil
					end
				end
			else
				playercastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xplayercast, E.db.ElvUI_EltreumUI.borders.yplayercast)
				playercastbarborder:SetPoint("CENTER", _G["ElvUF_Player_CastBar"], "CENTER", 0, 0)
			end
			playercastbarborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetcastsize,
			})
			playercastbarborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			playercastbarborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.playercaststrata)
			playercastbarborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.playercastlevel)

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G["ElvUF_Player_CastBar"].backdrop and _G["ElvUF_Player_CastBar"].backdrop.eltruismuniversalborders then
					_G["ElvUF_Player_CastBar"].backdrop.eltruismuniversalborders:Kill()
					_G["ElvUF_Player_CastBar"].backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--target
		if E.db.ElvUI_EltreumUI.borders.targetborder and E.db.unitframe.units.target.enable then
			if not _G["EltruismTargetBorder"] then
				targetborder = CreateFrame("Frame", "EltruismTargetBorder", _G.ElvUF_Target_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				targetborder = _G["EltruismTargetBorder"]
			end
			targetborder:SetSize(E.db.ElvUI_EltreumUI.borders.xtarget, E.db.ElvUI_EltreumUI.borders.ytarget)
			if PowerReadjust[E.db.unitframe.units.target.power.width] then
				targetborder:SetPoint("CENTER", _G.ElvUF_Target_HealthBar, "CENTER", 0 ,0)
			else
				targetborder:SetPoint("CENTER", _G.ElvUF_Target, "CENTER", 0 ,0)
			end
			targetborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
			})
			targetborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			targetborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.targetstrata)
			targetborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.targetlevel)

			if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.target.infoPanel.enable then
				targetborder:SetPoint("CENTER", _G.ElvUF_Target, "CENTER", 0, E.db.unitframe.units.target.infoPanel.height)
			end

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G["ElvUF_Target_HealthBar"].backdrop and _G["ElvUF_Target_HealthBar"].backdrop.eltruismuniversalborders then
					_G["ElvUF_Target_HealthBar"].backdrop.eltruismuniversalborders:Kill()
					_G["ElvUF_Target_HealthBar"].backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--target castbar
		if E.db.ElvUI_EltreumUI.borders.targetcastborder and E.db.unitframe.units.target.castbar.enable and E.db.unitframe.units.target.castbar.overlayOnFrame == "None" then
			if not _G["EltruismTargetCastBarBorder"] then
				targetcastbarborder = CreateFrame("Frame", "EltruismTargetCastBarBorder", _G.ElvUF_Target_CastBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				targetcastbarborder = _G["EltruismTargetCastBarBorder"]
			end
			if E.db.unitframe.units.target.castbar.icon then
				if not E.db.unitframe.units.target.castbar.iconAttached then
					targetcastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xcasttarget + E.db.unitframe.units.target.castbar.iconSize, E.db.ElvUI_EltreumUI.borders.ycasttarget)
					if E.db.unitframe.units.target.castbar.iconXOffset == 0 then
						if E.db.unitframe.units.target.castbar.iconPosition == "RIGHT" then
							targetcastbarborder:SetPoint("CENTER", _G["ElvUF_Target_CastBar"], "CENTER", E.db.unitframe.units.target.castbar.iconSize/2, 0)
						elseif E.db.unitframe.units.target.castbar.iconPosition == "LEFT" then
							targetcastbarborder:SetPoint("CENTER", _G["ElvUF_Target_CastBar"], "CENTER", -E.db.unitframe.units.target.castbar.iconSize/2, 0)
						end
					else
						targetcastbarborder:SetPoint("CENTER", _G["ElvUF_Target_CastBar"], "CENTER", 0, 0)
					end
				elseif E.db.unitframe.units.target.castbar.iconAttached ~= false then
					targetcastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xcasttarget, E.db.ElvUI_EltreumUI.borders.ycasttarget)
					--targetcastbarborder:SetPoint("CENTER", _G["ElvUF_Target_CastBar"], "CENTER", -E.db.unitframe.units.target.castbar.iconSize/2, 0)
					targetcastbarborder:SetPoint("CENTER", _G["ElvUF_Target_CastBar"].Holder, "CENTER", 0, 0)
				end

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G["ElvUF_Target_CastBar"].Icon and _G["ElvUF_Target_CastBar"].Icon.bg.eltruismuniversalborders then
						_G["ElvUF_Target_CastBar"].Icon.bg.eltruismuniversalborders:Kill()
						_G["ElvUF_Target_CastBar"].Icon.bg.eltruismuniversalborders = nil
					end
				end
			else
				targetcastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xcasttarget, E.db.ElvUI_EltreumUI.borders.ycasttarget)
				targetcastbarborder:SetPoint("CENTER", _G["ElvUF_Target_CastBar"].Holder, "CENTER", 0, 0)
			end
			targetcastbarborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetcastsize,
			})
			targetcastbarborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			targetcastbarborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.targetcaststrata)
			targetcastbarborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.targetcastlevel)

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G["ElvUF_Target_CastBar"].backdrop and _G["ElvUF_Target_CastBar"].backdrop.eltruismuniversalborders then
					_G["ElvUF_Target_CastBar"].backdrop.eltruismuniversalborders:Kill()
					_G["ElvUF_Target_CastBar"].backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--target power
		if E.db.unitframe.units.target.power.enable and (E.db.unitframe.units.target.power.width == "spaced" or E.db.unitframe.units.target.power.detachFromFrame) then
			if _G["ElvUF_Target_PowerBar"] and E.db.ElvUI_EltreumUI.borders.targetpower then
				if not _G["EltruismTargetPowerBorder"] then
					targetpowerborder = CreateFrame("Frame", "EltruismTargetPowerBorder", _G.ElvUF_Target_PowerBar, BackdropTemplateMixin and "BackdropTemplate")
				else
					targetpowerborder = _G["EltruismTargetPowerBorder"]
				end
				targetpowerborder:SetSize(E.db.ElvUI_EltreumUI.borders.targetpowersizex, E.db.ElvUI_EltreumUI.borders.targetpowersizey)
				targetpowerborder:SetPoint("CENTER", _G.ElvUF_Target_PowerBar, "CENTER", 0, 0)
				targetpowerborder:SetParent(_G.ElvUF_Target_PowerBar)
				targetpowerborder:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
				})
				targetpowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				targetpowerborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.targetpowerstrata)
				targetpowerborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.targetpowerlevel)

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G["ElvUF_Target_PowerBar"].backdrop and _G["ElvUF_Target_PowerBar"].backdrop.eltruismuniversalborders then
						_G["ElvUF_Target_PowerBar"].backdrop.eltruismuniversalborders:Kill()
						_G["ElvUF_Target_PowerBar"].backdrop.eltruismuniversalborders = nil
					end
				end
			end
		end

		--target of target
		if E.db.ElvUI_EltreumUI.borders.targettargetborder and E.db.unitframe.units.targettarget.enable then
			if not _G["EltruismTargetTargetBorder"] then
				targettargetborder = CreateFrame("Frame", "EltruismTargetTargetBorder", _G.ElvUF_TargetTarget_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				targettargetborder = _G["EltruismTargetTargetBorder"]
			end
			targettargetborder:SetSize(E.db.ElvUI_EltreumUI.borders.xtargettarget, E.db.ElvUI_EltreumUI.borders.ytargettarget)
			if PowerReadjust[E.db.unitframe.units.targettarget.power.width] then
				targettargetborder:SetPoint("CENTER", _G.ElvUF_TargetTarget_HealthBar, "CENTER", 0 ,0)
			else
				targettargetborder:SetPoint("CENTER", _G.ElvUF_TargetTarget, "CENTER", 0 ,0)
			end
			targettargetborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
			})
			targettargetborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			targettargetborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.targettargetstrata)
			targettargetborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.targettargetlevel)
			if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.targettarget.infoPanel.enable then
				targettargetborder:SetPoint("CENTER", _G.ElvUF_TargetTarget, "CENTER", 0, E.db.unitframe.units.targettarget.infoPanel.height)
			end

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G["ElvUF_TargetTarget_HealthBar"].backdrop and _G["ElvUF_TargetTarget_HealthBar"].backdrop.eltruismuniversalborders then
					_G["ElvUF_TargetTarget_HealthBar"].backdrop.eltruismuniversalborders:Kill()
					_G["ElvUF_TargetTarget_HealthBar"].backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--target of target power
		if E.db.unitframe.units.targettarget.power.enable and (E.db.unitframe.units.targettarget.power.width == "spaced" or E.db.unitframe.units.targettarget.power.detachFromFrame) then
			if _G["ElvUF_TargetTarget_PowerBar"] and E.db.ElvUI_EltreumUI.borders.targettargetpower then
				if not _G["EltruismTargetTargetPowerBorder"] then
					targettargetpowerborder = CreateFrame("Frame", "EltruismTargetTargetPowerBorder", _G.ElvUF_TargetTarget_PowerBar, BackdropTemplateMixin and "BackdropTemplate")
				else
					targettargetpowerborder = _G["EltruismTargetTargetPowerBorder"]
				end
				targettargetpowerborder:SetSize(E.db.ElvUI_EltreumUI.borders.targettargetpowersizex, E.db.ElvUI_EltreumUI.borders.targettargetpowersizey)
				targettargetpowerborder:SetPoint("CENTER", _G.ElvUF_TargetTarget_PowerBar, "CENTER", 0, 0)
				targettargetpowerborder:SetParent(_G.ElvUF_TargetTarget_PowerBar)
				targettargetpowerborder:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.playertargetsize,
				})
				targettargetpowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				targettargetpowerborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.targettargetpowerstrata)
				targettargetpowerborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.targettargetpowerlevel)

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G["ElvUF_TargetTarget_PowerBar"].backdrop and _G["ElvUF_TargetTarget_PowerBar"].backdrop.eltruismuniversalborders then
						_G["ElvUF_TargetTarget_PowerBar"].backdrop.eltruismuniversalborders:Kill()
						_G["ElvUF_TargetTarget_PowerBar"].backdrop.eltruismuniversalborders = nil
					end
				end
			end
		end

		--raid1
		if E.db.ElvUI_EltreumUI.borders.raidborders then --and not (self.raid1borderscreated) then
			if E.private.unitframe.disabledBlizzardFrames.raid then
				for l = 1,8 do
					for k = 1,5 do
						if _G['ElvUF_Raid1Group'..l..'UnitButton'..k] then
							local raid1border
							if not _G["EltruismRaid1Group"..l.."Border"..k] then
								raid1border = CreateFrame("Frame", "EltruismRaid1Group"..l.."Border"..k, _G['ElvUF_Raid1Group'..l..'UnitButton'..k], BackdropTemplateMixin and "BackdropTemplate")
								tinsert(raid1borderholder, raid1border)
							else
								raid1border = _G["EltruismRaid1Group"..l.."Border"..k]
							end
							raid1border:SetSize(E.db.ElvUI_EltreumUI.borders.raidsizex, E.db.ElvUI_EltreumUI.borders.raidsizey)
							if PowerReadjust[E.db.unitframe.units.raid1.power.width] then
								raid1border:SetPoint("CENTER", _G['ElvUF_Raid1Group'..l..'UnitButton'..k.."_HealthBar"], "CENTER")
							else
								raid1border:SetPoint("CENTER", _G['ElvUF_Raid1Group'..l..'UnitButton'..k], "CENTER")
							end
							raid1border:SetParent(_G['ElvUF_Raid1Group'..l..'UnitButton'..k])
							raid1border:SetBackdrop({
								edgeFile = bordertexture,
								edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
							})
							if E.db.ElvUI_EltreumUI.borders.classcolor then
								raid1border:SetBackdropBorderColor(1, 1, 1, 1)
							else
								raid1border:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
							end
							raid1border:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.raidstrata)
							raid1border:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.raidlevel)
							if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.raid1.infoPanel.enable then
								raid1border:SetPoint("CENTER", _G['ElvUF_Raid1Group'..l..'UnitButton'..k], "CENTER", 0, E.db.unitframe.units.raid1.infoPanel.height)
							end

							if E.db.ElvUI_EltreumUI.borders.universalborders then
								if _G['ElvUF_Raid1Group'..l..'UnitButton'..k].backdrop and _G['ElvUF_Raid1Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders then
									_G['ElvUF_Raid1Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders:Kill()
									_G['ElvUF_Raid1Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders = nil
								end
							end
						end
					end
				end
			else
				if _G["CompactRaidFrameContainer"] then
					if _G["CompactRaidGroup1Member1"] and _G["CompactRaidGroup1Member1"]:IsVisible() then
						for l = 1, 8 do
							for k = 1, 5 do
								if _G["CompactRaidGroup"..l.."Member"..k] then
									local raid1border
									if not _G["EltruismRaid1Group"..l.."Border"..k] then
										raid1border = CreateFrame("Frame", "EltruismRaid1Group"..l.."Border"..k, _G["CompactRaidGroup"..k.."Member"..l], BackdropTemplateMixin and "BackdropTemplate")
										tinsert(raid1borderholder, raid1border)
									else
										raid1border = _G["EltruismRaid1Group"..l.."Border"..k]
									end
									raid1border:SetSize(E.db.ElvUI_EltreumUI.borders.raidsizex, E.db.ElvUI_EltreumUI.borders.raidsizey)
									raid1border:SetPoint("CENTER", _G["CompactRaidGroup"..l.."Member"..k], "CENTER")
									raid1border:SetParent(_G["CompactRaidGroup"..l.."Member"..k])
									raid1border:SetBackdrop({
										edgeFile = bordertexture,
										edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
									})
									if E.db.ElvUI_EltreumUI.borders.classcolor then
										raid1border:SetBackdropBorderColor(1, 1, 1, 1)
									else
										raid1border:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
									end
									raid1border:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.raidstrata)
									raid1border:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.raidlevel)
								end
							end
						end
					elseif _G["CompactRaidFrame1"] and _G["CompactRaidFrame1"]:IsVisible() then
						for i = 1, 40 do
							if _G["CompactRaidFrame"..i] then
								local raid1border
								if not _G["EltruismRaid1GroupBorder"..i] then
									raid1border = CreateFrame("Frame", "EltruismRaid1GroupBorder"..i, _G["CompactRaidFrame"..i], BackdropTemplateMixin and "BackdropTemplate")
									tinsert(raid1borderholder, raid1border)
								else
									raid1border = _G["EltruismRaid1GroupBorder"..i]
								end
								raid1border:SetSize(E.db.ElvUI_EltreumUI.borders.raidsizex, E.db.ElvUI_EltreumUI.borders.raidsizey)
								raid1border:SetPoint("CENTER", _G["CompactRaidFrame"..i], "CENTER")
								raid1border:SetParent(_G["CompactRaidFrame"..i])
								raid1border:SetBackdrop({
									edgeFile = bordertexture,
									edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
								})
								if E.db.ElvUI_EltreumUI.borders.classcolor then
									raid1border:SetBackdropBorderColor(1, 1, 1, 1)
								else
									raid1border:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
								end
								raid1border:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.raidstrata)
								raid1border:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.raidlevel)
							end
						end
					end
				end
			end
		end

		--raid2
		if E.db.ElvUI_EltreumUI.borders.raid2borders then--and not (self.raid2borderscreated) then
			for l = 1,8 do
				for k = 1,5 do
					if _G['ElvUF_Raid2Group'..l..'UnitButton'..k] then
						local raid2border
						if not _G["EltruismRaid2Group"..l.."Border"..k] then
							raid2border = CreateFrame("Frame", "EltruismRaid2Group"..l.."Border"..k, _G['ElvUF_Raid2Group'..l..'UnitButton'..k], BackdropTemplateMixin and "BackdropTemplate")
							tinsert(raid2borderholder, raid2border)
						else
							raid2border = _G["EltruismRaid2Group"..l.."Border"..k]
						end
						raid2border:SetSize(E.db.ElvUI_EltreumUI.borders.raid2sizex, E.db.ElvUI_EltreumUI.borders.raid2sizey)
						if PowerReadjust[E.db.unitframe.units.raid2.power.width] then
							raid2border:SetPoint("CENTER", _G['ElvUF_Raid2Group'..l..'UnitButton'..k.."_HealthBar"], "CENTER")
						else
							raid2border:SetPoint("CENTER", _G['ElvUF_Raid2Group'..l..'UnitButton'..k], "CENTER")
						end
						raid2border:SetParent(_G['ElvUF_Raid2Group'..l..'UnitButton'..k])
						raid2border:SetBackdrop({
							edgeFile = bordertexture,
							edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
						})
						if E.db.ElvUI_EltreumUI.borders.classcolor then
							raid2border:SetBackdropBorderColor(1, 1, 1, 1)
						else
							raid2border:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
						end
						raid2border:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.raid2strata)
						raid2border:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.raid2level)
						if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.raid2.infoPanel.enable then
							raid2border:SetPoint("CENTER", _G['ElvUF_Raid2Group'..l..'UnitButton'..k], "CENTER", 0, E.db.unitframe.units.raid2.infoPanel.height)
						end

						if E.db.ElvUI_EltreumUI.borders.universalborders then
							if _G['ElvUF_Raid2Group'..l..'UnitButton'..k].backdrop and _G['ElvUF_Raid2Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders then
								_G['ElvUF_Raid2Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders:Kill()
								_G['ElvUF_Raid2Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders = nil
							end
						end
					end
				end
			end
		end

		--raid3
		if E.db.ElvUI_EltreumUI.borders.raid40borders then--and not (self.raid3borderscreated) then
			for l = 1,8 do
				for k = 1,5 do
					if _G['ElvUF_Raid3Group'..l..'UnitButton'..k] then
						local raid3border
						if not _G["EltruismRaid3Group"..l.."Border"..k] then
							raid3border = CreateFrame("Frame", "EltruismRaid3Group"..l.."Border"..k, _G['ElvUF_Raid3Group'..l..'UnitButton'..k], BackdropTemplateMixin and "BackdropTemplate")
							tinsert(raid3borderholder, raid3border)
						else
							raid3border = _G["EltruismRaid3Group"..l.."Border"..k]
						end
						raid3border:SetSize(E.db.ElvUI_EltreumUI.borders.raid40sizex, E.db.ElvUI_EltreumUI.borders.raid40sizey)
						if PowerReadjust[E.db.unitframe.units.raid3.power.width] then
							raid3border:SetPoint("CENTER", _G['ElvUF_Raid3Group'..l..'UnitButton'..k.."_HealthBar"], "CENTER")
						else
							raid3border:SetPoint("CENTER", _G['ElvUF_Raid3Group'..l..'UnitButton'..k], "CENTER")
						end
						raid3border:SetParent(_G['ElvUF_Raid3Group'..l..'UnitButton'..k])
						raid3border:SetBackdrop({
							edgeFile = bordertexture,
							edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
						})
						if E.db.ElvUI_EltreumUI.borders.classcolor then
							raid3border:SetBackdropBorderColor(1, 1, 1, 1)
						else
							raid3border:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
						end
						raid3border:SetFrameStrata("MEDIUM")
						raid3border:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.raid40strata)
						raid3border:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.raid40level)
						if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.raid3.infoPanel.enable then
							raid3border:SetPoint("CENTER", _G['ElvUF_Raid3Group'..l..'UnitButton'..k], "CENTER", 0, E.db.unitframe.units.raid3.infoPanel.height)
						end

						if E.db.ElvUI_EltreumUI.borders.universalborders then
							if _G['ElvUF_Raid3Group'..l..'UnitButton'..k].backdrop and _G['ElvUF_Raid3Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders then
								_G['ElvUF_Raid3Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders:Kill()
								_G['ElvUF_Raid3Group'..l..'UnitButton'..k].backdrop.eltruismuniversalborders = nil
							end
						end
					end
				end
			end
		end

		--focus
		if E.db.ElvUI_EltreumUI.borders.focusborder and E.db.unitframe.units.focus.enable and not E.Classic then
			if not _G["EltruismFocusBorder"] then
				focusborder = CreateFrame("Frame", "EltruismFocusBorder", _G.ElvUF_Focus_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				focusborder = _G["EltruismFocusBorder"]
			end
			focusborder:SetSize(E.db.ElvUI_EltreumUI.borders.xfocus, E.db.ElvUI_EltreumUI.borders.yfocus)
			if PowerReadjust[E.db.unitframe.units.focus.power.width] then
				focusborder:SetPoint("CENTER", _G.ElvUF_Focus_HealthBar, "CENTER", 0, 0)
			else
				focusborder:SetPoint("CENTER", _G.ElvUF_Focus, "CENTER", 0, 0)
			end
			focusborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.focussize,
			})
			focusborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			focusborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.focusstrata)
			focusborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.focuslevel)

			if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.focus.infoPanel.enable then
				focusborder:SetPoint("CENTER", _G.ElvUF_Focus, "CENTER", 0, E.db.unitframe.units.focus.infoPanel.height)
			end

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G['ElvUF_Focus_HealthBar'].backdrop and _G['ElvUF_Focus_HealthBar'].backdrop.eltruismuniversalborders then
					_G['ElvUF_Focus_HealthBar'].backdrop.eltruismuniversalborders:Kill()
					_G['ElvUF_Focus_HealthBar'].backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--focus castbar
		if E.db.ElvUI_EltreumUI.borders.focuscastborder and E.db.unitframe.units.focus.castbar.enable and not E.Classic then
			if not _G["EltruismFocusCastBarBorder"] then
				focuscastbarborder = CreateFrame("Frame", "EltruismFocusCastBarBorder", _G.ElvUF_Focus_CastBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				focuscastbarborder = _G["EltruismFocusCastBarBorder"]
			end
			if E.db.unitframe.units.focus.castbar.icon then
				if not E.db.unitframe.units.focus.castbar.iconAttached then
					focuscastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xcastfocus + E.db.unitframe.units.focus.castbar.iconSize, E.db.ElvUI_EltreumUI.borders.ycastfocus)
					if E.db.unitframe.units.focus.castbar.iconXOffset == 0 then
						if E.db.unitframe.units.focus.castbar.iconPosition == "RIGHT" then
							focuscastbarborder:SetPoint("CENTER", _G["ElvUF_Focus_CastBar"], "CENTER", E.db.unitframe.units.focus.castbar.iconSize/2, 0)
						elseif E.db.unitframe.units.focus.castbar.iconPosition == "LEFT" then
							focuscastbarborder:SetPoint("CENTER", _G["ElvUF_Focus_CastBar"], "CENTER", -E.db.unitframe.units.focus.castbar.iconSize/2, 0)
						end
					else
						focuscastbarborder:SetPoint("CENTER", _G["ElvUF_Focus_CastBar"], "CENTER", 0, 0)
					end
				elseif E.db.unitframe.units.focus.castbar.iconAttached ~= false then
					focuscastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xcastfocus, E.db.ElvUI_EltreumUI.borders.ycastfocus)
					--focuscastbarborder:SetPoint("CENTER", _G["ElvUF_Focus_CastBar"], "CENTER", -E.db.unitframe.units.focus.castbar.iconSize/2, 0)
					focuscastbarborder:SetPoint("CENTER", _G["ElvUF_Focus_CastBar"].Holder, "CENTER", 0, 0)
				end

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G['ElvUF_Focus_CastBar'].Icon and _G['ElvUF_Focus_CastBar'].Icon.bg.eltruismuniversalborders then
						_G['ElvUF_Focus_CastBar'].Icon.bg.eltruismuniversalborders:Kill()
						_G['ElvUF_Focus_CastBar'].Icon.bg.eltruismuniversalborders = nil
					end
				end
			else
				focuscastbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xcastfocus, E.db.ElvUI_EltreumUI.borders.ycastfocus)
				focuscastbarborder:SetPoint("CENTER", _G["ElvUF_Focus_CastBar"].Holder, "CENTER", 0, 0)
			end
			focuscastbarborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.focussize,
			})
			focuscastbarborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			focuscastbarborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.focuscaststrata)
			focuscastbarborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.focuscastlevel)

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G['ElvUF_Focus_CastBar'].backdrop and _G['ElvUF_Focus_CastBar'].backdrop.eltruismuniversalborders then
					_G['ElvUF_Focus_CastBar'].backdrop.eltruismuniversalborders:Kill()
					_G['ElvUF_Focus_CastBar'].backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--focus power
		if E.db.unitframe.units.focus.power.enable and (E.db.unitframe.units.focus.power.width == "spaced" or E.db.unitframe.units.focus.power.detachFromFrame) then
			if _G["ElvUF_Focus_PowerBar"] and E.db.ElvUI_EltreumUI.borders.focuspowerborder then
				if not _G["EltruismFocusPowerBorder"] then
					focuspowerborder = CreateFrame("Frame", "EltruismFocusPowerBorder", _G.ElvUF_Focus_PowerBar, BackdropTemplateMixin and "BackdropTemplate")
				else
					focuspowerborder = _G["EltruismFocusPowerBorder"]
				end
				focuspowerborder:SetSize(E.db.ElvUI_EltreumUI.borders.xfocuspower, E.db.ElvUI_EltreumUI.borders.yfocuspower)
				focuspowerborder:SetPoint("CENTER", _G.ElvUF_Focus_PowerBar, "CENTER", 0, 0)
				focuspowerborder:SetParent(_G.ElvUF_Focus_PowerBar)
				focuspowerborder:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.focussize,
				})
				focuspowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				focuspowerborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.focuspowerstrata)
				focuspowerborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.focuspowerlevel)

				if E.db.ElvUI_EltreumUI.borders.universalborders then
					if _G['ElvUF_Focus_PowerBar'].backdrop and _G['ElvUF_Focus_PowerBar'].backdrop.eltruismuniversalborders then
						_G['ElvUF_Focus_PowerBar'].backdrop.eltruismuniversalborders:Kill()
						_G['ElvUF_Focus_PowerBar'].backdrop.eltruismuniversalborders = nil
					end
				end
			end
		end

		--focustarget
		if E.db.ElvUI_EltreumUI.borders.focustargetborder and E.db.unitframe.units.focustarget.enable and not E.Classic then
			if not _G["EltruismFocusTargetBorder"] then
				focustargetborder = CreateFrame("Frame", "EltruismFocusTargetBorder", _G.ElvUF_FocusTarget_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				focustargetborder = _G["EltruismFocusTargetBorder"]
			end
			focustargetborder:SetSize(E.db.ElvUI_EltreumUI.borders.xfocustarget, E.db.ElvUI_EltreumUI.borders.yfocustarget)
			if PowerReadjust[E.db.unitframe.units.focustarget.power.width] then
				focustargetborder:SetPoint("CENTER", _G.ElvUF_FocusTarget_HealthBar, "CENTER", 0, 0)
			else
				focustargetborder:SetPoint("CENTER", _G.ElvUF_FocusTarget, "CENTER", 0, 0)
			end
			focustargetborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.focussize,
			})
			focustargetborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			focustargetborder:SetFrameStrata("LOW")

			if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.focustarget.infoPanel.enable then
				focustargetborder:SetPoint("CENTER", _G.ElvUF_FocusTarget, "CENTER", 0, E.db.unitframe.units.focustarget.infoPanel.height)
			end

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G['ElvUF_FocusTarget_HealthBar'].backdrop and _G['ElvUF_FocusTarget_HealthBar'].backdrop.eltruismuniversalborders then
					_G['ElvUF_FocusTarget_HealthBar'].backdrop.eltruismuniversalborders:Kill()
					_G['ElvUF_FocusTarget_HealthBar'].backdrop.eltruismuniversalborders = nil
				end
			end
		end

		--bossborder
		if E.db.ElvUI_EltreumUI.borders.bossborder and E.db.unitframe.units.boss.enable and not E.Classic then
			for i = 1,8 do
				if _G["ElvUF_Boss"..i] then
					if not _G["EltruismBossBorder"..i] then
						bossborder = CreateFrame("Frame", "EltruismBossBorder"..i, _G["ElvUF_Boss"..i], BackdropTemplateMixin and "BackdropTemplate")
					else
						bossborder = _G["EltruismBossBorder"..i]
					end
					bossborder:SetSize(E.db.ElvUI_EltreumUI.borders.xboss, E.db.ElvUI_EltreumUI.borders.yboss)
					if PowerReadjust[E.db.unitframe.units.boss.power.width] then
						bossborder:SetPoint("CENTER", _G["ElvUF_Boss"..i.."_HealthBar"], "CENTER")
					else
						bossborder:SetPoint("CENTER", _G["ElvUF_Boss"..i], "CENTER")
					end
					bossborder:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.bosssize,
					})
					if UnitExists("boss"..i) and E.db.ElvUI_EltreumUI.borders.classcolor then
						local reactionboss= UnitReaction("boss"..i, "player")
						if reactionboss >= 5 then
							bossborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						elseif reactionboss == 4 then
							bossborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						elseif reactionboss == 3 then
							bossborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						elseif reactionboss == 2 or reactionboss == 1 then
							bossborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
					else
						bossborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
					bossborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.bossstrata)
					bossborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.bosslevel)
					if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.boss.infoPanel.enable then
						bossborder:SetPoint("CENTER", _G["ElvUF_Boss"..i], "CENTER", 0, E.db.unitframe.units.boss.infoPanel.height)
					end

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if _G["ElvUF_Boss"..i].backdrop and _G["ElvUF_Boss"..i].backdrop.eltruismuniversalborders then
							_G["ElvUF_Boss"..i].backdrop.eltruismuniversalborders:Kill()
							_G["ElvUF_Boss"..i].backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--arenaborder
		if E.db.ElvUI_EltreumUI.borders.arenaborder and E.db.unitframe.units.arena.enable and not E.Classic then
			for i = 1,8 do
				if _G["ElvUF_Arena"..i] then
					if not _G["EltruismArenaBorder"..i] then
						arenaborder = CreateFrame("Frame", "EltruismArenaBorder"..i, _G["ElvUF_Arena"..i], BackdropTemplateMixin and "BackdropTemplate")
					else
						arenaborder = _G["EltruismArenaBorder"..i]
					end
					arenaborder:SetSize(E.db.ElvUI_EltreumUI.borders.xarena, E.db.ElvUI_EltreumUI.borders.yarena)
					if PowerReadjust[E.db.unitframe.units.arena.power.width] then
						arenaborder:SetPoint("CENTER", _G["ElvUF_Arena"..i.."_HealthBar"], "CENTER")
					else
						arenaborder:SetPoint("CENTER", _G["ElvUF_Arena"..i], "CENTER")
					end
					arenaborder:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.arenasize,
					})
					if UnitExists("arena"..i) and E.db.ElvUI_EltreumUI.borders.classcolor then
						local reactionarena= UnitReaction("arena"..i, "player")
						if reactionarena >= 5 then
							arenaborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						elseif reactionarena == 4 then
							arenaborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						elseif reactionarena == 3 then
							arenaborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						elseif reactionarena == 2 or reactionarena == 1 then
							arenaborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
					else
						arenaborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
					arenaborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.arenastrata)
					arenaborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.arenalevel)
					if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.arena.infoPanel.enable then
						arenaborder:SetPoint("CENTER", _G["ElvUF_Arena"..i], "CENTER", 0, E.db.unitframe.units.arena.infoPanel.height)
					end

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if _G["ElvUF_Arena"..i].backdrop and _G["ElvUF_Arena"..i].backdrop.eltruismuniversalborders then
							_G["ElvUF_Arena"..i].backdrop.eltruismuniversalborders:Kill()
							_G["ElvUF_Arena"..i].backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--tanks
		if E.db.ElvUI_EltreumUI.borders.tankassistborders and E.db.unitframe.units.tank.enable then
			for k = 1,8 do
				if _G['ElvUF_TankUnitButton'..k] then
					local tankborder
					if not _G["ElvUF_TankUnitButton"..k.."Border"] then
						tankborder = CreateFrame("Frame", "ElvUF_TankUnitButton"..k.."Border", _G['ElvUF_TankUnitButton'..k], BackdropTemplateMixin and "BackdropTemplate")
						tinsert(tankborderholder, tankborder)
					else
						tankborder = _G["ElvUF_TankUnitButton"..k.."Border"]
					end
					tankborder:SetSize(E.db.ElvUI_EltreumUI.borders.tankassistsizex, E.db.ElvUI_EltreumUI.borders.tankassistsizey)
					tankborder:SetPoint("CENTER", _G['ElvUF_TankUnitButton'..k], "CENTER")
					tankborder:SetParent(_G['ElvUF_TankUnitButton'..k])
					tankborder:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.tankassistsize,
					})
					if E.db.ElvUI_EltreumUI.borders.classcolor then
						tankborder:SetBackdropBorderColor(1, 1, 1, 1)
					else
						tankborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
					tankborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.tankassiststrata)
					tankborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.tankassistlevel)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if _G["ElvUF_TankUnitButton"..k].backdrop and _G["ElvUF_TankUnitButton"..k].backdrop.eltruismuniversalborders then
							_G["ElvUF_TankUnitButton"..k].backdrop.eltruismuniversalborders:Kill()
							_G["ElvUF_TankUnitButton"..k].backdrop.eltruismuniversalborders = nil
						end
					end
				end

				if _G['ElvUF_AssistUnitButton'..k] then
					local assistborder
					if not _G["ElvUF_AssistUnitButton"..k.."Border"] then
						assistborder = CreateFrame("Frame", "ElvUF_AssistUnitButton"..k.."Border", _G['ElvUF_AssistUnitButton'..k], BackdropTemplateMixin and "BackdropTemplate")
						tinsert(assistborderholder, assistborder)
					else
						assistborder = _G["ElvUF_AssistUnitButton"..k.."Border"]
					end
					assistborder:SetSize(E.db.ElvUI_EltreumUI.borders.tankassistsizex, E.db.ElvUI_EltreumUI.borders.tankassistsizey)
					assistborder:SetPoint("CENTER", _G['ElvUF_AssistUnitButton'..k], "CENTER")
					assistborder:SetParent(_G['ElvUF_AssistUnitButton'..k])
					assistborder:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.tankassistsize,
					})
					if E.db.ElvUI_EltreumUI.borders.classcolor then
						assistborder:SetBackdropBorderColor(1, 1, 1, 1)
					else
						assistborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
					assistborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.tankassiststrata)
					assistborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.tankassistlevel)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if _G["ElvUF_AssistUnitButton"..k].backdrop and _G["ElvUF_AssistUnitButton"..k].backdrop.eltruismuniversalborders then
							_G["ElvUF_AssistUnitButton"..k].backdrop.eltruismuniversalborders:Kill()
							_G["ElvUF_AssistUnitButton"..k].backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end
	end
end

function ElvUI_EltreumUI:PartyBorders()
	if E.private.unitframe.enable then
		--party
		if E.db.ElvUI_EltreumUI.borders.partyborders and E.db.unitframe.units.party.enable then
			for i = 1,5 do
				if _G["ElvUF_PartyGroup1UnitButton"..i] then
					if not _G["EltruismPartyBorder"..i] then
						partyborder = CreateFrame("Frame", "EltruismPartyBorder"..i, _G["ElvUF_PartyGroup1UnitButton"..i], BackdropTemplateMixin and "BackdropTemplate")
						tinsert(partyborderholder, partyborder)
					else
						partyborder = _G["EltruismPartyBorder"..i]
					end
					partyborder:SetSize(E.db.ElvUI_EltreumUI.borders.partysizex, E.db.ElvUI_EltreumUI.borders.partysizey)
					if PowerReadjust[E.db.unitframe.units.party.power.width] then
						partyborder:SetPoint("CENTER", _G["ElvUF_PartyGroup1UnitButton"..i.."_HealthBar"], "CENTER")
					else
						partyborder:SetPoint("CENTER", _G["ElvUF_PartyGroup1UnitButton"..i], "CENTER")
					end
					partyborder:SetParent(_G["ElvUF_PartyGroup1UnitButton"..i])
					partyborder:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
					})
					local _, buttonclass = UnitClass(_G["ElvUF_PartyGroup1UnitButton"..i].__unit)
					if E.db.ElvUI_EltreumUI.borders.classcolor then
						if buttonclass and E:NotSecretValue(buttonclass) then
						local classColor = GetClassColor(buttonclass)
						partyborder:SetBackdropBorderColor(classColor.r, classColor.g, classColor.b, 1)
						else
							partyborder:SetBackdropBorderColor(1, 1, 1, 1)
						end
					else
						partyborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
					partyborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.partystrata)
					partyborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.partylevel)
					if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.party.infoPanel.enable then
						partyborder:SetPoint("CENTER", _G["ElvUF_PartyGroup1UnitButton"..i], "CENTER", 0, E.db.unitframe.units.party.infoPanel.height)
					end

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if _G["ElvUF_PartyGroup1UnitButton"..i].backdrop and _G["ElvUF_PartyGroup1UnitButton"..i].backdrop.eltruismuniversalborders then
							_G["ElvUF_PartyGroup1UnitButton"..i].backdrop.eltruismuniversalborders:Kill()
							_G["ElvUF_PartyGroup1UnitButton"..i].backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end
	end
end

function ElvUI_EltreumUI:PetBorders()
	if E.private.unitframe.enable then
		--pet
		if E.db.ElvUI_EltreumUI.borders.petborder and E.db.unitframe.units.pet.enable then
			local ElvUF_Pet_HealthBar = _G.ElvUF_Pet_HealthBar
			local ElvUF_Pet = _G.ElvUF_Pet

			if not _G["EltruismPetBorder"] then
				petborder = CreateFrame("Frame", "EltruismPetBorder", ElvUF_Pet_HealthBar, BackdropTemplateMixin and "BackdropTemplate")
			else
				petborder = _G["EltruismPetBorder"]
			end
			petborder:SetSize(E.db.ElvUI_EltreumUI.borders.petsizex, E.db.ElvUI_EltreumUI.borders.petsizey)
			if PowerReadjust[E.db.unitframe.units.pet.power.width] then
				petborder:SetPoint("CENTER", ElvUF_Pet_HealthBar,"CENTER", 0, 0)
			else
				petborder:SetPoint("CENTER", ElvUF_Pet,"CENTER", 0, 0)
			end
			petborder:SetBackdrop({
				edgeFile = bordertexture,
				edgeSize = E.db.ElvUI_EltreumUI.borders.petsize,
			})
			local reaction = UnitReaction("pet", "player")
			local reactionColor = ElvUF.colors.reaction[reaction]
			if reactionColor then
				petborder:SetBackdropBorderColor(reactionColor.r, reactionColor.g, reactionColor.b, 1)
			else
				petborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			end
			petborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.petstrata)
			petborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.petlevel)
			if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and E.db.unitframe.units.pet.infoPanel.enable then
				petborder:SetPoint("CENTER", ElvUF_Pet, "CENTER", 0, E.db.unitframe.units.pet.infoPanel.height)
			end

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if ElvUF_Pet_HealthBar.backdrop and ElvUF_Pet_HealthBar.backdrop.eltruismuniversalborders then
					ElvUF_Pet_HealthBar.backdrop.eltruismuniversalborders:Kill()
					ElvUF_Pet_HealthBar.backdrop.eltruismuniversalborders = nil
				end
			end
		end
	end
end

local function BordersPart2()

	--elvui action bars (has to be split because it bar can be different sizes)
	if E.private.actionbar.enable and not IsAddOnLoaded("ElvUI_ActionBarMasks") then
		--action bar 1
		if E.db.ElvUI_EltreumUI.borders.bar1borders and E.db.actionbar.bar1.enabled then
			for i = 1,12 do
				local v = _G["ElvUI_Bar1Button"..i]
				if v then
					if not _G["EltruismAB1Border"..i] then
						barborder1 = CreateFrame("Frame", "EltruismAB1Border"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						barborder1 = _G["EltruismAB1Border"..i]
					end
					barborder1:SetSize(E.db.ElvUI_EltreumUI.borders.bar1xborder, E.db.ElvUI_EltreumUI.borders.bar1yborder)
					barborder1:SetPoint("CENTER", v, "CENTER")
					barborder1:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.baredgesize,
					})
					barborder1:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					barborder1:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.bar1strata)
					barborder1:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.bar1level)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--bar2
		if E.db.ElvUI_EltreumUI.borders.bar2borders and E.db.actionbar.bar2.enabled then
			for i = 1,12 do
				local v = _G["ElvUI_Bar2Button"..i]
				if v then
					if not _G["EltruismAB2Border"..i] then
						barborder2 = CreateFrame("Frame", "EltruismAB2Border"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						barborder2 = _G["EltruismAB2Border"..i]
					end
					barborder2:SetSize(E.db.ElvUI_EltreumUI.borders.bar2xborder, E.db.ElvUI_EltreumUI.borders.bar2yborder)
					barborder2:SetPoint("CENTER", v, "CENTER")
					barborder2:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.baredgesize,
					})
					barborder2:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					barborder2:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.bar2strata)
					barborder2:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.bar2level)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--bar3
		if E.db.ElvUI_EltreumUI.borders.bar3borders and E.db.actionbar.bar3.enabled then
			for i = 1,12 do
				local v = _G["ElvUI_Bar3Button"..i]
				if v then
					if not _G["EltruismAB3Border"..i] then
						barborder3 = CreateFrame("Frame", "EltruismAB3Border"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						barborder3 = _G["EltruismAB3Border"..i]
					end
					barborder3:SetSize(E.db.ElvUI_EltreumUI.borders.bar3xborder, E.db.ElvUI_EltreumUI.borders.bar3yborder)
					barborder3:SetPoint("CENTER", v, "CENTER")
					barborder3:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.baredgesize,
					})
					barborder3:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					barborder3:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.bar3strata)
					barborder3:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.bar3level)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--bar4
		if E.db.ElvUI_EltreumUI.borders.bar4borders and E.db.actionbar.bar4.enabled then
			for i = 1,12 do
				local v = _G["ElvUI_Bar4Button"..i]
				if v then
					if not _G["EltruismAB4Border"..i] then
						barborder4 = CreateFrame("Frame", "EltruismAB4Border"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						barborder4 = _G["EltruismAB4Border"..i]
					end
					barborder4:SetSize(E.db.ElvUI_EltreumUI.borders.bar4xborder, E.db.ElvUI_EltreumUI.borders.bar4yborder)
					barborder4:SetPoint("CENTER", v, "CENTER")
					barborder4:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.baredgesize,
					})
					barborder4:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					barborder4:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.bar4strata)
					barborder4:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.bar4level)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--bar5
		if E.db.ElvUI_EltreumUI.borders.bar5borders and E.db.actionbar.bar5.enabled then
			for i = 1,12 do
				local v = _G["ElvUI_Bar5Button"..i]
				if v then
					if not _G["EltruismAB5Border"..i] then
						barborder5 = CreateFrame("Frame", "EltruismAB5Border"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						barborder5 = _G["EltruismAB5Border"..i]
					end
					barborder5:SetSize(E.db.ElvUI_EltreumUI.borders.bar5xborder, E.db.ElvUI_EltreumUI.borders.bar5yborder)
					barborder5:SetPoint("CENTER", v, "CENTER")
					barborder5:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.baredgesize,
					})
					barborder5:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					barborder5:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.bar5strata)
					barborder5:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.bar5level)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--bar6
		if E.db.ElvUI_EltreumUI.borders.bar6borders and E.db.actionbar.bar6.enabled then
			for i = 1,12 do
				local v = _G["ElvUI_Bar6Button"..i]
				if v then
					if not _G["EltruismAB6Border"..i] then
						barborder6 = CreateFrame("Frame", "EltruismAB6Border"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						barborder6 = _G["EltruismAB6Border"..i]
					end
					barborder6:SetSize(E.db.ElvUI_EltreumUI.borders.bar6xborder, E.db.ElvUI_EltreumUI.borders.bar6yborder)
					barborder6:SetPoint("CENTER", v, "CENTER")
					barborder6:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.baredgesize,
					})
					barborder6:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					barborder6:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.bar6strata)
					barborder6:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.bar6level)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--stances
		if E.db.ElvUI_EltreumUI.borders.stanceborders and E.db.actionbar.stanceBar.enabled then
			for i = 1,10 do
				local v = _G["ElvUI_StanceBarButton"..i]
				if v then
					if not _G["EltruismStanceBorder"..i] then
						stanceborder = CreateFrame("Frame", "EltruismStanceBorder"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						stanceborder = _G["EltruismStanceBorder"..i]
					end
					stanceborder:SetSize(E.db.ElvUI_EltreumUI.borders.stancexborder, E.db.ElvUI_EltreumUI.borders.stanceyborder)
					stanceborder:SetPoint("CENTER", v, "CENTER")
					stanceborder:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.stanceedgesize,
					})
					stanceborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					stanceborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.stancestrata)
					stanceborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.stancelevel)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end

		--pet action bars
		if E.db.ElvUI_EltreumUI.borders.petactionborders and E.db.actionbar.barPet.enabled then
			for i = 1,10 do
				local v = _G["PetActionButton"..i]
				if v then
					if not _G["EltruismPetActionBorder"..i] then
						petactionborder = CreateFrame("Frame", "EltruismPetActionBorder"..i, v, BackdropTemplateMixin and "BackdropTemplate")
					else
						petactionborder = _G["EltruismPetActionBorder"..i]
					end
					petactionborder:SetSize(E.db.ElvUI_EltreumUI.borders.petactionxborder, E.db.ElvUI_EltreumUI.borders.petactionyborder)
					petactionborder:SetPoint("CENTER", v, "CENTER")
					petactionborder:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.petactionedgesize,
					})
					petactionborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					petactionborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.petabstrata)
					petactionborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.petablevel)

					if E.db.ElvUI_EltreumUI.borders.universalborders then
						if v.eltruismuniversalborders then
							v.eltruismuniversalborders:Kill()
							v.eltruismuniversalborders = nil
						elseif v.backdrop and v.backdrop.eltruismuniversalborders then
							v.backdrop.eltruismuniversalborders:Kill()
							v.backdrop.eltruismuniversalborders = nil
						end
					end
				end
			end
		end
	end

	--wotlk shaman totem bar
	--[[if E.Mists or E.TBC or E.Wrath and E.myclass == 'SHAMAN' and E.db.ElvUI_EltreumUI.borders.totembar then
		local borderstotemaction = {}
		local borderstotemfly = {}
		for i = 1,4 do
			tinsert(borderstotemaction, _G["MultiCastActionButton"..i])
		end
		tinsert(borderstotemaction, _G["MultiCastSummonSpellButton"])
		tinsert(borderstotemaction, _G["MultiCastRecallSpellButton"])
		local function createtotemborders()
			for i,v in pairs(borderstotemaction) do
				if not _G["EltruismTotemBorderAction"..i] then
					totemborderaction = CreateFrame("Frame", "EltruismTotemBorderAction"..i, v, BackdropTemplateMixin and "BackdropTemplate")
				else
					totemborderaction = _G["EltruismTotemBorderAction"..i]
				end
				totemborderaction:SetSize(E.db.ElvUI_EltreumUI.borders.totemxborder, E.db.ElvUI_EltreumUI.borders.totemyborder)
				totemborderaction:SetPoint("CENTER", v, "CENTER")
				totemborderaction:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.totemedgesize,
				})
				totemborderaction:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				totemborderaction:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.totemstrata)
				totemborderaction:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.totemlevel)
			end
		end
		createtotemborders()

		local function createtotemflyborders()
			for i = 1,7 do
				tinsert(borderstotemfly, _G["MultiCastFlyoutButton"..i])
			end
			for i,v in pairs(borderstotemfly) do
				if not _G["EltruismTotemBorderFly"..i] then
					totemborderfly = CreateFrame("Frame", "EltruismTotemBorderFly"..i, v, BackdropTemplateMixin and "BackdropTemplate")
				else
					totemborderfly = _G["EltruismTotemBorderFly"..i]
				end
				totemborderfly:SetSize(E.db.ElvUI_EltreumUI.borders.totemxborder, E.db.ElvUI_EltreumUI.borders.totemyborder)
				totemborderfly:SetPoint("CENTER", v, "CENTER")
				totemborderfly:SetBackdrop({
					edgeFile = bordertexture,
					edgeSize = E.db.ElvUI_EltreumUI.borders.totemedgesize,
				})
				totemborderfly:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
				--totemborderfly:SetFrameLevel(1)
			end
		end
		hooksecurefunc("MultiCastFlyoutFrame_ToggleFlyout", function()
			if not _G["EltruismTotemBorderFly7"] then
				createtotemflyborders()
			end
		end)
	end]]

	--nameplate power bar
	if E.db.ElvUI_EltreumUI.borders.powerbarborder and _G.EltruismPowerBar then
		local EltruismPowerBar = _G.EltruismPowerBar
		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if EltruismPowerBar.eltruismuniversalborders then
				EltruismPowerBar.eltruismuniversalborders:Kill()
				EltruismPowerBar.eltruismuniversalborders = nil
			end
			if EltruismPowerBar.backdrop and EltruismPowerBar.backdrop.eltruismuniversalborders then
				EltruismPowerBar.backdrop.eltruismuniversalborders:Kill()
				EltruismPowerBar.backdrop.eltruismuniversalborders = nil
			end
		end
		if not _G["EltruismNameplatePowerBarBorder"] then
			powerbarborder = CreateFrame("Frame", "EltruismNameplatePowerBarBorder", EltruismPowerBar, BackdropTemplateMixin and "BackdropTemplate")
		else
			powerbarborder = _G["EltruismNameplatePowerBarBorder"]
		end
		powerbarborder:SetSize(E.db.ElvUI_EltreumUI.borders.xpowerbar, E.db.ElvUI_EltreumUI.borders.ypowerbar)
		powerbarborder:SetPoint("CENTER", EltruismPowerBar, "CENTER", 0, 0)
		powerbarborder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.powerbarsize,
		})
		powerbarborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		powerbarborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.powerbarstrata)
		powerbarborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.powerbarlevel)
	end

	-- minimap
	if E.private.general.minimap.enable ~= false and E.db.ElvUI_EltreumUI.borders.minimapborder and not (E.db.ElvUI_EltreumUI.otherstuff.minimapcardinaldirections.circle and E.db.ElvUI_EltreumUI.otherstuff.minimapcardinaldirections.rotate) then
		if not _G["EltruismMiniMapBorderFrame"] then
			MinimapBorder = CreateFrame("Frame", "EltruismMiniMapBorderFrame", _G["Minimap"], BackdropTemplateMixin and "BackdropTemplate")
		else
			MinimapBorder = _G["EltruismMiniMapBorderFrame"]
		end
		MinimapBorder:SetSize(E.db.ElvUI_EltreumUI.borders.minimapsizex, E.db.ElvUI_EltreumUI.borders.minimapsizey)
		MinimapBorder:SetParent(_G["Minimap"])
		MinimapBorder:SetBackdrop({
			edgeFile = bordertexture,
			--edgeSize = E.db.ElvUI_EltreumUI.borders.baredgesize, --13
			edgeSize = E.db.ElvUI_EltreumUI.borders.minimapsize,
		})
		MinimapBorder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		MinimapBorder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.minimapstrata)
		MinimapBorder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.minimaplevel)

		if not E.db.datatexts.panels.MinimapPanel.backdrop or not E.db.datatexts.panels.MinimapPanel.enable then
			MinimapBorder:SetPoint("CENTER", _G["MinimapBackdrop"],"CENTER", 0, 0)
		else
			MinimapBorder:SetPoint("CENTER", _G["ElvUI_MinimapHolder"],"CENTER", 0, 0)
		end

		if IsAddOnLoaded("ElvUI_SLE") and E.private.sle.minimap.rectangle then --Shadow and Light Rectangle Minimap
			rectangleminimapdetect:SetPoint("TOPRIGHT", _G["Minimap"].backdrop ,"TOPRIGHT", 0, 0)
			rectangleminimapdetect:SetPoint("BOTTOMLEFT", _G["MinimapPanel"] ,"BOTTOMLEFT", 0, 0)

			MinimapBorder:SetPoint("CENTER", rectangleminimapdetect ,"CENTER", 0, 0)
			if not E.db.datatexts.panels.MinimapPanel.backdrop or not E.db.datatexts.panels.MinimapPanel.enable then
				MinimapBorder:SetPoint("CENTER", _G["Minimap"].backdrop.Center ,"CENTER", 0, 0)
			end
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
		elseif IsAddOnLoaded("ElvUI_WindTools") and E.db.WT.maps.rectangleMinimap.enable then --Windtools rectangle minimap
			MinimapBorder:SetPoint("CENTER", _G["MinimapBackdrop"] ,"CENTER", 0, 0)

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
		end

		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if _G["Minimap"].eltruismuniversalborders then
				_G["Minimap"].eltruismuniversalborders:Kill()
				_G["Minimap"].eltruismuniversalborders = nil
			elseif _G["Minimap"].backdrop and _G["Minimap"].backdrop.eltruismuniversalborders then
				_G["Minimap"].backdrop.eltruismuniversalborders:Kill()
				_G["Minimap"].backdrop.eltruismuniversalborders = nil
			end
		end
	end

	--chat
	if E.private.chat.enable and E.db.ElvUI_EltreumUI.borders.chatborder then
		--left chat
		if not _G["EltruismLeftChatBorderFrame"] then
			LeftChatBorder = CreateFrame("Frame", "EltruismLeftChatBorderFrame", _G["LeftChatPanel"], BackdropTemplateMixin and "BackdropTemplate")
		else
			LeftChatBorder = _G["EltruismLeftChatBorderFrame"]
		end
		LeftChatBorder:SetParent(_G["LeftChatPanel"].backdrop)
		LeftChatBorder:SetSize(E.db.ElvUI_EltreumUI.borders.leftchatborderx, E.db.ElvUI_EltreumUI.borders.leftchatbordery)
		LeftChatBorder:SetPoint("CENTER", _G["LeftChatMover"] ,"CENTER")
		LeftChatBorder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.chatsize, --13
		})
		LeftChatBorder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		LeftChatBorder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.leftchatstrata)
		LeftChatBorder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.leftchatlevel)

		--right chat
		if not _G["EltruismRightChatBorderFrame"] then
			RightChatBorder = CreateFrame("Frame", "EltruismRightChatBorderFrame", _G["RightChatPanel"], BackdropTemplateMixin and "BackdropTemplate")
		else
			RightChatBorder = _G["EltruismRightChatBorderFrame"]
		end
		RightChatBorder:SetParent(_G["RightChatPanel"].backdrop)
		RightChatBorder:SetSize(E.db.ElvUI_EltreumUI.borders.rightchatborderx, E.db.ElvUI_EltreumUI.borders.rightchatbordery)
		RightChatBorder:SetPoint("CENTER", _G["RightChatMover"] ,"CENTER")
		RightChatBorder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.chatsize, --13
		})
		RightChatBorder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		RightChatBorder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.rightchatstrata)
		RightChatBorder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.rightchatlevel)

		if E.db.chat.panelBackdrop == "RIGHT" then
			LeftChatBorder:Hide()
		elseif E.db.chat.panelBackdrop == "LEFT" then
			RightChatBorder:Hide()
		elseif E.db.chat.panelBackdrop == "HIDEBOTH" then
			LeftChatBorder:Hide()
			RightChatBorder:Hide()
		end

		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if _G["LeftChatPanel"].eltruismuniversalborders then
				_G["LeftChatPanel"].eltruismuniversalborders:Kill()
				_G["LeftChatPanel"].eltruismuniversalborders = nil
			elseif _G["LeftChatPanel"].backdrop and _G["LeftChatPanel"].backdrop.eltruismuniversalborders then
				_G["LeftChatPanel"].backdrop.eltruismuniversalborders:Kill()
				_G["LeftChatPanel"].backdrop.eltruismuniversalborders = nil
			end
			if _G["RightChatPanel"].eltruismuniversalborders then
				_G["RightChatPanel"].eltruismuniversalborders:Kill()
				_G["RightChatPanel"].eltruismuniversalborders = nil
			elseif _G["RightChatPanel"].backdrop and _G["RightChatPanel"].backdrop.eltruismuniversalborders then
				_G["RightChatPanel"].backdrop.eltruismuniversalborders:Kill()
				_G["RightChatPanel"].backdrop.eltruismuniversalborders = nil
			end
		end
	end

	--databars
	if E.db.databars.experience.enable and E.db.ElvUI_EltreumUI.borders.experiencebar and _G.ElvUI_ExperienceBar then
		if not _G["EltruismExperienceBorder"] then
			experienceborder = CreateFrame("Frame", "EltruismExperienceBorder", _G.ElvUI_ExperienceBar, BackdropTemplateMixin and "BackdropTemplate")
		else
			experienceborder = _G["EltruismExperienceBorder"]
		end
		experienceborder:SetSize(E.db.ElvUI_EltreumUI.borders.experiencebarsizex, E.db.ElvUI_EltreumUI.borders.experiencebarsizey)
		experienceborder:SetPoint("CENTER", _G.ElvUI_ExperienceBar, "CENTER", 0, 0)
		experienceborder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.databarsize,
		})
		experienceborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		experienceborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.experiencebarstrata)
		experienceborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.experiencebarlevel)

		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if _G["ElvUI_ExperienceBar"].eltruismuniversalborders then
				_G["ElvUI_ExperienceBar"].eltruismuniversalborders:Kill()
				_G["ElvUI_ExperienceBar"].eltruismuniversalborders = nil
			elseif _G["ElvUI_ExperienceBar"].backdrop and _G["ElvUI_ExperienceBar"].backdrop.eltruismuniversalborders then
				_G["ElvUI_ExperienceBar"].backdrop.eltruismuniversalborders:Kill()
				_G["ElvUI_ExperienceBar"].backdrop.eltruismuniversalborders = nil
			end
			if _G["ElvUI_ExperienceBarHolder"].eltruismuniversalborders then
				_G["ElvUI_ExperienceBarHolder"].eltruismuniversalborders:Kill()
				_G["ElvUI_ExperienceBarHolder"].eltruismuniversalborders = nil
			elseif _G["ElvUI_ExperienceBarHolder"].backdrop and _G["ElvUI_ExperienceBarHolder"].backdrop.eltruismuniversalborders then
				_G["ElvUI_ExperienceBarHolder"].backdrop.eltruismuniversalborders:Kill()
				_G["ElvUI_ExperienceBarHolder"].backdrop.eltruismuniversalborders = nil
			end
		end
	end
	if E.db.databars.reputation.enable and E.db.ElvUI_EltreumUI.borders.reputationbar and _G.ElvUI_ReputationBar then
		if not _G["EltruismReputationBorder"] then
			reputationborder = CreateFrame("Frame", "EltruismReputationBorder", _G.ElvUI_ReputationBar, BackdropTemplateMixin and "BackdropTemplate")
		else
			reputationborder = _G["EltruismReputationBorder"]
		end
		reputationborder:SetSize(E.db.ElvUI_EltreumUI.borders.reputationbarsizex, E.db.ElvUI_EltreumUI.borders.reputationbarsizey)
		reputationborder:SetPoint("CENTER", _G.ElvUI_ReputationBar, "CENTER", 0, 0)
		reputationborder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.databarsize,
		})
		reputationborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		reputationborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.reputationbarstrata)
		reputationborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.reputationbarlevel)

		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if _G["ElvUI_ReputationBar"].eltruismuniversalborders then
				_G["ElvUI_ReputationBar"].eltruismuniversalborders:Kill()
				_G["ElvUI_ReputationBar"].eltruismuniversalborders = nil
			elseif _G["ElvUI_ReputationBar"].backdrop and _G["ElvUI_ReputationBar"].backdrop.eltruismuniversalborders then
				_G["ElvUI_ReputationBar"].backdrop.eltruismuniversalborders:Kill()
				_G["ElvUI_ReputationBar"].backdrop.eltruismuniversalborders = nil
			end
			if _G["ElvUI_ReputationBarHolder"].eltruismuniversalborders then
				_G["ElvUI_ReputationBarHolder"].eltruismuniversalborders:Kill()
				_G["ElvUI_ReputationBarHolder"].eltruismuniversalborders = nil
			elseif _G["ElvUI_ReputationBarHolder"].backdrop and _G["ElvUI_ReputationBarHolder"].backdrop.eltruismuniversalborders then
				_G["ElvUI_ReputationBarHolder"].backdrop.eltruismuniversalborders:Kill()
				_G["ElvUI_ReputationBarHolder"].backdrop.eltruismuniversalborders = nil
			end
		end
	end
	if E.db.databars.threat.enable and E.db.ElvUI_EltreumUI.borders.threatbar and _G.ElvUI_ThreatBar then
		if not _G["EltruismThreatBorder"] then
			threatborder = CreateFrame("Frame", "EltruismThreatBorder", _G.ElvUI_ThreatBar, BackdropTemplateMixin and "BackdropTemplate")
		else
			threatborder = _G["EltruismThreatBorder"]
		end
		threatborder:SetSize(E.db.ElvUI_EltreumUI.borders.threatbarsizex, E.db.ElvUI_EltreumUI.borders.threatbarsizey)
		threatborder:SetPoint("CENTER", _G.ElvUI_ThreatBar, "CENTER", 0, 0)
		threatborder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.databarsize,
		})
		threatborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		threatborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.threatbarstrata)
		threatborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.threatbarlevel)

		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if _G["ElvUI_ThreatBar"].eltruismuniversalborders then
				_G["ElvUI_ThreatBar"].eltruismuniversalborders:Kill()
				_G["ElvUI_ThreatBar"].eltruismuniversalborders = nil
			elseif _G["ElvUI_ThreatBar"].backdrop and _G["ElvUI_ThreatBar"].backdrop.eltruismuniversalborders then
				_G["ElvUI_ThreatBar"].backdrop.eltruismuniversalborders:Kill()
				_G["ElvUI_ThreatBar"].backdrop.eltruismuniversalborders = nil
			end
			if _G["ElvUI_ThreatBarHolder"].eltruismuniversalborders then
				_G["ElvUI_ThreatBarHolder"].eltruismuniversalborders:Kill()
				_G["ElvUI_ThreatBarHolder"].eltruismuniversalborders = nil
			elseif _G["ElvUI_ThreatBarHolder"].backdrop and _G["ElvUI_ThreatBarHolder"].backdrop.eltruismuniversalborders then
				_G["ElvUI_ThreatBarHolder"].backdrop.eltruismuniversalborders:Kill()
				_G["ElvUI_ThreatBarHolder"].backdrop.eltruismuniversalborders = nil
			end
		end
	end

	--altpowerbar
	if E.db.general.altPowerBar.enable and E.db.ElvUI_EltreumUI.borders.altpowerbar and _G.ElvUI_AltPowerBar then
		if not _G["EltruismAltPowerBorder"] then
			altpowerborder = CreateFrame("Frame", "EltruismAltPowerBorder", _G.ElvUI_AltPowerBar, BackdropTemplateMixin and "BackdropTemplate")
		else
			altpowerborder = _G["EltruismAltPowerBorder"]
		end
		altpowerborder:SetSize(E.db.ElvUI_EltreumUI.borders.altpowerbarsizex, E.db.ElvUI_EltreumUI.borders.altpowerbarsizey)
		altpowerborder:SetPoint("CENTER", _G.ElvUI_AltPowerBar, "CENTER", 0, 0)
		altpowerborder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.altpowerbarsize,
		})
		altpowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		altpowerborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.altpowerbarstrata)
		altpowerborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.altpowerbarlevel)

		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if _G["ElvUI_AltPowerBar"].eltruismuniversalborders then
				_G["ElvUI_AltPowerBar"].eltruismuniversalborders:Kill()
				_G["ElvUI_AltPowerBar"].eltruismuniversalborders = nil
			elseif _G["ElvUI_AltPowerBar"].backdrop and _G["ElvUI_AltPowerBar"].backdrop.eltruismuniversalborders then
				_G["ElvUI_AltPowerBar"].backdrop.eltruismuniversalborders:Kill()
				_G["ElvUI_AltPowerBar"].backdrop.eltruismuniversalborders = nil
			end
		end
	end

	--fire tooltip border
	if E.db.ElvUI_EltreumUI.borders.tooltipborders and E.private.tooltip.enable then
		ElvUI_EltreumUI:TooltipBorder()
	end

	--cooldown manager
	ElvUI_EltreumUI:CooldownManagerBorders()
end

local cooldownViewerNames = {
	"EssentialCooldownViewer",
	"UtilityCooldownViewer",
	"BuffIconCooldownViewer",
	"BuffBarCooldownViewer",
}
local hookedCooldownBorderViewers = {}
local cooldownManagerBorders = setmetatable({}, { __mode = "k" })
local cdmBorderBackdrop = { edgeFile = nil, edgeSize = nil }
local cooldownManagerBordersPending = false
local cooldownManagerBorderEvents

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

local function GetCooldownBarBackdrop(bar)
	if bar.BarBG and bar.BarBG.backdrop then
		return bar.BarBG.backdrop
	end
	for i = 1, bar:GetNumRegions() do
		local region = select(i, bar:GetRegions())
		if region and region.backdrop then
			return region.backdrop
		end
	end
end

local function ApplyCooldownManagerBorderTarget(backdrop, levelAnchor, bordersDB, tex, edgeSize, sizeX, sizeY, r, g, b)
	if not backdrop then return end
	local border = cooldownManagerBorders[backdrop]
	if not (bordersDB.borders and bordersDB.cooldownmanager) then
		if border then
			border:Hide()
		end
		return
	end

	if not border then
		border = CreateFrame("Frame", nil, backdrop, BackdropTemplateMixin and "BackdropTemplate")
		border:EnableMouse(false)
		cooldownManagerBorders[backdrop] = border
		backdrop.EltruismRegularBorder = true
	end

	if border.eltruismTexture ~= tex or border.eltruismEdgeSize ~= edgeSize then
		cdmBorderBackdrop.edgeFile = tex
		cdmBorderBackdrop.edgeSize = edgeSize
		border:SetBackdrop(cdmBorderBackdrop)
		border.eltruismTexture = tex
		border.eltruismEdgeSize = edgeSize
	end

	if border.eltruismR ~= r or border.eltruismG ~= g or border.eltruismB ~= b then
		border:SetBackdropBorderColor(r, g, b, 1)
		border.eltruismR = r
		border.eltruismG = g
		border.eltruismB = b
	end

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
	if bordersDB.universalborders and backdrop.eltruismuniversalborders then
		backdrop.eltruismuniversalborders:Kill()
		backdrop.eltruismuniversalborders = nil
	end
end

local function UpdateCooldownManagerItemBorder(frame)
	if not frame then return end
	if not (E.Modern and E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager) then return end
	if IsCooldownManagerRestricted() then
		cooldownManagerBordersPending = true
		return
	end

	local bordersDB = E.db.ElvUI_EltreumUI.borders
	local tex = bordertexture or (bordersDB.texture and E.LSM:Fetch("border", bordersDB.texture))
	if not tex then
		tex = E.LSM:Fetch("border", "Eltreum-Border-1")
	end
	local edgeSize = bordersDB.cooldownmanagersize
	local sizeX = bordersDB.cooldownmanagersizex
	local sizeY = bordersDB.cooldownmanagersizey
	local r, g, b = classcolor.r, classcolor.g, classcolor.b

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
	for i = 1, #cooldownViewerNames do
		local viewer = _G[cooldownViewerNames[i]]
		if viewer and viewer.itemFramePool then
			if E.db.ElvUI_EltreumUI.borders.cooldownmanager and not hookedCooldownBorderViewers[viewer] then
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

--Borders on frames
function ElvUI_EltreumUI:Borders()
	if E.db.ElvUI_EltreumUI.borders.borders then
		if E.Classic and not E.db.ElvUI_EltreumUI.skins.classicblueshaman then
			classcolorreaction["SHAMAN"].r = 0.95686066150665
			classcolorreaction["SHAMAN"].g = 0.54901838302612
			classcolorreaction["SHAMAN"].b = 0.72941017150879
		end
		ElvUI_EltreumUI:GetBorderClassColors()

		--borders not nice with transparent power
		if PowerReadjust[E.db.unitframe.units.player.power.width] then
			E.db.unitframe.colors.transparentPower = false
		end

		if E.db.ElvUI_EltreumUI.borders.texture then
			bordertexture = E.LSM:Fetch("border", E.db.ElvUI_EltreumUI.borders.texture)
			if bordertexture == nil then --the border was not found so apply the default
				bordertexture = E.LSM:Fetch("border", "Eltreum-Border-1")
				E.db.ElvUI_EltreumUI.borders.texture = "Eltreum-Border-1"
			end
		end

		BordersPart1()
		ElvUI_EltreumUI:PartyBorders()
		ElvUI_EltreumUI:PetBorders()
		BordersPart2()
		local bordersDB = E.db.ElvUI_EltreumUI.borders
		if bordersDB.auraborder or bordersDB.auraborderuf or bordersDB.aurabordernp then
			if not self:IsHooked(A, 'UpdateAura') then
				self:SecureHook(A, 'UpdateAura', 'AuraBordersColorDebuff') --debuff colors update
			end
			if not E.Modern and not self:IsHooked(UF, 'PostUpdateAura') and (bordersDB.auraborderuf or bordersDB.aurabordernp) then
				self:SecureHook(UF, 'PostUpdateAura', 'PostUpdateAura')
			end
		end
	end
end

--from elvui
local debuffColors = { -- handle colors of LibDispel
	["None"] = { r = E.db.general.debuffColors.None.r, g = E.db.general.debuffColors.None.g, b = E.db.general.debuffColors.None.b },
	["Magic"] = { r = E.db.general.debuffColors.Magic.r, g = E.db.general.debuffColors.Magic.g, b = E.db.general.debuffColors.Magic.b },
	["Curse"] = { r = E.db.general.debuffColors.Curse.r, g = E.db.general.debuffColors.Curse.g, b = E.db.general.debuffColors.Curse.b },
	["Disease"] = { r = E.db.general.debuffColors.Disease.r, g = E.db.general.debuffColors.Disease.g, b = E.db.general.debuffColors.Disease.b },
	["Poison"] = { r = E.db.general.debuffColors.Poison.r, g = E.db.general.debuffColors.Poison.g, b = E.db.general.debuffColors.Poison.b },
	["Enrage"] = { r = E.db.general.debuffColors.Enrage.r, g = E.db.general.debuffColors.Enrage.g, b = E.db.general.debuffColors.Enrage.b },

	-- These dont exist in Blizzards color table
	--["EnemyNPC"] = { r = E.db.general.debuffColors.EnemyNPC.r, g = E.db.general.debuffColors.EnemyNPC.g, b = E.db.general.debuffColors.EnemyNPC.b },
	--["BadDispel"] = { r = E.db.general.debuffColors.BadDispel.r, g = E.db.general.debuffColors.BadDispel.g, b = E.db.general.debuffColors.BadDispel.b },
	["Bleed"] = { r = E.db.general.debuffColors.Bleed.r, g = E.db.general.debuffColors.Bleed.g, b = E.db.general.debuffColors.Bleed.b },
	["Stealable"] = { r = E.db.general.debuffColors.Stealable.r, g = E.db.general.debuffColors.Stealable.g, b = E.db.general.debuffColors.Stealable.b },
}

local raidFrames ={
	["raid1"] = true,
	["raid2"] = true,
	["raid3"] = true,
	["raidpet"] = true,
}

function ElvUI_EltreumUI:UpdateAuraBorder(container, button)
	if not button or not container then return end
	if button.isAuraBar or container.isAuraBar then return end

	local eltreumDB = E.db.ElvUI_EltreumUI
	local bordersDB = eltreumDB and eltreumDB.borders
	local bordersEnabled = bordersDB and bordersDB.borders
	if not bordersEnabled then
		local auraborder = button.EltruismAuraBorder
		if not auraborder and not E.Modern then
			local btnName = button.GetName and button:GetName()
			if btnName then auraborder = _G["EltruismAuraBorder"..btnName] end
			if auraborder then button.EltruismAuraBorder = auraborder end
		end
		if auraborder and auraborder.eltruismShown ~= false then
			auraborder:Hide()
			auraborder.eltruismShown = false
		end
		return
	end

	local isNP = container.isNameplate or button.isNameplate or (NP and NP.AuraContainersCreated and NP.AuraContainersCreated[container])
	local isUF = false
	local ufType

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

	local isGeneral = not isUF and not isNP -- Minimap Auras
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

	local auraborder = button.EltruismAuraBorder
	if not auraborder and not E.Modern then
		local btnName = button.GetName and button:GetName()
		if btnName then auraborder = _G["EltruismAuraBorder"..btnName] end
		if auraborder then button.EltruismAuraBorder = auraborder end
	end

	if not shouldEnable then
		if auraborder and auraborder.eltruismShown ~= false then
			auraborder:Hide()
			auraborder.eltruismShown = false
		end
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
	local edgeSize, strata, level, sizeX, sizeY = ElvUI_EltreumUI:GetBorderDB(isUF, isNP, auraType, bordersDB)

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
		auraborder:SetBackdrop({
			edgeFile = bordertexture or (bordersDB.texture and E.LSM:Fetch("border", bordersDB.texture)),
			edgeSize = edgeSize,
		})
	end

	if not auraborder.eltruismShown then
		auraborder:Show()
		auraborder.eltruismShown = true
	end
	if auraborder.eltruismSizeX ~= sizeX or auraborder.eltruismSizeY ~= sizeY then
		auraborder:SetSize(sizeX, sizeY)
		auraborder.eltruismSizeX = sizeX
		auraborder.eltruismSizeY = sizeY
	end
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

	local r, g, b, a = 0.8, 0, 0, 1
	if auraType == "debuffs" then
		local debuffType = (button.aura and button.aura.dispelName) or button.debuffType or button.dispelType or 'None'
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
	else
		if isGeneral then
			r, g, b = classcolor.r, classcolor.g, classcolor.b
		else
			local classcolor2check = false
			if bordersDB.classcolor then
				local unit = button.aura and button.aura.sourceUnit
				if not unit then
					unit = container.unit or (container.parent and (container.parent.unit or container.parent.__unit)) or button.unit
				end
				if unit and UnitExists(unit) then
					classcolor2check = true
					if UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit)) then
						local _, classUnit = UnitClass(unit)
						local colorTable = classUnit and classcolorreaction[classUnit]
						if not colorTable and classUnit then
							local blizzColor = GetClassColor(classUnit)
							if blizzColor then
								colorTable = blizzColor
							end
						end
						if colorTable then
							r, g, b = colorTable.r, colorTable.g, colorTable.b
						else
							r, g, b = classcolor.r, classcolor.g, classcolor.b
						end
					else
						local reaction = UnitReaction(unit, "player")
						if reaction then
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
				r, g, b = classcolor.r, classcolor.g, classcolor.b
			end
		end
	end

	if auraborder.eltruismR ~= r or auraborder.eltruismG ~= g or auraborder.eltruismB ~= b or auraborder.eltruismA ~= a then
		auraborder:SetBackdropBorderColor(r, g, b, a)
		auraborder.eltruismR = r
		auraborder.eltruismG = g
		auraborder.eltruismB = b
		auraborder.eltruismA = a
	end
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

local ttx,tty,tthpy
function ElvUI_EltreumUI:TooltipBorder()
	if E.db.ElvUI_EltreumUI.borders.universalborders then return end
	if not _G["EltruismTooltipBorder"] then
		tooltipborder = CreateFrame("Frame", "EltruismTooltipBorder", _G.GameTooltip, BackdropTemplateMixin and "BackdropTemplate")
	else
		tooltipborder = _G["EltruismTooltipBorder"]
	end
	tooltipborder:SetBackdrop({
		edgeFile = bordertexture,
		edgeSize = E.db.ElvUI_EltreumUI.borders.tooltipsize,
	})
	tooltipborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
	tooltipborder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.tooltipstrata)
	tooltipborder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.tooltiplevel)
	--tooltipborder:SetPoint("CENTER", _G.GameTooltip, "CENTER", 0, 0)
	--tooltipborder:SetSize(100, 100)

	if not tooltipborder.Hooks then
		local function FixSize()
			ttx,tty = _G.GameTooltip:GetSize()
			if not ElvUI_EltreumUI:IsThisASafeSecret(ttx,true) then return end
			if _G.GameTooltipStatusBar and _G.GameTooltipStatusBar:IsShown() and (_G.GameTooltipStatusBar:GetAlpha() ~= 0) then --isshown and isvisible always return true
				tthpy = _G.select(2,_G.GameTooltipStatusBar:GetSize())
				if not ElvUI_EltreumUI:IsThisASafeSecret(tthpy,true) then
					tooltipborder:SetOutside(_G.GameTooltip)
				else
					if E.db.tooltip.healthBar.statusPosition == "TOP" then
						tooltipborder:SetPoint("CENTER", _G.GameTooltip, "CENTER", 0, tthpy/2)
					else
						tooltipborder:SetPoint("CENTER", _G.GameTooltip, "CENTER", 0, -tthpy/2)
					end
					tooltipborder:SetSize(ttx+E.db.ElvUI_EltreumUI.borders.tooltipsizex, tty+tthpy+E.db.ElvUI_EltreumUI.borders.tooltipsizey)
				end
			else
				tooltipborder:SetPoint("CENTER", _G.GameTooltip, "CENTER", 0, 0)
				tooltipborder:SetSize(ttx+E.db.ElvUI_EltreumUI.borders.tooltipsizex, tty+E.db.ElvUI_EltreumUI.borders.tooltipsizey)
			end
		end

		local function FixColor()
			if TT:GetDisplayedUnit(_G.GameTooltip) and E.db.ElvUI_EltreumUI.borders.classcolor and E.db.ElvUI_EltreumUI.borders.tooltipclasscolor then --has unit
				local unittp = TT:GetDisplayedUnit(_G.GameTooltip)
				if not unittp and E:NotSecretValue(unittp) then
					if UnitExists("targettarget") then
						unittp = "targettarget"
					else
						unittp = "target"
					end
				end
				if not ElvUI_EltreumUI:IsThisASafeSecret(unittp,true) then --its a secret so consider it always an enemy
					local reactionColor = ElvUF.colors.reaction[2]
					tooltipborder:SetBackdropBorderColor(reactionColor.r, reactionColor.g, reactionColor.b, 1)
				else
					if UnitIsPlayer(unittp) or (E.Retail and UnitInPartyIsAI(unittp)) then
						local _, classunit = UnitClass(unittp)
						local valuecolors = E:ClassColor(classunit, true) --possible secret error in 12.1?
						tooltipborder:SetBackdropBorderColor(valuecolors.r, valuecolors.g, valuecolors.b, 1)
					else
						local reaction = UnitReaction(unittp, "player")
						local reactionColor = ElvUF.colors.reaction[reaction]
						if reactionColor then
							tooltipborder:SetBackdropBorderColor(reactionColor.r, reactionColor.g, reactionColor.b, 1)
						end
					end
				end
			elseif _G.GameTooltip:GetItem() and E.db.ElvUI_EltreumUI.borders.tooltipitemquality then --has item
				local name,itemLink = _G.GameTooltip:GetItem()
				if not name then return end
				if not itemLink then return end
				local _, _, itemQuality = GetItemInfo(itemLink)
				if not itemQuality then return end
				local itemR,itemG,itemB = GetItemQualityColor(itemQuality)
				tooltipborder:SetBackdropBorderColor(itemR, itemG, itemB, 1)
			else --is regular tooltip
				tooltipborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
			end
		end

		local function TooltipBorderFix()
			if _G.GameTooltip.shadow then
				_G.GameTooltip.shadow:Hide()
			end
			FixSize()

			FixColor()

			if E.db.ElvUI_EltreumUI.borders.universalborders then
				if _G.GameTooltip and _G.GameTooltip.NineSlice and _G.GameTooltip.NineSlice.eltruismuniversalborders then
					 _G.GameTooltip.NineSlice.eltruismuniversalborders:Kill()
					 _G.GameTooltip.NineSlice.eltruismuniversalborders = nil
				end
				if _G.GameTooltipStatusBar and _G.GameTooltipStatusBar.backdrop and _G.GameTooltipStatusBar.backdrop.eltruismuniversalborders then
					_G.GameTooltipStatusBar.backdrop.eltruismuniversalborders:Kill()
					 _G.GameTooltipStatusBar.backdrop.eltruismuniversalborders = nil
				end
			end
		end
		_G.GameTooltip:HookScript("OnShow", TooltipBorderFix) --when it appears
		_G.GameTooltip:HookScript("OnEvent", TooltipBorderFix) --for other events
		_G.GameTooltip:HookScript("OnSizeChanged", TooltipBorderFix) --when comparing
		_G.GameTooltip:HookScript("OnTooltipCleared", TooltipBorderFix) --on it being cleared
		tooltipborder.Hooks = true
	end
end

local powertypemonitortarget
local powertypemonitorfocus
local powertypemonitorplayer
function ElvUI_EltreumUI:BordersTargetChanged()  --does not work whent target of target changes if the target is not in party/raid, no event to register :(
	if E.db.ElvUI_EltreumUI.borders.borders and E.db.ElvUI_EltreumUI.borders.classcolor then
		if not _G["EltruismTargetPowerBorder"] then return end

		--targettarget doesnt fire events, and if both units are registered then only the last one is triggering the function, with player never triggering it
		if not powertypemonitortarget then
			powertypemonitortarget = CreateFrame("frame")
			powertypemonitortarget:RegisterUnitEvent("UNIT_DISPLAYPOWER", "target")
			powertypemonitortarget:SetScript("OnEvent", function()
				if not UnitExists("target") then return end
				local _, powertypetarget = UnitPowerType("target")
				if E.db.unitframe.units.target.enable and E.db.ElvUI_EltreumUI.borders.targetpower and E.db.unitframe.units.target.power.enable and (E.db.unitframe.units.target.power.width == "spaced" or E.db.unitframe.units.target.power.detachFromFrame) then
					if E.db.unitframe.colors.power[powertypetarget] then
						targetpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertypetarget].r, E.db.unitframe.colors.power[powertypetarget].g, E.db.unitframe.colors.power[powertypetarget].b, 1)
					else
						targetpowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
				else
					powertypemonitortarget:UnregisterEvent("UNIT_DISPLAYPOWER")
				end
			end)
		end

		if not powertypemonitorfocus then
			powertypemonitorfocus = CreateFrame("frame")
			powertypemonitorfocus:RegisterUnitEvent("UNIT_DISPLAYPOWER", "focus")
			powertypemonitorfocus:RegisterEvent("PLAYER_FOCUS_CHANGED")
			powertypemonitorfocus:SetScript("OnEvent", function()
				if not UnitExists("focus") then return end
				local _, powertypefocus = UnitPowerType("focus")
				if E.db.unitframe.units.focus.enable and E.db.ElvUI_EltreumUI.borders.focuspowerborder and E.db.unitframe.units.focus.power.enable and (E.db.unitframe.units.focus.power.width == "spaced" or E.db.unitframe.units.focus.power.detachFromFrame) then
					if E.db.unitframe.colors.power[powertypefocus] then
						focuspowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertypefocus].r, E.db.unitframe.colors.power[powertypefocus].g, E.db.unitframe.colors.power[powertypefocus].b, 1)
					else
						focuspowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
				else
					powertypemonitorfocus:UnregisterEvent("UNIT_DISPLAYPOWER")
				end
			end)
		end

		if not powertypemonitorplayer then
			powertypemonitorplayer = CreateFrame("frame")
			powertypemonitorplayer:RegisterUnitEvent("UNIT_DISPLAYPOWER", "player")
			powertypemonitorplayer:SetScript("OnEvent", function()
				local _, powertypeplayer = UnitPowerType("player")
				if playerpowerborder and E.db.unitframe.units.player.enable and E.db.ElvUI_EltreumUI.borders.playerpower and E.db.unitframe.units.player.power.enable and (E.db.unitframe.units.player.power.width == "spaced" or E.db.unitframe.units.player.power.detachFromFrame) then
					if E.db.unitframe.colors.power[powertypeplayer] then
						playerpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertypeplayer].r, E.db.unitframe.colors.power[powertypeplayer].g, E.db.unitframe.colors.power[powertypeplayer].b, 1)
					else
						playerpowerborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
				else
					powertypemonitorplayer:UnregisterEvent("UNIT_DISPLAYPOWER")
				end
			end)
		end

		if E.db.unitframe.units.target.enable then
			if UnitExists("target") then
				if E.db.unitframe.units.target.buffs.enable then
					local number = (E.db.unitframe.units.target.buffs.numrows * E.db.unitframe.units.target.buffs.perrow) or 2
					for i = 1, number do
						local btn = _G["ElvUF_TargetBuffsButton"..i]
						if btn then
							ElvUI_EltreumUI:UpdateAuraBorder(btn:GetParent(), btn)
						end
					end
				end
				if E.db.unitframe.units.target.debuffs.enable then
					local number = (E.db.unitframe.units.target.debuffs.numrows * E.db.unitframe.units.target.debuffs.perrow) or 2
					for i = 1, number do
						local btn = _G["ElvUF_TargetDebuffsButton"..i]
						if btn then
							ElvUI_EltreumUI:UpdateAuraBorder(btn:GetParent(), btn)
						end
					end
				end
				if UnitIsPlayer("target") or (E.Retail and UnitInPartyIsAI("target")) then
					local _, targetclass = UnitClass("target")
					local targetcolor = GetClassColor(targetclass)
					if E.db.ElvUI_EltreumUI.borders.targetborder and targetborder ~= nil then
						targetborder:SetBackdropBorderColor(targetcolor.r, targetcolor.g, targetcolor.b, 1)
					end
					if E.db.ElvUI_EltreumUI.borders.targetcastborder and E.db.unitframe.units.target.castbar.enable and E.db.unitframe.units.target.castbar.overlayOnFrame == "None" and targetcastbarborder ~= nil then
						targetcastbarborder:SetBackdropBorderColor(targetcolor.r, targetcolor.g, targetcolor.b, 1)
					end
					if E.db.ElvUI_EltreumUI.borders.targetpower and E.db.unitframe.units.target.power.enable and (E.db.unitframe.units.target.power.width == "spaced" or E.db.unitframe.units.target.power.detachFromFrame) then
						local _, powertype = UnitPowerType("target")
						if E.db.unitframe.colors.power[powertype] then
							targetpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertype].r, E.db.unitframe.colors.power[powertype].g, E.db.unitframe.colors.power[powertype].b, 1)
						else
							targetpowerborder:SetBackdropBorderColor(targetcolor.r, targetcolor.g, targetcolor.b, 1)
						end
					end
				else
					local reactiontarget = UnitReaction("target", "player")
					if reactiontarget >= 5 then
						if E.db.ElvUI_EltreumUI.borders.targetborder and targetborder ~= nil then
							targetborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetcastborder and E.db.unitframe.units.target.castbar.enable and E.db.unitframe.units.target.castbar.overlayOnFrame == "None" and targetcastbarborder ~= nil then
							targetcastbarborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetpower and E.db.unitframe.units.target.power.enable and (E.db.unitframe.units.target.power.width == "spaced" or E.db.unitframe.units.target.power.detachFromFrame) then
							local _, powertype = UnitPowerType("target")
							if E.db.unitframe.colors.power[powertype] then
								targetpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertype].r, E.db.unitframe.colors.power[powertype].g, E.db.unitframe.colors.power[powertype].b, 1)
							else
								targetpowerborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
							end
						end
					elseif reactiontarget == 4 then
						if E.db.ElvUI_EltreumUI.borders.targetborder and targetborder ~= nil then
							targetborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetcastborder and E.db.unitframe.units.target.castbar.enable and E.db.unitframe.units.target.castbar.overlayOnFrame == "None" and targetcastbarborder ~= nil then
							targetcastbarborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetpower and E.db.unitframe.units.target.power.enable and (E.db.unitframe.units.target.power.width == "spaced" or E.db.unitframe.units.target.power.detachFromFrame) then
							local _, powertype = UnitPowerType("target")
							if E.db.unitframe.colors.power[powertype] then
								targetpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertype].r, E.db.unitframe.colors.power[powertype].g, E.db.unitframe.colors.power[powertype].b, 1)
							else
								targetpowerborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
							end
						end
					elseif reactiontarget == 3 then
						if E.db.ElvUI_EltreumUI.borders.targetborder and targetborder ~= nil then
							targetborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetcastborder and E.db.unitframe.units.target.castbar.enable and E.db.unitframe.units.target.castbar.overlayOnFrame == "None" and targetcastbarborder ~= nil then
							targetcastbarborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetpower and E.db.unitframe.units.target.power.enable and (E.db.unitframe.units.target.power.width == "spaced" or E.db.unitframe.units.target.power.detachFromFrame) then
							local _, powertype = UnitPowerType("target")
							if E.db.unitframe.colors.power[powertype] then
								targetpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertype].r, E.db.unitframe.colors.power[powertype].g, E.db.unitframe.colors.power[powertype].b, 1)
							else
								targetpowerborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
							end
						end
					elseif reactiontarget == 2 or reactiontarget == 1 then
						if E.db.ElvUI_EltreumUI.borders.targetborder and targetborder ~= nil then
							targetborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetcastborder and E.db.unitframe.units.target.castbar.enable and E.db.unitframe.units.target.castbar.overlayOnFrame == "None" and targetcastbarborder ~= nil then
							targetcastbarborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
						if E.db.ElvUI_EltreumUI.borders.targetpower and E.db.unitframe.units.target.power.enable and (E.db.unitframe.units.target.power.width == "spaced" or E.db.unitframe.units.target.power.detachFromFrame) then
							local _, powertype = UnitPowerType("target")
							if E.db.unitframe.colors.power[powertype] then
								targetpowerborder:SetBackdropBorderColor(E.db.unitframe.colors.power[powertype].r, E.db.unitframe.colors.power[powertype].g, E.db.unitframe.colors.power[powertype].b, 1)
							else
								targetpowerborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
							end
						end
					end
				end
			end
		end

		if E.db.unitframe.units.targettarget.enable then
			if E.db.ElvUI_EltreumUI.borders.targettargetborder then
				if UnitExists("targettarget") and targettargetborder ~= nil then
					if UnitIsPlayer("targettarget") or (E.Retail and UnitInPartyIsAI("targettarget")) then
						local _, targettargetclass = UnitClass("targettarget")
						local targettargetcolor = GetClassColor(targettargetclass)
						targettargetborder:SetBackdropBorderColor(targettargetcolor.r, targettargetcolor.g, targettargetcolor.b, 1)
					else
						local reactiontargettarget = UnitReaction("targettarget", "player")
						if reactiontargettarget >= 5 then
							targettargetborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						elseif reactiontargettarget == 4 then
							targettargetborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						elseif reactiontargettarget == 3 then
							targettargetborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						elseif reactiontargettarget == 2 or reactiontargettarget == 1 then
							targettargetborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
					end
				end
			end
		end

		if E.db.ElvUI_EltreumUI.borders.focusborder and E.db.unitframe.units.focus.enable and not E.Classic then
			if UnitExists("focus") then
				local _, focusclass = UnitClass("focus")
				local focuscolor = GetClassColor(focusclass)
				if focusborder ~= nil then
					if UnitIsPlayer("focus") or (E.Retail and UnitInPartyIsAI("focus")) then
						focusborder:SetBackdropBorderColor(focuscolor.r, focuscolor.g, focuscolor.b, 1)
					else
						local reactionfocus = UnitReaction("focus", "player")
						if reactionfocus >= 5 then
							focusborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						elseif reactionfocus == 4 then
							focusborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						elseif reactionfocus == 3 then
							focusborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						elseif reactionfocus == 2 or reactionfocus == 1 then
							focusborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
					end
				end
				if focuscastbarborder ~= nil then
					if UnitIsPlayer("focus") or (E.Retail and UnitInPartyIsAI("focus")) then
						focuscastbarborder:SetBackdropBorderColor(focuscolor.r, focuscolor.g, focuscolor.b, 1)
					else
						local reactionfocus = UnitReaction("focus", "player")
						if reactionfocus >= 5 then
							focuscastbarborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						elseif reactionfocus == 4 then
							focuscastbarborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						elseif reactionfocus == 3 then
							focuscastbarborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						elseif reactionfocus == 2 or reactionfocus == 1 then
							focuscastbarborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
					end
				end
			end
		end

		if E.db.ElvUI_EltreumUI.borders.focustargetborder and E.db.unitframe.units.focustarget.enable and not E.Classic then
			if UnitExists("focustarget") then
				local _, focustargetclass = UnitClass("focustarget")
				local focustargetcolor = GetClassColor(focustargetclass)
				local reactionfocustarget = UnitReaction("focustarget", "player")
				if focustargetborder ~= nil then
					if UnitIsPlayer("focustarget") or (E.Retail and UnitInPartyIsAI("focustarget")) then
						focustargetborder:SetBackdropBorderColor(focustargetcolor.r, focustargetcolor.g, focustargetcolor.b, 1)
					else
						if reactionfocustarget >= 5 then
							focustargetborder:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
						elseif reactionfocustarget == 4 then
							focustargetborder:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
						elseif reactionfocustarget == 3 then
							focustargetborder:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
						elseif reactionfocustarget == 2 or reactionfocustarget == 1 then
							focustargetborder:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
						end
					end
				end
			end
		end

		if E.db.ElvUI_EltreumUI.borders.bossborder and E.db.unitframe.units.boss.enable and not E.Classic then
			for i = 1,8 do
				local bossbordername = _G["EltruismBossBorder"..i]
				if UnitExists("boss"..i) and bossbordername ~= nil then
					if UnitIsPlayer("boss1"..i) or (E.Retail and UnitInPartyIsAI("boss1"..i)) then
						local _, bossclass = UnitClass("boss"..i)
						local bosscolor = GetClassColor(bossclass)
						bossbordername:SetBackdropBorderColor(bosscolor.r, bosscolor.g, bosscolor.b, 1)
					else
						if E.db.ElvUI_EltreumUI.borders.classcolor then
							local reactionboss = UnitReaction("boss1", "player")
							if reactionboss >= 5 then
								bossbordername:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
							elseif reactionboss == 4 then
								bossbordername:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
							elseif reactionboss == 3 then
								bossbordername:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
							elseif reactionboss <=2 then
								bossbordername:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
							end
						else
							bossborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
						end
					end
				end
			end
		end

		if E.db.ElvUI_EltreumUI.borders.arenaborder and E.db.unitframe.units.arena.enable and not E.Classic then
			for i = 1,5 do
				local arenabordername = _G["EltruismArenaBorder"..i]
				local arenaunit
				if UnitExists("arena"..i) then
					arenaunit = "arena"..i
				else
					arenaunit = "player"
				end
				if arenabordername ~= nil then
					if arenaunit or (E.Retail and UnitInPartyIsAI("arena"..i)) then
						local _, arenaclass = UnitClass(arenaunit)
						local arenacolor = GetClassColor(arenaclass)
						arenabordername:SetBackdropBorderColor(arenacolor.r, arenacolor.g, arenacolor.b, 1)
					elseif not UnitIsPlayer(arenaunit) then
						if E.db.ElvUI_EltreumUI.borders.classcolor then
							local reactionarena = UnitReaction(arenaunit, "player")
							if reactionarena >= 5 then
								arenabordername:SetBackdropBorderColor(classcolorreaction["NPCFRIENDLY"]["r"], classcolorreaction["NPCFRIENDLY"]["g"], classcolorreaction["NPCFRIENDLY"]["b"], 1)
							elseif reactionarena == 4 then
								arenabordername:SetBackdropBorderColor(classcolorreaction["NPCNEUTRAL"]["r"], classcolorreaction["NPCNEUTRAL"]["g"], classcolorreaction["NPCNEUTRAL"]["b"], 1)
							elseif reactionarena == 3 then
								arenabordername:SetBackdropBorderColor(classcolorreaction["NPCUNFRIENDLY"]["r"], classcolorreaction["NPCUNFRIENDLY"]["g"], classcolorreaction["NPCUNFRIENDLY"]["b"], 1)
							elseif reactionarena <=2 then
								arenabordername:SetBackdropBorderColor(classcolorreaction["NPCHOSTILE"]["r"], classcolorreaction["NPCHOSTILE"]["g"], classcolorreaction["NPCHOSTILE"]["b"], 1)
							end
						else
							arenaborder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
						end
					end
				end
			end
		end
	end
end

local updatetargettarget = CreateFrame("Frame")
updatetargettarget:RegisterUnitEvent("UNIT_TARGET", "target")
--updatetargettarget:RegisterUnitEvent("UNIT_TARGET", "player")
--updatetargettarget:RegisterUnitEvent("PLAYER_TARGET_CHANGED")
updatetargettarget:RegisterUnitEvent("ENCOUNTER_START")
updatetargettarget:RegisterUnitEvent("PLAYER_FOCUS_CHANGED")
updatetargettarget:SetScript("OnEvent", function()
	if not IsAddOnLoaded("ElvUI_EltreumUI") then
		return
	elseif not E.private.ElvUI_EltreumUI then
		return
	end
	if E.db.ElvUI_EltreumUI.borders.borders and E.db.ElvUI_EltreumUI.borders.classcolor then
		ElvUI_EltreumUI:BordersTargetChanged()
	end
end)

local function SetBorderShown(frame, shown)
	if frame then
		if shown then
			frame:Show()
		else
			frame:Hide()
		end
	end
end

local function SetBorderHolderShown(holder, shown)
	for _, frame in pairs(holder) do
		if frame then
			if shown then
				frame:Show()
			else
				frame:Hide()
			end
		end
	end
end

local function SetAllBordersShown(shown)
	SetBorderShown(playerborder, shown)
	SetBorderShown(targetborder, shown)
	SetBorderShown(targettargetborder, shown)
	SetBorderShown(targetcastbarborder, shown)
	SetBorderShown(petborder, shown)
	SetBorderShown(focusborder, shown)
	SetBorderShown(bossborder, shown)
	SetBorderShown(arenaborder, shown)
	SetBorderShown(powerbarborder, shown)
	SetBorderShown(MinimapBorder, shown)
	SetBorderShown(LeftChatBorder, shown)
	SetBorderShown(RightChatBorder, shown)
	SetBorderShown(playercastbarborder, shown)
	SetBorderShown(focuscastbarborder, shown)
	SetBorderShown(stanceborder, shown)
	SetBorderShown(experienceborder, shown)
	SetBorderShown(threatborder, shown)
	SetBorderShown(playerpowerborder, shown)
	SetBorderShown(targetpowerborder, shown)
	SetBorderShown(reputationborder, shown)
	SetBorderShown(focustargetborder, shown)
	SetBorderShown(targettargetpowerborder, shown)
	SetBorderShown(altpowerborder, shown)
	SetBorderShown(focuspowerborder, shown)
	SetBorderShown(tooltipborder, shown)

	SetBorderHolderShown(partyborderholder, shown)
	SetBorderHolderShown(comboborderholder, shown)
	SetBorderHolderShown(raid1borderholder, shown)
	SetBorderHolderShown(raid2borderholder, shown)
	SetBorderHolderShown(raid3borderholder, shown)
	SetBorderHolderShown(tankborderholder, shown)
	SetBorderHolderShown(assistborderholder, shown)
	if not shown or E.db.ElvUI_EltreumUI.borders.cooldownmanager then
		SetBorderHolderShown(cooldownManagerBorders, shown)
	end

	for k = 1,6 do
		local barborderbutton = "EltruismAB"..k.."Border"
		for b = 1,12 do
			SetBorderShown(_G[barborderbutton..b], shown)
		end
	end
	for aura = 1,40 do
		SetBorderShown(_G["EltruismAuraBorder"..aura], shown)
	end
	for stance = 1, 10 do
		SetBorderShown(_G["EltruismStanceBorder"..stance], shown)
	end
end

--Function to toggle borders during install
function ElvUI_EltreumUI:ShowHideBorders(install)
	ElvUI_EltreumUI:GetBorderClassColors()
	if install or not E.private.ElvUI_EltreumUI.install_version then
		if not E.db.ElvUI_EltreumUI.borders.borders then
			E.db.ElvUI_EltreumUI.borders.borders = true
			E.db.ElvUI_EltreumUI.borders.borderautoadjust = true
			ElvUI_EltreumUI:BorderAdjust()
			ElvUI_EltreumUI:Borders()
			ElvUI_EltreumUI:Shadows()
			SetAllBordersShown(true)
			ElvUI_EltreumUI:Print("Borders Enabled")
		elseif E.db.ElvUI_EltreumUI.borders.borders then
			E.db.ElvUI_EltreumUI.borders.borders = false
			ElvUI_EltreumUI:BorderAdjust()
			E.db.ElvUI_EltreumUI.borders.borderautoadjust = false
			ElvUI_EltreumUI:Shadows()
			SetAllBordersShown(false)
			ElvUI_EltreumUI:Print("Borders Disabled")
		end
	else
		if not E.db.ElvUI_EltreumUI.borders.borders then
			SetAllBordersShown(false)
			E.db.ElvUI_EltreumUI.borders.borders = false
			--E.db.ElvUI_EltreumUI.borders.borderautoadjust = false
		elseif E.db.ElvUI_EltreumUI.borders.borders then
			E.db.ElvUI_EltreumUI.borders.borders = true
			--E.db.ElvUI_EltreumUI.borders.borderautoadjust = true
			SetAllBordersShown(true)
		end
	end
end

--regenerate blizz raid frame borders in case it didnt exist before
function ElvUI_EltreumUI:RegenerateBlizzRaidBorders()
	if _G["CompactRaidFrameContainer"] then
		if _G["CompactRaidGroup1Member1"] and _G["CompactRaidGroup1Member1"]:IsVisible() then
			for l = 1, 8 do
				for k = 1, 5 do
					if _G["CompactRaidGroup"..l.."Member"..k] then
						local raid1border
						if not _G["EltruismRaid1Group"..l.."Border"..k] then
							raid1border = CreateFrame("Frame", "EltruismRaid1Group"..l.."Border"..k, _G["CompactRaidGroup"..k.."Member"..l], BackdropTemplateMixin and "BackdropTemplate")
							tinsert(raid1borderholder, raid1border)
						else
							raid1border = _G["EltruismRaid1Group"..l.."Border"..k]
						end
						raid1border:SetSize(E.db.ElvUI_EltreumUI.borders.raidsizex, E.db.ElvUI_EltreumUI.borders.raidsizey)
						raid1border:SetPoint("CENTER", _G["CompactRaidGroup"..l.."Member"..k], "CENTER")
						raid1border:SetParent(_G["CompactRaidGroup"..l.."Member"..k])
						raid1border:SetBackdrop({
							edgeFile = bordertexture,
							edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
						})
						if E.db.ElvUI_EltreumUI.borders.classcolor then
							raid1border:SetBackdropBorderColor(1, 1, 1, 1)
						else
							raid1border:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
						end
						raid1border:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.raidstrata)
						raid1border:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.raidlevel)
					end
				end
			end
		elseif _G["CompactRaidFrame1"] and _G["CompactRaidFrame1"]:IsVisible() then
			for i = 1, 40 do
				if _G["CompactRaidFrame"..i] then
					local raid1border
					if not _G["EltruismRaid1Group".."Border"..i] then
						raid1border = CreateFrame("Frame", "EltruismRaid1GroupBorder"..i, _G["CompactRaidFrame"..i], BackdropTemplateMixin and "BackdropTemplate")
						tinsert(raid1borderholder, raid1border)
					else
						raid1border = _G["EltruismRaid1Group".."Border"..i]
					end
					raid1border:SetSize(E.db.ElvUI_EltreumUI.borders.raidsizex, E.db.ElvUI_EltreumUI.borders.raidsizey)
					raid1border:SetPoint("CENTER", _G["CompactRaidFrame"..i], "CENTER")
					raid1border:SetParent(_G["CompactRaidFrame"..i])
					raid1border:SetBackdrop({
						edgeFile = bordertexture,
						edgeSize = E.db.ElvUI_EltreumUI.borders.groupsize,
					})
					if E.db.ElvUI_EltreumUI.borders.classcolor then
						raid1border:SetBackdropBorderColor(1, 1, 1, 1)
					else
						raid1border:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
					end
					raid1border:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.raidstrata)
					raid1border:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.raidlevel)
				end
			end
		end
	end
end

--set class color to party/raid borders
function ElvUI_EltreumUI:GroupBorderColorUpdate()
	if E.db.ElvUI_EltreumUI.borders.borders and E.db.ElvUI_EltreumUI.borders.classcolor then
		if E.db.ElvUI_EltreumUI.borders.partyborders and E.db.unitframe.units.party.enable then
			for i = 1,5 do
				if _G["EltruismPartyBorder"..i] then
					if _G["ElvUF_PartyGroup1UnitButton"..i] then
						local _ , unitclass = UnitClass(_G["ElvUF_PartyGroup1UnitButton"..i].__unit)
						if unitclass then
							local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
							_G["EltruismPartyBorder"..i]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
						end
					end
				end
			end
		end

		if E.db.ElvUI_EltreumUI.borders.raidborders then
			if E.db.unitframe.units.raid1.enable then
				for k = 1, 8 do
					for l = 1, 5 do
						if _G["EltruismRaid1Group"..k.."Border"..l] then
							if _G["ElvUF_Raid1Group"..k.."UnitButton"..l] then
								local _ , unitclass = UnitClass(_G["ElvUF_Raid1Group"..k.."UnitButton"..l].__unit)
								if unitclass then
									local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
									if E.db.ElvUI_EltreumUI.borders.classcolor then
										if E:NotSecretValue(unitclass) then
											_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
										else
											_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(1, 1, 1, 1)
										end
									else
										_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
									end
								end
							end
						end
					end
				end
			elseif not E.db.unitframe.units.raid1.enable and not E.private.unitframe.disabledBlizzardFrames.raid then
				if _G["CompactRaidFrameContainer"] then
					if _G["CompactRaidGroup1Member1"] and _G["CompactRaidGroup1Member1"]:IsVisible() then
						for k = 1, 8 do
							for l = 1, 5 do
								if _G["CompactRaidGroup"..k.."Member"..l] then
									if _G["CompactRaidGroup"..k.."Member"..l].displayedUnit then
										local _ , unitclass = UnitClass(_G["CompactRaidGroup"..k.."Member"..l].displayedUnit)
										if unitclass then
											local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
											if _G["EltruismRaid1Group"..k.."Border"..l] then
												if E.db.ElvUI_EltreumUI.borders.classcolor then
													if E:NotSecretValue(unitclass) then
														_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
													else
														_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(1, 1, 1, 1)
													end
												else
													_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
												end
											else
												ElvUI_EltreumUI:RegenerateBlizzRaidBorders()
												if E.db.ElvUI_EltreumUI.borders.classcolor then
													if E:NotSecretValue(unitclass) then
														_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
													else
														_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(1, 1, 1, 1)
													end
												else
													_G["EltruismRaid1Group"..k.."Border"..l]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
												end
											end
										end
									end
								end
							end
						end
					elseif _G["CompactRaidFrame1"] and _G["CompactRaidFrame1"]:IsVisible() then
						for i = 1, 40 do
							if _G["CompactRaidFrame"..i] then
								if _G["CompactRaidFrame"..i].displayedUnit then
									local _ , unitclass = UnitClass(_G["CompactRaidFrame"..i].displayedUnit)
									if unitclass then
										local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
										if _G["EltruismRaid1GroupBorder"..i] then
											if E.db.ElvUI_EltreumUI.borders.classcolor then
												if E:NotSecretValue(unitclass) then
													_G["EltruismRaid1GroupBorder"..i]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
												else
													_G["EltruismRaid1GroupBorder"..i]:SetBackdropBorderColor(1, 1, 1, 1)
												end
											else
												_G["EltruismRaid1GroupBorder"..i]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
											end
										else
											ElvUI_EltreumUI:RegenerateBlizzRaidBorders()
											if E.db.ElvUI_EltreumUI.borders.classcolor then
												if E:NotSecretValue(unitclass) then
													_G["EltruismRaid1GroupBorder"..i]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
												else
													_G["EltruismRaid1GroupBorder"..i]:SetBackdropBorderColor(1, 1, 1, 1)
												end
											else
												_G["EltruismRaid1GroupBorder"..i]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end

		if E.db.unitframe.units.raid2.enable and E.db.ElvUI_EltreumUI.borders.raid2borders then
			for k = 1, 8 do
				for l = 1, 5 do
					if _G["EltruismRaid2Group"..k.."Border"..l] then
						if _G["ElvUF_Raid2Group"..k.."UnitButton"..l] then
							local _ , unitclass = UnitClass(_G["ElvUF_Raid2Group"..k.."UnitButton"..l].__unit)
							if unitclass then
								local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
								if E.db.ElvUI_EltreumUI.borders.classcolor then
									if E:NotSecretValue(unitclass) then
										_G["EltruismRaid2Group"..k.."Border"..l]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
									else
										_G["EltruismRaid2Group"..k.."Border"..l]:SetBackdropBorderColor(1, 1, 1, 1)
									end
								else
									_G["EltruismRaid2Group"..k.."Border"..l]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
								end
							end
						end
					end
				end
			end
		end

		if E.db.unitframe.units.raid3.enable and E.db.ElvUI_EltreumUI.borders.raid40borders then
			for k = 1, 8 do
				for l = 1, 5 do
					if _G["EltruismRaid3Group"..k.."Border"..l] then
						if _G["ElvUF_Raid3Group"..k.."UnitButton"..l] then
							local _ , unitclass = UnitClass(_G["ElvUF_Raid3Group"..k.."UnitButton"..l].__unit)
							if unitclass then
								local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
								if E.db.ElvUI_EltreumUI.borders.classcolor then
									if E:NotSecretValue(unitclass) then
										_G["EltruismRaid3Group"..k.."Border"..l]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
									else
										_G["EltruismRaid3Group"..k.."Border"..l]:SetBackdropBorderColor(1, 1, 1, 1)
									end
								else
									_G["EltruismRaid3Group"..k.."Border"..l]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
								end
							end
						end
					end
				end
			end
		end

		if E.db.ElvUI_EltreumUI.borders.tankassistborders and E.db.unitframe.units.tank.enable then
			for k = 1, 8 do
				if _G["ElvUF_TankUnitButton"..k.."Border"] then
					if _G["ElvUF_TankUnitButton"..k.."Border"] then
						local _ , unitclass = UnitClass(_G["ElvUF_TankUnitButton"..k].__unit)
						if unitclass then
							local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
							if E.db.ElvUI_EltreumUI.borders.classcolor then
								if E:NotSecretValue(unitclass) then
									_G["ElvUF_TankUnitButton"..k.."Border"]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
								else
									_G["ElvUF_TankUnitButton"..k.."Border"]:SetBackdropBorderColor(1, 1, 1, 1)
								end
							else
								_G["ElvUF_TankUnitButton"..k.."Border"]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
							end
						end
					end
				end
			end
			for k = 1, 8 do
				if _G["ElvUF_AssistUnitButton"..k.."Border"] then
					if _G["ElvUF_AssistUnitButton"..k.."Border"] then
						local _ , unitclass = UnitClass(_G["ElvUF_AssistUnitButton"..k].__unit)
						if unitclass then
							local color = (E:IsSecretValue(unitclass) and GetClassColor(unitclass)) or classcolorreaction[unitclass]
							if E.db.ElvUI_EltreumUI.borders.classcolor then
								if E:NotSecretValue(unitclass) then
									_G["ElvUF_AssistUnitButton"..k.."Border"]:SetBackdropBorderColor(color.r, color.g, color.b, 1)
								else
									_G["ElvUF_AssistUnitButton"..k.."Border"]:SetBackdropBorderColor(1, 1, 1, 1)
								end
							else
								_G["ElvUF_AssistUnitButton"..k.."Border"]:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
							end
						end
					end
				end
			end
		end
	end
end

--Datatext borders
function ElvUI_EltreumUI:DataTextBorders(panel)
	if E.db.ElvUI_EltreumUI.borders.texture then
		bordertexture = E.LSM:Fetch("border", E.db.ElvUI_EltreumUI.borders.texture)
		if bordertexture == nil then --the border was not found so apply the default
			bordertexture = E.LSM:Fetch("border", "Eltreum-Border-1")
			E.db.ElvUI_EltreumUI.borders.texture = "Eltreum-Border-1"
		end
	end

	E:Delay(0.5, function() --needs a delay to wait for the panel setup
		if not panel.template then return end
		if not panel.EltruismBorder then
			panel.EltruismBorder = CreateFrame("Frame", panel:GetName().."EltruismBorder", panel, BackdropTemplateMixin and "BackdropTemplate")
		end
		panel.EltruismBorder:SetPoint("BOTTOMLEFT", panel,"BOTTOMLEFT", -E.db.ElvUI_EltreumUI.borders.xdatatext, -E.db.ElvUI_EltreumUI.borders.ydatatext)
		panel.EltruismBorder:SetPoint("BOTTOMRIGHT", panel,"BOTTOMRIGHT", E.db.ElvUI_EltreumUI.borders.xdatatext, -E.db.ElvUI_EltreumUI.borders.ydatatext)
		panel.EltruismBorder:SetPoint("TOPLEFT", panel,"TOPLEFT", -E.db.ElvUI_EltreumUI.borders.xdatatext, E.db.ElvUI_EltreumUI.borders.ydatatext)
		panel.EltruismBorder:SetPoint("TOPRIGHT", panel,"TOPRIGHT", E.db.ElvUI_EltreumUI.borders.xdatatext, E.db.ElvUI_EltreumUI.borders.ydatatext)
		panel.EltruismBorder:SetBackdrop({
			edgeFile = bordertexture,
			edgeSize = E.db.ElvUI_EltreumUI.borders.datatextsize,
		})
		panel.EltruismBorder:SetBackdropBorderColor(classcolor.r, classcolor.g, classcolor.b, 1)
		panel.EltruismBorder:SetFrameStrata(E.db.ElvUI_EltreumUI.borders.datatextstrata)
		panel.EltruismBorder:SetFrameLevel(E.db.ElvUI_EltreumUI.borders.datatextlevel)

		if E.db.ElvUI_EltreumUI.borders.universalborders then
			if panel.backdrop and panel.backdrop.eltruismuniversalborders then
				panel.backdrop.eltruismuniversalborders:Kill()
				panel.backdrop.eltruismuniversalborders = nil
			end
		end
	end)
end
