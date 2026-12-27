local E, L = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local hooksecurefunc = _G.hooksecurefunc
local next = _G.next
local InCombatLockdown = _G.InCombatLockdown
local embedpanel
local DetailsHooked = false
local RightChatDetailsHook = false
local detailsHideGen = 0
local GetAddOnMetadata = _G.C_AddOns and _G.C_AddOns.GetAddOnMetadata or _G.GetAddOnMetadata
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local CreateColor = _G.CreateColor
local detailsMinColor = CreateColor(1, 1, 1, 0.9)
local detailsMaxColor = CreateColor(1, 1, 1, 0.9)

do

	local classes = {
		["WARRIOR"] = true,
		["PALADIN"] = true,
		["HUNTER"] = true,
		["MONK"] = true,
		["ROGUE"] = true,
		["PRIEST"] = true,
		["DEATHKNIGHT"] = true,
		["SHAMAN"] = true,
		["MAGE"] = true,
		["WARLOCK"] = true,
		["DRUID"] = true,
		["DEMONHUNTER"] = true,
		["EVOKER"] = true
	}

	local function FormatDetailsRowName(lineText1, unitClass, shorten)
		if not unitClass or not E:NotSecretValue(unitClass) then return end
		local text = lineText1:GetText()
		if not text or not ElvUI_EltreumUI:IsThisASafeSecret(text, true) then return end
		if lineText1.EltruismLastFormatted == text and lineText1.EltruismLastClass == unitClass then return end
		local name = E:StripString(text)
		local formatted
		if shorten then
			formatted = ElvUI_EltreumUI:GradientName(ElvUI_EltreumUI:ShortenString(name, 12, true), unitClass)
		else
			formatted = ElvUI_EltreumUI:GradientName(name, unitClass)
		end
		lineText1.EltruismLastFormatted = formatted
		lineText1.EltruismLastClass = unitClass
		lineText1:SetText(formatted)
		if E.db.ElvUI_EltreumUI.skins.detailsgradientnameshadow then
			lineText1:SetShadowOffset(2, -2)
		end
	end

	local function SetupDetailsRowVisuals(row, isLight)
		local overwrite = E.db.ElvUI_EltreumUI.skins.detailstextureoverwrite
		if isLight then
			if overwrite then
				if not row.textura.EltruismMask then
					row.EltruismMask = row:CreateMaskTexture()
					row.EltruismMask:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Statusbar\\Eltreum7pixel", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
					row.EltruismMask:SetAllPoints(row.textura)
					row.textura:AddMaskTexture(row.EltruismMask)
					row.textura.EltruismMask = true
				end
				if not row.statusbar.shadow then
					ElvUI_EltreumUI:CreateFastShadow(row.statusbar)
					row.statusbar.shadow:ClearAllPoints()
					row.statusbar.shadow:SetPoint("BOTTOMLEFT", row.textura,"BOTTOMLEFT", -2.5, -2.5)
					row.statusbar.shadow:SetPoint("TOPRIGHT", row.textura,"TOPRIGHT", 2.5, -14)
				end
				row:SetHeight(21)
			end
		else
			if overwrite then
				if not row.background.EltruismMask then
					row.EltruismMask = row:CreateMaskTexture()
					row.EltruismMask:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Statusbar\\Eltreum7pixel", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
					row.EltruismMask:SetAllPoints(row.background)
					row.background:AddMaskTexture(row.EltruismMask)
					row.background.EltruismMask = true
				end
				if not row.textura.EltruismMask2 then
					row.EltruismMask2 = row:CreateMaskTexture()
					row.EltruismMask2:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Statusbar\\Eltreum7pixel", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
					row.EltruismMask2:SetAllPoints(row.textura)
					row.textura:AddMaskTexture(row.EltruismMask2)
					row.textura.EltruismMask2 = true
				end
				row.background:ClearAllPoints()
				row.background:SetPoint("BOTTOMLEFT", row.textura,"BOTTOMRIGHT", -1, 0)
				row.background:SetPoint("TOPRIGHT", row,"TOPRIGHT", 0, 0)
				if not row.statusbar.shadow then
					ElvUI_EltreumUI:CreateFastShadow(row.statusbar)
					row.statusbar.shadow:ClearAllPoints()
					row.statusbar.shadow:SetPoint("BOTTOMLEFT", row.textura,"BOTTOMLEFT", -2.5, -2.5)
					row.statusbar.shadow:SetPoint("TOPRIGHT", row.background,"TOPRIGHT", 2.5, -14)
				end
				if row.lineBorder then
					row.lineBorder:SetAlpha(0)
				end
				row:SetHeight(21)
			end
			local tex = row.textura:GetTexture()
			if row.background.EltruismLastTex ~= tex then
				row.background:SetTexture(tex)
				row.background.EltruismLastTex = tex
			end
		end
	end

	--Details gradient, inspired by aftermathh's edit but had to delve deeper into it, too many things going on there
	function ElvUI_EltreumUI:EltruismDetails()

		--check for correct details version, add a print if using wrong one
		local checkdetails = GetAddOnMetadata("Details","Version")
		if not checkdetails then
			ElvUI_EltreumUI:Print("Details Classic Version is not recommended, use the regular Version which is better supported.")
			return
		end

		if E.db.ElvUI_EltreumUI.skins.details then
			if not DetailsHooked then
				local Details = _G.Details

				if E.db.ElvUI_EltreumUI.skins.detailsgradientname then
					--gradient name (damage)
					hooksecurefunc(Details.atributo_damage,"RefreshLine", function(_,detailsDB, lineContainer, whichRowLine)
						if ElvUI_EltreumUI:EncounterCheck() then return end
						local thisLine = lineContainer[whichRowLine]
						if not thisLine or not thisLine.lineText1 or not thisLine.minha_tabela or not thisLine.minha_tabela.class then return end
						local shorten = detailsDB.use_multi_fontstrings and detailsDB.use_auto_align_multi_fontstrings
						FormatDetailsRowName(thisLine.lineText1, thisLine.minha_tabela:class(), shorten)
					end)
					--gradient name (heal)
					hooksecurefunc(Details.atributo_heal,"RefreshLine", function(_,instancia, _, whichRowLine)
						if ElvUI_EltreumUI:EncounterCheck() then return end
						local thisLine = instancia.barras[whichRowLine]
						if not thisLine or not thisLine.lineText1 or not thisLine.minha_tabela or not thisLine.minha_tabela.class then return end
						local shorten = instancia.use_multi_fontstrings and instancia.use_auto_align_multi_fontstrings
						FormatDetailsRowName(thisLine.lineText1, thisLine.minha_tabela:class(), shorten)
					end)
				end

				--gradient texture
				hooksecurefunc(Details, "InstanceRefreshRows", function(instancia)
					if ElvUI_EltreumUI:EncounterCheck() then return end
					if instancia.barras and instancia.barras[1] then
						local isLight = E.db.ElvUI_EltreumUI.skins.detailsmode == "LIGHT"
						for _, row in next, instancia.barras do
							if not row then return end

							if E.db.ElvUI_EltreumUI.skins.detailsgradientname then
								if row.lineText1 and row.classFilename and ElvUI_EltreumUI:IsThisASafeSecret(row.lineText1,true) then
									FormatDetailsRowName(row.lineText1, row.classFilename, false)
								end
							end

							if isLight then
								if row.textura then
									SetupDetailsRowVisuals(row, true)
									if not row.textura.EltruismHook then
										hooksecurefunc(row.textura, "SetVertexColor", function(_, r, g, b) --managed to hook the global to set vertex color on this only, might be useful later
											local unitclass
											if row.classFilename then
												unitclass = row.classFilename
											elseif row.minha_tabela and row.minha_tabela.class then
												unitclass = row.minha_tabela:class() --from details api returns class of that row
											else
												unitclass = "PRIEST" --debug
											end
											local orientation = E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientation
											if unitclass and E:NotSecretValue(unitclass) and classes[unitclass] then
												if E.db.ElvUI_EltreumUI.unitframes.gradientmode.customcolor then
													row.textura:SetGradient(orientation, ElvUI_EltreumUI:GradientColorsDetailsCustom(unitclass))
												else
													row.textura:SetGradient(orientation, ElvUI_EltreumUI:GradientColorsDetails(unitclass))
												end
											elseif r and g and b and E:NotSecretValue(r) and E:NotSecretValue(g) and E:NotSecretValue(b) then
												detailsMinColor:SetRGBA(E:Clamp(r - 0.5, 0, 1), E:Clamp(g - 0.5, 0, 1), E:Clamp(b - 0.5, 0, 1), 0.9)
												detailsMaxColor:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), 0.9)
												row.textura:SetGradient(orientation, detailsMinColor, detailsMaxColor)
											end
										end)
										row.textura.EltruismHook = true
									end
								end
							else
								if row.background then
									SetupDetailsRowVisuals(row, false)
									if not row.background.EltruismHook then
										hooksecurefunc(row.background, "SetVertexColor", function(_, r, g, b) --managed to hook the global to set vertex color on this only, might be useful later
											local unitclass
											if row.classFilename then
												unitclass = row.classFilename
											elseif row.minha_tabela and row.minha_tabela.class then
												unitclass = row.minha_tabela:class() --from details api returns class of that row
											else
												unitclass = "PRIEST" --debug
											end
											local orientation = E.db.ElvUI_EltreumUI.unitframes.gradientmode.orientation
											if unitclass and E:NotSecretValue(unitclass) and classes[unitclass] then
												if E.db.ElvUI_EltreumUI.unitframes.gradientmode.customcolor then
													row.background:SetGradient(orientation, ElvUI_EltreumUI:GradientColorsDetailsCustom(unitclass))
												else
													row.background:SetGradient(orientation, ElvUI_EltreumUI:GradientColorsDetails(unitclass))
												end
											elseif r and g and b and E:NotSecretValue(r) and E:NotSecretValue(g) and E:NotSecretValue(b) then
												detailsMinColor:SetRGBA(E:Clamp(r - 0.5, 0, 1), E:Clamp(g - 0.5, 0, 1), E:Clamp(b - 0.5, 0, 1), 0.9)
												detailsMaxColor:SetRGBA(E:Clamp(r + 0.2, 0, 1), E:Clamp(g + 0.2, 0, 1), E:Clamp(b + 0.2, 0, 1), 0.9)
												row.background:SetGradient(orientation, detailsMinColor, detailsMaxColor)
											end
										end)
										row.background.EltruismHook = true
									end
								end
							end
						end
					end
				end)
				DetailsHooked = true
			end
		end

		--add a basic embed
		if E.db.ElvUI_EltreumUI.skins.detailsembed and E.private.chat.enable then
			local checkembed = true
			if IsAddOnLoaded("ElvUI_MerathilisUI") then
				if E.private.mui.skins.enable and E.private.mui.skins.addonSkins.enable and E.private.mui.skins.embed and E.private.mui.skins.embed.enable then
					checkembed = false
				end
			end
			if IsAddOnLoaded("ElvUI_mMediaTag") then
				if E.db.mMediaTag.details.mode ~= "DISABLE" then
					checkembed = false
				end
			end

			if checkembed then
				if not _G["EltruismDetailsEmbedPanel"] then
					embedpanel = _G.CreateFrame("FRAME","EltruismDetailsEmbedPanel")
				else
					embedpanel = _G["EltruismDetailsEmbedPanel"]
				end

				if not InCombatLockdown() then
					embedpanel:SetAllPoints(_G["RightChatPanel"])
					embedpanel:SetParent(E.UIParent)
					embedpanel:SetFrameStrata("BACKGROUND")

					if E.db["chat"]["panelBackdrop"] == "RIGHT" or E.db["chat"]["panelBackdrop"] == "SHOWBOTH" then
						S:HandleFrame(embedpanel)
						if E.db.ElvUI_EltreumUI.skins.shadow.enable then
							if embedpanel and not embedpanel.shadow then
								ElvUI_EltreumUI:CreateFastShadow(embedpanel, E.db.ElvUI_EltreumUI.skins.shadow.length)
							end
						end
					end

					for i = 1, 5 do
						if _G["DetailsBaseFrame"..i] then
							_G["DetailsBaseFrame"..i]:SetParent(embedpanel)
							_G["DetailsRowFrame"..i]:SetParent(embedpanel)
							_G["Details_SwitchButtonFrame"..i]:SetParent(embedpanel)
						end
					end
					if _G["DetailsBaseFrame1"] then
						_G["DetailsBaseFrame1"]:ClearAllPoints()
						_G["DetailsBaseFrame1"]:SetPoint("TOPLEFT", embedpanel, "TOPLEFT",0,-20)
					end
				end

				if E.db.ElvUI_EltreumUI.skins.detailsembedooc then
					embedpanel:RegisterEvent("PLAYER_REGEN_ENABLED")
					embedpanel:RegisterEvent("PLAYER_REGEN_DISABLED")
				end
				embedpanel:RegisterEvent("PLAYER_ENTERING_WORLD")

				--[[if not _G.RightChatToggleButton:IsShown() then --fix when no chat toggle exists
					E.db.ElvUI_EltreumUI.skins.detailsembedhidden = false
				end]]

				embedpanel:SetScript("OnEvent", function(_,event)
					if event == "PLAYER_REGEN_DISABLED" then
						detailsHideGen = detailsHideGen + 1
						if E.db.ElvUI_EltreumUI.skins.detailsembedooc then
								embedpanel:Show()
								_G["RightChatPanel"]:Hide()
								E.db.ElvUI_EltreumUI.skins.detailsembedhidden = false
						end
					elseif event == "PLAYER_REGEN_ENABLED" then
						if E.db.ElvUI_EltreumUI.skins.detailsembedooc then
							detailsHideGen = detailsHideGen + 1
							local gen = detailsHideGen
							E:Delay(E.db.ElvUI_EltreumUI.skins.detailsdelay, function()
								if gen ~= detailsHideGen or InCombatLockdown() then return end
								embedpanel:Hide()
								_G["RightChatPanel"]:Show()
								E.db.ElvUI_EltreumUI.skins.detailsembedhidden = true
							end)
						end
					elseif event == "PLAYER_ENTERING_WORLD" then
						detailsHideGen = detailsHideGen + 1
						if E.db.ElvUI_EltreumUI.skins.detailsembedhidden then
							embedpanel:Hide()
							_G["RightChatPanel"]:Show()
						else
							embedpanel:Show()
							_G["RightChatPanel"]:Hide()
						end
					end
					if not E.db.ElvUI_EltreumUI.skins.detailsembedooc then
						embedpanel:UnregisterEvent("PLAYER_REGEN_ENABLED")
						embedpanel:UnregisterEvent("PLAYER_REGEN_DISABLED")
					end
				end)

				if not RightChatDetailsHook then
					_G.RightChatToggleButton:HookScript("OnClick" ,function(_,button)
						if button == 'RightButton' then
							detailsHideGen = detailsHideGen + 1
							if embedpanel:IsShown() then
								embedpanel:Hide()
								_G["RightChatPanel"]:Show()
								E.db.ElvUI_EltreumUI.skins.detailsembedhidden = true
							else
								embedpanel:Show()
								_G["RightChatPanel"]:Hide()
								E.db.ElvUI_EltreumUI.skins.detailsembedhidden = false
							end
						end
					end)

					_G.RightChatToggleButton:HookScript('OnEnter', function()
						_G.GameTooltip:AddDoubleLine(L["Right Click:"], L["Toggle Details"], 1, 1, 1)
						_G.GameTooltip:Show()
					end)

					RightChatDetailsHook = true
				end
			end
		end
	end
	S:AddCallbackForAddon('Details', "EltruismDetails", ElvUI_EltreumUI.EltruismDetails)

end
