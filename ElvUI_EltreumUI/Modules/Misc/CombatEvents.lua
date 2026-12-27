local E, L = unpack(ElvUI)
local _G = _G
local GetCVar = _G.C_CVar and _G.C_CVar.GetCVar or _G.GetCVar
local PlayMusic = _G.PlayMusic
local tostring = _G.tostring
local StopMusic = _G.StopMusic
local Minimap = _G.Minimap
local math = _G.math
local mathrandom = math.random
local strsplit = _G.strsplit
local UnitExists = _G.UnitExists
local tonumber = _G.tonumber
local EditModeManagerFrame = _G.EditModeManagerFrame
local ipairs = _G.ipairs
local hooksecurefunc = _G.hooksecurefunc
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local CreateFrame = _G.CreateFrame
local mathabs = math.abs
local SendChatMessage = _G.C_ChatInfo and _G.C_ChatInfo.SendChatMessage or _G.SendChatMessage
local IsInGroup = _G.IsInGroup
local IsInRaid = _G.IsInRaid
local LE_PARTY_CATEGORY_INSTANCE = _G.LE_PARTY_CATEGORY_INSTANCE
local GetTime = _G.GetTime
local InCombatLockdown = _G.InCombatLockdown
local dontstop = 0
local dontstopboss = 0
local dontstopduel = 0
local pendingDuel = false
local duelCountdownPattern
local list
local cachedShuffleStr

local function GetDuelCountdownPattern()
	if not duelCountdownPattern and _G.DUEL_COUNTDOWN then
		duelCountdownPattern = _G.DUEL_COUNTDOWN:gsub("([%(%)%.%%%+%-%*%?%[%^%$])", "%%%1"):gsub("%%%%d", "(%%d+)")
	end
	return duelCountdownPattern
end

local function StartDuelMusic()
	if dontstopduel == 1 then return end
	if not pendingDuel then return end
	if tostring(GetCVar('Sound_EnableMusic')) ~= '1' then return end
	if not (E.private.ElvUI_EltreumUI.combatmusic and E.private.ElvUI_EltreumUI.combatmusic.duelmusic) then return end
	local duelfile = E.private.ElvUI_EltreumUI.combatmusic.duelfile
	if not duelfile or duelfile == "" or duelfile == "None" then return end

	pendingDuel = false
	dontstopduel = 1
	StopMusic()
	PlayMusic([[Interface\AddOns\]] .. duelfile)
end

local function StopDuelMusic()
	pendingDuel = false
	if dontstopduel == 1 then
		StopMusic()
		dontstopduel = 0
	end
end

local function HandleDuelCountdown(count)
	pendingDuel = true
	if count == 1 then
		E:Delay(1, StartDuelMusic)
	end
end

--play music during combat
function ElvUI_EltreumUI:CombatMusic(event, ...)
	if not (E.private.ElvUI_EltreumUI and E.private.ElvUI_EltreumUI.combatmusic) then return end
	if tostring(GetCVar('Sound_EnableMusic')) ~= '1' then return end
	if event == 'DUEL_REQUESTED' or event == 'DUEL_TO_THE_DEATH_REQUESTED' then
		if E.private.ElvUI_EltreumUI.combatmusic and E.private.ElvUI_EltreumUI.combatmusic.duelmusic then
			pendingDuel = true
		end
	elseif event == 'CHAT_MSG_SYSTEM' then
		if E.private.ElvUI_EltreumUI.combatmusic and E.private.ElvUI_EltreumUI.combatmusic.duelmusic then
			local text = ...
			if text and E:NotSecretValue(text) then
				if text == _G.ERR_DUEL_CANCELLED then
					StopDuelMusic()
				else
					local pattern = GetDuelCountdownPattern()
					if pattern then
						local count = tonumber(text:match(pattern))
						if count then
							HandleDuelCountdown(count)
						end
					end
				end
			end
		end
	elseif event == 'DUEL_FINISHED' or event == 'PLAYER_DEAD' or event == 'PLAYER_ENTERING_WORLD' then
		StopDuelMusic()
	elseif event == 'ENCOUNTER_START' then --boss start
		if E.private.ElvUI_EltreumUI.combatmusic.bossmusic then
			local soundfileboss = [[Interface\AddOns\]]..E.private.ElvUI_EltreumUI.combatmusic.bossfile
			if dontstopboss == 0 then
				StopMusic()
				PlayMusic(soundfileboss)
				dontstopboss = 1
			end
		end
	elseif event == 'INSTANCE_ENCOUNTER_ENGAGE_UNIT' then --boss (delve) start
		if UnitExists("boss1") then
			if E.private.ElvUI_EltreumUI.combatmusic.bossmusic then
				local soundfileboss = [[Interface\AddOns\]]..E.private.ElvUI_EltreumUI.combatmusic.bossfile
				if dontstopboss == 0 then
					StopMusic()
					PlayMusic(soundfileboss)
					dontstopboss = 1
				end
			end
		end
	elseif event == 'ENCOUNTER_END' then --boss ends
		if E.private.ElvUI_EltreumUI.combatmusic.bossmusic then
			if dontstopboss == 1 then
				StopMusic()
				dontstopboss = 0
			end
		end
	elseif event == 'PLAYER_REGEN_DISABLED' then --combat starts
		if pendingDuel and dontstopduel == 0 then
			StartDuelMusic()
		end
		if dontstopduel == 1 or dontstopboss == 1 then
			return
		end
		if E.private.ElvUI_EltreumUI.combatmusic.enable then
			local instanceType = ElvUI_EltreumUI:IsInInstance(nil,nil,nil,true)
			local soundfile = [[Interface\AddOns\]]..E.private.ElvUI_EltreumUI.combatmusic.musicfile
			if E.db.ElvUI_EltreumUI.otherstuff.musicshuffle then
				local shuffleStr = E.private.ElvUI_EltreumUI.combatmusic.shufflelist
				if cachedShuffleStr ~= shuffleStr then
					list = {strsplit("," ,shuffleStr)}
					cachedShuffleStr = shuffleStr
				end
				soundfile = [[Interface\AddOns\]]..list[mathrandom(1,#list)]
			end
			if not E.private.ElvUI_EltreumUI.combatmusic.disableinstance then
				if dontstop == 0 then
					PlayMusic(soundfile)
					dontstop = 1
				end
			elseif E.private.ElvUI_EltreumUI.combatmusic.disableinstance then
				if instanceType == "raid" or instanceType == "party" or instanceType == "scenario" or instanceType == "pvp" or instanceType == "arena" then
					return
				elseif instanceType == "none" then
					if dontstop == 0 then
						PlayMusic(soundfile)
						dontstop = 1
					end
				end
			end
		end
	elseif event == 'PLAYER_REGEN_ENABLED' then --combat ends
		if dontstopduel == 1 then
			return
		end
		if (E.private.ElvUI_EltreumUI.combatmusic.enable or E.private.ElvUI_EltreumUI.combatmusic.bossmusic) and (dontstop == 1 or dontstopboss == 1) then
			StopMusic()
			dontstopboss = 0
			dontstop = 0
		end
	end
end

local BuffsMover
local DebuffsMover
local moversAdjusted = false
local eyecheck
function ElvUI_EltreumUI:MinimapHide(event)
	if E.db.ElvUI_EltreumUI.otherstuff.mapcombathide then
		if event == 'PLAYER_REGEN_DISABLED' then
			if not E.Modern then
				Minimap:Hide()
			else
				_G.MinimapCluster:Hide()
				if _G.AddonCompartmentFrame then
					_G.AddonCompartmentFrame:Hide()
				end
				if _G.QueueStatusButton and _G.QueueStatusButton:IsShown() then
					eyecheck = true
					_G.QueueStatusButton:Hide()
				end
			end
			if E.db.ElvUI_EltreumUI.otherstuff.mapcombathideadjustaura and not InCombatLockdown() then
				BuffsMover = E.db["movers"]["BuffsMover"]
				DebuffsMover = E.db["movers"]["DebuffsMover"]
				moversAdjusted = true
				E.db["movers"]["BuffsMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-3,-4"
				E.db["movers"]["DebuffsMover"] = "TOPRIGHT,ElvUIParent,TOPRIGHT,-3,-101"
				E:SetMoverPoints("BuffsMover")
				E:SetMoverPoints("DebuffsMover")
			end
		elseif event == 'PLAYER_REGEN_ENABLED' then
			if not E.Modern then
				Minimap:Show()
			else
				_G.MinimapCluster:Show()
				if _G.AddonCompartmentFrame then
					_G.AddonCompartmentFrame:Show()
				end
				if _G.QueueStatusButton and eyecheck then
					eyecheck = false
					_G.QueueStatusButton:Show()
				end
			end
			if E.db.ElvUI_EltreumUI.otherstuff.mapcombathideadjustaura and moversAdjusted and not InCombatLockdown() then
				E.db["movers"]["BuffsMover"] = BuffsMover
				E.db["movers"]["DebuffsMover"] = DebuffsMover
				BuffsMover = nil
				DebuffsMover = nil
				moversAdjusted = false
				E:SetMoverPoints("BuffsMover")
				E:SetMoverPoints("DebuffsMover")
			end
		end
	end
end

function ElvUI_EltreumUI:DatatextHide(event)
	if E.db.ElvUI_EltreumUI.otherstuff.rightdatatextcombatshow then
		if event == 'PLAYER_REGEN_DISABLED' then
			_G.RightChatDataPanel:Show()
		elseif event == 'PLAYER_REGEN_ENABLED' then
			_G.RightChatDataPanel:Hide()
		end
	end
	if E.db.ElvUI_EltreumUI.otherstuff.leftdatatextcombatshow then
		if event == 'PLAYER_REGEN_DISABLED' then
			_G.LeftChatDataPanel:Show()
		elseif event == 'PLAYER_REGEN_ENABLED' then
			_G.LeftChatDataPanel:Hide()
		end
	end
end

--hide blizzard swing timers when no swing timer is active
local swingTimerConfigs = {
	{ frameName = "SwingTimerMainHandFrame", key = "mainhandswinghide" },
	{ frameName = "SwingTimerOffHandFrame", key = "offhandswinghide" },
	{ frameName = "SwingTimerRangedFrame", key = "rangedswinghide" },
}
local swingTimerMethods = { "ApplyRangePresentation", "ResetSwingTimer", "ClearSwingTimer", "UpdateShownState", "OnEditModeEnter", "OnEditModeExit" }

local function UpdateSwingTimerAlpha(frame)
	local show = (not E.db.ElvUI_EltreumUI.otherstuff[frame.eltruismSwingHideKey]) or frame:HasSwingTimer() or (EditModeManagerFrame and EditModeManagerFrame:IsEditModeActive())
	local targetAlpha = show and (frame.eltruismShownAlpha or 1) or 0
	if mathabs(frame:GetAlpha() - targetAlpha) > 0.01 then
		frame:SetAlpha(targetAlpha)
	end
end

local function OnSwingTimerOpacityUpdate(self)
	local alpha = self:GetAlpha()
	if alpha and alpha > 0 then self.eltruismShownAlpha = alpha end
	UpdateSwingTimerAlpha(self)
end

local function HookSwingTimer(frame, key)
	frame.eltruismSwingHideKey = key
	if frame.EltruismSwingHideHooked then
		UpdateSwingTimerAlpha(frame)
		return
	end
	frame.EltruismSwingHideHooked = true

	local initialAlpha = frame:GetAlpha()
	frame.eltruismShownAlpha = (initialAlpha and initialAlpha > 0) and initialAlpha or 1

	for _, method in ipairs(swingTimerMethods) do
		if frame[method] then
			hooksecurefunc(frame, method, UpdateSwingTimerAlpha)
		end
	end
	if frame.UpdateSystemSettingOpacity then --preserve edit mode opacity setting
		hooksecurefunc(frame, "UpdateSystemSettingOpacity", OnSwingTimerOpacityUpdate)
	end
	UpdateSwingTimerAlpha(frame)
end

local function ApplySwingTimerHides()
	local otherstuff = E.db.ElvUI_EltreumUI.otherstuff
	for _, config in ipairs(swingTimerConfigs) do
		local frame = _G[config.frameName]
		if frame then
			if otherstuff[config.key] then
				HookSwingTimer(frame, config.key)
			elseif frame.EltruismSwingHideHooked then
				UpdateSwingTimerAlpha(frame)
			end
		end
	end
end

local swingtimerloader
function ElvUI_EltreumUI:SwingTimerHide()
	if not E.Forever then return end
	local otherstuff = E.db.ElvUI_EltreumUI.otherstuff
	if not (otherstuff.mainhandswinghide or otherstuff.offhandswinghide or otherstuff.rangedswinghide) then
		ApplySwingTimerHides()
		return
	end

	if IsAddOnLoaded("Blizzard_SwingTimer") then
		ApplySwingTimerHides()
	elseif not swingtimerloader then
		swingtimerloader = CreateFrame("Frame")
		swingtimerloader:RegisterEvent("ADDON_LOADED")
		swingtimerloader:SetScript("OnEvent", function(_, _, addon)
			if addon == "Blizzard_SwingTimer" then
				ApplySwingTimerHides()
				swingtimerloader:UnregisterAllEvents()
			end
		end)
	end
end

--announce loss of control text when clicking on the LossOfControlFrame icon
local locButton
local lastCCError
local lastAnnounceTime = 0
local ccErrorMap

local function GetCCErrorMap()
	if not ccErrorMap then
		ccErrorMap = {
			[_G.SPELL_FAILED_SILENCED] = _G.LOSS_OF_CONTROL_DISPLAY_SILENCE,
			[_G.SPELL_FAILED_STUNNED] = _G.LOSS_OF_CONTROL_DISPLAY_STUN,
			[_G.ERR_ATTACK_STUNNED] = _G.LOSS_OF_CONTROL_DISPLAY_STUN,
			[_G.ERR_GENERIC_STUNNED] = _G.LOSS_OF_CONTROL_DISPLAY_STUN,
			[_G.SPELL_FAILED_FLEEING] = _G.LOSS_OF_CONTROL_DISPLAY_FEAR,
			[_G.SPELL_FAILED_CONFUSED] = _G.LOSS_OF_CONTROL_DISPLAY_CONFUSE,
			[_G.ERR_ATTACK_CONFUSED] = _G.LOSS_OF_CONTROL_DISPLAY_CONFUSE,
			[_G.SPELL_FAILED_PACIFIED] = _G.LOSS_OF_CONTROL_DISPLAY_PACIFY,
			[_G.ERR_ATTACK_PACIFIED] = _G.LOSS_OF_CONTROL_DISPLAY_PACIFY,
			[_G.SPELL_FAILED_CHARMED] = _G.LOSS_OF_CONTROL_DISPLAY_CHARM,
			[_G.ERR_ATTACK_CHARMED] = _G.LOSS_OF_CONTROL_DISPLAY_CHARM,
			[_G.SPELL_FAILED_ROOTED] = _G.LOSS_OF_CONTROL_DISPLAY_ROOT,
			[_G.SPELL_FAILED_INTERRUPTED] = _G.LOSS_OF_CONTROL_DISPLAY_INTERRUPT,
			[_G.SPELL_FAILED_INTERRUPTED_COMBAT] = _G.LOSS_OF_CONTROL_DISPLAY_INTERRUPT,
			[_G.ERR_CANT_USE_DISARMED] = _G.LOSS_OF_CONTROL_DISPLAY_DISARM,
		}
	end
	return ccErrorMap
end

local function GetLossOfControlChannel(choice)
	if choice == "SAY" or choice == "YELL" or choice == "EMOTE" then
		return choice
	end

	local inInstanceGroup = IsInGroup(LE_PARTY_CATEGORY_INSTANCE)
	local inRaid = IsInRaid()
	local inGroup = IsInGroup()
	if not E.Classic and ElvUI_EltreumUI:IsInInstance(nil, nil, nil, true) == "arena" then
		inRaid = false
	end

	if choice == "AUTO" then
		if inInstanceGroup then
			return "INSTANCE_CHAT"
		elseif inRaid then
			return "RAID"
		elseif inGroup then
			return "PARTY"
		else
			return "SAY"
		end
	elseif choice == "RAID" then
		if inInstanceGroup then
			return "INSTANCE_CHAT"
		elseif inRaid then
			return "RAID"
		elseif inGroup then
			return "PARTY"
		end
	elseif choice == "PARTY" then
		if inInstanceGroup then
			return "INSTANCE_CHAT"
		elseif inGroup and not inRaid then
			return "PARTY"
		end
	elseif choice == "RAID_ONLY" then
		if inRaid then
			return inInstanceGroup and "INSTANCE_CHAT" or "RAID"
		end
	end
end

local function GetLossOfControlText(locFrame)
	local text = locFrame.AbilityName:GetText()
	if text and E:NotSecretValue(text) and text ~= "" then
		return text
	elseif lastCCError then
		return lastCCError
	else
		return _G.HUD_EDIT_MODE_LOSS_OF_CONTROL_LABEL or L["Loss of Control"]
	end
end

function ElvUI_EltreumUI:LossOfControlAnnounce()
	if not (E.Modern or E.Mists) then return end
	local db = E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce
	local locFrame = _G.LossOfControlFrame
	if not locFrame then return end

	if not db.enable then
		if locButton then
			locButton:Hide()
		end
		return
	end

	if not locButton then
		locButton = CreateFrame("Button", "EltruismLossOfControlButton", locFrame)
		locButton:SetAllPoints(locFrame.Icon)
		locButton:SetFrameLevel(locFrame:GetFrameLevel() + 5)

		local highlight = locButton:CreateTexture(nil, "HIGHLIGHT")
		highlight:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
		highlight:SetBlendMode("ADD")
		highlight:SetAlpha(0.35)
		highlight:SetAllPoints(locButton)

		locButton:SetScript("OnMouseDown", function(_, button)
			if button ~= "LeftButton" or locFrame.isInEditMode then return end

			local now = GetTime()
			if now - lastAnnounceTime < 1 then return end

			local channel = GetLossOfControlChannel(E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.channel)
			if channel then
				lastAnnounceTime = now
				SendChatMessage(GetLossOfControlText(locFrame), channel)
			end
		end)

		if E.Modern then
			locButton:SetScript("OnShow", function()
				locButton:RegisterEvent("UI_ERROR_MESSAGE")
			end)
			locButton:SetScript("OnHide", function()
				locButton:UnregisterEvent("UI_ERROR_MESSAGE")
				lastCCError = nil
			end)
			locButton:SetScript("OnEvent", function(_, _, _, msg)
				if msg and E:NotSecretValue(msg) then
					local mapped = GetCCErrorMap()[msg]
					if mapped then
						lastCCError = mapped
					end
				end
			end)
		end
	end

	locButton:Show()
	if E.Modern and locButton:IsVisible() then
		locButton:RegisterEvent("UI_ERROR_MESSAGE")
	end
end
