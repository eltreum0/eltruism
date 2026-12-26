local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local hooksecurefunc = _G.hooksecurefunc
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local pairs = _G.pairs
local IsInGroup = _G.IsInGroup

local function ApplyCellGradientAndTexture(tex, englishClass)
	if not englishClass then return end
	local ufDB = E.db.ElvUI_EltreumUI.unitframes
	if ufDB.gradientmode.enable then
		if ufDB.gradientmode.customcolor then
			tex:SetGradient("HORIZONTAL", ElvUI_EltreumUI:GradientColorsCustom(englishClass, false, false))
		else
			tex:SetGradient("HORIZONTAL", ElvUI_EltreumUI:GradientColors(englishClass, false, false))
		end
	end
	if ufDB.ufcustomtexture.enable then
		local texPath = not ufDB.ufcustomtexture.noclasstexture and ElvUI_EltreumUI:UnitframeClassTextureCustom(englishClass) or ElvUI_EltreumUI:UnitframeClassTexture(englishClass)
		if tex.EltruismLastTex ~= texPath then
			tex:SetTexture(texPath)
			tex.EltruismLastTex = texPath
		end
	end
end

local function OnCellSoloVertexColor(frame)
	ApplyCellGradientAndTexture(frame, E.myclass)
end

local function OnCellGroupVertexColor(frame)
	local region = frame.EltruismRegion
	local unitid = region and region.unitid
	if not unitid then return end
	local _, englishClass = _G.UnitClass(unitid)
	if not E:NotSecretValue(englishClass) then return end
	ApplyCellGradientAndTexture(frame, englishClass)
end

local function OnCellStatusBarColor(frame)
	local parent = frame:GetParent()
	local guid = parent and parent.__unitGuid
	if not guid or not E:NotSecretValue(guid) then return end
	if frame.EltruismLastGuid ~= guid or not frame.EltruismClass then
		local _, englishClass = _G.GetPlayerInfoByGUID(guid)
		if not englishClass then return end
		frame.EltruismLastGuid = guid
		frame.EltruismClass = englishClass
	end
	ApplyCellGradientAndTexture(frame:GetStatusBarTexture(), frame.EltruismClass)
end

local function OnCellPetVertexColor(frame)
	ApplyCellGradientAndTexture(frame, "NPCFRIENDLY")
end

local function OnCellPetStatusBarColor(frame)
	ApplyCellGradientAndTexture(frame:GetStatusBarTexture(), "NPCFRIENDLY")
end

--main function to hook/set gradient/textures/shadows
local function hookCell(frame,region,solo,isPet)
	--gradient/custom texture
	if region then
		if solo then
			if not region.EltruismHook then
				if frame and frame.SetVertexColor then
					hooksecurefunc(frame, "SetVertexColor", OnCellSoloVertexColor)
				end
				--shadows
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and E.db.ElvUI_EltreumUI.skins.shadow.raid and not region.shadow then
					ElvUI_EltreumUI:CreateFastShadow(region)
				end
				region.EltruismHook = true
			end
		elseif isPet then
			if not region.EltruismHook then
				if frame and frame.SetVertexColor then
					hooksecurefunc(frame, "SetVertexColor", OnCellPetVertexColor)
				end
				--shadows
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and E.db.ElvUI_EltreumUI.skins.shadow.raid and not region.shadow then
					ElvUI_EltreumUI:CreateFastShadow(region)
				end
				region.EltruismHook = true
			end
		else
			if region.unitid and not region.EltruismHook then
				if frame and frame.SetVertexColor then
					frame.EltruismRegion = region
					hooksecurefunc(frame, "SetVertexColor", OnCellGroupVertexColor)
				end
				--shadows
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and E.db.ElvUI_EltreumUI.skins.shadow.raid and not region.shadow then
					ElvUI_EltreumUI:CreateFastShadow(region)
				end
				region.EltruismHook = true
			end
		end
	else
		if not isPet then
			if frame and frame.SetStatusBarColor and not frame.EltruismHook then
				hooksecurefunc(frame, "SetStatusBarColor", OnCellStatusBarColor)

				--shadows
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and E.db.ElvUI_EltreumUI.skins.shadow.raid and not frame:GetParent().shadow then
					ElvUI_EltreumUI:CreateFastShadow(frame:GetParent())
				end
				frame.EltruismHook = true
			end
		else
			if frame and frame.SetStatusBarColor and not frame.EltruismHook then
				hooksecurefunc(frame, "SetStatusBarColor", OnCellPetStatusBarColor)

				--shadows
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and E.db.ElvUI_EltreumUI.skins.shadow.raid and not frame:GetParent().shadow then
					ElvUI_EltreumUI:CreateFastShadow(frame:GetParent())
				end
				frame.EltruismHook = true
			end
		end
	end
end

--cell gradient/textures
function ElvUI_EltreumUI:EltruismCell()
	if not IsAddOnLoaded("Cell") then return end
	if E.db.ElvUI_EltreumUI.skins.cell then
		--solo
		if _G["CellSoloFramePlayer"] then
			if E.db.ElvUI_EltreumUI.skins.cellhealthloss then
				if not _G["CellSoloFramePlayer"].EltruismHook then
					for _,k in pairs({_G["CellSoloFramePlayer"]:GetRegions()}) do
						if k:GetName() and k:GetName() == ("CellSoloFramePlayerHealthBarLoss") then
							hookCell(k,_G["CellSoloFramePlayer"],true)
						end
					end
				end
			else
				if _G["CellSoloFramePlayerHealthBar"] and not _G["CellSoloFramePlayerHealthBar"].EltruismHook then
					hookCell(_G["CellSoloFramePlayerHealthBar"])
				end
			end
		end
		if _G["CellSoloFramePet"] and _G["CellSoloFramePetHealthBar"] and not _G["CellSoloFramePetHealthBar"].EltruismHook then
			hookCell(_G["CellSoloFramePetHealthBar"],false,true,true)
		end

		--raid
		if _G["CellRaidFrame"] and IsInGroup() then
			for i = 1, 8 do
				if _G["CellRaidFrameHeader"..i] then
					for v = 1, 5 do
						local unitButton = _G["CellRaidFrameHeader"..i.."UnitButton"..v]
						local healthBar = _G["CellRaidFrameHeader"..i.."UnitButton"..v.."HealthBar"]
						if unitButton and healthBar then
							if E.db.ElvUI_EltreumUI.skins.cellhealthloss then
								if not unitButton.EltruismHook then
									for _,k in pairs({unitButton:GetRegions()}) do
										if k:GetName() and k:GetName():match("HealthBarLoss") then
											hookCell(k,unitButton)
										end
									end
								end
							else
								if not healthBar.EltruismHook then
									hookCell(healthBar)
								end
							end
						end
						local petButton = _G["CellRaidFrameHeader"..i.."UnitButton"..v.."Pet"]
						local petHealthBar = _G["CellRaidFrameHeader"..i.."UnitButton"..v.."PetHealthBar"]
						if petButton and petHealthBar then
							if E.db.ElvUI_EltreumUI.skins.cellhealthloss then
								if not petButton.EltruismHook then
									for _,k in pairs({petButton:GetRegions()}) do
										if k:GetName() and k:GetName():match("HealthBarLoss") then
											hookCell(k,petButton,false,true)
										end
									end
								end
							else
								if not petHealthBar.EltruismHook then
									hookCell(petHealthBar,false,false,true)
								end
							end
						end
					end
				end
			end
		end

		--party
		if _G["CellPartyFrame"] and IsInGroup() then
			if _G["CellPartyFrameHeader"] then
				for i = 1, 5 do
					local unitButton = _G["CellPartyFrameHeaderUnitButton"..i]
					local healthBar = _G["CellPartyFrameHeaderUnitButton"..i.."HealthBar"]
					if unitButton and healthBar then
						if E.db.ElvUI_EltreumUI.skins.cellhealthloss then
							if not unitButton.EltruismHook then
								for _,v in pairs({unitButton:GetRegions()}) do
									if v:GetName() and v:GetName():match("HealthBarLoss") then
										hookCell(v,unitButton)
									end
								end
							end
						else
							if not healthBar.EltruismHook then
								hookCell(healthBar)
							end
						end
					end
					local petButton = _G["CellPartyFrameHeaderUnitButton"..i.."Pet"]
					local petHealthBar = _G["CellPartyFrameHeaderUnitButton"..i.."PetHealthBar"]
					if petButton and petHealthBar then
						if E.db.ElvUI_EltreumUI.skins.cellhealthloss then
							if not petButton.EltruismHook then
								for _,v in pairs({petButton:GetRegions()}) do
									if v:GetName() and v:GetName():match("HealthBarLoss") then
										hookCell(v,petButton,false,true)
									end
								end
							end
						else
							if not petHealthBar.EltruismHook then
								hookCell(petHealthBar,false,false,true)
							end
						end
					end
				end
			end
		end
	end
end
S:AddCallbackForAddon('Cell', "EltruismCell", ElvUI_EltreumUI.EltruismCell)
