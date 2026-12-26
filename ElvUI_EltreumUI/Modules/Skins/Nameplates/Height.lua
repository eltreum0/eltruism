local E = unpack(ElvUI)
local NP = E:GetModule('NamePlates')
local _G = _G
local UnitAffectingCombat = _G.UnitAffectingCombat
local UnitThreatSituation = _G.UnitThreatSituation
local UnitCastingInfo = _G.UnitCastingInfo
local UnitChannelInfo = _G.UnitChannelInfo
local CreateFrame = _G.CreateFrame
local C_NamePlate_GetNamePlateForUnit = _G.C_NamePlate.GetNamePlateForUnit
local C_Timer_NewTicker = _G.C_Timer.NewTicker
local wipe = _G.wipe
local canaccessvalue = _G.canaccessvalue
local next = _G.next
local previousTargetPlate
local cachedElvUIHeights = {}
local activeCombatPlates = {}
local combatTicker
local registeredMode = 0
local type = _G.type
local cachedBackdropTexName
local cachedBackdropTex

local eventFrame = CreateFrame("Frame")

local unitEvents = {
	UNIT_FLAGS = true,
	UNIT_THREAT_LIST_UPDATE = true,
	UNIT_THREAT_SITUATION_UPDATE = true,
	UNIT_SPELLCAST_START = true,
	UNIT_SPELLCAST_CHANNEL_START = true,
}

local function GetFrame(arg)
	if type(arg) == "table" then
		if arg.__unit then
			return arg
		elseif arg.__owner and type(arg.__owner) == "table" and arg.__owner.__unit then
			return arg.__owner
		end
	end
end

local function OnPlateUnitEvent(frame)
	frame.EltruismHealthHeight = nil
	ElvUI_EltreumUI:UpdateNameplateHealthHeight(frame)
end

local function RegisterPlateEvents(frame)
	if frame.isNameplate and not frame.EltruismHeightEvents then
		frame.EltruismHeightEvents = true
		for event in next, unitEvents do
			frame:RegisterEvent(event, OnPlateUnitEvent)
		end
	end
end

local function UnregisterPlateEvents(frame)
	if frame.EltruismHeightEvents then
		frame.EltruismHeightEvents = nil
		for event in next, unitEvents do
			frame:UnregisterEvent(event, OnPlateUnitEvent)
		end
	end
end

--register only the events needed for current settings
local function SyncEvents(opts)
	local mode = (not opts.enableHealthHeight and 0) or (opts.disableCombatConditions and 1) or 2
	if mode == registeredMode then
		return
	end
	registeredMode = mode
	eventFrame:UnregisterAllEvents()

	if mode ~= 0 then
		eventFrame:RegisterEvent("PLAYER_TARGET_CHANGED")
		eventFrame:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
	end

	if mode == 2 then
		eventFrame:RegisterEvent("PLAYER_REGEN_DISABLED")
		eventFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
		if NP.Plates then
			for nameplate in next, NP.Plates do
				RegisterPlateEvents(nameplate)
			end
		end
	else
		if NP.Plates then
			for nameplate in next, NP.Plates do
				UnregisterPlateEvents(nameplate)
			end
		end
		wipe(activeCombatPlates)
		if combatTicker then
			combatTicker:Cancel()
			combatTicker = nil
		end
	end
end

--recheck non-target combat plates so mobs that reset/evade return to out of combat height
local function CheckCombatPlates()
	local opts = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if not opts.enableHealthHeight or opts.disableCombatConditions then
		SyncEvents(opts)
		return
	end

	for frame in next, activeCombatPlates do
		local unit = frame.__unit
		if not unit or not frame:IsShown() or not frame.Health:IsShown() then
			activeCombatPlates[frame] = nil
		else
			local inCombat = UnitAffectingCombat(unit)
			local active = inCombat and E:NotSecretValue(inCombat)
			if not active then
				local threat = UnitThreatSituation("player", unit)
				if threat and canaccessvalue(threat) and E:NotSecretValue(threat) and threat > 0 then
					active = true
				elseif UnitCastingInfo(unit) or UnitChannelInfo(unit) then
					active = true
				end
			end
			if not active then
				frame.EltruismHealthHeight = nil
				ElvUI_EltreumUI:UpdateNameplateHealthHeight(frame)
			end
		end
	end

	if combatTicker and not next(activeCombatPlates) then
		combatTicker:Cancel()
		combatTicker = nil
	end
end

--np custom health height
function ElvUI_EltreumUI:UpdateNameplateHealthHeight(frame)
	if not frame or not frame.__unit then
		return
	end
	local health = frame.Health
	if not health or not health:IsShown() then
		return
	end
	if frame == NP.PlayerFrame or frame.frameType == 'PLAYER' then
		return
	end

	local opts = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if not opts.enableHealthHeight then
		return
	end
	if registeredMode == 0 then
		SyncEvents(opts)
	end
	if registeredMode == 2 then
		RegisterPlateEvents(frame)
	end

	local frameunit = frame.__unit
	local isTarget = E:UnitIsUnit(frameunit, "target")
	local isActive = isTarget

	--check if in combat/threat/casting
	if not isActive and not opts.disableCombatConditions then
		local inCombatVal = UnitAffectingCombat(frameunit)
		local unitInCombat = inCombatVal and E:NotSecretValue(inCombatVal) and inCombatVal

		if not unitInCombat then
			local threat = UnitThreatSituation("player", frameunit)
			local canAccessThreat = threat and canaccessvalue(threat) and E:NotSecretValue(threat)
			if canAccessThreat and threat > 0 then
				unitInCombat = true
			elseif UnitCastingInfo(frameunit) or UnitChannelInfo(frameunit) then
				unitInCombat = true
			end
		end

		isActive = unitInCombat
	end

	if isActive and not isTarget and not opts.disableCombatConditions then
		activeCombatPlates[frame] = true
		if not combatTicker then
			combatTicker = C_Timer_NewTicker(0.5, CheckCombatPlates)
		end
	elseif activeCombatPlates[frame] then
		activeCombatPlates[frame] = nil
		if combatTicker and not next(activeCombatPlates) then
			combatTicker:Cancel()
			combatTicker = nil
		end
	end

	local targetHeight
	if isActive then
		if opts.useelvuinpheight and frame.frameType then
			if not cachedElvUIHeights[frame.frameType] then
				local plateDB = NP:PlateDB(frame)
				cachedElvUIHeights[frame.frameType] = (plateDB and plateDB.health and plateDB.health.height) or 30
			end
			targetHeight = cachedElvUIHeights[frame.frameType]
		else
			targetHeight = opts.incombatHeight or 14
		end
	else
		targetHeight = opts.outofcombatHeight or 4
	end

	if targetHeight then
		if frame.EltruismHealthHeight == targetHeight then
			return
		end
		frame.EltruismHealthHeight = targetHeight
		health:SetHeight(targetHeight)
		ElvUI_EltreumUI:NameplateCustomBackdrop(frame)
	end
end

--custom backdrop modifications
function ElvUI_EltreumUI:NameplateCustomBackdrop(unit)
	local health = unit and unit.Health
	if not health or not unit.__unit or not health:IsShown() then
		return
	end

	local backdropOpt = E.db.ElvUI_EltreumUI.nameplates.backdrop
	if not backdropOpt.BDmodifications then
		return
	end

	local backdrop = health.backdrop
	if not backdrop then
		return
	end

	if backdropOpt.backdroptexture then
		if cachedBackdropTexName ~= backdropOpt.backdroptexture then
			cachedBackdropTexName = backdropOpt.backdroptexture
			cachedBackdropTex = E.LSM:Fetch("statusbar", cachedBackdropTexName)
		end
		if unit.EltruismBackdropTexture ~= cachedBackdropTex and backdrop.Center then
			backdrop.Center:SetTexture(cachedBackdropTex)
			unit.EltruismBackdropTexture = cachedBackdropTex
		end
	end
	if backdropOpt.backdroptexturestaticsize and backdrop.Center then
		backdrop.Center:SetAllPoints(health)
	end
	if backdropOpt.backdrophidden or backdropOpt.backdroptexturestaticsize then
		if backdrop.LeftEdge and backdrop.LeftEdge:IsShown() then
			backdrop.LeftEdge:Hide()
			backdrop.BottomLeftCorner:Hide()
			backdrop.TopLeftCorner:Hide()
			backdrop.RightEdge:Hide()
			backdrop.BottomRightCorner:Hide()
			backdrop.TopRightCorner:Hide()
			backdrop.TopEdge:Hide()
			backdrop.BottomEdge:Hide()
		end
	end
end

--update all visible nameplates
function ElvUI_EltreumUI:UpdateAllNameplateHeights()
	SyncEvents(E.db.ElvUI_EltreumUI.nameplates.nameplateOptions)
	wipe(cachedElvUIHeights)
	wipe(activeCombatPlates)
	if combatTicker then
		combatTicker:Cancel()
		combatTicker = nil
	end
	if NP.Plates then
		for nameplate in next, NP.Plates do
			if nameplate:IsShown() and nameplate.__unit then
				nameplate.EltruismHealthHeight = nil
				ElvUI_EltreumUI:UpdateNameplateHealthHeight(nameplate)
			end
		end
	end
end

--target changed, update it
local function OnTargetChanged()
	local targetPlate = C_NamePlate_GetNamePlateForUnit("target")
	local targetFrame = targetPlate and targetPlate.unitFrame

	-- Restore previous target plate if it was different and is still visible
	if previousTargetPlate and previousTargetPlate ~= targetFrame and previousTargetPlate.Health and previousTargetPlate:IsShown() then
		ElvUI_EltreumUI:UpdateNameplateHealthHeight(previousTargetPlate)
	end

	-- Apply target height to newly targeted plate
	if targetFrame then
		ElvUI_EltreumUI:UpdateNameplateHealthHeight(targetFrame)
		previousTargetPlate = targetFrame
	else
		previousTargetPlate = nil
	end
end

--handle events connected to nameplates
eventFrame:SetScript("OnEvent", function(_, event, unit)
	local opts = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if not opts.enableHealthHeight then
		return
	end

	if event == "PLAYER_TARGET_CHANGED" then
		OnTargetChanged()
	elseif event == "NAME_PLATE_UNIT_REMOVED" then
		local plate = C_NamePlate_GetNamePlateForUnit(unit)
		local unitFrame = plate and plate.unitFrame
		if unitFrame then
			activeCombatPlates[unitFrame] = nil
			unitFrame.EltruismHealthHeight = nil
			if previousTargetPlate == unitFrame then
				previousTargetPlate = nil
			end
		elseif previousTargetPlate and previousTargetPlate.__unit == unit then
			previousTargetPlate = nil
		end
		if combatTicker and not next(activeCombatPlates) then
			combatTicker:Cancel()
			combatTicker = nil
		end
	elseif event == "PLAYER_REGEN_DISABLED" or event == "PLAYER_REGEN_ENABLED" then
		if NP.Plates then
			for nameplate in next, NP.Plates do
				if nameplate:IsShown() and nameplate.__unit then
					ElvUI_EltreumUI:UpdateNameplateHealthHeight(nameplate)
				end
			end
		end
	end
end)

function ElvUI_EltreumUI:OnUpdatePlateBase(_, nameplate)
	nameplate = GetFrame(nameplate)
	if not (nameplate and nameplate.__unit and nameplate.Health and nameplate.Health:IsShown()) then
		return
	end

	ElvUI_EltreumUI:NameplateCustomBackdrop(nameplate)

	local opts = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if not opts.enableHealthHeight then
		return
	end

	nameplate.EltruismHealthHeight = nil
	ElvUI_EltreumUI:UpdateNameplateHealthHeight(nameplate)
	if E:UnitIsUnit(nameplate.__unit, "target") then
		previousTargetPlate = nameplate
	end
end
ElvUI_EltreumUI:SecureHook(NP, "UpdatePlateBase", "OnUpdatePlateBase") --fires when elvui updates them

function ElvUI_EltreumUI.OnUpdateHealth(nameplate) --if they are changing health they are likely in combat
	local opts = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if not opts.enableHealthHeight or opts.disableCombatConditions then
		return
	end

	local frame = GetFrame(nameplate)
	if not (frame and frame.__unit and frame.Health and frame.Health:IsShown()) then
		return
	end

	frame.EltruismHealthHeight = nil
	ElvUI_EltreumUI:UpdateNameplateHealthHeight(frame)
end
_G.hooksecurefunc(NP, "Update_Health", function(_, nameplate)
	ElvUI_EltreumUI.OnUpdateHealth(nameplate)
end)

function ElvUI_EltreumUI.OnThreatOrColorUpdate(nameplate) --handle threat changes
	local opts = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if not opts.enableHealthHeight or opts.disableCombatConditions then
		return
	end

	local frame = GetFrame(nameplate)
	if frame and frame.__unit and frame.Health and frame.Health:IsShown() then
		frame.EltruismHealthHeight = nil
		ElvUI_EltreumUI:UpdateNameplateHealthHeight(frame)
	end
end
