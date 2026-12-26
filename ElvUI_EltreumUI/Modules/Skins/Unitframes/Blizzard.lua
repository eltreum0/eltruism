local E = unpack(ElvUI)
local _G = _G
local UnitClass = _G.UnitClass
local UnitGroupRolesAssigned = _G.UnitGroupRolesAssigned
local UnitInVehicle = _G.UnitInVehicle
local strfind = _G.string.find

function ElvUI_EltreumUI:BlizzardTexturesGradientFrame(frame, onlyHealthColor, onlyRoleIcon)
	if not frame or frame:IsForbidden() or not frame.displayedUnit or not frame.healthBar then return end
	local ufDB = E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.unitframes
	if not ufDB or not ufDB.UFmodifications or not ufDB.blizzardraidframes then return end

	local isRaidOrParty = frame.EltruismIsCompactRaid
	if isRaidOrParty == nil then
		local name = frame:GetName()
		isRaidOrParty = name and (strfind(name, "^CompactRaid") or strfind(name, "^CompactPartyFrameMember")) or false
		frame.EltruismIsCompactRaid = isRaidOrParty
	end
	if not isRaidOrParty then return end
	if strfind(frame.displayedUnit, "nameplate", 1, true) then return end

	local texVersion = ElvUI_EltreumUI.EltruismTextureVersion or 0

	if onlyRoleIcon then
		if frame.roleIcon then
			local role = UnitGroupRolesAssigned(frame.displayedUnit)
			if role and E:NotSecretValue(role) and role ~= "NONE" and not (UnitInVehicle and UnitInVehicle(frame.displayedUnit)) then
				local tex = ElvUI_EltreumUI:GetRoleIcon(role)
				if tex then
					frame.roleIcon:SetTexCoord(0, 1, 0, 1)
					frame.roleIcon:SetTexture(tex)
				end
			end
		end
		return
	end

	local _, unitclass = UnitClass(frame.displayedUnit)
	if not unitclass or not E:NotSecretValue(unitclass) then
		return
	end

	local gradientDB = ufDB.gradientmode
	local customTexDB = ufDB.ufcustomtexture
	local needsFullRefresh = (frame.EltruismTexVersion ~= texVersion) or (frame.EltruismClass ~= unitclass) or not onlyHealthColor

	if needsFullRefresh then
		--textures
		local bgAlpha = E.db.general.backdropfadecolor.a
		if frame.background and (frame.EltruismBgAlpha ~= bgAlpha or frame.EltruismTexVersion ~= texVersion) then
			frame.background:SetColorTexture(0, 0, 0, bgAlpha)
			frame.EltruismBgAlpha = bgAlpha
		end

		if frame.EltruismTexVersion ~= texVersion or frame.EltruismClass ~= unitclass then
			local statusTex = frame.healthBar:GetStatusBarTexture()
			if customTexDB.enable then
				if not customTexDB.noclasstexture then
					statusTex:SetTexture(ElvUI_EltreumUI:UnitframeClassTextureCustom(unitclass))
				else
					statusTex:SetTexture(ElvUI_EltreumUI:UnitframeClassTexture(unitclass))
				end
			elseif gradientDB.enable and gradientDB.enablegroupunits then
				if not gradientDB.useUFtexture then
					statusTex:SetTexture(E.LSM:Fetch("statusbar", gradientDB.texture))
				end
			else
				statusTex:SetTexture(E.LSM:Fetch("statusbar", E.db.unitframe.statusbar))
			end
		end

		--shadows
		if E.db.ElvUI_EltreumUI.skins.shadow.enable then
			if E.db.ElvUI_EltreumUI.skins.shadow.raid and not (E.db.ElvUI_EltreumUI.borders.borders and E.db.ElvUI_EltreumUI.borders.raidborders) then
				if not frame.healthBar.shadow then
					ElvUI_EltreumUI:CreateFastShadow(frame.healthBar)
				end
			end
		end

		--font
		local fontName = E.db.general.font
		local fontStyle = E.db.general.fontStyle
		if frame.name and (frame.EltruismFontName ~= fontName or frame.EltruismFontStyle ~= fontStyle or frame.EltruismTexVersion ~= texVersion) then
			frame.name:SetFont(E.LSM:Fetch("font", fontName), 10, ElvUI_EltreumUI:FontFlag(fontStyle))
			frame.EltruismFontName = fontName
			frame.EltruismFontStyle = fontStyle
		end

		--role icons
		if frame.roleIcon then
			local role = UnitGroupRolesAssigned(frame.displayedUnit)
			if role and E:NotSecretValue(role) and role ~= "NONE" and not (UnitInVehicle and UnitInVehicle(frame.displayedUnit)) then
				local tex = ElvUI_EltreumUI:GetRoleIcon(role)
				if tex then
					frame.roleIcon:SetTexCoord(0, 1, 0, 1)
					frame.roleIcon:SetTexture(tex)
				end
			end
		end

		frame.EltruismTexVersion = texVersion
		frame.EltruismClass = unitclass
	end

	--gradient
	if gradientDB.enable and gradientDB.enablegroupunits then
		local statusTex = frame.healthBar:GetStatusBarTexture()
		if gradientDB.customcolor then
			statusTex:SetGradient(gradientDB.orientation, ElvUI_EltreumUI:GradientColorsCustom(unitclass, false, false))
		else
			statusTex:SetGradient(gradientDB.orientation, ElvUI_EltreumUI:GradientColors(unitclass, false, false))
		end
	end
end

local function BlizzardTexturesGradientHealthColor(frame)
	ElvUI_EltreumUI:BlizzardTexturesGradientFrame(frame, true, false)
end

local function BlizzardTexturesGradientAll(frame)
	ElvUI_EltreumUI:BlizzardTexturesGradientFrame(frame, false, false)
end

local function BlizzardTexturesGradientRole(frame)
	ElvUI_EltreumUI:BlizzardTexturesGradientFrame(frame, false, true)
end

local function HookCompactUnitFrames()
	if not ElvUI_EltreumUI.BlizzardRaidFramesHooked then
		ElvUI_EltreumUI:SecureHook("CompactUnitFrame_UpdateHealthColor", BlizzardTexturesGradientHealthColor)
		ElvUI_EltreumUI:SecureHook("CompactUnitFrame_UpdateAll", BlizzardTexturesGradientAll)
		ElvUI_EltreumUI:SecureHook("CompactUnitFrame_UpdateRoleIcon", BlizzardTexturesGradientRole)
		ElvUI_EltreumUI.BlizzardRaidFramesHooked = true
	end
end

--blizzard raid frames custom textures/gradient
function ElvUI_EltreumUI:BlizzardTexturesGradient()
	if not E.db.ElvUI_EltreumUI then return end
	if E.db.ElvUI_EltreumUI.unitframes.UFmodifications and E.db.ElvUI_EltreumUI.unitframes.blizzardraidframes then
		HookCompactUnitFrames()
		if _G["CompactRaidFrameContainer"] and _G["CompactRaidFrameContainer"]:IsVisible() then
			if _G["CompactRaidGroup1Member1"] and _G["CompactRaidGroup1Member1"]:IsVisible() then
				for k = 1, 8 do
					for l = 1, 5 do
						local member = _G["CompactRaidGroup"..k.."Member"..l]
						if member then
							ElvUI_EltreumUI:BlizzardTexturesGradientFrame(member, false, false)
						end
					end
				end
			elseif _G["CompactRaidFrame1"] and _G["CompactRaidFrame1"]:IsVisible() then
				for i = 1, 40 do
					local member = _G["CompactRaidFrame"..i]
					if member then
						ElvUI_EltreumUI:BlizzardTexturesGradientFrame(member, false, false)
					end
				end
			end
		elseif _G["CompactPartyFrame"] and _G["CompactPartyFrame"]:IsVisible() then
			if _G["CompactPartyFrameMember1"] and _G["CompactPartyFrameMember1"]:IsVisible() then
				for l = 1, 5 do
					local member = _G["CompactPartyFrameMember"..l]
					if member then
						ElvUI_EltreumUI:BlizzardTexturesGradientFrame(member, false, false)
					end
				end
			end
		end
	end
end
