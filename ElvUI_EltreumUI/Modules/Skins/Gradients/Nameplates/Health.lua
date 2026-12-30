local E = unpack(ElvUI)
local NP = E:GetModule('NamePlates')
local _G = _G
local UnitIsTapDenied = _G.UnitIsTapDenied
local UnitClass = _G.UnitClass
local UnitClassification = _G.UnitClassification
local UnitIsPlayer = _G.UnitIsPlayer
local UnitReaction = _G.UnitReaction
local UnitPlayerControlled = _G.UnitPlayerControlled
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local UnitCanAttack = _G.UnitCanAttack
local UnitIsEnemy = _G.UnitIsEnemy
local UnitIsFriend = _G.UnitIsFriend
local UnitAffectingCombat = _G.UnitAffectingCombat
local type = _G.type
local pairs = _G.pairs

local function GetFrame(arg)
	if type(arg) == "table" then
		if arg.__unit then
			return arg
		elseif arg.__owner and type(arg.__owner) == "table" and arg.__owner.__unit then
			return arg.__owner
		end
	end
end

local function IsFrameRare(frame)
	if not frame or not frame.__unit then return false end

	local unit = frame.__unit
	if frame.isPlayer or UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit)) then
		return false
	end

	local classification = UnitClassification(unit)
	if not classification or classification == "" then
		classification = frame.classification
	end

	return classification == 'worldboss' or classification == 'rareelite' or classification == 'rare'
end

local function UpdateRareHealth(frame)
	local rareTexName = ElvUI_EltreumUI:GetNameplateRareClassTexture()
	local rareTex = rareTexName and E.LSM:Fetch("statusbar", rareTexName)
	if rareTex then
		if frame.Health.EltruismRareTex ~= rareTex then
			frame.Health:SetStatusBarTexture(rareTex)
			frame.Health.EltruismRareTex = rareTex
		end
		NP:SetStatusBarColor(frame.Health, 1, 1, 1, 1)
		local tex = frame.Health:GetStatusBarTexture()
		if tex then
			tex:SetVertexColor(1, 1, 1, 1)
		end
	end
	frame.Health.EltruismRareOrient = nil
	frame.EltruismLastThreatType = nil
	frame.EltruismLastColorKey = nil
	frame.EltruismForceGradient = nil
end

local function RestoreDefaultHealthTexture(frame)
	if not frame.Health.EltruismRareTex then return end
	local defaultTex = (NP.db and NP.db.statusbar and E.LSM:Fetch("statusbar", NP.db.statusbar)) or E.media.normTex
	frame.Health:SetStatusBarTexture(defaultTex)
	frame.Health.EltruismRareTex = nil
	frame.Health.EltruismRareOrient = nil
	frame.EltruismForceGradient = true
end

local function ResetBarGradient(bar)
	local tex = bar:GetStatusBarTexture()
	if tex then
		tex:SetVertexColor(bar.EltruismR, bar.EltruismG, bar.EltruismB, 1)
	end
	bar:SetStatusBarColor(bar.EltruismR, bar.EltruismG, bar.EltruismB, 1)
end

local function GetNonSecretReaction(frame, unit)
	local reaction = UnitReaction(unit, "player")
	if E:NotSecretValue(reaction) and reaction then
		return reaction
	end
	if frame then
		local fr1 = frame.repReaction
		if E:NotSecretValue(fr1) and fr1 then
			return fr1
		end
		local fr2 = frame.reaction
		if E:NotSecretValue(fr2) and fr2 then
			return fr2
		end
	end
end

function ElvUI_EltreumUI:GetNameplateTargetType(frame, unit, reaction)
	unit = unit or (frame and frame.__unit)
	if not unit then return "NPCNEUTRAL" end

	reaction = reaction or GetNonSecretReaction(frame, unit)

	if reaction then
		if reaction <= 2 then
			return "NPCHOSTILE"
		elseif reaction == 3 then
			return "NPCUNFRIENDLY"
		elseif reaction == 4 then
			local inCombat = UnitAffectingCombat(unit)
			local frameIsEnemy = frame and (frame.isEnemy or frame.frameType == "ENEMY_NPC" or frame.frameType == "ENEMY_PLAYER")
			if frameIsEnemy and inCombat then
				return "NPCHOSTILE"
			else
				return "NPCNEUTRAL"
			end
		elseif reaction >= 5 then
			return "NPCFRIENDLY"
		end
	end

	-- Fallback when reaction is nil, unknown, or secret
	local frameIsEnemy = frame and (frame.isEnemy or frame.frameType == "ENEMY_NPC" or frame.frameType == "ENEMY_PLAYER")
	if UnitCanAttack("player", unit) or UnitIsEnemy("player", unit) or frameIsEnemy then
		return "NPCHOSTILE"
	else
		local frameIsFriend = frame and (frame.isFriend or frame.frameType == "FRIENDLY_NPC" or frame.frameType == "FRIENDLY_PLAYER")
		if UnitIsFriend("player", unit) or frameIsFriend then
			return "NPCFRIENDLY"
		else
			return "NPCNEUTRAL"
		end
	end
end

--style filter gone
--gradient threat
function ElvUI_EltreumUI:ThreatIndicator_PostUpdate(nameplate, status, preIsRare, preTapDenied)
	--nameplate.threatStatus
	if ElvUI_EltreumUI:EncounterCheck() then return end
	local frame = GetFrame(nameplate)
	if not frame or not frame.Health or not frame.__unit then return end
	if frame.EltruismInThreatUpdate then return end
	frame.EltruismInThreatUpdate = true

	local db = NP.db.threat
	local EltruismDB = E.db.ElvUI_EltreumUI
	local tapdenied = preTapDenied
	if tapdenied == nil then
		tapdenied = UnitIsTapDenied(frame.__unit)
	end

	local npEnabled = EltruismDB.unitframes.gradientmode.npenable
	if not (status and db.enable and db.useThreatColor and npEnabled and not tapdenied) then
		if npEnabled and not frame.EltruismInGradientUpdate then
			ElvUI_EltreumUI.GradientNameplates(frame)
		end
		frame.EltruismInThreatUpdate = nil
		return
	end

	local isRare = preIsRare
	if isRare == nil then
		local rareEnabled = EltruismDB.nameplates and EltruismDB.nameplates.nameplateOptions and EltruismDB.nameplates.nameplateOptions.raretexture
		if rareEnabled then
			isRare = IsFrameRare(frame)
		else
			isRare = false
		end
		frame.isRare = isRare
	end

	local indicator = frame.ThreatIndicator
	local isTank = indicator.isTank
	local offTank = indicator.offTank


	local tex = frame.Health:GetStatusBarTexture()
	if not tex then
		frame.EltruismInThreatUpdate = nil
		return
	end
	local orientation = EltruismDB.unitframes.gradientmode.nporientation or "VERTICAL"
	local applied = false

	if isRare and not tapdenied then
		UpdateRareHealth(frame)
	else
		RestoreDefaultHealthTexture(frame)
		tex = frame.Health:GetStatusBarTexture()

		local threatType
		if not E:NotSecretValue(status) then
			frame.EltruismInThreatUpdate = nil
			return
		end
		if status == 3 then -- securely tanking
			threatType = (indicator.useSolo or isTank) and "GOODTHREAT" or "BADTHREAT"
		elseif status == 2 then -- insecurely tanking
			threatType = offTank and "OFFTANKBADTHREATTRANSITION" or (isTank and "BADTHREATTRANSITION" or "GOODTHREATTRANSITION")
		elseif status == 1 then -- not tanking but threat higher than tank
			threatType = offTank and "OFFTANKGOODTHREATTRANSITION" or (isTank and "GOODTHREATTRANSITION" or "BADTHREATTRANSITION")
		else -- not tanking at all
			threatType = offTank and "OFFTANK" or (isTank and "BADTHREAT" or "GOODTHREAT")
		end

		if threatType and tex then
			applied = true
			local custom = EltruismDB.unitframes.gradientmode.npcustomcolor
			local borderNeedsUpdate = frame.Health.EltruismNameplateBorder and EltruismDB.borders and EltruismDB.borders.classcolor and frame.Health.EltruismNameplateBorder.EltruismBorderKey ~= threatType
			if frame.EltruismLastThreatType ~= threatType or frame.EltruismLastThreatOrient ~= orientation or frame.EltruismLastThreatCustom ~= custom or frame.EltruismForceGradient or borderNeedsUpdate then
				local minC, maxC = ElvUI_EltreumUI:GetHealthGradient(threatType, false, custom)
				tex:SetGradient(orientation, minC, maxC)
				frame.EltruismLastThreatType = threatType
				frame.EltruismLastThreatOrient = orientation
				frame.EltruismLastThreatCustom = custom
				frame.EltruismLastColorKey = nil
				frame.EltruismForceGradient = nil

				if frame.Health.EltruismNameplateBorder and EltruismDB.borders and EltruismDB.borders.classcolor then
					frame.Health.EltruismNameplateBorder:SetBackdropBorderColor(maxC.r, maxC.g, maxC.b, 1)
					frame.Health.EltruismNameplateBorder.EltruismBorderKey = threatType
				end
			end
		end
	end
	frame.EltruismInThreatUpdate = nil
	return applied
end

--gradient nameplates
function ElvUI_EltreumUI.GradientNameplates(nameplate)
	local db = E.db.ElvUI_EltreumUI
	if not db then return end
	if ElvUI_EltreumUI:EncounterCheck() then return end

	local frame = GetFrame(nameplate)
	if not frame or not frame.__unit or not frame.Health or not frame.Health:IsShown() then
		return
	end

	if frame.EltruismInGradientUpdate then return end
	frame.EltruismInGradientUpdate = true

	local npEnabled = db.unitframes.gradientmode.npenable
	local borderFrame = frame.Health.EltruismNameplateBorder
	local bordersEnabled = borderFrame and db.borders and db.borders.bordercolors
	local rareEnabled = db.nameplates and db.nameplates.nameplateOptions and db.nameplates.nameplateOptions.raretexture

	if not npEnabled and not bordersEnabled and not rareEnabled then
		frame.EltruismInGradientUpdate = nil
		return
	end

	if not npEnabled and not bordersEnabled then
		local isRare = IsFrameRare(frame)
		frame.isRare = isRare
		if isRare and not UnitIsTapDenied(frame.__unit) then
			UpdateRareHealth(frame)
		else
			RestoreDefaultHealthTexture(frame)
			frame.EltruismLastThreatType = nil
			frame.EltruismLastColorKey = nil
			frame.EltruismForceGradient = nil
		end
		frame.EltruismInGradientUpdate = nil
		return
	end

	if not npEnabled and not rareEnabled then
		RestoreDefaultHealthTexture(frame)
	end

	local unit = frame.__unit
	local isPlayer = frame.isPlayer
	if isPlayer == nil then
		isPlayer = UnitIsPlayer(unit)
	end
	if not isPlayer and E.Retail then
		isPlayer = UnitInPartyIsAI(unit)
	end
	local className, reaction
	if isPlayer then
		local _, unitClass = UnitClass(unit)
		if not E:NotSecretValue(unitClass) or not unitClass then
			frame.EltruismInGradientUpdate = nil
			return
		end
		className = unitClass
	else
		reaction = GetNonSecretReaction(frame, unit)
		if not reaction then
			frame.EltruismInGradientUpdate = nil
			return
		end
	end

	local tapdenied = UnitIsTapDenied(unit)
	local targettype

	local hasThreat = npEnabled and frame.threatStatus and E:NotSecretValue(frame.threatStatus) and not tapdenied and NP.db.threat and NP.db.threat.enable and NP.db.threat.useThreatColor
	local borderHandled = false

	if npEnabled or rareEnabled then
		local isRare = false
		if rareEnabled then
			frame.isRare = IsFrameRare(frame)
			isRare = frame.isRare
		else
			frame.isRare = false
		end

		if isRare and not tapdenied then
			UpdateRareHealth(frame)
		else
			RestoreDefaultHealthTexture(frame)

			if npEnabled then
				local tex = frame.Health:GetStatusBarTexture()
				if hasThreat and not frame.EltruismInThreatUpdate then
					if ElvUI_EltreumUI:ThreatIndicator_PostUpdate(frame, frame.threatStatus, isRare, tapdenied) and borderFrame and db.borders and db.borders.classcolor then
						borderHandled = true
					end
				elseif tex then
					frame.EltruismLastThreatType = nil

					local colorKey
					if isPlayer and className then
						colorKey = className
					elseif tapdenied and not UnitPlayerControlled(unit) then
						colorKey = "TAPPED"
					else
						targettype = ElvUI_EltreumUI:GetNameplateTargetType(frame, unit, reaction)
						colorKey = targettype
					end

					if colorKey then
						local orientation = db.unitframes.gradientmode.nporientation or "VERTICAL"
						local custom = db.unitframes.gradientmode.npcustomcolor
						local borderNeedsUpdate = borderFrame and db.borders and db.borders.classcolor and borderFrame.EltruismBorderKey ~= colorKey
						if frame.EltruismLastColorKey ~= colorKey or frame.EltruismLastGradientOrient ~= orientation or frame.EltruismLastColorCustom ~= custom or frame.EltruismForceGradient or borderNeedsUpdate then
							local minC, maxC = ElvUI_EltreumUI:GetHealthGradient(colorKey, false, custom)
							tex:SetGradient(orientation, minC, maxC)
							frame.EltruismLastColorKey = colorKey
							frame.EltruismLastGradientOrient = orientation
							frame.EltruismLastColorCustom = custom
							frame.EltruismForceGradient = nil

							if borderFrame and db.borders and db.borders.classcolor then
								borderFrame:SetBackdropBorderColor(maxC.r, maxC.g, maxC.b, 1)
								borderFrame.EltruismBorderKey = colorKey
							end
						end
						if borderFrame and db.borders and db.borders.classcolor then
							borderHandled = true
						end
					end
				end
			else
				frame.EltruismLastThreatType = nil
				frame.EltruismLastColorKey = nil
				frame.EltruismForceGradient = nil
			end
		end
	end

	if bordersEnabled and not borderHandled then
		local borderKey
		if db.borders.classcolor then
			if isPlayer and className then
				borderKey = className
			else
				targettype = targettype or ElvUI_EltreumUI:GetNameplateTargetType(frame, unit, reaction)
				borderKey = targettype
			end
		else
			borderKey = "static"
		end
		if borderFrame.EltruismBorderKey ~= borderKey then
			borderFrame.EltruismBorderKey = borderKey
			if db.borders.classcolor then
				local bordercolor = ElvUI_EltreumUI:GetClassColorsRGB(borderKey)
				if bordercolor and bordercolor.r then
					borderFrame:SetBackdropBorderColor(bordercolor.r, bordercolor.g, bordercolor.b, 1)
				end
			else
				local bc = db.borders.bordercolors
				borderFrame:SetBackdropBorderColor(bc.r, bc.g, bc.b, 1)
			end
		end
	end
	frame.EltruismInGradientUpdate = nil
end
function ElvUI_EltreumUI:NP_Update_Health(_, nameplate)
	local plate = GetFrame(nameplate)
	if not plate then return end
	plate.EltruismForceGradient = true
	ElvUI_EltreumUI.GradientNameplates(plate)
end

function ElvUI_EltreumUI:NP_ThreatIndicator_PostUpdate(indicator, _, status)
	local nameplate = indicator and (indicator.__owner or GetFrame(indicator))
	if nameplate then
		ElvUI_EltreumUI:ThreatIndicator_PostUpdate(nameplate, status or nameplate.threatStatus)
		ElvUI_EltreumUI.OnThreatOrColorUpdate(nameplate)
	end
end

function ElvUI_EltreumUI:Health_UpdateColor(healthOrFrame)
	local plate = GetFrame(healthOrFrame)
	if not plate then return end
	plate.EltruismForceGradient = true
	ElvUI_EltreumUI.GradientNameplates(plate)
	ElvUI_EltreumUI.OnThreatOrColorUpdate(plate)
end

function ElvUI_EltreumUI:NP_StylePlate(_, nameplate)
	local plate = GetFrame(nameplate)
	if not plate then return end
	plate.EltruismForceGradient = true
	plate.EltruismLastThreatType = nil
	plate.EltruismLastColorKey = nil
	plate.isRare = nil
	if plate.Health and plate.Health.EltruismRareTex then
		local defaultTex = (NP.db and NP.db.statusbar and E.LSM:Fetch("statusbar", NP.db.statusbar)) or E.media.normTex
		plate.Health:SetStatusBarTexture(defaultTex)
		plate.Health.EltruismRareTex = nil
		plate.Health.EltruismRareOrient = nil
	end
	if ElvUI_EltreumUI.NameplateShadowsAndBorders then
		ElvUI_EltreumUI:NameplateShadowsAndBorders(plate)
	end
	if ElvUI_EltreumUI.NP_StylePlate_Classification then
		ElvUI_EltreumUI:NP_StylePlate_Classification(plate)
	end
end

function ElvUI_EltreumUI:GradientNameplatesHooks(refresh)
	local db = E.db.ElvUI_EltreumUI
	local ufDB = db.unitframes
	local gm = ufDB and ufDB.gradientmode
	local npOpts = db.nameplates and db.nameplates.nameplateOptions
	local needPlateColorHooks = (gm and gm.npenable)
		or (npOpts and (npOpts.raretexture or npOpts.enableHealthHeight))
		or (db.borders and db.borders.borders)

	if not self:IsHooked(NP, "StylePlate") then
		self:SecureHook(NP, "StylePlate", "NP_StylePlate")
	end

	if needPlateColorHooks then
		local hookedHealthColor = false
		local hookedThreat = false
		if not self:IsHooked(NP, "Update_Health") then
			self:SecureHook(NP, "Update_Health", "NP_Update_Health")
		end
		if not self:IsHooked(NP, "Health_UpdateColor") then
			self:SecureHook(NP, "Health_UpdateColor", "Health_UpdateColor")
			hookedHealthColor = true
		end
		if not self:IsHooked(NP, "ThreatIndicator_PostUpdate") then
			self:SecureHook(NP, "ThreatIndicator_PostUpdate", "NP_ThreatIndicator_PostUpdate")
			hookedThreat = true
		end
		if (hookedHealthColor or hookedThreat) and NP.Plates then
			for nameplate in pairs(NP.Plates) do
				if hookedHealthColor and nameplate.Health then
					nameplate.Health.UpdateColor = NP.Health_UpdateColor
				end
				if hookedThreat and nameplate.ThreatIndicator then
					nameplate.ThreatIndicator.PostUpdate = NP.ThreatIndicator_PostUpdate
				end
			end
		end
	else
		local unhookedHealthColor = false
		local unhookedThreat = false
		if self:IsHooked(NP, "Update_Health") then
			self:Unhook(NP, "Update_Health")
		end
		if self:IsHooked(NP, "Health_UpdateColor") then
			self:Unhook(NP, "Health_UpdateColor")
			unhookedHealthColor = true
		end
		if self:IsHooked(NP, "ThreatIndicator_PostUpdate") then
			self:Unhook(NP, "ThreatIndicator_PostUpdate")
			unhookedThreat = true
		end
		if (unhookedHealthColor or unhookedThreat) and NP.Plates then
			for nameplate in pairs(NP.Plates) do
				if unhookedHealthColor and nameplate.Health then
					nameplate.Health.UpdateColor = NP.Health_UpdateColor
				end
				if unhookedThreat and nameplate.ThreatIndicator then
					nameplate.ThreatIndicator.PostUpdate = NP.ThreatIndicator_PostUpdate
				end
			end
		end
	end

	if gm and gm.npenable then
		if not self:IsHooked(NP, "Update_Castbar") then
			self:SecureHook(NP, "Update_Castbar", "NP_Update_Castbar")
		end
	else
		if self:IsHooked(NP, "Update_Castbar") then
			self:Unhook(NP, "Update_Castbar")
		end
	end

	if gm and gm.npenable and ufDB.UFmodifications and (gm.enablepower or gm.enableclassbar) then
		if not self:IsHooked(NP, "SetStatusBarColor") then
			self:SecureHook(NP, "SetStatusBarColor", "NPClassPower_SetBarColor")
		end
		if not self:IsHooked(NP, "Update_Stagger") then
			self:SecureHook(NP, "Update_Stagger", "NP_Update_Stagger")
		end
		if not self:IsHooked(NP, "Update_StatusBars") then
			self:SecureHook(NP, "Update_StatusBars", "NP_Update_StatusBars")
		end
	else
		if self:IsHooked(NP, "SetStatusBarColor") then
			self:Unhook(NP, "SetStatusBarColor")
		end
		if self:IsHooked(NP, "Update_Stagger") then
			self:Unhook(NP, "Update_Stagger")
		end
		if self:IsHooked(NP, "Update_StatusBars") then
			self:Unhook(NP, "Update_StatusBars")
		end
	end

	if refresh then
		local npEnabled = gm and gm.npenable
		local rareEnabled = npOpts and npOpts.raretexture
		local powerGradEnabled = npEnabled and ufDB.UFmodifications and gm.enablepower
		local classBarGradEnabled = npEnabled and ufDB.UFmodifications and gm.enableclassbar
		local castTex = not npEnabled and E.Modern and E.LSM:Fetch("statusbar", NP.db.statusbar)
		local noIntColor = not npEnabled and E.Modern and NP.db.colors.castNoInterruptColor

		if NP.Plates then
			for nameplate in pairs(NP.Plates) do
				nameplate.EltruismLastThreatType = nil
				nameplate.EltruismLastColorKey = nil
				nameplate.EltruismForceGradient = npEnabled and true or nil

				if nameplate.Health then
					if not rareEnabled and nameplate.Health.EltruismRareTex then
						RestoreDefaultHealthTexture(nameplate)
					end
					if nameplate.Health.EltruismNameplateBorder then
						nameplate.Health.EltruismNameplateBorder.EltruismBorderKey = nil
					end
					if not npEnabled then
						local tex = nameplate.Health:GetStatusBarTexture()
						if tex then
							tex:SetVertexColor(1, 1, 1, 1)
						end
						nameplate.Health:SetStatusBarColor(1, 1, 1, 1)
					end
					if nameplate:IsShown() and nameplate.__unit then
						nameplate.Health:ForceUpdate()
					end
				end

				if nameplate.Castbar and not npEnabled then
					local cbTex = nameplate.Castbar:GetStatusBarTexture()
					if cbTex then
						local r, g, b, a = nameplate.Castbar:GetStatusBarColor()
						if E:NotSecretValue(r) then
							cbTex:SetVertexColor(r, g, b, a or 1)
						end
					end
					if nameplate.Castbar.ShieldGradientOverlay then
						nameplate.Castbar.ShieldGradientOverlay:SetAlpha(0)
					end
					if nameplate.Castbar.Shield then
						nameplate.Castbar.Shield.EltruismTexKey = nil
						nameplate.Castbar.Shield.EltruismColorR = nil
						if E.Modern then
							nameplate.Castbar.Shield:SetTexture(castTex)
							nameplate.Castbar.Shield:SetVertexColor(noIntColor.r, noIntColor.g, noIntColor.b, noIntColor.a)
							nameplate.Castbar.Shield.alphaValue = noIntColor.a
						end
					end
				end

				if nameplate.Stagger and nameplate.Stagger.EltruismR and not classBarGradEnabled then
					ResetBarGradient(nameplate.Stagger)
				end
			end
		end

		if NP.TargetClassPower and NP.TargetClassPower.Stagger and NP.TargetClassPower.Stagger.EltruismR and not classBarGradEnabled then
			ResetBarGradient(NP.TargetClassPower.Stagger)
		end

		if NP.StatusBars then
			for bar, barType in pairs(NP.StatusBars) do
				if bar.EltruismR and ((barType == "power" and not powerGradEnabled) or ((barType == "classpower" or barType == "runes") and not classBarGradEnabled)) then
					ResetBarGradient(bar)
				end
			end
		end
	end
end

