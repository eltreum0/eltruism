local E = unpack(ElvUI)
local UF = E:GetModule('UnitFrames')
local _G = _G
local hooksecurefunc = _G.hooksecurefunc
local UnitClass = _G.UnitClass
local UnitIsPlayer = _G.UnitIsPlayer
local CreateFrame = _G.CreateFrame
local playereffect
local targeteffect
local targettargeteffect
local focuseffect
local peteffect
local powerbareffectplayer
local powerbareffecttarget
local powerbareffecttargettarget
local powerbareffectfocus
local powerbareffectpet
local castbareffectplayer
local castbareffecttarget

local modelupdater = CreateFrame("FRAME")
local modelUpdaterRegistered = false
local function RegisterModelUpdaterEvents()
	if modelUpdaterRegistered then return end
	modelUpdaterRegistered = true
	modelupdater:RegisterUnitEvent("UNIT_TARGET", "target") --update whenever the target changes target
	modelupdater:RegisterUnitEvent("UNIT_PET", "player") --refresh everything
	modelupdater:RegisterEvent("PLAYER_FOCUS_CHANGED")
	modelupdater:RegisterEvent("PLAYER_ENTERING_WORLD") --refresh everything
	modelupdater:RegisterEvent("PLAYER_REGEN_DISABLED")
	modelupdater:RegisterUnitEvent("PLAYER_FLAGS_CHANGED", "player") --refresh everything
	modelupdater:RegisterEvent("CINEMATIC_STOP") --cinematic might've caused it, so refresh everything
end
local CreateVector3D = _G.CreateVector3D
local rad = _G.rad
local powerModelPosVec = CreateVector3D and CreateVector3D(-0.035, 0, 0)
local powerModelRotVec = CreateVector3D and CreateVector3D(rad(270), 0, 0)
local UnitReaction = _G.UnitReaction
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local UnitCanAttack = _G.UnitCanAttack
local UnitIsEnemy = _G.UnitIsEnemy
local UnitIsFriend = _G.UnitIsFriend

local function SetCachedModel(effect, modelType, modelID)
	if effect.EltruismModelType ~= modelType or effect.EltruismModelID ~= modelID then
		effect.EltruismModelType = modelType
		effect.EltruismModelID = modelID
		if modelID then
			effect:SetModel(modelID)
		end
	end
end

local function ApplyPowerBarEffectSettings(effect, powerbar, modelsDB, alphaMult, frameAlpha, zoomScale)
	local modelType = modelsDB.modeltypepower
	local modelID
	if modelType == "DEFAULT" then
		modelID = E.Modern and 1715069 or "spells/arcanepower_state_chest.m2"
	elseif modelType == "CUSTOM" then
		modelID = E.Modern and modelsDB.custommodelpower or modelsDB.custommodelclassicpower
	end

	if effect.EltruismModelType ~= modelType or effect.EltruismModelID ~= modelID then
		effect.EltruismModelType = modelType
		effect.EltruismModelID = modelID
		if modelID then
			effect:SetModel(modelID)
		end
		if modelType == "DEFAULT" then
			if E.Modern then
				effect:MakeCurrentCameraCustom()
				effect:SetTransform(powerModelPosVec, powerModelRotVec, zoomScale)
				effect:SetPortraitZoom(1)
			else
				effect:SetPosition(1.2, 0, -0.5)
			end
		end
	end
	if modelType == "DEFAULT" then
		effect:SetAlpha(alphaMult * frameAlpha)
	end

	if powerbar then
		local tex = powerbar:GetStatusBarTexture()
		local level = powerbar:GetFrameLevel()
		if effect.EltruismParent ~= powerbar then
			effect:SetParent(powerbar)
			effect.EltruismParent = powerbar
			effect.EltruismLevel = nil
		end
		if effect.EltruismLevel ~= level then
			effect:SetFrameLevel(level)
			effect.EltruismLevel = level
		end
		if effect.EltruismAnchor ~= tex then
			effect:SetInside(tex, 0, 0)
			effect.EltruismAnchor = tex
		end
	end
end

local function ApplyHealthEffectLayout(effect, unitBar, db, modelsDB, frameAlpha)
	if effect.EltruismDesaturation ~= modelsDB.ufdesaturation then
		effect:SetDesaturation(modelsDB.ufdesaturation)
		effect.EltruismDesaturation = modelsDB.ufdesaturation
	end
	if effect.EltruismParent ~= unitBar.Health then
		effect:SetParent(unitBar.Health)
		effect.EltruismParent = unitBar.Health
	end
	local anchor, level, baseAlpha
	if db.unitframes.lightmode then
		anchor = modelsDB.insideHP and unitBar.Health:GetStatusBarTexture() or unitBar.Health
		level = unitBar.Health:GetFrameLevel()
		baseAlpha = modelsDB.ufalpha
	elseif db.unitframes.darkmode then
		anchor = modelsDB.insideHP and unitBar.Health.bg or unitBar.Health
		level = unitBar.Health:GetFrameLevel() - 1
		baseAlpha = modelsDB.ufalphadark
	else
		return
	end
	if effect.EltruismAnchor ~= anchor then
		effect:SetInside(anchor, 0, 0)
		effect.EltruismAnchor = anchor
	end
	if effect.EltruismLevel ~= level then
		effect:SetFrameLevel(level)
		effect.EltruismLevel = level
	end
	effect:SetAlpha(baseAlpha * frameAlpha)
end

local function ResolveUnitEffectModel(unit, modelsDB, classModels)
	local modelType = modelsDB.modeltype
	if modelType == "CLASS" then
		local _, unitClass = UnitClass(unit)
		if not E:NotSecretValue(unitClass) or not unitClass then
			unitClass = E.myclass
		end
		if (UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit))) and unitClass then
			return modelType, classModels[unitClass]
		end
		local reaction = UnitReaction(unit, "player")
		if reaction and E:NotSecretValue(reaction) then
			if reaction >= 5 then
				return modelType, classModels["NPCFRIENDLY"]
			elseif reaction == 4 then
				return modelType, classModels["NPCNEUTRAL"]
			elseif reaction == 3 then
				return modelType, classModels["NPCUNFRIENDLY"]
			elseif reaction == 2 or reaction == 1 then
				return modelType, classModels["NPCHOSTILE"]
			end
		end
		local canAttack = UnitCanAttack("player", unit)
		local isEnemy = UnitIsEnemy("player", unit)
		if (E:NotSecretValue(canAttack) and canAttack) or (E:NotSecretValue(isEnemy) and isEnemy) then
			return modelType, classModels["NPCHOSTILE"]
		end
		local isFriend = UnitIsFriend("player", unit)
		if E:NotSecretValue(isFriend) and isFriend then
			return modelType, classModels["NPCFRIENDLY"]
		end
		return modelType, classModels["NPCHOSTILE"]
	elseif modelType == "CUSTOM" then
		return modelType, E.Modern and modelsDB.custommodel or modelsDB.custommodelclassic
	end
end

--models table, because each version has different texture paths
--its based on the color of the model, not the name/theme
local classModels = {
	["PRIEST"] = 590934,
	["PALADIN"] = 130593,
	--["PALADIN"] = 165575,
	["HUNTER"] = 1251379,
	["SHAMAN"] = 130552,
	["MAGE"] = 235339,
	--["MAGE"] = 1538774,
	["WARLOCK"] = 3185115,
	["DEMONHUNTER"] = 235337,
	["DRUID"] = 2575322,
	["WARRIOR"] = 1684062,
	["ROGUE"] = 3152583,
	["DEATHKNIGHT"] = 130476,
	["MONK"] = 130495,
	["NPCFRIENDLY"] = 1726751,
	["NPCUNFRIENDLY"] = 1965208,
	["NPCHOSTILE"] = 241128, --235284
	["NPCNEUTRAL"] = 1306105,
	["EVOKER"] = 130525,
	---130623 --shadowmoon tbc w/ meteors
	--130551, --icecrown very very blue
	--130525, --hellfire
	--4234796 smoky stormwind
	--937003 fire
}
if E.Mists then
	classModels = {
		["MAGE"] = "environments/stars/nexusraid_runeeffects_starry.m2",
		["PALADIN"] = "environments/stars/netherstormskybox.m2", --spells/dragonbreath_arcane.m2
		["HUNTER"] = "environments/stars/hellfireskybox.m2",
		["SHAMAN"] = "environments/stars/icecrownsky.m2",
		["PRIEST"] = "environments/stars/mantiddarksky01.m2",
		["DEATHKNIGHT"] = "environments/stars/bladesedgeskybox.m2", --"spells/nefarianflamebreath.m2", --(166613) --"spells/redradiationfog.m2" (166693), --"spells/frostbreath.m2" (166215), --world/generic/passivedoodads/particleemitters/aurared.m2 (199918) , "environments/stars/bladesedgeskybox.m2" (130476)
		["WARRIOR"] = "environments/stars/wintergraspsmokysky_night.m2", --spells/disarm_impact_chest.m2
		["ROGUE"] = "environments/stars/shadowmoonillidan.m2",
		["WARLOCK"] = "environments/stars/nagrandskybox.m2",
		["DRUID"] = "spells/cyclonefire_state.m2",
		["NPCNEUTRAL"] = "spells/acidliquidbreath.m2",
		["NPCFRIENDLY"] = "environments/stars/portalworldlegionsky.m2",
		["NPCUNFRIENDLY"] = "spells/flamebreath.m2", --spells/darkritual_precast_base.m2",
		["NPCHOSTILE"] = "spells/zulaman_firedoor_unit.m2",
		["MONK"] = "environments/stars/deathclouds.m2",
		--["DEMONHUNTER"] = "environments/stars/nexusraid_nebulasky.m2",
		--["PALADIN"] = "spells/arcanebreath.m2",
		--["NPCFRIENDLY"] = "spells/spells/cycloneearth_state.m2",
	}
elseif E.Classic or E.TBC or E.Wrath then
	classModels = {
		["PRIEST"] = "spells/snowballpowdery_impact_base.m2",--"spells/snowball_impact_chest.m2", --"spells/christmassnowrain.m2" was strangely removed
		["WARRIOR"] = "spells/disarm_impact_chest.m2",
		["ROGUE"] = "spells/sandvortex_state_base.m2", --"spells/corrosivesandbreath.m2",
		["PALADIN"] = "spells/holy_precast_uber_base.m2",
		["HUNTER"] = "spells/acidcloudbreath.m2",
		["SHAMAN"] = "spells/arcanepower_state_chest.m2",
		["MAGE"] = "spells/frostbreath.m2", --"spells/demonicsacrifice_felhunter_chest.m2"
		["WARLOCK"] = "spells/corruption_impactdot_med_base.m2",
		["DRUID"] = "spells/cyclonefire_state.m2",
		["NPCNEUTRAL"] = "spells/demonicsacrifice_voidwalker_chest.m2",
		["NPCFRIENDLY"] = "spells/acidliquidbreath.m2",
		["NPCUNFRIENDLY"] = "spells/flamebreath.m2", --spells/darkritual_precast_base.m2",
		["NPCHOSTILE"] = "spells/deathanddecay_area_base.m2",
	}
end

--add effects to player
function ElvUI_EltreumUI:PlayerUFEffects()
	if E.private.unitframe.enable then
		if not E.private.ElvUI_EltreumUI or not E.private.ElvUI_EltreumUI.install_version then return end
		local db = E.db.ElvUI_EltreumUI
		if not db or not db.unitframes or not db.unitframes.models or not db.unitframes.UFmodifications then return end
		local modelsDB = db.unitframes.models
		if modelsDB.unitframe or modelsDB.powerbar or modelsDB.castbar then
			RegisterModelUpdaterEvents()
		end

		local playerbar = _G["ElvUF_Player"]
		if not playerbar then return end
		local playerAlpha = playerbar:GetAlpha() or 1
		if not ElvUI_EltreumUI:IsThisASafeSecret(playerAlpha, true) then playerAlpha = 1 end
		if modelsDB.unitframe then
			playereffect = playereffect or CreateFrame("PlayerModel", "EltruismPlayerEffect")
			if not playerbar.EltruismModelAlphaHooked then
				hooksecurefunc(playerbar, "SetAlpha", function(_, alpha)
					if not ElvUI_EltreumUI:IsThisASafeSecret(alpha, true) then alpha = 1 end
					local baseAlpha = (E.db.ElvUI_EltreumUI.unitframes.lightmode and E.db.ElvUI_EltreumUI.unitframes.models.ufalpha) or E.db.ElvUI_EltreumUI.unitframes.models.ufalphadark or 1
					if playereffect then playereffect:SetAlpha(alpha * baseAlpha) end
					if powerbareffectplayer then powerbareffectplayer:SetAlpha(alpha * (E.Modern and 0.4 or 0.8)) end
					if castbareffectplayer then castbareffectplayer:SetAlpha(alpha) end
				end)
				playerbar.EltruismModelAlphaHooked = true
			end
			if modelsDB.modeltype == "CLASS" then
				SetCachedModel(playereffect, "CLASS", classModels[E.myclass])
			elseif modelsDB.modeltype == "CUSTOM" then
				SetCachedModel(playereffect, "CUSTOM", E.Modern and modelsDB.custommodel or modelsDB.custommodelclassic)
			end

			ApplyHealthEffectLayout(playereffect, playerbar, db, modelsDB, playerAlpha)
		end
		if modelsDB.powerbar then
			local powerbar = _G["ElvUF_Player_PowerBar"]
			if not powerbar then return end
			powerbareffectplayer = powerbareffectplayer or CreateFrame("PlayerModel", "EltruismPlayerPowerBarEffect")
			ApplyPowerBarEffectSettings(powerbareffectplayer, powerbar, modelsDB, E.Modern and 0.4 or 0.8, playerAlpha, 0.785)
		end
		if modelsDB.unitframe or modelsDB.powerbar then
			ElvUI_EltreumUI:UpdatePortraitModelAlphaFix()
		end
	end
end

function ElvUI_EltreumUI:UF_Construct_PlayerFrame(_, frame)
	frame = frame or _G["ElvUF_Player"]
	ElvUI_EltreumUI:PlayerUFEffects()
	if not E.Modern and frame and ElvUI_EltreumUI.AuraBarTexture then
		ElvUI_EltreumUI:AuraBarTexture(frame)
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Construct_PlayerFrame", "UF_Construct_PlayerFrame")
ElvUI_EltreumUI:SecureHook(UF, "Update_PlayerFrame", "PlayerUFEffects")

--add effects to target
function ElvUI_EltreumUI:TargetUFEffects()
	if E.private.unitframe.enable then
		if not E.private.ElvUI_EltreumUI or not E.private.ElvUI_EltreumUI.install_version then return end
		local db = E.db.ElvUI_EltreumUI
		if not db or not db.unitframes or not db.unitframes.models or not db.unitframes.UFmodifications then return end
		local modelsDB = db.unitframes.models
		if modelsDB.unitframe or modelsDB.powerbar or modelsDB.castbar then
			RegisterModelUpdaterEvents()
		end

		local targetbar = _G["ElvUF_Target"]
		if not targetbar then return end
		local targetAlpha = targetbar:GetAlpha() or 1
		if not ElvUI_EltreumUI:IsThisASafeSecret(targetAlpha, true) then targetAlpha = 1 end
		if modelsDB.unitframe then
			targeteffect = targeteffect or CreateFrame("PlayerModel", "EltruismTargetEffect")
			if not targetbar.EltruismModelAlphaHooked then
				hooksecurefunc(targetbar, "SetAlpha", function(_, alpha)
					if not ElvUI_EltreumUI:IsThisASafeSecret(alpha, true) then alpha = 1 end
					local baseAlpha = (E.db.ElvUI_EltreumUI.unitframes.lightmode and E.db.ElvUI_EltreumUI.unitframes.models.ufalpha) or E.db.ElvUI_EltreumUI.unitframes.models.ufalphadark or 1
					if targeteffect then targeteffect:SetAlpha(alpha * baseAlpha) end
					if powerbareffecttarget then powerbareffecttarget:SetAlpha(alpha * (E.Modern and 0.4 or 0.8)) end
					if castbareffecttarget then castbareffecttarget:SetAlpha(alpha) end
				end)
				targetbar.EltruismModelAlphaHooked = true
			end
			local mType, mID = ResolveUnitEffectModel("target", modelsDB, classModels)
			if mType then
				SetCachedModel(targeteffect, mType, mID)
			end
			ApplyHealthEffectLayout(targeteffect, targetbar, db, modelsDB, targetAlpha)
			--targeteffect:AddMaskTexture(targetbar.Health:GetStatusBarTexture())
		end

		if modelsDB.powerbar then
			local targetpowerbar = _G["ElvUF_Target_PowerBar"]
			if not targetpowerbar then return end
			powerbareffecttarget = powerbareffecttarget or CreateFrame("PlayerModel", "EltruismTargetPowerBarEffect")
			ApplyPowerBarEffectSettings(powerbareffecttarget, targetpowerbar, modelsDB, E.Modern and 0.4 or 0.8, targetAlpha, 0.585)
		end
	end
end

function ElvUI_EltreumUI:UF_Construct_TargetFrame(_, frame)
	frame = frame or _G["ElvUF_Target"]
	ElvUI_EltreumUI:TargetUFEffects()
	if not E.Modern and frame and ElvUI_EltreumUI.AuraBarTexture then
		ElvUI_EltreumUI:AuraBarTexture(frame)
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Construct_TargetFrame", "UF_Construct_TargetFrame")
ElvUI_EltreumUI:SecureHook(UF, "Update_TargetFrame", "TargetUFEffects")

--add effects to target of target
function ElvUI_EltreumUI:TargetTargetUFEffects()
	if E.private.unitframe.enable then
		if not E.private.ElvUI_EltreumUI or not E.private.ElvUI_EltreumUI.install_version then return end
		local db = E.db.ElvUI_EltreumUI
		if not db or not db.unitframes or not db.unitframes.models or not db.unitframes.UFmodifications then return end
		local modelsDB = db.unitframes.models
		if modelsDB.unitframe or modelsDB.powerbar or modelsDB.castbar then
			RegisterModelUpdaterEvents()
		end

		local targettargetbar = _G["ElvUF_TargetTarget"]
		if not targettargetbar then return end
		local targettargetAlpha = targettargetbar:GetAlpha() or 1
		if not ElvUI_EltreumUI:IsThisASafeSecret(targettargetAlpha, true) then targettargetAlpha = 1 end
		if modelsDB.unitframe then
			targettargeteffect = targettargeteffect or CreateFrame("PlayerModel", "EltruismTargetTargetEffect")
			if not targettargetbar.EltruismModelAlphaHooked then
				hooksecurefunc(targettargetbar, "SetAlpha", function(_, alpha)
					if not ElvUI_EltreumUI:IsThisASafeSecret(alpha, true) then alpha = 1 end
					local baseAlpha = (E.db.ElvUI_EltreumUI.unitframes.lightmode and E.db.ElvUI_EltreumUI.unitframes.models.ufalpha) or E.db.ElvUI_EltreumUI.unitframes.models.ufalphadark or 1
					if targettargeteffect then targettargeteffect:SetAlpha(alpha * baseAlpha) end
					if powerbareffecttargettarget then powerbareffecttargettarget:SetAlpha(alpha * (E.Modern and 0.4 or 0.8)) end
				end)
				targettargetbar.EltruismModelAlphaHooked = true
			end
			local mType, mID = ResolveUnitEffectModel("targettarget", modelsDB, classModels)
			if mType then
				SetCachedModel(targettargeteffect, mType, mID)
			end
			ApplyHealthEffectLayout(targettargeteffect, targettargetbar, db, modelsDB, targettargetAlpha)
		end

		if modelsDB.powerbar then
			local targettargetpowerbar = _G["ElvUF_TargetTarget_PowerBar"]
			if not targettargetpowerbar then return end
			powerbareffecttargettarget = powerbareffecttargettarget or CreateFrame("PlayerModel", "EltruismTargetTargetPowerBarEffect")
			ApplyPowerBarEffectSettings(powerbareffecttargettarget, targettargetpowerbar, modelsDB, E.Modern and 0.4 or 0.8, targettargetAlpha, 0.585)
		end
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Construct_TargetTargetFrame", "TargetTargetUFEffects")
ElvUI_EltreumUI:SecureHook(UF, "Update_TargetTargetFrame", "TargetTargetUFEffects")

--add effects to focus
function ElvUI_EltreumUI:FocusUFEffects()
	if E.private.unitframe.enable then
		if not E.private.ElvUI_EltreumUI or not E.private.ElvUI_EltreumUI.install_version then return end
		local db = E.db.ElvUI_EltreumUI
		if not db or not db.unitframes or not db.unitframes.models or not db.unitframes.UFmodifications or E.Classic then return end
		local modelsDB = db.unitframes.models
		if modelsDB.unitframe or modelsDB.powerbar or modelsDB.castbar then
			RegisterModelUpdaterEvents()
		end

		local focusbar = _G["ElvUF_Focus"]
		if not focusbar then return end
		local focusAlpha = focusbar and focusbar:GetAlpha() or 1
		if not ElvUI_EltreumUI:IsThisASafeSecret(focusAlpha, true) then focusAlpha = 1 end
		if modelsDB.unitframe then
			focuseffect = focuseffect or CreateFrame("PlayerModel", "EltruismFocusEffect")
			if not focusbar.EltruismModelAlphaHooked then
				hooksecurefunc(focusbar, "SetAlpha", function(_, alpha)
					if not ElvUI_EltreumUI:IsThisASafeSecret(alpha, true) then alpha = 1 end
					local baseAlpha = (E.db.ElvUI_EltreumUI.unitframes.lightmode and E.db.ElvUI_EltreumUI.unitframes.models.ufalpha) or E.db.ElvUI_EltreumUI.unitframes.models.ufalphadark or 1
					if focuseffect then focuseffect:SetAlpha(alpha * baseAlpha) end
					if powerbareffectfocus then powerbareffectfocus:SetAlpha(alpha * (E.Modern and 0.4 or 0.8)) end
				end)
				focusbar.EltruismModelAlphaHooked = true
			end
			local mType, mID = ResolveUnitEffectModel("focus", modelsDB, classModels)
			if mType then
				SetCachedModel(focuseffect, mType, mID)
			end
			ApplyHealthEffectLayout(focuseffect, focusbar, db, modelsDB, focusAlpha)
		end

		if modelsDB.powerbar then
			local focuspowerbar = _G["ElvUF_Focus_PowerBar"]
			if focuspowerbar then
				powerbareffectfocus = powerbareffectfocus or CreateFrame("PlayerModel", "EltruismFocusPowerBarEffect")
				ApplyPowerBarEffectSettings(powerbareffectfocus, focuspowerbar, modelsDB, E.Modern and 0.4 or 0.8, focusAlpha, 0.585)
			end
		end
	end
end
if E.Modern or E.Mists or E.TBC or E.Wrath then
	ElvUI_EltreumUI:SecureHook(UF, "Construct_FocusFrame", "FocusUFEffects")
	ElvUI_EltreumUI:SecureHook(UF, "Update_FocusFrame", "FocusUFEffects")
end

--add effects to pet
function ElvUI_EltreumUI:PetUFEffects()
	if E.private.unitframe.enable then
		if not E.private.ElvUI_EltreumUI or not E.private.ElvUI_EltreumUI.install_version then return end
		local db = E.db.ElvUI_EltreumUI
		if not db or not db.unitframes or not db.unitframes.models or not db.unitframes.UFmodifications then return end
		local modelsDB = db.unitframes.models
		if modelsDB.unitframe or modelsDB.powerbar or modelsDB.castbar then
			RegisterModelUpdaterEvents()
		end

		local petbar = _G["ElvUF_Pet"]
		if not petbar then return end
		local petAlpha = petbar and petbar:GetAlpha() or 1
		if not ElvUI_EltreumUI:IsThisASafeSecret(petAlpha, true) then petAlpha = 1 end
		if modelsDB.unitframe then
			peteffect = peteffect or CreateFrame("PlayerModel", "EltruismPetEffect")
			if not petbar.EltruismModelAlphaHooked then
				hooksecurefunc(petbar, "SetAlpha", function(_, alpha)
					if not ElvUI_EltreumUI:IsThisASafeSecret(alpha, true) then alpha = 1 end
					local baseAlpha = (E.db.ElvUI_EltreumUI.unitframes.lightmode and E.db.ElvUI_EltreumUI.unitframes.models.ufalpha) or E.db.ElvUI_EltreumUI.unitframes.models.ufalphadark or 1
					if peteffect then peteffect:SetAlpha(alpha * baseAlpha) end
					if powerbareffectpet then powerbareffectpet:SetAlpha(alpha * (E.Modern and 0.8 or 0.6)) end
				end)
				petbar.EltruismModelAlphaHooked = true
			end
			if modelsDB.modeltype == "CLASS" then
				local reactionpet = UnitReaction("pet", "player")
				if reactionpet then
					if reactionpet >= 5 then
						SetCachedModel(peteffect, "CLASS", classModels["NPCFRIENDLY"])
					elseif reactionpet == 4 then
						SetCachedModel(peteffect, "CLASS", classModels["NPCNEUTRAL"])
					elseif reactionpet == 3 then
						SetCachedModel(peteffect, "CLASS", classModels["NPCUNFRIENDLY"])
					elseif reactionpet == 2 or reactionpet == 1 then
						SetCachedModel(peteffect, "CLASS", classModels["NPCHOSTILE"])
					end
				end
			elseif modelsDB.modeltype == "CUSTOM" then
				SetCachedModel(peteffect, "CUSTOM", E.Modern and modelsDB.custommodel or modelsDB.custommodelclassic)
			end

			ApplyHealthEffectLayout(peteffect, petbar, db, modelsDB, petAlpha)
		end
		if modelsDB.powerbar then
			local petpowerbar = _G["ElvUF_Pet_PowerBar"]
			if petpowerbar then
				powerbareffectpet = powerbareffectpet or CreateFrame("PlayerModel", "EltruismPetPowerBarEffect")
				ApplyPowerBarEffectSettings(powerbareffectpet, petpowerbar, modelsDB, E.Modern and 0.8 or 0.6, petAlpha, 0.585)
			end
		end
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Construct_PetFrame", "PetUFEffects")
ElvUI_EltreumUI:SecureHook(UF, "Update_PetFrame", "PetUFEffects")

--castbar model effect
local castbar
local targetcastbar

--add effect to castbar
function ElvUI_EltreumUI:CastbarEffects()
	if E.private.unitframe.enable then
		if not E.private.ElvUI_EltreumUI or not E.private.ElvUI_EltreumUI.install_version then return end
		local db = E.db.ElvUI_EltreumUI
		if not db or not db.unitframes or not db.unitframes.models or not db.unitframes.UFmodifications then return end
		local modelsDB = db.unitframes.models

		if modelsDB.castbar then
			RegisterModelUpdaterEvents()
			castbareffectplayer = castbareffectplayer or CreateFrame("PlayerModel", "EltruismPlayerCastBarEffect")
			castbareffecttarget = castbareffecttarget or CreateFrame("PlayerModel", "EltruismTargetCastBarEffect")
			castbar = _G["ElvUF_Player_CastBar"]
			targetcastbar = _G["ElvUF_Target_CastBar"]

			if modelsDB.modeltypecast == "DEFAULT" then
				local castModelID = E.Modern and 165821 or "spells/corruption_impactdot_med_base.m2"
				if castbareffectplayer.EltruismModelType ~= "DEFAULT" or castbareffectplayer.EltruismModelID ~= castModelID then
					castbareffectplayer.EltruismModelType = "DEFAULT"
					castbareffectplayer.EltruismModelID = castModelID
					castbareffectplayer:SetModel(castModelID)
					castbareffectplayer:SetPosition(0, -0.85, 1.65)
					castbareffectplayer:SetFacing(rad(180))
				end
				if castbareffecttarget.EltruismModelType ~= "DEFAULT" or castbareffecttarget.EltruismModelID ~= castModelID then
					castbareffecttarget.EltruismModelType = "DEFAULT"
					castbareffecttarget.EltruismModelID = castModelID
					castbareffecttarget:SetModel(castModelID)
					castbareffecttarget:SetPosition(0, -0.85, 1.65)
					castbareffecttarget:SetFacing(rad(180))
				end
			elseif modelsDB.modeltypecast == "CUSTOM" then
				local castModelID = E.Modern and modelsDB.custommodelcast or modelsDB.custommodelclassiccast
				SetCachedModel(castbareffectplayer, "CUSTOM", castModelID)
				SetCachedModel(castbareffecttarget, "CUSTOM", castModelID)
			end

			if castbar then
				castbareffectplayer:SetAlpha(1)
				local level = castbar:GetFrameLevel()
				local tex = castbar:GetStatusBarTexture()
				if castbareffectplayer.EltruismParent ~= castbar then
					castbareffectplayer:SetParent(castbar)
					castbareffectplayer.EltruismParent = castbar
					castbareffectplayer.EltruismLevel = nil
				end
				if castbareffectplayer.EltruismLevel ~= level then
					castbareffectplayer:SetFrameLevel(level)
					castbareffectplayer.EltruismLevel = level
				end
				if castbareffectplayer.EltruismAnchor ~= tex then
					castbareffectplayer:SetInside(tex, 0, 0)
					castbareffectplayer.EltruismAnchor = tex
				end
				if not castbar.EltruismModelShowHook then
					castbar.EltruismModelShowHook = true
					castbar:HookScript("OnShow", function()
						if castbareffectplayer then
							castbareffectplayer.EltruismModelID = nil
							ElvUI_EltreumUI:CastbarEffects()
						end
					end)
				end
			end

			if targetcastbar then
				castbareffecttarget:SetAlpha(1)
				local level = targetcastbar:GetFrameLevel()
				local tex = targetcastbar:GetStatusBarTexture()
				if castbareffecttarget.EltruismParent ~= targetcastbar then
					castbareffecttarget:SetParent(targetcastbar)
					castbareffecttarget.EltruismParent = targetcastbar
					castbareffecttarget.EltruismLevel = nil
				end
				if castbareffecttarget.EltruismLevel ~= level then
					castbareffecttarget:SetFrameLevel(level)
					castbareffecttarget.EltruismLevel = level
				end
				if castbareffecttarget.EltruismAnchor ~= tex then
					castbareffecttarget:SetInside(tex, 0, 0)
					castbareffecttarget.EltruismAnchor = tex
				end
				if not targetcastbar.EltruismModelShowHook then
					targetcastbar.EltruismModelShowHook = true
					targetcastbar:HookScript("OnShow", function()
						if castbareffecttarget then
							castbareffecttarget.EltruismModelID = nil
							ElvUI_EltreumUI:CastbarEffects()
						end
					end)
				end
			end
		end
	end
end

local function ResetModelEffectCache(effect)
	if effect then
		effect.EltruismModelID = nil
	end
end

modelupdater:SetScript("OnEvent", function(_, event)
	local uf = E.db.ElvUI_EltreumUI.unitframes
	if not uf.UFmodifications then return end
	local modelsDB = uf.models
	if not (modelsDB.unitframe or modelsDB.powerbar or modelsDB.castbar) then return end

	if event == "UNIT_TARGET" then
		ElvUI_EltreumUI:TargetTargetUFEffects()
	elseif event == "PLAYER_FOCUS_CHANGED" then
		ElvUI_EltreumUI:FocusUFEffects()
	elseif event == "UNIT_PET" then
		if not E.Modern or (_G["ElvUF_Pet"] and _G["ElvUF_Pet"]:GetAlpha() ~= 0) then
			ElvUI_EltreumUI:PetUFEffects()
		end
	elseif event == "PLAYER_ENTERING_WORLD" or event == "PLAYER_FLAGS_CHANGED" or event == "CINEMATIC_STOP" or (E.Modern and event == "PLAYER_REGEN_DISABLED") then
		ResetModelEffectCache(targettargeteffect)
		ResetModelEffectCache(powerbareffecttargettarget)
		ResetModelEffectCache(focuseffect)
		ResetModelEffectCache(powerbareffectfocus)
		ResetModelEffectCache(playereffect)
		ResetModelEffectCache(powerbareffectplayer)
		ResetModelEffectCache(targeteffect)
		ResetModelEffectCache(powerbareffecttarget)
		ResetModelEffectCache(peteffect)
		ResetModelEffectCache(powerbareffectpet)
		ResetModelEffectCache(castbareffectplayer)
		ResetModelEffectCache(castbareffecttarget)
		ElvUI_EltreumUI:TargetTargetUFEffects()
		ElvUI_EltreumUI:FocusUFEffects()
		if E.Modern then --forever seems to have the bug too, but it always returns isvisible true and alpha 1 for power bar
			if _G["ElvUF_Player"] and _G["ElvUF_Player"]:GetAlpha() ~= 0 then
				ElvUI_EltreumUI:PlayerUFEffects()
			end
			ElvUI_EltreumUI:TargetUFEffects()
			if _G["ElvUF_Pet"] and _G["ElvUF_Pet"]:GetAlpha() ~= 0 then
				ElvUI_EltreumUI:PetUFEffects()
			end
		else
			ElvUI_EltreumUI:PlayerUFEffects()
			ElvUI_EltreumUI:TargetUFEffects()
			ElvUI_EltreumUI:PetUFEffects()
		end
		ElvUI_EltreumUI:CastbarEffects()
	end
end)
