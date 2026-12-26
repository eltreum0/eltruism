local E = unpack(ElvUI)
if E.Modern then return end
local _G = _G
local NP = E:GetModule('NamePlates')
local UF = E:GetModule('UnitFrames')
local type = _G.type
local classcolor = E.myClassColor
local CreateFrame = _G.CreateFrame
local UnitExists = _G.UnitExists
local tonumber = _G.tonumber
local UnitAffectingCombat = _G.UnitAffectingCombat
local GetTime = _G.GetTime
local pairs = _G.pairs
local next = _G.next
local classGlowColor = {classcolor.r, classcolor.g, classcolor.b, 1}
local customGlowColor = {1, 1, 1, 1}

-- Different Debuffs/Buffs on nameplates
local ONUPDATE_INTERVAL = 0.1
local activeDebuffButtons = {}
local npAuraDriver
local npAuraDriverElapsed = 0

local function StopNpAuraDriver()
	if npAuraDriver and not next(activeDebuffButtons) then
		npAuraDriver:SetScript("OnUpdate", nil)
		npAuraDriver:Hide()
	end
end

local function OnNpAuraDriverUpdate(_, elapsed)
	npAuraDriverElapsed = npAuraDriverElapsed + elapsed
	if npAuraDriverElapsed < ONUPDATE_INTERVAL then return end
	npAuraDriverElapsed = 0

	local now = GetTime()
	local threshold = E.db.ElvUI_EltreumUI.glow.numberdebuff
	local npglow = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.npglow

	for button in pairs(activeDebuffButtons) do
		if not npglow or not button:IsShown() or not button.Cooldown or not button.Cooldown:IsShown() then
			if button.EltruismIsGlowing then
				button.EltruismIsGlowing = false
				ElvUI_EltreumUI:CustomGlowStop(button)
			end
			activeDebuffButtons[button] = nil
		else
			local remaining
			if button.expiration and E:NotSecretValue(button.expiration) and button.expiration > 0 then
				remaining = button.expiration - now
			elseif button.Cooldown.Text then
				local txt = button.Cooldown.Text:GetText()
				if txt and E:NotSecretValue(txt) then
					remaining = tonumber(txt)
				end
			end

			if remaining and remaining <= threshold and remaining > 0 then
				if not button.EltruismIsGlowing then
					button.EltruismIsGlowing = true
					ElvUI_EltreumUI:CustomGlowStart(button, button.EltruismGlowcolor)
				end
			elseif button.EltruismIsGlowing then
				button.EltruismIsGlowing = false
				ElvUI_EltreumUI:CustomGlowStop(button)
			end
		end
	end

	StopNpAuraDriver()
end

local function StartNpAuraDriver()
	if not npAuraDriver then
		npAuraDriver = CreateFrame("Frame")
	end
	if not npAuraDriver:GetScript("OnUpdate") then
		npAuraDriverElapsed = 0
		npAuraDriver:SetScript("OnUpdate", OnNpAuraDriverUpdate)
	end
	npAuraDriver:Show()
end

local function ApplyAuraCooldownTexture(button, isBuff, opt)
	local cd = button.Cooldown
	if cd.EltruismTextureSet then return end
	if opt.hideSwipe then
		cd:SetSwipeColor(0, 0, 0, 0)
		cd:SetEdgeTexture("Interface\\AddOns\\ElvUI\\Game\\Shared\\Media\\Textures\\Testing")
	elseif isBuff then
		cd:SetEdgeTexture("Interface\\Cooldown\\edge", 1, 1, 1, 1)
	end
	cd.EltruismTextureSet = true
end

local function ApplyButtonVisibility(button, unit, isBuff, opt)
	local shouldShow = true
	if not isBuff and opt.hidedebuffsnontarget and not E:UnitIsUnit(unit, "target") then
		shouldShow = false
	end
	if shouldShow and opt.hideaurasnoncombat and not UnitAffectingCombat(unit) then
		shouldShow = false
	end

	if shouldShow then
		if not button:IsShown() then button:Show() end
	else
		if button:IsShown() then button:Hide() end
		if button.EltruismIsGlowing then
			button.EltruismIsGlowing = false
			ElvUI_EltreumUI:CustomGlowStop(button)
		end
		if activeDebuffButtons[button] then
			activeDebuffButtons[button] = nil
			StopNpAuraDriver()
		end
	end

	return shouldShow
end

local npAuraVisFrame

local function SyncDebuffButtonGlow(button, opt)
	if not opt.npglow then return end
	if button:IsShown() and button.Cooldown and button.Cooldown:IsShown() and button.aura and button.aura.sourceUnit and E:NotSecretValue(button.aura.sourceUnit) and E:UnitIsUnit(button.aura.sourceUnit, "player") then
		local glowcolor
		if E.db.ElvUI_EltreumUI.glow.colorclassnp then
			glowcolor = classGlowColor
		else
			local c = E.db.ElvUI_EltreumUI.glow.glowcustomcolornp
			customGlowColor[1] = c.r
			customGlowColor[2] = c.g
			customGlowColor[3] = c.b
			glowcolor = customGlowColor
		end
		button.EltruismGlowcolor = glowcolor
		activeDebuffButtons[button] = true
		StartNpAuraDriver()
	else
		activeDebuffButtons[button] = nil
		StopNpAuraDriver()
		if button.EltruismIsGlowing then
			button.EltruismIsGlowing = false
			ElvUI_EltreumUI:CustomGlowStop(button)
		end
	end
end

local function UpdateContainerVisibility(container, unit, isBuff, opt)
	if not container or not container.active then return end
	for i = 1, #container.active do
		local button = container.active[i]
		if button and button.spellID then
			if ApplyButtonVisibility(button, unit, isBuff, opt) then
				if not isBuff then
					SyncDebuffButtonGlow(button, opt)
				end
				ApplyAuraCooldownTexture(button, isBuff, opt)
			end
		end
	end
end

local function OnNpAuraVisEvent(_, event, eventUnit)
	local opt = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	for plate in pairs(NP.Plates) do
		local unit = plate.__unit or plate.unit
		if unit and (event == "PLAYER_TARGET_CHANGED" or unit == eventUnit) then
			if opt.hidedebuffsnontarget or opt.hideaurasnoncombat then
				UpdateContainerVisibility(plate.Debuffs, unit, false, opt)
			end
			if opt.hideaurasnoncombat then
				UpdateContainerVisibility(plate.Buffs, unit, true, opt)
			end
		end
	end
end

local function SyncAuraVisEvents(opt)
	if not opt.hidedebuffsnontarget and not opt.hideaurasnoncombat then
		if npAuraVisFrame then
			npAuraVisFrame:UnregisterAllEvents()
		end
		return
	end
	if not npAuraVisFrame then
		npAuraVisFrame = CreateFrame("Frame")
		npAuraVisFrame:SetScript("OnEvent", OnNpAuraVisEvent)
	end
	if opt.hidedebuffsnontarget then
		if not npAuraVisFrame:IsEventRegistered("PLAYER_TARGET_CHANGED") then
			npAuraVisFrame:RegisterEvent("PLAYER_TARGET_CHANGED")
		end
	elseif npAuraVisFrame:IsEventRegistered("PLAYER_TARGET_CHANGED") then
		npAuraVisFrame:UnregisterEvent("PLAYER_TARGET_CHANGED")
	end
	if opt.hideaurasnoncombat then
		if not npAuraVisFrame:IsEventRegistered("UNIT_FLAGS") then
			npAuraVisFrame:RegisterEvent("UNIT_FLAGS")
		end
	elseif npAuraVisFrame:IsEventRegistered("UNIT_FLAGS") then
		npAuraVisFrame:UnregisterEvent("UNIT_FLAGS")
	end
end

function ElvUI_EltreumUI:PostUpdateIconDebuff(unit, button)
	if button and button.spellID then
		if not button.EltruismSetup then
			button.Cooldown:SetFrameStrata('DIALOG')
			button.Count:SetParent(button.Cooldown)
			button.EltruismSetup = true
		end

		local opt = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
		SyncAuraVisEvents(opt)
		local visible = ApplyButtonVisibility(button, unit, false, opt)

		if visible then
			if opt.npglow then
				SyncDebuffButtonGlow(button, opt)
			end
			ApplyAuraCooldownTexture(button, false, opt)
		end
	end
	if UnitExists(unit) then
		UF.PostUpdateAura(self, unit, button) --error? TexCoord out of range (mostly in vehicles)
	end
end

function ElvUI_EltreumUI:PostUpdateIconBuff(unit, button)
	if button and button.spellID then
		if not button.EltruismSetup then
			button.Count:SetParent(button.Cooldown)
			button.EltruismSetup = true
		end

		local opt = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
		SyncAuraVisEvents(opt)
		local visible = ApplyButtonVisibility(button, unit, true, opt)

		if visible then
			ApplyAuraCooldownTexture(button, true, opt)
		end
	end
	if UnitExists(unit) then
		UF.PostUpdateAura(self, unit, button) --error? TexCoord out of range (mostly in vehicles)
	end
end

function ElvUI_EltreumUI:Construct_Auras(_, nameplate)
	if not nameplate or type(nameplate) ~= "table" then return end
	local opt = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if E.private.nameplates.enable and (opt.npglow or opt.hideSwipe or opt.hidedebuffsnontarget or opt.hideaurasnoncombat) then
		if nameplate.Buffs then
			nameplate.Buffs.PostUpdateButton = ElvUI_EltreumUI.PostUpdateIconBuff
		end
		if nameplate.Debuffs then
			nameplate.Debuffs.PostUpdateButton = ElvUI_EltreumUI.PostUpdateIconDebuff
		end
		SyncAuraVisEvents(opt)
	end
end
ElvUI_EltreumUI:SecureHook(NP, "Construct_Auras", "Construct_Auras")
