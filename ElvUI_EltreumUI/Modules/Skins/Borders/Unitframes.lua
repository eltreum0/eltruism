local E = unpack(ElvUI)
local _G = _G
local ElvUF = _G.ElvUF
local CreateFrame = _G.CreateFrame
local UnitExists = _G.UnitExists
local UnitReaction = _G.UnitReaction
local UnitIsPlayer = _G.UnitIsPlayer
local UnitClass = _G.UnitClass
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local UnitPowerType = _G.UnitPowerType
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local GetClassColor = _G.C_ClassColor and _G.C_ClassColor.GetClassColor or _G.GetClassColor

local B = ElvUI_EltreumUI.BorderHelpers
local classcolorreaction = B.classcolorreaction
local PowerReadjust = B.PowerReadjust
local GetOrCreateBorder = B.GetOrCreateBorder
local ApplyBorderBackdrop = B.ApplyBorderBackdrop
local ApplyBorderColor = B.ApplyBorderColor
local ApplyBorderLayout = B.ApplyBorderLayout
local HideBorderByName = B.HideBorderByName
local KillUniversalBorder = B.KillUniversalBorder

local powertypemonitortarget
local powertypemonitorfocus
local powertypemonitorplayer

local function GetUnitReactionColor(unit)
	local reaction = UnitReaction(unit, "player")
	if not reaction then return end
	if reaction >= 5 then
		local c = classcolorreaction["NPCFRIENDLY"]
		return c.r, c.g, c.b
	elseif reaction == 4 then
		local c = classcolorreaction["NPCNEUTRAL"]
		return c.r, c.g, c.b
	elseif reaction == 3 then
		local c = classcolorreaction["NPCUNFRIENDLY"]
		return c.r, c.g, c.b
	else
		local c = classcolorreaction["NPCHOSTILE"]
		return c.r, c.g, c.b
	end
end

local function ApplyUnitClassColor(border, unit, bordersDB)
	if not unit then return end
	local _, unitclass = UnitClass(unit)
	if not unitclass then return end
	if bordersDB.classcolor then
		if E:NotSecretValue(unitclass) then
			local color = classcolorreaction[unitclass]
			if color then
				ApplyBorderColor(border, color.r, color.g, color.b, 1)
			else
				ApplyBorderColor(border, 1, 1, 1, 1)
			end
		else
			ApplyBorderColor(border, 1, 1, 1, 1)
		end
	else
		local c = B.classcolor
		ApplyBorderColor(border, c.r, c.g, c.b, 1)
	end
end

local function ApplyUnitBorder(borderName, frame, healthBar, unitDB, width, height, edgeSize, strata, level, r, g, b, bordersDB, parentFrame)
	if not frame then return end
	local border = GetOrCreateBorder(borderName, parentFrame or healthBar or frame)
	local anchor = frame
	local yOff = 0
	if E.db.ElvUI_EltreumUI.unitframes.infopanelontop and unitDB.infoPanel.enable then
		yOff = unitDB.infoPanel.height
	elseif PowerReadjust[unitDB.power.width] and healthBar then
		anchor = healthBar
	end
	ApplyBorderLayout(border, parentFrame, anchor, 0, yOff, width, height, strata, level)
	ApplyBorderBackdrop(border, B.bordertexture, edgeSize)
	ApplyBorderColor(border, r, g, b, 1)
	if bordersDB.universalborders then
		KillUniversalBorder(healthBar)
		KillUniversalBorder(frame)
	end
end

local function ApplyPowerBorder(borderName, powerBar, width, height, edgeSize, strata, level, r, g, b)
	local border = GetOrCreateBorder(borderName, powerBar)
	ApplyBorderLayout(border, powerBar, powerBar, 0, 0, width, height, strata, level)
	ApplyBorderBackdrop(border, B.bordertexture, edgeSize)
	ApplyBorderColor(border, r, g, b, 1)
	KillUniversalBorder(powerBar)
end

local function ApplyCastbarBorder(borderName, castBar, castDB, width, height, edgeSize, strata, level, useHolderWhenNoIcon)
	if not castBar then return end
	local border = GetOrCreateBorder(borderName, castBar)
	local targetWidth = width
	local anchor = castBar
	local xOff = 0

	if castDB.icon then
		if not castDB.iconAttached then
			targetWidth = width + castDB.iconSize
			if castDB.iconXOffset == 0 then
				if castDB.iconPosition == "RIGHT" then
					xOff = castDB.iconSize / 2
				elseif castDB.iconPosition == "LEFT" then
					xOff = -castDB.iconSize / 2
				end
			end
		else
			anchor = castBar.Holder
		end
		if castBar.Icon then
			KillUniversalBorder(castBar.Icon.bg)
		end
	elseif useHolderWhenNoIcon then
		anchor = castBar.Holder
	end

	ApplyBorderLayout(border, nil, anchor, xOff, 0, targetWidth, height, strata, level)
	ApplyBorderBackdrop(border, B.bordertexture, edgeSize)
	local c = B.classcolor
	ApplyBorderColor(border, c.r, c.g, c.b, 1)
	KillUniversalBorder(castBar)
end

local function HideClassbarBorders(hideSingle, hideIndexed)
	if hideSingle then
		HideBorderByName("EltruismComboClassBarBorder")
		HideBorderByName("EltruismRuneClassBarBorder")
		HideBorderByName("EltruismTotemBorder")
	end
	if hideIndexed then
		for i = 1, 10 do
			HideBorderByName("EltruismComboClassBarBorder"..i)
		end
		for i = 1, 6 do
			HideBorderByName("EltruismRuneClassBarBorder"..i)
		end
		for i = 1, 4 do
			HideBorderByName("EltruismTotemBorder"..i)
		end
	end
end

local function ApplyClassBarElementBorder(borderName, target, bordersDB, c)
	local border = GetOrCreateBorder(borderName, target)
	ApplyBorderLayout(border, target, target, 0, 0, bordersDB.combosizex, bordersDB.combosizey, bordersDB.combostrata, bordersDB.combolevel)
	ApplyBorderBackdrop(border, B.bordertexture, bordersDB.playertargetsize)
	ApplyBorderColor(border, c.r, c.g, c.b, 1)
	KillUniversalBorder(target)
end

local function ApplyPlayerClassBarBorders(bordersDB, c)
	if not E.db.unitframe.units.player.classbar.enable then
		HideBorderByName("EltruismClassBarBorder1")
		HideBorderByName("EltruismClassBarBorder2")
		HideClassbarBorders(true, true)
		return
	end

	local addPower = _G["ElvUF_Player_AdditionalPowerBar"]
	if addPower and bordersDB.alternativeclassbar then
		local border = GetOrCreateBorder("EltruismClassBarBorder1", _G.ElvUF_Player_HealthBar)
		ApplyBorderLayout(border, addPower, addPower, 0, 0, bordersDB.alternativeclassbarxborder, bordersDB.alternativeclassbaryborder, bordersDB.alternativeclassbarstrata, bordersDB.alternativeclassbarlevel)
		ApplyBorderBackdrop(border, B.bordertexture, bordersDB.playertargetsize)
		ApplyBorderColor(border, c.r, c.g, c.b, 1)
		KillUniversalBorder(addPower)
	else
		HideBorderByName("EltruismClassBarBorder1")
	end

	local stagger = _G["ElvUF_Player_Stagger"]
	if stagger and bordersDB.staggerclassbar then
		local border = GetOrCreateBorder("EltruismClassBarBorder2", _G.ElvUF_Player_HealthBar)
		ApplyBorderLayout(border, stagger, stagger, 0, 0, bordersDB.staggerclassbarxborder, bordersDB.staggerclassbaryborder, bordersDB.staggerclassbarstrata, bordersDB.staggerclassbarlevel)
		ApplyBorderBackdrop(border, B.bordertexture, bordersDB.playertargetsize)
		ApplyBorderColor(border, c.r, c.g, c.b, 1)
		KillUniversalBorder(stagger)
	else
		HideBorderByName("EltruismClassBarBorder2")
	end

	if bordersDB.comboclassbar then
		local classbarDB = E.db.unitframe.units.player.classbar
		if classbarDB.fill == "spaced" then
			HideClassbarBorders(true, false)
			local classBar = _G["ElvUF_Player_ClassBar"]
			local maxButtons = (classBar and classBar.__max) or 0
			for i = 1, 10 do
				local btn = i <= maxButtons and _G["ElvUF_PlayerClassIconButton"..i]
				if btn and btn.backdrop then
					ApplyClassBarElementBorder("EltruismComboClassBarBorder"..i, btn.backdrop, bordersDB, c)
				else
					HideBorderByName("EltruismComboClassBarBorder"..i)
				end
			end
			if _G["ElvUF_Player_Runes"] then
				for i = 1, 6 do
					local rune = _G["ElvUF_PlayerRuneButton"..i]
					if rune and rune.backdrop then
						ApplyClassBarElementBorder("EltruismRuneClassBarBorder"..i, rune.backdrop, bordersDB, c)
					else
						HideBorderByName("EltruismRuneClassBarBorder"..i)
					end
				end
			else
				for i = 1, 6 do
					HideBorderByName("EltruismRuneClassBarBorder"..i)
				end
			end
			local player = _G["ElvUF_Player"]
			if player and player.Totems then
				for i = 1, 4 do
					local totem = _G["ElvUF_PlayerTotem"..i]
					if totem and totem.backdrop then
						ApplyClassBarElementBorder("EltruismTotemBorder"..i, totem.backdrop, bordersDB, c)
					else
						HideBorderByName("EltruismTotemBorder"..i)
					end
				end
			else
				for i = 1, 4 do
					HideBorderByName("EltruismTotemBorder"..i)
				end
			end
		elseif classbarDB.detachFromFrame then
			HideClassbarBorders(false, true)
			local classBar = _G["ElvUF_Player_ClassBar"]
			if classBar and classBar.backdrop then
				ApplyClassBarElementBorder("EltruismComboClassBarBorder", classBar.backdrop, bordersDB, c)
			else
				HideBorderByName("EltruismComboClassBarBorder")
			end
			local runes = _G["ElvUF_Player_Runes"]
			if runes and runes.backdrop then
				ApplyClassBarElementBorder("EltruismRuneClassBarBorder", runes.backdrop, bordersDB, c)
			else
				HideBorderByName("EltruismRuneClassBarBorder")
			end
			local player = _G["ElvUF_Player"]
			if player and player.Totems and player.Totems.backdrop then
				ApplyClassBarElementBorder("EltruismTotemBorder", player.Totems.backdrop, bordersDB, c)
			else
				HideBorderByName("EltruismTotemBorder")
			end
		else
			HideClassbarBorders(true, true)
		end
	else
		HideClassbarBorders(true, true)
	end
end

local function ApplyElvUIRaidBorders(unitKey, borderPrefix, unitPrefix, width, height, strata, level, bordersDB, c)
	local unitDB = E.db.unitframe.units[unitKey]
	local edgeSize = bordersDB.groupsize
	for l = 1, 8 do
		for k = 1, 5 do
			local frame = _G[unitPrefix..l..'UnitButton'..k]
			if frame then
				local r, g, b = c.r, c.g, c.b
				if bordersDB.classcolor then
					r, g, b = 1, 1, 1
				end
				ApplyUnitBorder(borderPrefix..l.."Border"..k, frame, _G[unitPrefix..l..'UnitButton'..k.."_HealthBar"], unitDB, width, height, edgeSize, strata, level, r, g, b, bordersDB, frame)
			end
		end
	end
end

local function HideElvUIRaidBorders(prefix)
	for l = 1, 8 do
		for k = 1, 5 do
			HideBorderByName(prefix..l.."Border"..k)
		end
	end
end

function B.UpdateUnitFrameBorders(bordersDB)
	if not E.private.unitframe.enable then return end

	local c = B.classcolor
	local unitsDB = E.db.unitframe.units

	--player
	if bordersDB.playerborder and unitsDB.player.enable then
		ApplyUnitBorder("EltruismPlayerBorder", _G.ElvUF_Player, _G.ElvUF_Player_HealthBar, unitsDB.player, bordersDB.xplayer, bordersDB.yplayer, bordersDB.playertargetsize, bordersDB.playerstrata, bordersDB.playerlevel, c.r, c.g, c.b, bordersDB)
	else
		HideBorderByName("EltruismPlayerBorder")
	end

	--player classbar
	ApplyPlayerClassBarBorders(bordersDB, c)

	--player power
	if unitsDB.player.power.enable and PowerReadjust[unitsDB.player.power.width] and _G["ElvUF_Player_PowerBar"] and bordersDB.playerpower then
		local r, g, b = c.r, c.g, c.b
		if bordersDB.classcolor then
			local _, powertype = UnitPowerType("player")
			local powerColor = E.db.unitframe.colors.power[powertype]
			if powerColor then
				r, g, b = powerColor.r, powerColor.g, powerColor.b
			end
		end
		ApplyPowerBorder("EltruismPlayerPowerBorder", _G.ElvUF_Player_PowerBar, bordersDB.playerpowersizex, bordersDB.playerpowersizey, bordersDB.playertargetsize, bordersDB.playerpowerstrata, bordersDB.playerpowerlevel, r, g, b)
	else
		HideBorderByName("EltruismPlayerPowerBorder")
	end

	--player castbar
	if bordersDB.playercastborder and unitsDB.player.castbar.enable and unitsDB.player.castbar.overlayOnFrame == "None" then
		ApplyCastbarBorder("EltruismPlayerCastBarBorder", _G.ElvUF_Player_CastBar, unitsDB.player.castbar, bordersDB.xplayercast, bordersDB.yplayercast, bordersDB.playertargetcastsize, bordersDB.playercaststrata, bordersDB.playercastlevel, false)
	else
		HideBorderByName("EltruismPlayerCastBarBorder")
	end

	--target
	if bordersDB.targetborder and unitsDB.target.enable then
		ApplyUnitBorder("EltruismTargetBorder", _G.ElvUF_Target, _G.ElvUF_Target_HealthBar, unitsDB.target, bordersDB.xtarget, bordersDB.ytarget, bordersDB.playertargetsize, bordersDB.targetstrata, bordersDB.targetlevel, c.r, c.g, c.b, bordersDB)
	else
		HideBorderByName("EltruismTargetBorder")
	end

	--target castbar
	if bordersDB.targetcastborder and unitsDB.target.castbar.enable and unitsDB.target.castbar.overlayOnFrame == "None" then
		ApplyCastbarBorder("EltruismTargetCastBarBorder", _G.ElvUF_Target_CastBar, unitsDB.target.castbar, bordersDB.xcasttarget, bordersDB.ycasttarget, bordersDB.playertargetcastsize, bordersDB.targetcaststrata, bordersDB.targetcastlevel, true)
	else
		HideBorderByName("EltruismTargetCastBarBorder")
	end

	--target power
	if unitsDB.target.power.enable and PowerReadjust[unitsDB.target.power.width] and _G["ElvUF_Target_PowerBar"] and bordersDB.targetpower then
		ApplyPowerBorder("EltruismTargetPowerBorder", _G.ElvUF_Target_PowerBar, bordersDB.targetpowersizex, bordersDB.targetpowersizey, bordersDB.playertargetsize, bordersDB.targetpowerstrata, bordersDB.targetpowerlevel, c.r, c.g, c.b)
	else
		HideBorderByName("EltruismTargetPowerBorder")
	end

	--target of target
	if bordersDB.targettargetborder and unitsDB.targettarget.enable then
		ApplyUnitBorder("EltruismTargetTargetBorder", _G.ElvUF_TargetTarget, _G.ElvUF_TargetTarget_HealthBar, unitsDB.targettarget, bordersDB.xtargettarget, bordersDB.ytargettarget, bordersDB.playertargetsize, bordersDB.targettargetstrata, bordersDB.targettargetlevel, c.r, c.g, c.b, bordersDB)
	else
		HideBorderByName("EltruismTargetTargetBorder")
	end

	--target of target power
	if unitsDB.targettarget.power.enable and PowerReadjust[unitsDB.targettarget.power.width] and _G["ElvUF_TargetTarget_PowerBar"] and bordersDB.targettargetpower then
		ApplyPowerBorder("EltruismTargetTargetPowerBorder", _G.ElvUF_TargetTarget_PowerBar, bordersDB.targettargetpowersizex, bordersDB.targettargetpowersizey, bordersDB.playertargetsize, bordersDB.targettargetpowerstrata, bordersDB.targettargetpowerlevel, c.r, c.g, c.b)
	else
		HideBorderByName("EltruismTargetTargetPowerBorder")
	end

	--raid1
	if bordersDB.raidborders then
		if E.private.unitframe.disabledBlizzardFrames.raid then
			for i = 1, 40 do
				HideBorderByName("EltruismRaid1GroupBorder"..i)
			end
			ApplyElvUIRaidBorders("raid1", "EltruismRaid1Group", "ElvUF_Raid1Group", bordersDB.raidsizex, bordersDB.raidsizey, bordersDB.raidstrata, bordersDB.raidlevel, bordersDB, c)
		else
			HideElvUIRaidBorders("EltruismRaid1Group")
			for i = 1, 40 do
				HideBorderByName("EltruismRaid1GroupBorder"..i)
			end
			ElvUI_EltreumUI:RegenerateBlizzRaidBorders()
		end
	else
		HideElvUIRaidBorders("EltruismRaid1Group")
		for i = 1, 40 do
			HideBorderByName("EltruismRaid1GroupBorder"..i)
		end
	end

	--raid2
	if bordersDB.raid2borders then
		ApplyElvUIRaidBorders("raid2", "EltruismRaid2Group", "ElvUF_Raid2Group", bordersDB.raid2sizex, bordersDB.raid2sizey, bordersDB.raid2strata, bordersDB.raid2level, bordersDB, c)
	else
		HideElvUIRaidBorders("EltruismRaid2Group")
	end

	--raid3
	if bordersDB.raid40borders then
		ApplyElvUIRaidBorders("raid3", "EltruismRaid3Group", "ElvUF_Raid3Group", bordersDB.raid40sizex, bordersDB.raid40sizey, bordersDB.raid40strata, bordersDB.raid40level, bordersDB, c)
	else
		HideElvUIRaidBorders("EltruismRaid3Group")
	end

	if not E.Classic then
		--focus
		if bordersDB.focusborder and unitsDB.focus.enable then
			ApplyUnitBorder("EltruismFocusBorder", _G.ElvUF_Focus, _G.ElvUF_Focus_HealthBar, unitsDB.focus, bordersDB.xfocus, bordersDB.yfocus, bordersDB.focussize, bordersDB.focusstrata, bordersDB.focuslevel, c.r, c.g, c.b, bordersDB)
		else
			HideBorderByName("EltruismFocusBorder")
		end

		--focus castbar
		if bordersDB.focuscastborder and unitsDB.focus.castbar.enable then
			ApplyCastbarBorder("EltruismFocusCastBarBorder", _G.ElvUF_Focus_CastBar, unitsDB.focus.castbar, bordersDB.xcastfocus, bordersDB.ycastfocus, bordersDB.focussize, bordersDB.focuscaststrata, bordersDB.focuscastlevel, true)
		else
			HideBorderByName("EltruismFocusCastBarBorder")
		end

		--focus power
		if unitsDB.focus.power.enable and PowerReadjust[unitsDB.focus.power.width] and _G["ElvUF_Focus_PowerBar"] and bordersDB.focuspowerborder then
			ApplyPowerBorder("EltruismFocusPowerBorder", _G.ElvUF_Focus_PowerBar, bordersDB.xfocuspower, bordersDB.yfocuspower, bordersDB.focussize, bordersDB.focuspowerstrata, bordersDB.focuspowerlevel, c.r, c.g, c.b)
		else
			HideBorderByName("EltruismFocusPowerBorder")
		end

		--focustarget
		if bordersDB.focustargetborder and unitsDB.focustarget.enable then
			ApplyUnitBorder("EltruismFocusTargetBorder", _G.ElvUF_FocusTarget, _G.ElvUF_FocusTarget_HealthBar, unitsDB.focustarget, bordersDB.xfocustarget, bordersDB.yfocustarget, bordersDB.focussize, bordersDB.focustargetstrata, bordersDB.focustargetlevel, c.r, c.g, c.b, bordersDB)
		else
			HideBorderByName("EltruismFocusTargetBorder")
		end

		--bossborder
		if bordersDB.bossborder and unitsDB.boss.enable then
			for i = 1, 8 do
				local frame = _G["ElvUF_Boss"..i]
				if frame then
					local r, g, b = c.r, c.g, c.b
					if UnitExists("boss"..i) and bordersDB.classcolor then
						local rr, rg, rb = GetUnitReactionColor("boss"..i)
						if rr then r, g, b = rr, rg, rb end
					end
					ApplyUnitBorder("EltruismBossBorder"..i, frame, _G["ElvUF_Boss"..i.."_HealthBar"], unitsDB.boss, bordersDB.xboss, bordersDB.yboss, bordersDB.bosssize, bordersDB.bossstrata, bordersDB.bosslevel, r, g, b, bordersDB, frame)
				end
			end
		else
			for i = 1, 8 do
				HideBorderByName("EltruismBossBorder"..i)
			end
		end

		--arenaborder
		if bordersDB.arenaborder and unitsDB.arena.enable then
			for i = 1, 5 do
				local frame = _G["ElvUF_Arena"..i]
				if frame then
					local r, g, b = c.r, c.g, c.b
					if UnitExists("arena"..i) and bordersDB.classcolor then
						local rr, rg, rb = GetUnitReactionColor("arena"..i)
						if rr then r, g, b = rr, rg, rb end
					end
					ApplyUnitBorder("EltruismArenaBorder"..i, frame, _G["ElvUF_Arena"..i.."_HealthBar"], unitsDB.arena, bordersDB.xarena, bordersDB.yarena, bordersDB.arenasize, bordersDB.arenastrata, bordersDB.arenalevel, r, g, b, bordersDB, frame)
				end
			end
		else
			for i = 1, 5 do
				HideBorderByName("EltruismArenaBorder"..i)
			end
		end
	end

	--tanks and assists
	if bordersDB.tankassistborders and (unitsDB.tank.enable or unitsDB.assist.enable) then
		local r, g, b = c.r, c.g, c.b
		if bordersDB.classcolor then
			r, g, b = 1, 1, 1
		end
		for k = 1, 8 do
			if unitsDB.tank.enable then
				local tankFrame = _G["ElvUF_TankUnitButton"..k]
				if tankFrame then
					local border = GetOrCreateBorder("ElvUF_TankUnitButton"..k.."Border", tankFrame)
					ApplyBorderLayout(border, tankFrame, tankFrame, 0, 0, bordersDB.tankassistsizex, bordersDB.tankassistsizey, bordersDB.tankassiststrata, bordersDB.tankassistlevel)
					ApplyBorderBackdrop(border, B.bordertexture, bordersDB.tankassistsize)
					ApplyBorderColor(border, r, g, b, 1)
					KillUniversalBorder(tankFrame)
				end
			else
				HideBorderByName("ElvUF_TankUnitButton"..k.."Border")
			end
			if unitsDB.assist.enable then
				local assistFrame = _G["ElvUF_AssistUnitButton"..k]
				if assistFrame then
					local border = GetOrCreateBorder("ElvUF_AssistUnitButton"..k.."Border", assistFrame)
					ApplyBorderLayout(border, assistFrame, assistFrame, 0, 0, bordersDB.tankassistsizex, bordersDB.tankassistsizey, bordersDB.tankassiststrata, bordersDB.tankassistlevel)
					ApplyBorderBackdrop(border, B.bordertexture, bordersDB.tankassistsize)
					ApplyBorderColor(border, r, g, b, 1)
					KillUniversalBorder(assistFrame)
				end
			else
				HideBorderByName("ElvUF_AssistUnitButton"..k.."Border")
			end
		end
	else
		for k = 1, 8 do
			HideBorderByName("ElvUF_TankUnitButton"..k.."Border")
			HideBorderByName("ElvUF_AssistUnitButton"..k.."Border")
		end
	end
end

function ElvUI_EltreumUI:PartyBorders()
	if not E.private.unitframe.enable then return end
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if bordersDB.borders and bordersDB.partyborders and E.db.unitframe.units.party.enable then
		if not B.bordertexture then
			B.UpdateBorderTexture(bordersDB)
		end
		local partyDB = E.db.unitframe.units.party
		local c = B.classcolor
		for i = 1, 5 do
			local frame = _G["ElvUF_PartyGroup1UnitButton"..i]
			if frame then
				local r, g, b = c.r, c.g, c.b
				if bordersDB.classcolor then
					local buttonclass = frame.__unit and select(2, UnitClass(frame.__unit))
					if buttonclass and E:NotSecretValue(buttonclass) then
						local classColor = GetClassColor(buttonclass)
						if classColor then
							r, g, b = classColor.r, classColor.g, classColor.b
						else
							r, g, b = 1, 1, 1
						end
					else
						r, g, b = 1, 1, 1
					end
				end
				ApplyUnitBorder("EltruismPartyBorder"..i, frame, _G["ElvUF_PartyGroup1UnitButton"..i.."_HealthBar"], partyDB, bordersDB.partysizex, bordersDB.partysizey, bordersDB.groupsize, bordersDB.partystrata, bordersDB.partylevel, r, g, b, bordersDB, frame)
			end
		end
	else
		for i = 1, 5 do
			HideBorderByName("EltruismPartyBorder"..i)
		end
	end
end

function ElvUI_EltreumUI:PetBorders()
	if not E.private.unitframe.enable then return end
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if bordersDB.borders and bordersDB.petborder and E.db.unitframe.units.pet.enable then
		if not B.bordertexture then
			B.UpdateBorderTexture(bordersDB)
		end
		local petDB = E.db.unitframe.units.pet
		local c = B.classcolor
		local r, g, b = c.r, c.g, c.b
		local reaction = UnitReaction("pet", "player")
		local reactionColor = ElvUF.colors.reaction[reaction]
		if reactionColor then
			r, g, b = reactionColor.r, reactionColor.g, reactionColor.b
		end
		ApplyUnitBorder("EltruismPetBorder", _G.ElvUF_Pet, _G.ElvUF_Pet_HealthBar, petDB, bordersDB.petsizex, bordersDB.petsizey, bordersDB.petsize, bordersDB.petstrata, bordersDB.petlevel, r, g, b, bordersDB)
	else
		HideBorderByName("EltruismPetBorder")
	end
end

--regenerate blizz raid frame borders in case it didnt exist before
function ElvUI_EltreumUI:RegenerateBlizzRaidBorders()
	if not _G["CompactRaidFrameContainer"] then return end
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if not B.bordertexture then
		B.UpdateBorderTexture(bordersDB)
	end
	local c = B.classcolor
	local r, g, b = c.r, c.g, c.b
	if bordersDB.classcolor then
		r, g, b = 1, 1, 1
	end
	if _G["CompactRaidGroup1Member1"] and _G["CompactRaidGroup1Member1"]:IsVisible() then
		for l = 1, 8 do
			for k = 1, 5 do
				local member = _G["CompactRaidGroup"..l.."Member"..k]
				if member then
					local border = GetOrCreateBorder("EltruismRaid1Group"..l.."Border"..k, member)
					ApplyBorderLayout(border, member, member, 0, 0, bordersDB.raidsizex, bordersDB.raidsizey, bordersDB.raidstrata, bordersDB.raidlevel)
					ApplyBorderBackdrop(border, B.bordertexture, bordersDB.groupsize)
					ApplyBorderColor(border, r, g, b, 1)
				end
			end
		end
	elseif _G["CompactRaidFrame1"] and _G["CompactRaidFrame1"]:IsVisible() then
		for i = 1, 40 do
			local frame = _G["CompactRaidFrame"..i]
			if frame then
				local border = GetOrCreateBorder("EltruismRaid1GroupBorder"..i, frame)
				ApplyBorderLayout(border, frame, frame, 0, 0, bordersDB.raidsizex, bordersDB.raidsizey, bordersDB.raidstrata, bordersDB.raidlevel)
				ApplyBorderBackdrop(border, B.bordertexture, bordersDB.groupsize)
				ApplyBorderColor(border, r, g, b, 1)
			end
		end
	end
end

local function ApplyPowerBarUnitColor(border, unit, unitColor)
	if not border then return end
	local _, powertype = UnitPowerType(unit)
	local powerColor = E.db.unitframe.colors.power[powertype]
	if powerColor then
		ApplyBorderColor(border, powerColor.r, powerColor.g, powerColor.b, 1)
	elseif unitColor then
		ApplyBorderColor(border, unitColor.r, unitColor.g, unitColor.b, 1)
	else
		local r, g, b = GetUnitReactionColor(unit)
		if r then
			ApplyBorderColor(border, r, g, b, 1)
		else
			ApplyBorderColor(border, B.classcolor.r, B.classcolor.g, B.classcolor.b, 1)
		end
	end
end

local function SetupPowerMonitors()
	if not powertypemonitortarget and _G["EltruismTargetPowerBorder"] then
		powertypemonitortarget = CreateFrame("Frame")
		powertypemonitortarget:RegisterUnitEvent("UNIT_DISPLAYPOWER", "target")
		powertypemonitortarget:SetScript("OnEvent", function()
			if not UnitExists("target") then return end
			local bordersDB = E.db.ElvUI_EltreumUI.borders
			local targetDB = E.db.unitframe.units.target
			local border = _G["EltruismTargetPowerBorder"]
			if border and bordersDB.borders and bordersDB.classcolor and targetDB.enable and bordersDB.targetpower and targetDB.power.enable and PowerReadjust[targetDB.power.width] then
				ApplyPowerBarUnitColor(border, "target")
			end
		end)
	end

	if not powertypemonitorfocus and _G["EltruismFocusPowerBorder"] then
		powertypemonitorfocus = CreateFrame("Frame")
		powertypemonitorfocus:RegisterUnitEvent("UNIT_DISPLAYPOWER", "focus")
		powertypemonitorfocus:RegisterEvent("PLAYER_FOCUS_CHANGED")
		powertypemonitorfocus:SetScript("OnEvent", function()
			if not UnitExists("focus") then return end
			local bordersDB = E.db.ElvUI_EltreumUI.borders
			local focusDB = E.db.unitframe.units.focus
			local border = _G["EltruismFocusPowerBorder"]
			if border and bordersDB.borders and bordersDB.classcolor and focusDB.enable and bordersDB.focuspowerborder and focusDB.power.enable and PowerReadjust[focusDB.power.width] then
				ApplyPowerBarUnitColor(border, "focus")
			end
		end)
	end

	if not powertypemonitorplayer and _G["EltruismPlayerPowerBorder"] then
		powertypemonitorplayer = CreateFrame("Frame")
		powertypemonitorplayer:RegisterUnitEvent("UNIT_DISPLAYPOWER", "player")
		powertypemonitorplayer:SetScript("OnEvent", function()
			local bordersDB = E.db.ElvUI_EltreumUI.borders
			local playerDB = E.db.unitframe.units.player
			local border = _G["EltruismPlayerPowerBorder"]
			if border and bordersDB.borders and bordersDB.classcolor and playerDB.enable and bordersDB.playerpower and playerDB.power.enable and PowerReadjust[playerDB.power.width] then
				ApplyPowerBarUnitColor(border, "player", B.classcolor)
			end
		end)
	end
end

local function ApplyTargetStyleBorderColor(border, unit)
	if not border then return end
	if UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit)) then
		local _, unitClass = UnitClass(unit)
		local unitColor = GetClassColor(unitClass)
		if unitColor then
			ApplyBorderColor(border, unitColor.r, unitColor.g, unitColor.b, 1)
		end
	else
		local r, g, b = GetUnitReactionColor(unit)
		if r then
			ApplyBorderColor(border, r, g, b, 1)
		end
	end
end

local function UpdateTargetBorders(bordersDB, unitsDB)
	if unitsDB.target.enable and UnitExists("target") then
		if not E.Modern then
			if unitsDB.target.buffs.enable then
				local number = (unitsDB.target.buffs.numrows * unitsDB.target.buffs.perrow) or 2
				for i = 1, number do
					local btn = _G["ElvUF_TargetBuffsButton"..i]
					if btn then
						ElvUI_EltreumUI:UpdateAuraBorder(btn:GetParent(), btn)
					end
				end
			end
			if unitsDB.target.debuffs.enable then
				local number = (unitsDB.target.debuffs.numrows * unitsDB.target.debuffs.perrow) or 2
				for i = 1, number do
					local btn = _G["ElvUF_TargetDebuffsButton"..i]
					if btn then
						ElvUI_EltreumUI:UpdateAuraBorder(btn:GetParent(), btn)
					end
				end
			end
		end

		if bordersDB.targetborder then
			ApplyTargetStyleBorderColor(_G["EltruismTargetBorder"], "target")
		end
		if bordersDB.targetcastborder and unitsDB.target.castbar.enable and unitsDB.target.castbar.overlayOnFrame == "None" then
			ApplyTargetStyleBorderColor(_G["EltruismTargetCastBarBorder"], "target")
		end
		local targetPowerBorder = _G["EltruismTargetPowerBorder"]
		if targetPowerBorder and bordersDB.targetpower and unitsDB.target.power.enable and PowerReadjust[unitsDB.target.power.width] then
			local unitColor
			if UnitIsPlayer("target") or (E.Retail and UnitInPartyIsAI("target")) then
				local _, targetclass = UnitClass("target")
				unitColor = GetClassColor(targetclass)
			end
			ApplyPowerBarUnitColor(targetPowerBorder, "target", unitColor)
		end
	end
end

local function UpdateTargetTargetBorders(bordersDB, unitsDB)
	if unitsDB.targettarget.enable and bordersDB.targettargetborder and UnitExists("targettarget") then
		ApplyTargetStyleBorderColor(_G["EltruismTargetTargetBorder"], "targettarget")
	end
end

local function UpdateFocusBorders(bordersDB, unitsDB)
	if bordersDB.focusborder and unitsDB.focus.enable and UnitExists("focus") then
		ApplyTargetStyleBorderColor(_G["EltruismFocusBorder"], "focus")
		ApplyTargetStyleBorderColor(_G["EltruismFocusCastBarBorder"], "focus")
	end
	if bordersDB.focustargetborder and unitsDB.focustarget.enable and UnitExists("focustarget") then
		ApplyTargetStyleBorderColor(_G["EltruismFocusTargetBorder"], "focustarget")
	end
end

local function UpdateBossBorders(bordersDB, unitsDB)
	if bordersDB.bossborder and unitsDB.boss.enable then
		for i = 1, 8 do
			local bossBorder = _G["EltruismBossBorder"..i]
			if bossBorder and UnitExists("boss"..i) then
				ApplyTargetStyleBorderColor(bossBorder, "boss"..i)
			end
		end
	end
end

local function UpdateArenaBorders(bordersDB, unitsDB)
	if bordersDB.arenaborder and unitsDB.arena.enable then
		for i = 1, 5 do
			local arenaBorder = _G["EltruismArenaBorder"..i]
			if arenaBorder then
				local arenaunit = UnitExists("arena"..i) and ("arena"..i) or "player"
				ApplyTargetStyleBorderColor(arenaBorder, arenaunit)
			end
		end
	end
end

function ElvUI_EltreumUI:BordersTargetChanged() --does not work when target of target changes if the target is not in party/raid, no event to register :(
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if not (bordersDB.borders and bordersDB.classcolor) then return end

	SetupPowerMonitors()
	local unitsDB = E.db.unitframe.units

	UpdateTargetBorders(bordersDB, unitsDB)
	UpdateTargetTargetBorders(bordersDB, unitsDB)

	if not E.Classic then
		UpdateFocusBorders(bordersDB, unitsDB)
		UpdateBossBorders(bordersDB, unitsDB)
		UpdateArenaBorders(bordersDB, unitsDB)
	end
end

local updatetargettarget = CreateFrame("Frame")
updatetargettarget:SetScript("OnEvent", function(_, event)
	if not IsAddOnLoaded("ElvUI_EltreumUI") or not E.private.ElvUI_EltreumUI then return end
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if not (bordersDB.borders and bordersDB.classcolor) then return end
	local unitsDB = E.db.unitframe.units
	if event == "UNIT_TARGET" then
		UpdateTargetTargetBorders(bordersDB, unitsDB)
	elseif event == "PLAYER_FOCUS_CHANGED" then
		UpdateFocusBorders(bordersDB, unitsDB)
	elseif event == "ENCOUNTER_START" then
		UpdateBossBorders(bordersDB, unitsDB)
	end
end)

function B.SetupTargetBorderMonitor(bordersDB)
	updatetargettarget:UnregisterAllEvents()
	if not (bordersDB.borders and bordersDB.classcolor) then return end
	local unitsDB = E.db.unitframe.units
	if bordersDB.targettargetborder and unitsDB.targettarget.enable then
		updatetargettarget:RegisterUnitEvent("UNIT_TARGET", "target")
	end
	if not E.Classic then
		if bordersDB.bossborder and unitsDB.boss.enable then
			updatetargettarget:RegisterEvent("ENCOUNTER_START")
		end
		if (bordersDB.focusborder and unitsDB.focus.enable) or (bordersDB.focustargetborder and unitsDB.focustarget.enable) then
			updatetargettarget:RegisterEvent("PLAYER_FOCUS_CHANGED")
		end
	end
end

--set class color to party/raid borders
function ElvUI_EltreumUI:GroupBorderColorUpdate()
	local bordersDB = E.db.ElvUI_EltreumUI.borders
	if not (bordersDB.borders and bordersDB.classcolor) then return end

	local unitsDB = E.db.unitframe.units
	if bordersDB.partyborders and unitsDB.party.enable then
		for i = 1, 5 do
			local border = _G["EltruismPartyBorder"..i]
			local button = _G["ElvUF_PartyGroup1UnitButton"..i]
			if border and button and button.__unit then
				local _, unitclass = UnitClass(button.__unit)
				if unitclass then
					local color
					if E:IsSecretValue(unitclass) then
						color = GetClassColor(unitclass)
					else
						color = classcolorreaction[unitclass]
					end
					if color then
						ApplyBorderColor(border, color.r, color.g, color.b, 1)
					end
				end
			end
		end
	end

	if bordersDB.raidborders then
		if unitsDB.raid1.enable then
			for k = 1, 8 do
				for l = 1, 5 do
					local border = _G["EltruismRaid1Group"..k.."Border"..l]
					local button = _G["ElvUF_Raid1Group"..k.."UnitButton"..l]
					if border and button then
						ApplyUnitClassColor(border, button.__unit, bordersDB)
					end
				end
			end
		elseif not E.private.unitframe.disabledBlizzardFrames.raid and _G["CompactRaidFrameContainer"] then
			if _G["CompactRaidGroup1Member1"] and _G["CompactRaidGroup1Member1"]:IsVisible() then
				for k = 1, 8 do
					for l = 1, 5 do
						local member = _G["CompactRaidGroup"..k.."Member"..l]
						if member and member.displayedUnit then
							local border = _G["EltruismRaid1Group"..k.."Border"..l]
							if not border then
								ElvUI_EltreumUI:RegenerateBlizzRaidBorders()
								border = _G["EltruismRaid1Group"..k.."Border"..l]
							end
							if border then
								ApplyUnitClassColor(border, member.displayedUnit, bordersDB)
							end
						end
					end
				end
			elseif _G["CompactRaidFrame1"] and _G["CompactRaidFrame1"]:IsVisible() then
				for i = 1, 40 do
					local frame = _G["CompactRaidFrame"..i]
					if frame and frame.displayedUnit then
						local border = _G["EltruismRaid1GroupBorder"..i]
						if not border then
							ElvUI_EltreumUI:RegenerateBlizzRaidBorders()
							border = _G["EltruismRaid1GroupBorder"..i]
						end
						if border then
							ApplyUnitClassColor(border, frame.displayedUnit, bordersDB)
						end
					end
				end
			end
		end
	end

	if unitsDB.raid2.enable and bordersDB.raid2borders then
		for k = 1, 8 do
			for l = 1, 5 do
				local border = _G["EltruismRaid2Group"..k.."Border"..l]
				local button = _G["ElvUF_Raid2Group"..k.."UnitButton"..l]
				if border and button then
					ApplyUnitClassColor(border, button.__unit, bordersDB)
				end
			end
		end
	end

	if unitsDB.raid3.enable and bordersDB.raid40borders then
		for k = 1, 8 do
			for l = 1, 5 do
				local border = _G["EltruismRaid3Group"..k.."Border"..l]
				local button = _G["ElvUF_Raid3Group"..k.."UnitButton"..l]
				if border and button then
					ApplyUnitClassColor(border, button.__unit, bordersDB)
				end
			end
		end
	end

	if bordersDB.tankassistborders and (unitsDB.tank.enable or unitsDB.assist.enable) then
		for k = 1, 8 do
			if unitsDB.tank.enable then
				local tankBorder = _G["ElvUF_TankUnitButton"..k.."Border"]
				local tankButton = _G["ElvUF_TankUnitButton"..k]
				if tankBorder and tankButton then
					ApplyUnitClassColor(tankBorder, tankButton.__unit, bordersDB)
				end
			end
			if unitsDB.assist.enable then
				local assistBorder = _G["ElvUF_AssistUnitButton"..k.."Border"]
				local assistButton = _G["ElvUF_AssistUnitButton"..k]
				if assistBorder and assistButton then
					ApplyUnitClassColor(assistBorder, assistButton.__unit, bordersDB)
				end
			end
		end
	end
end
