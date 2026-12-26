local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local pairs = _G.pairs
local unpack = _G.unpack

--skin RareScanner
function ElvUI_EltreumUI:EltruismRareScanner()
	if E.db.ElvUI_EltreumUI.skins.rarescanner then

		local rarescannerbutton = _G["RARESCANNER_BUTTON"] or _G["scanner_button"]

		if rarescannerbutton and not rarescannerbutton.IsSkinned then
			S:HandleFrame(rarescannerbutton, true, "Transparent")

			--button is too small sometimes, resize
			rarescannerbutton.CloseButton:SetSize(25,25)

			-- the minus button
			if rarescannerbutton.FilterEntityButton then
				S:HandleButton(rarescannerbutton.FilterEntityButton)
				rarescannerbutton.EltruismFilterEntityButtonTexture = rarescannerbutton:CreateTexture()
				rarescannerbutton.EltruismFilterEntityButtonTexture:SetSize(16, 16)
				rarescannerbutton.EltruismFilterEntityButtonTexture:SetPoint("CENTER",rarescannerbutton.FilterEntityButton, "CENTER")
				rarescannerbutton.EltruismFilterEntityButtonTexture:SetParent(rarescannerbutton.FilterEntityButton)
				rarescannerbutton.EltruismFilterEntityButtonTexture:SetTexture("Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\minus")
				rarescannerbutton.EltruismFilterEntityButtonTexture:Show()
			end

			--the plus button
			if rarescannerbutton.UnFilterEntityButton then
				S:HandleButton(rarescannerbutton.UnFilterEntityButton)
				rarescannerbutton.EltruismUnFilterEntityButtonTexture = rarescannerbutton:CreateTexture()
				rarescannerbutton.EltruismUnFilterEntityButtonTexture:SetSize(16, 16)
				rarescannerbutton.EltruismUnFilterEntityButtonTexture:SetPoint("CENTER",rarescannerbutton.UnFilterEntityButton, "CENTER")
				rarescannerbutton.EltruismUnFilterEntityButtonTexture:SetParent(rarescannerbutton.UnFilterEntityButton)
				rarescannerbutton.EltruismUnFilterEntityButtonTexture:SetTexture("Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\plus")
				rarescannerbutton.EltruismUnFilterEntityButtonTexture:Show()
			end

			--the skull
			if rarescannerbutton.UnfilterEnabledButton then
				S:HandleButton(rarescannerbutton.UnfilterEnabledButton)
				rarescannerbutton.UnfilterEnabledButton:SetNormalTexture("Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Nameplates\\skull5")
				rarescannerbutton.UnfilterEnabledButton:GetNormalTexture():SetTexCoord(0, 1, 0, 1)
				rarescannerbutton.UnfilterEnabledButton:SetPushedTexture("Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\Nameplates\\skull5")
				rarescannerbutton.UnfilterEnabledButton:GetPushedTexture():SetTexCoord(0, 1, 0, 1)
			end

			if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
				if not E.Classic then
					if rarescannerbutton and not rarescannerbutton.shadow then
						ElvUI_EltreumUI:CreateFastShadow(rarescannerbutton, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				else
					if rarescannerbutton and rarescannerbutton.backdrop and not rarescannerbutton.backdrop.shadow then
						ElvUI_EltreumUI:CreateFastShadow(rarescannerbutton.backdrop, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end
			end

			rarescannerbutton.IsSkinned = true
		end

		-- the search box is not named, use get children
		for _, v in pairs({_G["WorldMapFrame"]:GetChildren()}) do
			if v and v:GetObjectType() == "Frame" and v.EditBox then --and  v.relativeFrame then --seems they dropped the relativeFrame from it
				S:HandleEditBox(v)

				--add shadows too
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and v.backdrop and not v.backdrop.shadow and not E.db.ElvUI_EltreumUI.borders.universalborders then
					ElvUI_EltreumUI:CreateFastShadow(v.backdrop)
				end

				--elvui didnt get rid of the blizzard texture
				for _, j in pairs({v.EditBox:GetRegions()}) do
					if j:GetObjectType() == "Texture" and j:GetTexture() then
						j:SetTexture(nil)
					end
				end

				--move because map should be clean
				v:ClearAllPoints()
				v:SetPoint("BOTTOM", _G["WorldMapFrame"].ScrollContainer, "TOP", -30, 45)

				--adjust size so its not too big
				local width,height = v:GetSize()
				v:SetSize(width*1.25,height/1.75)

				--add a description so people dont wonder what it is
				local Desc = v:CreateFontString(nil, "OVERLAY", "GameFontNormal")
				Desc:SetFont(E.media.normFont, 10, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
				Desc:SetTextColor(1, 1, 1)
				Desc:SetText("RareScanner:")
				Desc:SetPoint("RIGHT", v, "LEFT", 0, 0)
				break
			end
		end

		--hooksecurefunc(scanner_button,"ShowButton",function()
		if rarescannerbutton and rarescannerbutton.LootBar and rarescannerbutton.LootBar.itemFramesPool then
			_G.hooksecurefunc(rarescannerbutton.LootBar.itemFramesPool,"ShowIfReady",function() --item delay so hook later function
				E:Delay(0, function()
					if _G["LootBar"] and _G["LootBar"]:IsVisible() then
						for _, v in pairs{_G["LootBar"]:GetChildren()} do
							if v and v.Icon and not v.IsSkinned then
								v.Icon:SetTexCoord(unpack(E.TexCoords))
								--S:HandleFrame(v) --can end up erasing icon
								v:CreateBackdrop()
								if E.db.ElvUI_EltreumUI.skins.shadow.enable and not v.shadow and not E.db.ElvUI_EltreumUI.borders.universalborders then
									ElvUI_EltreumUI:CreateFastShadow(v, 2)
								end
								v.IsSkinned = true
							end
						end
					end
				end)
			end)
		end

	end
end
S:AddCallbackForAddon('RareScanner', "EltruismRareScanner", ElvUI_EltreumUI.EltruismRareScanner)
