local E = unpack(ElvUI)
local UF = E:GetModule('UnitFrames')
local _G = _G
local UnitExists = _G.UnitExists
local UnitClass = _G.UnitClass
local UnitReaction = _G.UnitReaction
local UnitIsPlayer = _G.UnitIsPlayer
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local hooksecurefunc = _G.hooksecurefunc
local cachedTexPaths = {}

local function GetCachedStatusbar(name)
	if not name then return end
	local path = cachedTexPaths[name]
	if not path then
		path = E.LSM:Fetch("statusbar", name)
		cachedTexPaths[name] = path
	end
	return path
end

local function ApplyCastbarBarTextures(castbar, ufCustom, gm)
	local textureVersion = ElvUI_EltreumUI.EltruismTextureVersion or 0
	if castbar.EltruismCastbarTexVer == textureVersion then return end
	if ufCustom.enable then
		castbar:SetStatusBarTexture(GetCachedStatusbar(ufCustom.castbartexture))
	elseif gm.enable then
		if gm.useUFtexture then
			castbar:SetStatusBarTexture(GetCachedStatusbar(E.db.unitframe.statusbar))
		else
			castbar:SetStatusBarTexture(GetCachedStatusbar(gm.texture))
		end
	end
	if castbar.bg and ufCustom.backdroptexture and not ufCustom.backdrophidden then
		castbar.bg:SetTexture(GetCachedStatusbar(ufCustom.backdroptexture))
	end
	castbar.EltruismCastbarTexVer = textureVersion
end

--elvui castbar texture/gradient
function ElvUI_EltreumUI:CastBarTextureGradient(castbar, unit)
	if ElvUI_EltreumUI:EncounterCheck() then return end
	if not E.private.unitframe.enable then return end
	if not E.db.ElvUI_EltreumUI.unitframes.UFmodifications then return end

	if not castbar or not castbar.GetStatusBarTexture then
		castbar = _G["ElvUF_Player_CastBar"]
		unit = "player"
	end
	unit = unit or (castbar and castbar.__owner and castbar.__owner.unit)
	if not unit or not UnitExists(unit) then return end

	local parent = castbar.__owner or castbar:GetParent()
	local db = parent and parent.db and parent.db.castbar
	local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
	local ufCustom = E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture

	local ufDB = E.db.ElvUI_EltreumUI.unitframes
	local sparkDB = ufDB.sparkcustomcolor
	if sparkDB.enable and castbar.Spark_ then
		local isReverse = db and db.reverse
		local isEmpowering = castbar.empowering and true or false
		local sparkTexName = sparkDB.texture
		local sparkW = sparkDB.width
		if castbar.EltruismSparkTex ~= sparkTexName or castbar.EltruismSparkRev ~= isReverse then
			castbar.Spark_:SetTexture(GetCachedStatusbar(sparkTexName))
			if sparkTexName == 'Eltreum-Fade' and not isReverse then
				castbar.Spark_:SetTexCoord(1, 0, 0, 1)
			else
				castbar.Spark_:SetTexCoord(0, 1, 0, 1)
			end
			castbar.EltruismSparkTex = sparkTexName
			castbar.EltruismSparkRev = isReverse
		end
		if castbar.EltruismSparkEmpower ~= isEmpowering then
			castbar.EltruismSparkEmpower = isEmpowering
			if isEmpowering then
				castbar.Spark_:SetBlendMode('ADD')
				castbar.Spark_:SetVertexColor(sparkDB.empoweringr, sparkDB.empoweringg, sparkDB.empoweringb, 1)
			else
				castbar.Spark_:SetBlendMode('BLEND')
				castbar.Spark_:SetVertexColor(sparkDB.r, sparkDB.g, sparkDB.b, 1)
			end
		end
		if castbar.EltruismSparkW ~= sparkW then
			castbar.Spark_:SetWidth(sparkW)
			castbar.EltruismSparkW = sparkW
		end
	end

	local textureVersion = ElvUI_EltreumUI.EltruismTextureVersion or 0
	if castbar.SafeZone and castbar.EltruismSafeZoneVer ~= textureVersion then
		castbar.SafeZone:SetTexture(GetCachedStatusbar(E.db.unitframe.statusbar))
		castbar.EltruismSafeZoneVer = textureVersion
	end

	ApplyCastbarBarTextures(castbar, ufCustom, gm)

	local isHidden = ufCustom.backdrophidden
	local backdropAlpha = isHidden and 0 or (ufCustom.backdropalpha or 1)
	if not isHidden then
		if E.db.unitframe.colors.customcastbarbackdrop then
			local cb = E.db.unitframe.colors.castbar_backdrop
			local a = (ufCustom.backdropalpha and ufCustom.backdropalpha < 1) and ufCustom.backdropalpha or cb.a
			if castbar.bg then castbar.bg:SetVertexColor(cb.r, cb.g, cb.b, a) end
		elseif E.db.unitframe.colors.transparentCastbar then
			if castbar.bg then castbar.bg:SetVertexColor(0, 0, 0, backdropAlpha) end
		end
	end
	if ElvUI_EltreumUI.ApplyBackdropAlphas then
		ElvUI_EltreumUI.ApplyBackdropAlphas(E.db.ElvUI_EltreumUI.unitframes, castbar.bg, castbar.backdrop, nil, E.db.unitframe.colors.transparentCastbar, nil, false, castbar)
	end

	if gm.enable then
		local tex = castbar:GetStatusBarTexture()
		if not tex then return end

		local orientation = gm.orientation or "HORIZONTAL"
		local isReverse = db and db.reverse
		local isCustom = gm.customcolor or gm.npcustomcolor
		local notInterruptible = E:NotSecretValue(castbar.notInterruptible) and castbar.notInterruptible
		local c1, c2

		if notInterruptible then
			if gm.enablecastbarnoninterruptible then
				c1, c2 = ElvUI_EltreumUI:GetCastbarGradient(isCustom and "noninterruptible_custom" or "noninterruptible_default", isReverse)
			end
		else
			if not gm.enablecastbar then return end
			local isPlayer = (unit == "player") or UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit))
			if isPlayer then
				if isCustom and not gm.classcolorcastbar then
					c1, c2 = ElvUI_EltreumUI:GetCastbarGradient("castbar_custom", isReverse)
				elseif gm.classcolorcastbar then
					local _, unitclass = UnitClass(unit)
					if not E:NotSecretValue(unitclass) or not unitclass then
						unitclass = E.myclass
					end
					c1, c2 = ElvUI_EltreumUI:GetHealthGradient(unitclass, isReverse, isCustom)
				else
					c1, c2 = ElvUI_EltreumUI:GetCastbarGradient(isCustom and "interruptible_custom" or "interruptible_default", isReverse)
				end
			else
				if gm.castbarreactioninterruptable  then
					local reaction = UnitReaction(unit, "player")
					local reactionKey = "NPCNEUTRAL"
					if reaction then
						if reaction >= 5 then
							reactionKey = "NPCFRIENDLY"
						elseif reaction == 3 then
							reactionKey = "NPCUNFRIENDLY"
						elseif reaction <= 2 then
							reactionKey = "NPCHOSTILE"
						end
					end
					c1, c2 = ElvUI_EltreumUI:GetHealthGradient(reactionKey, isReverse, isCustom)
				else
					c1, c2 = ElvUI_EltreumUI:GetCastbarGradient(isCustom and "interruptible_custom" or "interruptible_default", isReverse)
				end
			end
		end
		if c1 and c2 then
			tex:SetGradient(orientation, c1, c2)
		end
	end
end

function ElvUI_EltreumUI:UF_Construct_Castbar(_, frame)
	if frame and frame.Castbar and ElvUI_EltreumUI.CastBarTextureGradient then
		ElvUI_EltreumUI:CastBarTextureGradient(frame.Castbar, frame.unit)
	end
	if ElvUI_EltreumUI.CastbarEffects then
		ElvUI_EltreumUI:CastbarEffects()
	end
end

function ElvUI_EltreumUI:UF_PostCastStart(castbar, unit)
	if ElvUI_EltreumUI.CastBarTextureGradient then
		ElvUI_EltreumUI:CastBarTextureGradient(castbar, unit)
	end
end
ElvUI_EltreumUI:SecureHook(UF, 'Construct_Castbar', 'UF_Construct_Castbar')
ElvUI_EltreumUI:SecureHook(UF, 'PostCastStart', 'UF_PostCastStart')
ElvUI_EltreumUI:SecureHook(UF, 'PostCastInterruptible', 'CastBarTextureGradient')

--color when interrupted/failed
function ElvUI_EltreumUI:CastBarTextureGradientFail(castbar)
	if ElvUI_EltreumUI:EncounterCheck() then return end
	if not castbar or not castbar.GetStatusBarTexture then return end

	local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
	if not E.db.ElvUI_EltreumUI.unitframes.UFmodifications then return end
	local ufCustom = E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture

	ApplyCastbarBarTextures(castbar, ufCustom, gm)

	local isHidden = ufCustom.backdrophidden
	local backdropAlpha = isHidden and 0 or (ufCustom.backdropalpha or 1)
	if not isHidden then
		if E.db.unitframe.colors.customcastbarbackdrop then
			local cb = E.db.unitframe.colors.castbar_backdrop
			local a = (ufCustom.backdropalpha and ufCustom.backdropalpha < 1) and ufCustom.backdropalpha or cb.a
			if castbar.bg then castbar.bg:SetVertexColor(cb.r, cb.g, cb.b, a) end
		elseif E.db.unitframe.colors.transparentCastbar then
			if castbar.bg then castbar.bg:SetVertexColor(0, 0, 0, backdropAlpha) end
		end
	end
	if ElvUI_EltreumUI.ApplyBackdropAlphas then
		ElvUI_EltreumUI.ApplyBackdropAlphas(E.db.ElvUI_EltreumUI.unitframes, castbar.bg, castbar.backdrop, nil, E.db.unitframe.colors.transparentCastbar, nil, false, castbar)
	end

	if gm.enable and gm.enablecastbarinterrupted then
		local tex = castbar:GetStatusBarTexture()
		if not tex then return end

		local parent = castbar.__owner or castbar:GetParent()
		local db = parent and parent.db and parent.db.castbar
		local isReverse = db and db.reverse

		local isCustom = gm.customcolor or gm.npcustomcolor
		local c1, c2 = ElvUI_EltreumUI:GetCastbarGradient(isCustom and "interrupted_custom" or "interrupted_default", isReverse)
		if c1 and c2 then
			tex:SetGradient(gm.orientation or "HORIZONTAL", c1, c2)
		end
	end
end
ElvUI_EltreumUI:SecureHook(UF, 'PostCastFail', 'CastBarTextureGradientFail')
ElvUI_EltreumUI:SecureHook(UF, 'PostCastInterrupted', 'CastBarTextureGradientFail')

function ElvUI_EltreumUI:UF_Configure_Castbar(arg1, arg2)
	local targetFrame = (arg1 and arg1.Castbar and arg1) or (arg2 and arg2.Castbar and arg2)
	if not targetFrame or not targetFrame.Castbar then return end
	local castbar = targetFrame.Castbar
	if ElvUI_EltreumUI.CastBarTextureGradient then
		ElvUI_EltreumUI:CastBarTextureGradient(castbar, targetFrame.unit)
	end
	if not (E.Modern and castbar.Shield) then return end
	local ufDB = E.db.ElvUI_EltreumUI.unitframes
	local gm = ufDB and ufDB.gradientmode
	if not (ufDB and ufDB.UFmodifications and gm and gm.enable and gm.enablecastbarnoninterruptible) then
		if castbar.ShieldGradientOverlay then
			castbar.ShieldGradientOverlay:Hide()
		end
		return
	end

	local ufCustom = ufDB.ufcustomtexture
	local texKey
	if ufCustom and ufCustom.enable then
		texKey = ufCustom.castbartexture
	elseif gm.useUFtexture then
		texKey = E.db.unitframe.statusbar
	else
		texKey = gm.texture
	end
	if castbar.Shield.EltruismTexKey ~= texKey then
		castbar.Shield.EltruismTexKey = texKey
		castbar.Shield:SetTexture(GetCachedStatusbar(texKey))
	end

	local orientation = gm.orientation or "HORIZONTAL"
	local isCustom = gm.customcolor or gm.npcustomcolor
	local isReverse = false
	if castbar.GetReverseFill then
		isReverse = castbar:GetReverseFill()
	end
	if not isReverse and targetFrame.db and targetFrame.db.castbar then
		isReverse = targetFrame.db.castbar.reverse
	end
	if not isReverse and castbar.reverse then
		isReverse = true
	end

	local sc1, sc2 = ElvUI_EltreumUI:GetCastbarGradient(isCustom and "noninterruptible_custom" or "noninterruptible_default")
	if not (sc1 and sc2) then return end

	if not castbar.ShieldGradientOverlay then
		castbar.ShieldGradientOverlay = castbar:CreateTexture(nil, 'OVERLAY', nil, 3)
	end
	castbar.ShieldGradientOverlay:Show()
	castbar.ShieldGradientOverlay:ClearAllPoints()
	castbar.ShieldGradientOverlay:SetAllPoints(castbar.Shield)

	if orientation == "VERTICAL" then
		castbar.ShieldGradientOverlay:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Statusbar\\EltreumFade2.tga")
		if isReverse then
			castbar.ShieldGradientOverlay:SetTexCoord(0, 1, 1, 0)
		else
			castbar.ShieldGradientOverlay:SetTexCoord(1, 0, 0, 1)
		end
	else
		castbar.ShieldGradientOverlay:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Statusbar\\EltreumFade.tga")
		if isReverse then
			castbar.ShieldGradientOverlay:SetTexCoord(0, 1, 0, 1)
		else
			castbar.ShieldGradientOverlay:SetTexCoord(1, 0, 0, 1)
		end
	end

	castbar.Shield:SetVertexColor(sc2.r, sc2.g, sc2.b, 1)
	castbar.ShieldGradientOverlay:SetVertexColor(sc1.r, sc1.g, sc1.b, 1)

	castbar.Shield.alphaValue = 1
	castbar.Shield:SetAlpha(0)
	castbar.ShieldGradientOverlay:SetAlpha(0)

	if not castbar.Shield.EltruismHooked then
		castbar.Shield.EltruismHooked = true
		hooksecurefunc(castbar.Shield, "SetAlphaFromBoolean", ElvUI_EltreumUI.OnShieldSetAlphaFromBoolean)
	end
end
function ElvUI_EltreumUI.OnShieldSetAlphaFromBoolean(shield, val, aTrue, aFalse)
	local cb = shield:GetParent()
	if cb and cb.ShieldGradientOverlay then
		local gm = E.db.ElvUI_EltreumUI.unitframes.gradientmode
		if cb.__owner and cb.__owner.isNameplate then
			if gm.npenable then
				cb.ShieldGradientOverlay:SetAlphaFromBoolean(val, aTrue or 1, aFalse or 0)
			else
				cb.ShieldGradientOverlay:SetAlpha(0)
			end
		elseif gm.enable and gm.enablecastbarnoninterruptible then
			cb.ShieldGradientOverlay:SetAlphaFromBoolean(val, aTrue or 1, aFalse or 0)
		else
			cb.ShieldGradientOverlay:SetAlpha(0)
		end
	end
end
ElvUI_EltreumUI:SecureHook(UF, "Configure_Castbar", "UF_Configure_Castbar")

