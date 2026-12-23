local E, L = unpack(ElvUI)
local valuecolors = E.myClassColor
local _G = _G
local CreateFrame = _G.CreateFrame
local CreateColor = _G.CreateColor
local IsPlayerMoving = _G.IsPlayerMoving
local gsub = _G.gsub
local Enum = _G.Enum
local InCombatLockdown = _G.InCombatLockdown
local MAP_PIN = _G.MAP_PIN
local math = _G.math
local mathabs = math.abs
local mathfloor = math.floor
local string = _G.string

--Conversion of Time to Arrive weakaura (new version)
local C_Map = _G.C_Map
local C_SuperTrack = _G.C_SuperTrack
local GetUnitSpeed = _G.GetUnitSpeed
local C_Navigation = _G.C_Navigation
local GetCVar = _G.C_CVar and _G.C_CVar.GetCVar or _G.GetCVar
local GetTime = _G.GetTime
local GetCursorPosition = _G.GetCursorPosition
local GetScreenWidth = _G.GetScreenWidth
local GetScreenHeight = _G.GetScreenHeight
local UIParent = _G.UIParent
local ClampedPercentageBetween = _G.ClampedPercentageBetween
local FrameDeltaLerp = _G.FrameDeltaLerp
local Mixin = _G.Mixin
local mathmin = math.min
local stringlen = string.len
local stringformat = string.format
local stringmatch = string.match
local tonumber = _G.tonumber
local table = _G.table
local tinsert = table.insert
local tconcat = table.concat
local wipe = _G.wipe
local UiMapPoint = _G.UiMapPoint
local C_QuestLog = _G.C_QuestLog
local GetQuestLogCompletionText = _G.GetQuestLogCompletionText
local GetQuestProgressBarPercent = _G.GetQuestProgressBarPercent
local QUEST_WATCH_QUEST_READY = _G.QUEST_WATCH_QUEST_READY
local QUEST_WATCH_QUEST_COMPLETE = _G.QUEST_WATCH_QUEST_COMPLETE
local FAILED = _G.FAILED

local SuperTrackedFrame
if _G.SuperTrackedFrame then
	local isPartitioned = _G.SuperTrackedFrame.AddDistanceUpdatedCallback ~= nil
	local SuperTrackedIcon
	local SuperTrackedArrow
	local SuperTrackedDistanceText
	local currentDistance
	local isClamped = false
	local isPartyMemberPortrait = false
	local maxDistanceHidden = false
	local EltruismAutopin
	local EltruismTimeToArriveParent
	local EltruismTimeToArrive
	local waypointArrow = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\ArrowEltruism.tga"
	local waypointIcons = {
		[Enum.SuperTrackingType.Quest] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Waypoints\\Quest.tga",
		[Enum.SuperTrackingType.UserWaypoint] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Waypoints\\UserWaypoint.tga",
		[Enum.SuperTrackingType.Corpse] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Waypoints\\Corpse.tga",
		[Enum.SuperTrackingType.Scenario] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Waypoints\\Scenario.tga",
		[Enum.SuperTrackingType.Content] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Waypoints\\Content.tga",
		[Enum.SuperTrackingType.MapPin] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Waypoints\\MapPin.tga",
		[Enum.SuperTrackingType.Vignette] = "Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Waypoints\\Vignette.tga",
	}
	local blizzardIcons = {
		[Enum.SuperTrackingType.Quest] = "Navigation-Tracked-Icon",
		[Enum.SuperTrackingType.UserWaypoint] = "Waypoint-MapPin-Tracked",
		[Enum.SuperTrackingType.Content] = "Waypoint-MapPin-Tracked",
		[Enum.SuperTrackingType.Corpse] = "Navigation-Tombstone-Icon",
	}
	local eltruismGradBottom = CreateColor(0.219, 0.594, 0.991, 1)
	local eltruismGradTop = CreateColor(0.784, 0.965, 1, 1)
	local waypointSettings

	local function RefreshWaypointSettings()
		waypointSettings = E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.waypoints and E.db.ElvUI_EltreumUI.waypoints.waypointetasetting
		return waypointSettings
	end

	local function IsPartyMemberPortrait()
		if isPartitioned then
			return isPartyMemberPortrait
		end
		return C_SuperTrack.GetHighestPrioritySuperTrackingType() == Enum.SuperTrackingType.PartyMember and C_Navigation.GetNearestPartyMemberToken() ~= nil
	end

	local function ApplySuperTrackedIcon(superTrackingType)
		if not (E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.enable and E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.customicons) then
			if isPartitioned then
				ElvUI_EltreumUI:UpdateSuperTrackedColor()
			end
			return
		end

		SuperTrackedArrow:SetTexture(waypointArrow)
		SuperTrackedArrow:SetTexCoord(0, 1, 0, 1)
		SuperTrackedArrow:SetSize(24, 24)

		if not IsPartyMemberPortrait() then
			superTrackingType = superTrackingType or C_SuperTrack.GetHighestPrioritySuperTrackingType() or Enum.SuperTrackingType.Quest
			SuperTrackedIcon:SetTexture(waypointIcons[superTrackingType] or waypointIcons[Enum.SuperTrackingType.Quest])
			SuperTrackedIcon:SetTexCoord(0, 1, 0, 1)
			SuperTrackedIcon:SetSize(32, 32)
			if not isPartitioned then
				SuperTrackedFrame:UpdateIconSize()
			end
		end

		ElvUI_EltreumUI:UpdateSuperTrackedColor()
	end

	local function ResetMaxDistanceAlpha()
		if maxDistanceHidden then
			maxDistanceHidden = false
			SuperTrackedFrame:SetTargetAlphaForState(Enum.NavigationState.InRange, 1.0)
			SuperTrackedFrame:SetTargetAlphaForState(Enum.NavigationState.Occluded, 0.6)
		end
	end

	local function UpdateMaxDistanceAlpha()
		local wp = waypointSettings or RefreshWaypointSettings()
		if not (wp and wp.limitmaxdistance) then
			ResetMaxDistanceAlpha()
			return
		end
		if currentDistance then
			local shouldHide = currentDistance > wp.distance
			if shouldHide ~= maxDistanceHidden then
				maxDistanceHidden = shouldHide
				SuperTrackedFrame:SetTargetAlphaForState(Enum.NavigationState.InRange, shouldHide and 0.0 or 1.0)
				SuperTrackedFrame:SetTargetAlphaForState(Enum.NavigationState.Occluded, shouldHide and 0.0 or 0.6)
			end
		end
	end

	local UpdateTimeToArriveState
	local UpdateWaypointTextAnchors
	local CreateSuperTrackedFrame

	if not isPartitioned then
		local useCustomClamp = E.Forever or (GetCVar and GetCVar("showInGameNavigation") == nil)
		local EltruismNavMixin = {
		GetTargetAlphaBaseValue = function(self)
			if not C_SuperTrack.IsSuperTrackingAnything() then return 0 end

			local d = C_Navigation.GetDistance()
			if not d or d <= 0 then return 0 end

			if d < 10 then
				if C_SuperTrack.IsSuperTrackingUserWaypoint() and not InCombatLockdown() then
					C_Map.ClearUserWaypoint()
				end
				return 0
			end

			local wp = waypointSettings or RefreshWaypointSettings()
			if wp and wp.limitmaxdistance and d > wp.distance then
				return 0
			end

			if C_Navigation.GetTargetState() == Enum.NavigationState.Occluded and not self.isClamped then
				return 0.6
			end

			return 1.0
		end,

		GetTargetAlpha = function(self)
			if not self.navFrame or not self.navFrame:GetCenter() then
				return 0
			end

			if self.transparentUntil and self.transparentUntil > GetTime() then
				return 0
			end
			self.transparentUntil = nil

			local targetAlpha = self:GetTargetAlphaBaseValue()
			if targetAlpha > 0 and self:IsMouseOver() then
				local mouseX, mouseY = GetCursorPosition()
				local scale = UIParent:GetEffectiveScale()
				mouseX = mouseX / scale
				mouseY = mouseY / scale
				local centerX, centerY = self:GetCenter()
				self.mouseToNavVec:SetXY(mouseX - centerX, mouseY - centerY)
				local mouseToNavDistanceSq = self.mouseToNavVec:GetLengthSquared()
				targetAlpha = targetAlpha * ClampedPercentageBetween(mouseToNavDistanceSq, 0, self.navFrameRadiusSq * 2)
			end

			local currentAlpha = self.currentAlpha
			if currentAlpha == targetAlpha then
				return targetAlpha
			end

			local alpha = FrameDeltaLerp(currentAlpha, targetAlpha, 0.1)
			if mathabs(alpha - targetAlpha) < 0.004 then
				alpha = targetAlpha
			end
			return alpha
		end,

		UpdateAlpha = function(self)
			local alpha = self:GetTargetAlpha()
			if alpha ~= self.currentAlpha then
				self.currentAlpha = alpha
				self:SetAlpha(alpha)
			end
		end,

		ForceTransparentUntil = function(self, time)
			self.currentAlpha = 0
			self:SetAlpha(0)
			self.transparentUntil = time
		end,

		UpdateOnUpdateState = function(self)
			local instanceType = ElvUI_EltreumUI:IsInInstance(nil, nil, nil, true)
			if self.navFrame and C_SuperTrack.IsSuperTrackingAnything() and (instanceType == "none" or instanceType == "neighborhood") then
				self:SetScript("OnUpdate", self.OnUpdate)
			else
				self:SetScript("OnUpdate", nil)
				self.currentAlpha = 0
				self:SetAlpha(0)
			end
			UpdateTimeToArriveState()
		end,

		UpdateIcon = function(self)
			_G.SuperTrackedFrameMixin.UpdateIcon(self)
			ApplySuperTrackedIcon()
		end,

		UpdateDistanceText = function(self)
			local wp = waypointSettings or RefreshWaypointSettings()
			if wp and not wp.distancetext then
				self.DistanceText:Hide()
				if self.clampedChanged then
					UpdateWaypointTextAnchors()
				end
				return
			end
			_G.SuperTrackedFrameMixin.UpdateDistanceText(self)
		end,

		InitializeNavigationFrame = function(self)
			self.navFrame = C_Navigation.GetFrame()
			self.isClamped = false
			self.clampedChanged = false

			if self.navFrame then
				self:ClearAllPoints()
				self:SetPoint("CENTER", self.navFrame)
				self:UpdateIcon()
				self:SetEllipticalRadii(500, 200)
			end

			self:UpdateOnUpdateState()
		end,

		ShutdownNavigationFrame = function(self)
			self:ClearAllPoints()
			self.navFrame = nil
			self:SetScript("OnUpdate", nil)
			self.currentAlpha = 0
			self:SetAlpha(0)
		end,

		OnEvent = function(self, event, ...)
			if event == "NAVIGATION_FRAME_CREATED" then
				self:InitializeNavigationFrame()
			elseif event == "NAVIGATION_FRAME_DESTROYED" then
				self:ShutdownNavigationFrame()
			elseif event == "SUPER_TRACKING_CHANGED" then
				self:CheckInitializeNavigationFrame()
				self:UpdateIcon()
				self:ForceTransparentUntil(GetTime() + 0.2)
				self:UpdateOnUpdateState()
			elseif event == "NAVIGATION_DESTINATION_REACHED" then
				local isWaypoint = ...
				self:OnDestinationReached(isWaypoint)
			elseif event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" then
				RefreshWaypointSettings()
				self:CheckInitializeNavigationFrame()
				self:UpdateOnUpdateState()
			end
		end,

		EnableNavFrame = function(self)
			if self.navEnabled then return end
			self.navEnabled = true
			RefreshWaypointSettings()

			if _G.SuperTrackedFrame then
				_G.SuperTrackedFrame:UnregisterAllEvents()
				_G.SuperTrackedFrame:SetScript("OnUpdate", nil)
				_G.SuperTrackedFrame:Hide()
			end

			self:OnLoad()
			if useCustomClamp then
				self:UnregisterEvent("NAVIGATION_DESTINATION_REACHED")
			end
			self:RegisterEvent("PLAYER_ENTERING_WORLD")
			self:RegisterEvent("ZONE_CHANGED_NEW_AREA")
			self:SetScript("OnEvent", self.OnEvent)
			self.currentAlpha = 0
			self:SetAlpha(0)
			self:Show()
			self:CheckInitializeNavigationFrame()
			self:UpdateOnUpdateState()
		end,
	}

	if useCustomClamp then
		EltruismNavMixin.UpdateClampedState = function(self)
			local clamped = false
			if self.navFrame then
				local frameX, frameY = self.navFrame:GetCenter()
				if frameX and frameY then
					local screenWidth, screenHeight = GetScreenWidth(), GetScreenHeight()
					clamped = mathmin(frameX / screenWidth, (screenWidth - frameX) / screenWidth, (screenHeight - frameY) / screenHeight, frameY / screenHeight) < 0.05
				end
			end
			self.clampedChanged = clamped ~= self.isClamped
			self.isClamped = clamped
		end
	end

		CreateSuperTrackedFrame = function()
			local frame = CreateFrame("Frame", "EltruismSuperTrackedFrame", E.UIParent)
			frame:SetFrameStrata("BACKGROUND")
			frame:SetFrameLevel(0)
			frame:SetSize(100, 100)
			frame:Hide()

			frame.Icon = frame:CreateTexture(nil, "BACKGROUND")
			frame.Icon:SetAtlas("Navigation-Tracked-Icon", true)
			frame.Icon:SetPoint("CENTER")

			frame.Arrow = frame:CreateTexture(nil, "BACKGROUND")
			frame.Arrow:SetAtlas("Navigation-Tracked-Arrow", true)
			frame.Arrow:SetPoint("CENTER", 0, 60)
			frame.Arrow:Hide()

			frame.DistanceText = frame:CreateFontString(nil, "BACKGROUND", "GameFontNormal")
			frame.DistanceText:SetJustifyV("TOP")
			frame.DistanceText:SetSize(0, 20)
			frame.DistanceText:SetPoint("TOP", frame.Icon, "BOTTOM", 0, -8)

			frame.IconBorder = frame:CreateTexture(nil, "OVERLAY")
			frame.IconBorder:SetPoint("TOPLEFT", frame.Icon, "TOPLEFT", -12, 12)
			frame.IconBorder:SetPoint("BOTTOMRIGHT", frame.Icon, "BOTTOMRIGHT", 12, -12)
			frame.IconBorder:Hide()

			Mixin(frame, _G.SuperTrackedFrameMixin, EltruismNavMixin)
			SuperTrackedFrame = frame
			SuperTrackedIcon = frame.Icon
			SuperTrackedArrow = frame.Arrow
			SuperTrackedDistanceText = frame.DistanceText
		end
	end

	local function CreateWaypointFrames()
		EltruismAutopin = CreateFrame("Frame", "EltruismAutoPin")
		EltruismTimeToArriveParent = CreateFrame("Frame", "EltruismTimeToArriveParent")
		EltruismTimeToArriveParent:RegisterEvent("PLAYER_ENTERING_WORLD")
		EltruismTimeToArrive = CreateFrame("Frame", "EltruismTimeToArrive", E.UIParent)
		EltruismTimeToArrive.TimeText = EltruismTimeToArrive:CreateFontString(nil, "BACKGROUND", "GameFontNormal")
		EltruismTimeToArrive.TimeText:SetJustifyV("TOP")
		EltruismTimeToArrive.TimeText:SetSize(0, 26)
		EltruismTimeToArrive.TimeText:SetPoint("TOP", SuperTrackedFrame, "BOTTOM", 0, 7)
		EltruismTimeToArrive.TimeText:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
		EltruismTimeToArrive.TimeText:SetParent(SuperTrackedFrame)
		EltruismTimeToArrive.WaypointText = EltruismTimeToArrive:CreateFontString(nil, "BACKGROUND", "GameFontNormal")
		EltruismTimeToArrive.WaypointText:SetJustifyV("TOP")
		EltruismTimeToArrive.WaypointText:SetSize(0, 26)
		EltruismTimeToArrive.WaypointText:SetPoint("TOP", SuperTrackedFrame, "BOTTOM", 0, -9)
		EltruismTimeToArrive.WaypointText:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
		EltruismTimeToArrive.WaypointText:SetParent(SuperTrackedFrame)
		EltruismTimeToArrive.QuestText = EltruismTimeToArrive:CreateFontString(nil, "BACKGROUND", "GameFontNormal")
		EltruismTimeToArrive.QuestText:SetJustifyV("TOP")
		EltruismTimeToArrive.QuestText:SetWidth(300)
		EltruismTimeToArrive.QuestText:SetSpacing(2)
		EltruismTimeToArrive.QuestText:SetPoint("TOP", EltruismTimeToArrive.WaypointText, "TOP", 0, -(E.db.general.fontSize + 4))
		EltruismTimeToArrive.QuestText:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
		EltruismTimeToArrive.QuestText:SetTextColor(1, 1, 1)
		EltruismTimeToArrive.QuestText:SetParent(SuperTrackedFrame)
		EltruismTimeToArrive:SetParent(SuperTrackedFrame)
	end

	--set the throttle
	local ONUPDATE_INTERVAL = 1
	local TimeSinceLastUpdate = 0

	local function SetETAText(eta)
		if not eta or eta <= 0 then
			EltruismTimeToArrive.TimeText:SetText("***")
			return
		end
		local totalSec = mathfloor(eta)
		if totalSec <= 0 then
			EltruismTimeToArrive.TimeText:SetText("***")
			return
		end
		local minutes = mathfloor(totalSec / 60)
		local seconds = totalSec - minutes * 60
		if minutes == 0 then
			EltruismTimeToArrive.TimeText:SetFormattedText("%ds", seconds)
		elseif eta > 600 then
			EltruismTimeToArrive.TimeText:SetFormattedText("%02dm:%02ds", minutes, seconds)
		else
			EltruismTimeToArrive.TimeText:SetFormattedText("%dm:%02ds", minutes, seconds)
		end
	end

	local questSteps = {}
	local completeHex = E:RGBToHex(0.12, 1, 0.12)
	local failedHex = E:RGBToHex(1, 0, 0)

	local function GetSuperTrackedQuestSteps()
		if C_SuperTrack.GetHighestPrioritySuperTrackingType() ~= Enum.SuperTrackingType.Quest then
			return ""
		end

		local questID = C_SuperTrack.GetSuperTrackedQuestID()
		if not questID or questID <= 0 then
			return ""
		end

		wipe(questSteps)

		if C_QuestLog.IsFailed(questID) then
			tinsert(questSteps, stringformat("%s%s|r", failedHex, FAILED))
		elseif C_QuestLog.IsComplete(questID) then
			local questLogIndex = C_QuestLog.GetLogIndexForQuestID(questID)
			local questInfo = questLogIndex and C_QuestLog.GetInfo(questLogIndex)
			if questInfo and questInfo.isAutoComplete then
				tinsert(questSteps, stringformat("%s%s|r", completeHex, QUEST_WATCH_QUEST_COMPLETE))
			else
				local waypointText = C_QuestLog.GetNextWaypointText(questID)
				local completionText = questLogIndex and GetQuestLogCompletionText(questLogIndex)
				if waypointText and waypointText ~= "" then
					tinsert(questSteps, waypointText)
				end
				if completionText and completionText ~= "" and completionText ~= waypointText then
					tinsert(questSteps, stringformat("%s%s|r", completeHex, completionText))
				end
				if #questSteps == 0 then
					tinsert(questSteps, stringformat("%s%s|r", completeHex, QUEST_WATCH_QUEST_READY))
				end
			end
		else
			local waypointText = C_QuestLog.GetNextWaypointText(questID)
			if waypointText and waypointText ~= "" then
				tinsert(questSteps, waypointText)
			end

			local objectives = C_QuestLog.GetQuestObjectives(questID)
			if objectives then
				for i = 1, #objectives do
					local objective = objectives[i]
					if not objective.finished and objective.text and objective.text ~= "" then
						local text = objective.text
						if objective.type == "progressbar" and not stringmatch(text, "%%") then
							text = stringformat("%s (%d%%)", text, mathfloor(GetQuestProgressBarPercent(questID)))
						end
						local coloredText = ElvUI_EltreumUI:ColorQuestStep(text)
						tinsert(questSteps, coloredText or text)
					end
				end
			end
		end

		return #questSteps > 0 and tconcat(questSteps, "\n") or ""
	end

	UpdateWaypointTextAnchors = function()
		if not SuperTrackedFrame or not EltruismTimeToArrive then return end
		local db = E.db.ElvUI_EltreumUI.waypoints.waypointetasetting
		local lineOffset = -(E.db.general.fontSize + 4)
		local anchorFrame, anchorPoint, yOffset

		local clamped
		if isPartitioned then
			clamped = isClamped
		else
			clamped = SuperTrackedFrame.isClamped
		end

		if db.distancetext or clamped then
			anchorFrame, anchorPoint, yOffset = SuperTrackedFrame, "BOTTOM", 7
		else
			anchorFrame, anchorPoint, yOffset = SuperTrackedIcon, "BOTTOM", -8
		end

		if db.eta then
			EltruismTimeToArrive.TimeText:ClearAllPoints()
			EltruismTimeToArrive.TimeText:SetPoint("TOP", anchorFrame, anchorPoint, 0, yOffset)
			anchorFrame, anchorPoint, yOffset = EltruismTimeToArrive.TimeText, "TOP", lineOffset
		end

		if db.waypointname and (EltruismTimeToArrive.WaypointText:GetText() or "") ~= "" then
			EltruismTimeToArrive.WaypointText:ClearAllPoints()
			EltruismTimeToArrive.WaypointText:SetPoint("TOP", anchorFrame, anchorPoint, 0, yOffset)
			anchorFrame, anchorPoint, yOffset = EltruismTimeToArrive.WaypointText, "TOP", lineOffset
		end

		if db.questtext then
			EltruismTimeToArrive.QuestText:ClearAllPoints()
			EltruismTimeToArrive.QuestText:SetPoint("TOP", anchorFrame, anchorPoint, 0, yOffset)
		end
	end

	local function UpdateSuperTrackedText()
		local anchorDirty = false
		if E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.waypointname then
			local name = C_SuperTrack.GetSuperTrackedItemName()
			if not name or name == MAP_PIN then
				if (EltruismTimeToArrive.WaypointText:GetText() or "") ~= "" then
					EltruismTimeToArrive.WaypointText:SetText("")
					anchorDirty = true
				end
			elseif name ~= EltruismTimeToArrive.WaypointText:GetText() then
				local wasEmpty = (EltruismTimeToArrive.WaypointText:GetText() or "") == ""
				EltruismTimeToArrive.WaypointText:SetText(name)
				if wasEmpty then
					anchorDirty = true
				end
			end
		elseif (EltruismTimeToArrive.WaypointText:GetText() or "") ~= "" then
			EltruismTimeToArrive.WaypointText:SetText("")
			anchorDirty = true
		end

		if E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.questtext then
			local questText = GetSuperTrackedQuestSteps()
			if questText ~= EltruismTimeToArrive.QuestText:GetText() then
				EltruismTimeToArrive.QuestText:SetText(questText)
			end
		elseif (EltruismTimeToArrive.QuestText:GetText() or "") ~= "" then
			EltruismTimeToArrive.QuestText:SetText("")
		end

		if anchorDirty then
			UpdateWaypointTextAnchors()
		end
	end

	UpdateTimeToArriveState = function()
		if not EltruismTimeToArrive then return end
		local wp = RefreshWaypointSettings()
		local instanceType = ElvUI_EltreumUI:IsInInstance(nil, nil, nil, true)
		if (C_Map.HasUserWaypoint() or C_SuperTrack.IsSuperTrackingAnything()) and (instanceType == "none" or instanceType == "neighborhood") then
			UpdateSuperTrackedText()
			if wp and wp.eta then
				EltruismTimeToArrive.SavedDistance = nil
				TimeSinceLastUpdate = ONUPDATE_INTERVAL
				EltruismTimeToArrive:SetScript("OnUpdate", ElvUI_EltreumUI.TimeToArriveOnUpdate)
			else
				EltruismTimeToArrive:SetScript("OnUpdate", nil)
				EltruismTimeToArrive.TimeText:SetText("")
			end
		else
			EltruismTimeToArrive:SetScript("OnUpdate", nil)
			EltruismTimeToArrive.SavedDistance = nil
			EltruismTimeToArrive.TimeText:SetText("")
			EltruismTimeToArrive.WaypointText:SetText("")
			EltruismTimeToArrive.QuestText:SetText("")
		end
	end

	--use throttled onupdate to udpate the text (once per second)
	function ElvUI_EltreumUI:TimeToArriveOnUpdate(elapsed)
		TimeSinceLastUpdate = TimeSinceLastUpdate + elapsed
		if TimeSinceLastUpdate >= ONUPDATE_INTERVAL then
			local dt = TimeSinceLastUpdate
			TimeSinceLastUpdate = 0

			--calculate time to arrive
			local distance
			if isPartitioned then
				distance = currentDistance
			else
				distance = C_Navigation.GetDistance()
			end
			local lastDistance = EltruismTimeToArrive.SavedDistance
			EltruismTimeToArrive.SavedDistance = distance
			if not distance then
				EltruismTimeToArrive.TimeText:SetText("***")
				return
			end

			if IsPlayerMoving() or _G.UnitOnTaxi("player") then
				--player speed can be secret, so protect in case there is a waypoint when it is
				local speed = 0
				local notsafe = false
				local currentSpeed, _, flyspeed = GetUnitSpeed("player")
				if ElvUI_EltreumUI:IsThisASafeSecret(currentSpeed, true) then
					speed = currentSpeed or GetUnitSpeed("vehicle")
					if not speed or speed == 0 then
						speed = flyspeed
					end
				else
					notsafe = true
				end

				if (not speed or speed == 0) or notsafe then --might be dragonflying or secret, calculate based on delta distance
					if lastDistance and dt > 0 then
						speed = mathabs(lastDistance - distance) / dt
					else
						speed = 0
					end
				end

				if speed and speed > 0 then
					SetETAText(mathabs(distance / speed))
				else
					EltruismTimeToArrive.TimeText:SetText("***")
				end
			else --not moving at all
				EltruismTimeToArrive.TimeText:SetText("***")
			end
		end
	end

	function ElvUI_EltreumUI:UpdateWaypointAutopin()
		if not EltruismAutopin then return end
		if E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.enable and E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.autopin then
			if not EltruismAutopin.AutopinRegistered then
				EltruismAutopin:RegisterEvent("USER_WAYPOINT_UPDATED")
				EltruismAutopin:RegisterEvent("PLAYER_ENTERING_WORLD") --doesnt seem to fire
				EltruismAutopin:RegisterEvent("PLAYER_STARTED_MOVING")
				EltruismAutopin:RegisterEvent("ZONE_CHANGED")
				--EltruismAutopin:SetScript("OnEvent", function(_, event)
				EltruismAutopin:SetScript("OnEvent", function()
					EltruismAutopin:UnregisterEvent("PLAYER_STARTED_MOVING")
					if InCombatLockdown() then return end --check for combat due to taint
					local instanceType = ElvUI_EltreumUI:IsInInstance(nil,nil,nil,true)
					--print(instanceType,event,"autopin")
					if instanceType ~= "none" then --clears waypoints inside instances
						C_Map.ClearUserWaypoint()
					elseif instanceType == "none" then --is in the open world
						--if event == "USER_WAYPOINT_UPDATED" and C_Map.HasUserWaypoint() then
						if C_Map.HasUserWaypoint()then
							E:Delay(0, function()
								if not InCombatLockdown() then --check for combat again due to taint
									C_SuperTrack.SetSuperTrackedUserWaypoint(true)
								end
							end)
						end
					end
				end)
				EltruismAutopin.AutopinRegistered = true
			end
		elseif EltruismAutopin.AutopinRegistered then
			EltruismAutopin:UnregisterAllEvents()
			EltruismAutopin:SetScript("OnEvent", nil)
			EltruismAutopin.AutopinRegistered = nil
		end
	end

	function ElvUI_EltreumUI:UpdateWaypointText()
		if not SuperTrackedFrame or not EltruismTimeToArrive then return end
		if E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.classcolortext then
			SuperTrackedDistanceText:SetTextColor(valuecolors.r,valuecolors.g,valuecolors.b)
			EltruismTimeToArrive.TimeText:SetTextColor(valuecolors.r,valuecolors.g,valuecolors.b)
			EltruismTimeToArrive.WaypointText:SetTextColor(valuecolors.r,valuecolors.g,valuecolors.b)
		else
			SuperTrackedDistanceText:SetTextColor(E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorR, E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorG, E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorB)
			EltruismTimeToArrive.TimeText:SetTextColor(E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorR, E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorG, E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorB)
			EltruismTimeToArrive.WaypointText:SetTextColor(E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorR, E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorG, E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.textcolorB)
		end

		if isPartitioned then
			if not E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.distancetext then
				SuperTrackedDistanceText:Hide()
			elseif currentDistance and not isClamped then
				SuperTrackedDistanceText:Show()
			end
			UpdateMaxDistanceAlpha()
		elseif SuperTrackedFrame.navFrame or not E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.distancetext then
			SuperTrackedFrame:UpdateDistanceText()
		end
		UpdateTimeToArriveState()
		UpdateWaypointTextAnchors()
	end

	function ElvUI_EltreumUI:WaypointTimeToArrive()
		if E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.enable then
			if not SuperTrackedFrame then
				if isPartitioned then
					SuperTrackedFrame = _G.SuperTrackedFrame
					SuperTrackedIcon = SuperTrackedFrame:GetIcon()
					SuperTrackedArrow = SuperTrackedFrame:GetArrow()
					SuperTrackedDistanceText = SuperTrackedFrame:GetDistanceText()
				else
					CreateSuperTrackedFrame()
				end
			end
			if not EltruismTimeToArrive then CreateWaypointFrames() end
			ElvUI_EltreumUI:UpdateWaypointAutopin()

			--try to fix issue where the MapCanvasPinMixin:SetPassThroughButtons() will throw a taint

			--[[WorldMapMixin.SetPassThroughButtons = E.noop
			WorldMapMixin.CheckMouseButtonPassthrough = E.noop
			WorldMapMixin.ShouldMouseButtonBePassthrough = E.noop
			_G.WorldMapFrame.SetPassThroughButtons = E.noop
			_G.WorldMapFrame.CheckMouseButtonPassthrough = E.noop
			_G.WorldMapFrame.ShouldMouseButtonBePassthrough = E.noop]]

			_G.SuperTrackablePinMixin.SetPropagateMouseClicks = E.noop --this is new [TOGGLEWORLDMAP]:1: in function <[string "TOGGLEWORLDMAP"]:1>
			_G.SuperTrackablePinMixin.UpdateMousePropagation = E.noop --this is new [TOGGLEWORLDMAP]:1: in function <[string "TOGGLEWORLDMAP"]:1>
			_G.SuperTrackablePinMixin.SetPassThroughButtons = E.noop --this is new [TOGGLEWORLDMAP]:1: in function <[string "TOGGLEWORLDMAP"]:1>
			_G.SuperTrackablePinMixin.ShouldMouseButtonBePassthrough = E.noop
			_G.WorldQuestPinMixin.SetPassThroughButtons = E.noop
			_G.WorldQuestPinMixin.CheckMouseButtonPassthrough = E.noop
			_G.WorldQuestPinMixin.ShouldMouseButtonBePassthrough = E.noop
			_G.MapCanvasPinMixin.SetPassThroughButtons = E.noop
			_G.MapCanvasPinMixin.CheckMouseButtonPassthrough = E.noop
			_G.MapCanvasPinMixin.ShouldMouseButtonBePassthrough = E.noop
			_G.WaypointLocationPinMixin.SetPassThroughButtons = E.noop
			_G.WaypointLocationPinMixin.CheckMouseButtonPassthrough = E.noop
			_G.WaypointLocationPinMixin.ShouldMouseButtonBePassthrough = E.noop

			if isPartitioned then
				if not self.SuperTrackedCallbacksHooked then
					SuperTrackedFrame:AddDistanceUpdatedCallback(function(_, distance)
						currentDistance = distance
						if distance then
							local wp = waypointSettings or RefreshWaypointSettings()
							if wp and not wp.distancetext then
								SuperTrackedDistanceText:Hide()
							end
						end
						UpdateMaxDistanceAlpha()
					end, self)

					SuperTrackedFrame:AddClampedStateChangedCallback(function(_, clamped)
						isClamped = clamped
						if clamped then
							currentDistance = nil
						end
						UpdateWaypointTextAnchors()
					end, self)

					SuperTrackedFrame:AddIconUpdatedCallback(function(_, superTrackingType)
						isPartyMemberPortrait = (superTrackingType == Enum.SuperTrackingType.PartyMember and SuperTrackedIcon:GetAtlas() == nil)
						ApplySuperTrackedIcon(superTrackingType)
					end, self)

					self.SuperTrackedCallbacksHooked = true
				end
				isPartyMemberPortrait = (C_SuperTrack.GetHighestPrioritySuperTrackingType() == Enum.SuperTrackingType.PartyMember and SuperTrackedIcon:GetAtlas() == nil)
			else
				SuperTrackedFrame:EnableNavFrame()
			end

			SuperTrackedDistanceText:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			EltruismTimeToArrive.TimeText:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			EltruismTimeToArrive.WaypointText:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			EltruismTimeToArrive.QuestText:SetFont(E.LSM:Fetch("font", E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			EltruismTimeToArrive.QuestText:SetTextColor(1, 1, 1)

			--update icon and color
			ElvUI_EltreumUI:UpdateSuperTrackedIcon()

			if not self.TimeToArriveRegistered then
				EltruismTimeToArriveParent:RegisterEvent("USER_WAYPOINT_UPDATED")
				EltruismTimeToArriveParent:RegisterEvent("WAYPOINT_UPDATE")
				EltruismTimeToArriveParent:RegisterEvent("SUPER_TRACKING_CHANGED")
				EltruismTimeToArriveParent:RegisterEvent("QUEST_LOG_UPDATE")
				EltruismTimeToArriveParent:RegisterEvent("QUEST_WATCH_UPDATE")
				EltruismTimeToArriveParent:RegisterEvent("ZONE_CHANGED_NEW_AREA")
				EltruismTimeToArriveParent:SetScript("OnEvent", function(_, event)
					if event == "QUEST_LOG_UPDATE" or event == "QUEST_WATCH_UPDATE" then
						if E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.questtext or E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.waypointname then
							local instanceType = ElvUI_EltreumUI:IsInInstance(nil, nil, nil, true)
							if C_SuperTrack.IsSuperTrackingAnything() and (instanceType == "none" or instanceType == "neighborhood") then
								UpdateSuperTrackedText()
							end
						end
					else
						if isPartitioned and (event == "SUPER_TRACKING_CHANGED" or event == "ZONE_CHANGED_NEW_AREA") then
							currentDistance = nil
							ResetMaxDistanceAlpha()
						end
						UpdateTimeToArriveState()
					end
				end)
				self.TimeToArriveRegistered = true
			end
			ElvUI_EltreumUI:UpdateWaypointText()
		end
	end

	local coords = {}

	-- translate text to coordinates that are then put into the Waypoint system, inspired by the Wayfinder weakaura by Khanibrawl
	function ElvUI_EltreumUI:WaypointTexttoCoordinate(message)
		-- most of this was done with the help of posts on stack overflow and lua-users.org
		if E.Modern then
			if E.db.ElvUI_EltreumUI.waypoints.waytext.enable then
				-- translate the message into numbers
				local translatemsg = message:gsub("(%d)[%.,] (%d)", "%1 %2"):gsub("(%d)"..(tonumber("1.1") and "," or ".").."(%d)", "%1"..(tonumber("1.1") and "." or ",").."%2")

				--wipe table just in case
				wipe(coords)

				--put the numbers into the table
				for pattern in translatemsg:gmatch("%S+") do
					if pattern:gmatch("#") then --add support for setting waypoints on other maps, plus compatibility with tomtom commands since its just the map and coordinates
						pattern = gsub(pattern,"#","") --just remove the #
					end
					tinsert(coords, pattern)
				end
				local canSet = C_Map.CanSetUserWaypointOnMap(C_Map.GetBestMapForUnit("player"))

				--neighborhoods dont let you set waypoints
				local instanceType = ElvUI_EltreumUI:IsInInstance(nil,nil,nil,true)
				if instanceType == "neighborhood" then
					canSet = false
				end

				if not canSet then
					ElvUI_EltreumUI:Print(L["Area does not support waypoints"])
					wipe(coords)
				else
					--core of the function
					if #coords < 2 then
						ElvUI_EltreumUI:Print(L["Unsupported format"])
						wipe(coords)
					end
					if #coords >=2 then
						local x, y = 0,0

						if coords[3] then --coord[3] then its likely a tomtom command
							if tonumber(coords[1]) then
								local info = C_Map.GetMapInfo(coords[1]) --check for map info
								if info then --if there is one, then its all good
									-- setup x coordinate
									if coords[2] and stringmatch(coords[2], "%d+") then
										if stringlen(coords[2]) == 3 then
											x = (tonumber(coords[2])*0.001)
										elseif stringlen(coords[2]) == 2 then
											x = (tonumber(coords[2])*0.01)
										elseif stringlen(coords[2]) == 4 then
											x = (tonumber(coords[2])*0.01)
										elseif stringlen(coords[2]) == 5 then
											x = (tonumber(coords[2])*0.01)
										elseif stringlen(coords[2]) > 5 then
											coords[2] = "a"
										end
									end
									-- setup y coordinate
									if coords[3] and stringmatch(coords[3], "%d+") then
										if stringlen(coords[3]) == 3 then
											y = (tonumber(coords[3])*0.001)
										elseif stringlen(coords[3]) == 2 then
											y = (tonumber(coords[3])*0.01)
										elseif stringlen(coords[3]) == 4 then
											y = (tonumber(coords[3])*0.01)
										elseif stringlen(coords[3]) == 5 then
											y = (tonumber(coords[3])*0.01)
										elseif stringlen(coords[3]) > 5 then
											coords[1] = "a"
										end
									end
									-- check if its numbers set the waypoint and print it otherwise error message
									if (coords[2] and stringmatch(coords[2], "%a+")) or (coords[3] and stringmatch(coords[3], "%a+")) then
										ElvUI_EltreumUI:Print(L["Unsupported format or Area does not support waypoints"])
										wipe(coords)
									elseif x == nil or y == nil then
										ElvUI_EltreumUI:Print(L["Area does not support waypoints"])
										wipe(coords)
									else
										--print ("X: "..x.." and Y: "..y)
										local xlength, ylength
										if x > 0 and x < 1 then
											xlength = true
										else
											xlength = false
										end
										if y > 0 and y < 1 then
											ylength = true
										else
											ylength = false
										end
										if not xlength or not ylength then
											ElvUI_EltreumUI:Print(L["Unsupported format or Area does not support waypoints"])
											wipe(coords)
										else
											C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(coords[1],x,y)) --use the map since it exists
											if C_Map.GetBestMapForUnit('player') == nil then
												ElvUI_EltreumUI:Print(L["Area does not support waypoints"])
												wipe(coords)
											else
												ElvUI_EltreumUI:Print(C_Map.GetUserWaypointHyperlink())
											end
										end
									end
								else
									ElvUI_EltreumUI:Print(L["Map not found"])
								end
							else
								ElvUI_EltreumUI:Print(L["Map not found"])
							end
						else
							-- setup x coordinate
							if coords[1] and stringmatch(coords[1], "%d+") then
								if stringlen(coords[1]) == 3 then
									x = (tonumber(coords[1])*0.001)
								elseif stringlen(coords[1]) == 2 then
									x = (tonumber(coords[1])*0.01)
								elseif stringlen(coords[1]) == 4 then
									x = (tonumber(coords[1])*0.01)
								elseif stringlen(coords[1]) == 5 then
									x = (tonumber(coords[1])*0.01)
								elseif stringlen(coords[1]) > 5 then
									coords[1] = "a"
								end
							end
							-- setup y coordinate
							if coords[2] and stringmatch(coords[2], "%d+") then
								if stringlen(coords[2]) == 3 then
									y = (tonumber(coords[2])*0.001)
								elseif stringlen(coords[2]) == 2 then
									y = (tonumber(coords[2])*0.01)
								elseif stringlen(coords[2]) == 4 then
									y = (tonumber(coords[2])*0.01)
								elseif stringlen(coords[2]) == 5 then
									y = (tonumber(coords[2])*0.01)
								elseif stringlen(coords[2]) > 5 then
									coords[1] = "a"
								end
							end
							-- check if its numbers set the waypoint and print it otherwise error message
							if (coords[1] and stringmatch(coords[1], "%a+")) or (coords[2] and stringmatch(coords[2], "%a+")) then
								ElvUI_EltreumUI:Print(L["Unsupported format or Area does not support waypoints"])
								wipe(coords)
							elseif x == nil or y == nil then
								ElvUI_EltreumUI:Print(L["Area does not support waypoints"])
								wipe(coords)
							else
								--print ("X: "..x.." and Y: "..y)
								local xlength, ylength
								if x > 0 and x < 1 then
									xlength = true
								else
									xlength = false
								end
								if y > 0 and y < 1 then
									ylength = true
								else
									ylength = false
								end
								if not xlength or not ylength then
									ElvUI_EltreumUI:Print(L["Unsupported format or Area does not support waypoints"])
									wipe(coords)
								else
									C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(C_Map.GetBestMapForUnit('player'),x,y))
									if C_Map.GetBestMapForUnit('player') == nil then
										ElvUI_EltreumUI:Print(L["Area does not support waypoints"])
										wipe(coords)
									else
										ElvUI_EltreumUI:Print(C_Map.GetUserWaypointHyperlink())
									end
								end
							end
						end
					end
				end
			end
		end
	end

	--update custom icon or restore blizzard atlas
	function ElvUI_EltreumUI:UpdateSuperTrackedIcon()
		if not SuperTrackedFrame then return end
		local wp = RefreshWaypointSettings()
		if wp and wp.enable and wp.customicons then
			ApplySuperTrackedIcon()
		else
			if isPartitioned then
				if not isPartyMemberPortrait then
					local superTrackingType = C_SuperTrack.GetHighestPrioritySuperTrackingType() or Enum.SuperTrackingType.Quest
					SuperTrackedIcon:SetAtlas(blizzardIcons[superTrackingType] or "Navigation-Tracked-Icon", true)
				end
			else
				SuperTrackedFrame:UpdateIcon()
			end
			SuperTrackedArrow:SetAtlas("Navigation-Tracked-Arrow", true)
			ElvUI_EltreumUI:UpdateSuperTrackedColor()
		end
	end

	--update color for options
	function ElvUI_EltreumUI:UpdateSuperTrackedColor()
		if not SuperTrackedFrame then return end
		local wp = RefreshWaypointSettings()
		local customIcons = wp and wp.enable and wp.customicons
		local isPortrait = customIcons and IsPartyMemberPortrait()
		if wp and wp.color.enable then
			SuperTrackedIcon:SetDesaturated(not customIcons and not isPortrait)
			SuperTrackedArrow:SetDesaturated(not customIcons)
			local r, g, b
			if not wp.color.classcolor then
				r, g, b = wp.color.r, wp.color.g, wp.color.b
			else
				r, g, b = valuecolors.r, valuecolors.g, valuecolors.b
			end
			SuperTrackedArrow:SetVertexColor(r, g, b)
			if isPortrait then
				SuperTrackedIcon:SetVertexColor(1, 1, 1)
			else
				SuperTrackedIcon:SetVertexColor(r, g, b)
			end
		else
			SuperTrackedIcon:SetDesaturated(false)
			SuperTrackedArrow:SetDesaturated(false)
			if customIcons then
				SuperTrackedArrow:SetGradient("VERTICAL", eltruismGradBottom, eltruismGradTop)
				if isPortrait then
					SuperTrackedIcon:SetVertexColor(1, 1, 1)
				else
					SuperTrackedIcon:SetGradient("VERTICAL", eltruismGradBottom, eltruismGradTop)
				end
			else
				SuperTrackedArrow:SetVertexColor(1, 1, 1)
				SuperTrackedIcon:SetVertexColor(1, 1, 1)
			end
		end
	end
else --avoid errors when SuperTrackedFrame is nil bc it will error since these functions are not declared
	ElvUI_EltreumUI.WaypointTimeToArrive = E.noop
	ElvUI_EltreumUI.UpdateSuperTrackedIcon = E.noop
	ElvUI_EltreumUI.UpdateSuperTrackedColor = E.noop
	ElvUI_EltreumUI.UpdateWaypointText = E.noop
	ElvUI_EltreumUI.UpdateWaypointAutopin = E.noop
end
