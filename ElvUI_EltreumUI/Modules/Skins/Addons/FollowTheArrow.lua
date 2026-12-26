local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local pairs = _G.pairs
local ipairs = _G.ipairs
local select = _G.select
local unpack = _G.unpack
local tostring = _G.tostring
local hooksecurefunc = _G.hooksecurefunc
local InCombatLockdown = _G.InCombatLockdown
local valuecolors = E.myClassColor

--skin image popup
local function SkinImagePopup(popup)
	if not popup or popup.IsSkinned then return end

	popup:SetTemplate('Transparent')
	if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
		if not popup.shadow then
			ElvUI_EltreumUI:CreateFastShadow(popup, E.db.ElvUI_EltreumUI.skins.shadow.length)
		end
	end

	for _, child in pairs({ popup:GetChildren() }) do
		if child:IsObjectType('Button') then
			local p1 = select(1, child:GetPoint())
			local tex = child:GetNormalTexture() and child:GetNormalTexture():GetTexture()
			local texStr = tex and tostring(tex) or ''
			if texStr:find('Close') or p1 == 'TOPRIGHT' or (child:GetWidth() >= 20 and child:GetWidth() <= 40 and not child:GetText()) then
				S:HandleCloseButton(child)
				child:ClearAllPoints()
				child:SetPoint('TOPRIGHT', popup, 'TOPRIGHT', -4, -4)
			end
		end
	end

	if popup._title and E.LSM:Fetch('font', E.db.general.font) then
		popup._title:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize + 2, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	end

	popup.IsSkinned = true
end

--skin rows and elements inside the scroll child
local function SkinRows(scrollChild)
	if not scrollChild then return end

	--embed thumbnail button when no guide is selected
	if scrollChild._embedThumb and not scrollChild._embedThumb.IsSkinned then
		if scrollChild._embedThumb._border then
			scrollChild._embedThumb._border:Hide()
		end
		scrollChild._embedThumb:CreateBackdrop('Transparent')
		if scrollChild._embedThumb._tex then
			scrollChild._embedThumb._tex:SetTexCoord(unpack(E.TexCoords))
		end
		if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
			if not scrollChild._embedThumb.shadow then
				ElvUI_EltreumUI:CreateFastShadow(scrollChild._embedThumb, E.db.ElvUI_EltreumUI.skins.shadow.length)
			end
		end
		scrollChild._embedThumb.IsSkinned = true
	end

	--empty message font
	if scrollChild._emptyMessage and E.LSM:Fetch('font', E.db.general.font) then
		scrollChild._emptyMessage:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	end

	--headers
	if scrollChild._ftaHeaders then
		for _, header in ipairs(scrollChild._ftaHeaders) do
			if header and E.LSM:Fetch('font', E.db.general.font) then
				header:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize + 2, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			end
		end
	end

	--loop over row children in scrollChild
	local function SkinFollowTheArrowRows(...)
		for i = 1, select("#", ...) do
			local row = select(i, ...)
			if row and row:IsShown() then
				--row text
				if row.text and E.LSM:Fetch('font', E.db.general.font) then
					row.text:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
				end
				if row.sub and E.LSM:Fetch('font', E.db.general.font) then
					row.sub:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize - 1, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
				end

				--module button
				if row.btn and not row.btn.IsSkinned then
					S:HandleButton(row.btn)
					if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
						if not row.btn.shadow then
							ElvUI_EltreumUI:CreateFastShadow(row.btn, E.db.ElvUI_EltreumUI.skins.shadow.length)
						end
					end
					row.btn.IsSkinned = true
				end

				--manual check button
				if row.manualCheck and not row.manualCheck.IsSkinned then
					S:HandleCheckBox(row.manualCheck)
					if row.manualCheckHolder then
						row.manualCheckHolder:SetBackdrop(nil)
					end
					row.manualCheck.IsSkinned = true
				end

				--thumb button
				if row.thumbBtn and not row.thumbBtn.IsSkinned then
					if row.thumbBorderFrame then
						row.thumbBorderFrame:Hide()
					end
					row.thumbBtn:CreateBackdrop('Transparent')
					if row.thumbIcon then
						row.thumbIcon:SetTexCoord(unpack(E.TexCoords))
					end
					if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
						if not row.thumbBtn.shadow then
							ElvUI_EltreumUI:CreateFastShadow(row.thumbBtn, E.db.ElvUI_EltreumUI.skins.shadow.length)
						end
					end
					row.thumbBtn:HookScript('OnClick', function()
						E:Delay(0, function()
							if _G['FollowTheArrow_ImagePopup'] then
								SkinImagePopup(_G['FollowTheArrow_ImagePopup'])
							end
						end)
					end)
					row.thumbBtn.IsSkinned = true
				end

				--choice tiles
				if row._choiceTiles then
					for _, tile in ipairs(row._choiceTiles) do
						if tile and not tile.IsSkinned then
							if tile.thumbBorderFrame then
								tile.thumbBorderFrame:Hide()
							end
							if tile.thumbBtn then
								tile.thumbBtn:CreateBackdrop('Transparent')
								if tile.thumbIcon then
									tile.thumbIcon:SetTexCoord(unpack(E.TexCoords))
								end
								if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
									if not tile.thumbBtn.shadow then
										ElvUI_EltreumUI:CreateFastShadow(tile.thumbBtn, E.db.ElvUI_EltreumUI.skins.shadow.length)
									end
								end
								tile.thumbBtn:HookScript('OnClick', function()
									E:Delay(0, function()
										if _G['FollowTheArrow_ImagePopup'] then
											SkinImagePopup(_G['FollowTheArrow_ImagePopup'])
										end
									end)
								end)
							end
							if tile.btn then
								S:HandleButton(tile.btn)
								if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
									if not tile.btn.shadow then
										ElvUI_EltreumUI:CreateFastShadow(tile.btn, E.db.ElvUI_EltreumUI.skins.shadow.length)
									end
								end
							end
							tile.IsSkinned = true
						end
					end
				end

				--item buttons
				if row.itemButtons and not InCombatLockdown() then
					for _, itemBtn in pairs(row.itemButtons) do
						if itemBtn and not itemBtn.IsSkinned then
							itemBtn:CreateBackdrop()
							if itemBtn.icon then
								itemBtn.icon:SetTexCoord(unpack(E.TexCoords))
							end
							if itemBtn.cooldown then
								E:RegisterCooldown(itemBtn.cooldown)
							end
							if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
								if not itemBtn.shadow then
									ElvUI_EltreumUI:CreateFastShadow(itemBtn, E.db.ElvUI_EltreumUI.skins.shadow.length)
								end
							end
							itemBtn.IsSkinned = true
						end
					end
				end

				--craft button
				if row.craftButton and not row.craftButton.IsSkinned and not InCombatLockdown() then
					row.craftButton:CreateBackdrop()
					if row.craftButton.icon then
						row.craftButton.icon:SetTexCoord(unpack(E.TexCoords))
					end
					if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
						if not row.craftButton.shadow then
							ElvUI_EltreumUI:CreateFastShadow(row.craftButton, E.db.ElvUI_EltreumUI.skins.shadow.length)
						end
					end
					row.craftButton.IsSkinned = true
				end

				--spell button
				if row.spellButton and not row.spellButton.IsSkinned and not InCombatLockdown() then
					row.spellButton:CreateBackdrop()
					if row.spellButton.icon then
						row.spellButton.icon:SetTexCoord(unpack(E.TexCoords))
					end
					if row.spellButton.cooldown then
						E:RegisterCooldown(row.spellButton.cooldown)
					end
					if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
						if not row.spellButton.shadow then
							ElvUI_EltreumUI:CreateFastShadow(row.spellButton, E.db.ElvUI_EltreumUI.skins.shadow.length)
						end
					end
					row.spellButton.IsSkinned = true
				end
			end
		end
	end
	SkinFollowTheArrowRows(scrollChild:GetChildren())
end

--check if follow the arrow is in text-only mode
local function IsTextOnlyMode(frame)
	if _G.FTADB and _G.FTADB.profile and _G.FTADB.profile.general and _G.FTADB.profile.general.textOnlyMainWindow ~= nil then
		return _G.FTADB.profile.general.textOnlyMainWindow == true
	end
	return not (frame and frame.backdropInfo)
end

--reposition dungeon quests tab button for text-only and normal mode
local function UpdateDungeonTabPosition(main, tab)
	if not tab or tab._eltruismMoving then return end
	tab._eltruismMoving = true

	if IsTextOnlyMode(main) then
		tab:SetSize(22, 22)
		tab:ClearAllPoints()
		tab:SetPoint('TOPRIGHT', main, 'TOPRIGHT', -154, -4)
		tab:SetFrameLevel(main:GetFrameLevel() + 10)
	else
		tab:SetSize(28, 44)
		if tab._eltruismOrigPoint and tab._eltruismOrigPoint[1] then
			local p1, relTo, p2, x, y = unpack(tab._eltruismOrigPoint)
			if p1 == 'TOPRIGHT' and p2 == 'TOPLEFT' then
				x = -2
			elseif p1 == 'TOPLEFT' and p2 == 'TOPRIGHT' then
				x = 2
			end
			tab:ClearAllPoints()
			tab:SetPoint(p1, relTo, p2, x, y)
		end
	end

	tab._eltruismMoving = nil
end

--adjust dungeon quests panel offset so it does not overlap main frame
local function UpdateDungeonPanelPosition(panel)
	if not panel or panel._eltruismMoving then return end
	if not panel._eltruismOrigPoint or not panel._eltruismOrigPoint[1] then return end

	panel._eltruismMoving = true
	local p1, relTo, p2, x, y = unpack(panel._eltruismOrigPoint)
	if p1 == 'TOPRIGHT' and p2 == 'TOPLEFT' then
		x = -2
	elseif p1 == 'TOPLEFT' and p2 == 'TOPRIGHT' then
		x = 2
	end
	panel:ClearAllPoints()
	panel:SetPoint(p1, relTo, p2, x, y)
	panel._eltruismMoving = nil
end

--skin dungeon quest rows inside the dungeon quests panel
local function SkinDungeonQuestRows(panelChild)
	if not panelChild then return end

	for _, row in pairs({ panelChild:GetChildren() }) do
		if row then
			if row.name and E.LSM:Fetch('font', E.db.general.font) then
				row.name:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			end
			if row.detail and E.LSM:Fetch('font', E.db.general.font) then
				row.detail:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize - 1, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			end
			if row.go and not row.go.IsSkinned then
				S:HandleButton(row.go)
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
					if not row.go.shadow then
						ElvUI_EltreumUI:CreateFastShadow(row.go, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end
				row.go.IsSkinned = true
			end
		end
	end
end

--skin and position dungeon quests tab and panel
local function SkinDungeonQuests(main)
	if not main then return end

	if not main._eltruismDungeonTab or not main._eltruismDungeonPanel then
		for _, child in pairs({ main:GetChildren() }) do
			local w, h = child:GetSize()
			if not main._eltruismDungeonTab and child:IsObjectType('Button') and not child:GetText() and not child.IsSkinned and child.backdropInfo and w >= 24 and w <= 32 and h >= 40 and h <= 48 then
				child._eltruismOrigPoint = { child:GetPoint(1) }
				S:HandleButton(child)
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
					if not child.shadow then
						ElvUI_EltreumUI:CreateFastShadow(child, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end
				hooksecurefunc(child, 'SetPoint', function(self, ...)
					if self._eltruismMoving then return end
					self._eltruismOrigPoint = { ... }
					UpdateDungeonTabPosition(main, self)
				end)
				main._eltruismDungeonTab = child
			elseif not main._eltruismDungeonPanel and child:IsObjectType('Frame') and child.title and child.scroll and child.child and child.back then
				child._eltruismOrigPoint = { child:GetPoint(1) }
				child:SetTemplate('Transparent')
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
					if not child.shadow then
						ElvUI_EltreumUI:CreateFastShadow(child, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end
				if E.LSM:Fetch('font', E.db.general.font) then
					child.title:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize + 1, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
					if child.empty then
						child.empty:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize - 1, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
					end
				end
				S:HandleButton(child.back)
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
					if not child.back.shadow then
						ElvUI_EltreumUI:CreateFastShadow(child.back, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end
				for _, sub in pairs({ child:GetChildren() }) do
					if sub ~= child.back and sub:IsObjectType('Button') then
						S:HandleCloseButton(sub)
					end
				end
				if child.scroll.ScrollBar then
					S:HandleScrollBar(child.scroll.ScrollBar)
					if child.scroll.ScrollBar.thumbTexture then
						child.scroll.ScrollBar.thumbTexture:SetTexture(E.Media.Textures.Melli)
						child.scroll.ScrollBar.thumbTexture:SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 1)
					end
				end
				if not child.child._eltruismHooked then
					hooksecurefunc(child.child, 'SetHeight', function(self)
						SkinDungeonQuestRows(self)
					end)
					child.child._eltruismHooked = true
				end
				SkinDungeonQuestRows(child.child)
				hooksecurefunc(child, 'SetPoint', function(self, ...)
					if self._eltruismMoving then return end
					self._eltruismOrigPoint = { ... }
					UpdateDungeonPanelPosition(self)
				end)
				main._eltruismDungeonPanel = child
			end
		end
	end

	if main._eltruismDungeonTab then
		UpdateDungeonTabPosition(main, main._eltruismDungeonTab)
	end
	if main._eltruismDungeonPanel then
		UpdateDungeonPanelPosition(main._eltruismDungeonPanel)
	end
end

--toggle shadow, eltruism bg texture, and universal borders for text-only mode
local function UpdateMainWindowTextOnly(main)
	if not main then return end

	local isTextOnly = IsTextOnlyMode(main)
	if isTextOnly then
		if main.backdropInfo or (main.GetBackdrop and main:GetBackdrop()) then
			main._eltruismBackdropHook = true
			if main.SetBackdrop then
				main:SetBackdrop(nil)
			end
			main._eltruismBackdropHook = nil
		end
		if main.shadow then
			main.shadow:Hide()
		end
		if main.eltruismbgtexture then
			main.eltruismbgtexture:Hide()
		end
		if main.eltruismuniversalborders then
			main.eltruismuniversalborders:Hide()
		end
	else
		if not main.backdropInfo and not main._eltruismBackdropHook then
			main._eltruismBackdropHook = true
			main:SetTemplate('Transparent')
			main._eltruismBackdropHook = nil
		end
		if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
			if not main.shadow then
				ElvUI_EltreumUI:CreateFastShadow(main, E.db.ElvUI_EltreumUI.skins.shadow.length)
			else
				main.shadow:Show()
			end
		end
		if main.eltruismbgtexture and E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate then
			main.eltruismbgtexture:Show()
		end
		if main.eltruismuniversalborders and E.db.ElvUI_EltreumUI.borders.universalborders then
			main.eltruismuniversalborders:Show()
		end
	end

	SkinDungeonQuests(main)
end

--skin settings panel
local function SkinSettingsPanel()
	local scroll1 = _G['FTASettingsScrollFrame1']
	if not scroll1 then return end

	local content = scroll1:GetParent()
	if not content or content.IsSkinned then return end

	local panel = content:GetParent()
	if not panel then return end

	content:SetTemplate('Transparent')

	for _, child in pairs({ panel:GetChildren() }) do
		if child ~= content and child:IsObjectType('Frame') then
			child:SetTemplate('Transparent')
			for _, navChild in pairs({ child:GetChildren() }) do
				if navChild:IsObjectType('Button') then
					S:HandleButton(navChild)
				end
			end
		end
	end

	for i = 1, 3 do
		local scroll = _G['FTASettingsScrollFrame' .. i]
		if scroll then
			local scrollBar = _G['FTASettingsScrollFrame' .. i .. 'ScrollBar']
			if scrollBar then
				S:HandleScrollBar(scrollBar)
				if scrollBar.thumbTexture then
					scrollBar.thumbTexture:SetTexture(E.Media.Textures.Melli)
					scrollBar.thumbTexture:SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 1)
				end
			end

			local scrollChild = scroll:GetScrollChild()
			if scrollChild then
				for _, element in pairs({ scrollChild:GetChildren() }) do
					if element:IsObjectType('CheckButton') then
						S:HandleCheckBox(element)
						if not element._eltruismTextOnlyHook then
							element:HookScript('OnClick', function()
								E:Delay(0, function()
									if _G['FollowTheArrowMainFrame'] then
										UpdateMainWindowTextOnly(_G['FollowTheArrowMainFrame'])
									end
								end)
							end)
							element._eltruismTextOnlyHook = true
						end
					elseif element:IsObjectType('Slider') then
						S:HandleSliderFrame(element)
					elseif element:IsObjectType('Button') then
						S:HandleButton(element)
					elseif element:IsObjectType('Frame') then
						for _, subChild in pairs({ element:GetChildren() }) do
							if subChild:IsObjectType('Button') then
								S:HandleButton(subChild)
							end
						end
					end
				end
			end
		end
	end

	content.IsSkinned = true
end

--skin main window
local function SkinFollowTheArrowMainFrame(main)
	if not main or main.IsSkinned then return end

	main:SetTemplate('Transparent')

	--prevent default backdrop from overriding and handle text-only mode
	hooksecurefunc(main, 'SetBackdrop', function(frame, backdrop)
		if frame._eltruismBackdropHook then return end

		local isTextOnly = IsTextOnlyMode(frame)
		if not isTextOnly and backdrop and backdrop ~= E.media.blankTex then
			frame._eltruismBackdropHook = true
			frame:SetTemplate('Transparent')
			frame._eltruismBackdropHook = nil
		end

		UpdateMainWindowTextOnly(frame)
	end)

	--shadows
	if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
		if not main.shadow then
			ElvUI_EltreumUI:CreateFastShadow(main, E.db.ElvUI_EltreumUI.skins.shadow.length)
		end
	end

	UpdateMainWindowTextOnly(main)

	local scrollFrame, scrollChild
	for _, child in pairs({ main:GetChildren() }) do
		if child:IsObjectType('ScrollFrame') then
			scrollFrame = child
			scrollChild = child:GetScrollChild()
		elseif child:IsObjectType('Button') then
			local regionText
			for _, r in pairs({ child:GetRegions() }) do
				if r:IsObjectType('FontString') then
					local rText = r:GetText()
					if E.LSM:Fetch('font', E.db.general.font) then
						r:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
					end
					if rText and rText:find('v0') then
						r:Hide()
					elseif rText == 'Prev' or rText == 'Next' then
						regionText = rText
					end
				end
			end

			local p1 = select(1, child:GetPoint())
			local text = child:GetText()
			local tex = child:GetNormalTexture() and child:GetNormalTexture():GetTexture()
			local texStr = tex and tostring(tex) or ''

			--close button
			if child ~= main._eltruismDungeonTab and p1 == 'TOPRIGHT' and (not text or text == '') and child:GetWidth() >= 20 and child:GetWidth() <= 40 and child:GetHeight() <= 40 then
				S:HandleCloseButton(child)
				child:ClearAllPoints()
				child:SetPoint('TOPRIGHT', main, 'TOPRIGHT', -4, -4)

			--prev button
			elseif text == 'Prev' then
				S:HandleButton(child)
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
					if not child.shadow then
						ElvUI_EltreumUI:CreateFastShadow(child, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end

			--text-only prev button
			elseif not text and regionText == 'Prev' then
				child:ClearAllPoints()
				child:SetPoint('TOPRIGHT', main, 'TOPRIGHT', -84, -4)
				child:SetFrameLevel(main:GetFrameLevel() + 10)

			--next button
			elseif text == 'Next' then
				S:HandleButton(child)
				if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
					if not child.shadow then
						ElvUI_EltreumUI:CreateFastShadow(child, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end

			--text-only next button
			elseif not text and regionText == 'Next' then
				child:SetFrameLevel(main:GetFrameLevel() + 10)

			--gear / options button
			elseif child:GetWidth() == 16 and child:GetHeight() == 16 and (texStr:find('UI%-OptionsButton') or p1 == 'LEFT' or p1 == 'TOPLEFT') then
				if child:GetNormalTexture() then
					child:GetNormalTexture():SetVertexColor(1, 1, 1, 0.8)
					child:HookScript('OnEnter', function()
						child:GetNormalTexture():SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 1)
					end)
					child:HookScript('OnLeave', function()
						child:GetNormalTexture():SetVertexColor(1, 1, 1, 0.8)
					end)
				end
				child:HookScript('OnClick', function()
					E:Delay(0, function()
						SkinSettingsPanel()
					end)
				end)
			end
		elseif child:IsObjectType('Frame') then
			if child.MinimizeButton and child.MaximizeButton then
				if S.HandleMaxMinFrame then
					S:HandleMaxMinFrame(child)
				end
			end
		end
	end

	--scroll bar
	if scrollFrame and scrollFrame.ScrollBar then
		S:HandleScrollBar(scrollFrame.ScrollBar)
		if scrollFrame.ScrollBar.thumbTexture then
			scrollFrame.ScrollBar.thumbTexture:SetTexture(E.Media.Textures.Melli)
			scrollFrame.ScrollBar.thumbTexture:SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 1)
		end
	end

	--route dropdown
	local routeDD = _G['FollowTheArrowRouteDropdown']
	if routeDD then
		S:HandleDropDownBox(routeDD)
		if routeDD.backdrop and E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
			if not routeDD.backdrop.shadow then
				ElvUI_EltreumUI:CreateFastShadow(routeDD.backdrop, E.db.ElvUI_EltreumUI.skins.shadow.length)
			end
		end

		local ddText = _G['FollowTheArrowRouteDropdownText']
		if ddText and routeDD.backdrop then
			local function FixDropdownText()
				if ddText._eltruismFixing then return end
				ddText._eltruismFixing = true
				ddText:ClearAllPoints()
				ddText:SetPoint('LEFT', routeDD.backdrop, 'LEFT', 6, 0)
				ddText:SetPoint('RIGHT', routeDD.backdrop, 'RIGHT', -22, 0)
				ddText:SetJustifyH('LEFT')
				ddText:SetWidth(0)
				if E.LSM:Fetch('font', E.db.general.font) then
					ddText:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
				end
				ddText._eltruismFixing = nil
			end

			--hook SetPoint to prevent EnsureDropdownLeftJustify / UIDropDownMenu_JustifyText from misaligning
			hooksecurefunc(ddText, 'SetPoint', function(_, _, relTo)
				if ddText._eltruismFixing then return end
				if relTo ~= routeDD.backdrop then
					FixDropdownText()
				end
			end)

			--hook SetWidth to prevent UIDropDownMenu_SetWidth from constraining text
			hooksecurefunc(ddText, 'SetWidth', function(_, width)
				if ddText._eltruismFixing then return end
				if width and width > 0 then
					FixDropdownText()
				end
			end)

			--hook UIDropDownMenu_SetText to ensure font & alignment persist on guide change
			hooksecurefunc('UIDropDownMenu_SetText', function(frame)
				if frame == routeDD and ddText then
					FixDropdownText()
				end
			end)

			--hook UIDropDownMenu_SetWidth to ensure text is never constrained
			hooksecurefunc('UIDropDownMenu_SetWidth', function(frame)
				if frame == routeDD and ddText then
					FixDropdownText()
				end
			end)

			FixDropdownText()
		end
	end

	--fonts & underline
	for _, region in pairs({ main:GetRegions() }) do
		if region:IsObjectType('FontString') then
			if E.LSM:Fetch('font', E.db.general.font) then
				if region:GetText() == 'Follow The Arrow' then
					region:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize + 3, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
				else
					region:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
				end
			end
		elseif region:IsObjectType('Texture') and region:GetHeight() == 2 then
			region:SetColorTexture(valuecolors.r, valuecolors.g, valuecolors.b, 0.6)
		end
	end

	--hook scrollChild SetHeight to skin dynamically created/refreshed rows
	if scrollChild and not scrollChild._eltruismHooked then
		hooksecurefunc(scrollChild, 'SetHeight', function(self)
			SkinRows(self)
			UpdateMainWindowTextOnly(main)
		end)
		scrollChild._eltruismHooked = true
		SkinRows(scrollChild)
	end

	main:HookScript('OnShow', function()
		UpdateMainWindowTextOnly(main)
		if scrollChild then
			SkinRows(scrollChild)
		end
	end)

	main.IsSkinned = true
end

--skin guide arrow
local function SkinGuideArrow(guideArrow)
	if not guideArrow or guideArrow.IsSkinned then return end
	if E.LSM:Fetch('font', E.db.general.font) then
		for _, region in pairs({ guideArrow:GetRegions() }) do
			if region:IsObjectType('FontString') then
				region:SetFont(E.LSM:Fetch('font', E.db.general.font), E.db.general.fontSize, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
			end
		end
	end
	guideArrow.IsSkinned = true
end

--skin FollowTheArrow
function ElvUI_EltreumUI:EltruismFollowTheArrow()
	if E.db.ElvUI_EltreumUI.skins.followthearrow then
		--delay to ensure frames exist
		E:Delay(0, function()
			if _G['FollowTheArrowMainFrame'] then
				SkinFollowTheArrowMainFrame(_G['FollowTheArrowMainFrame'])
			end
			if _G['FTA_GuideArrow'] then
				SkinGuideArrow(_G['FTA_GuideArrow'])
			end
			if _G['FollowTheArrow_ImagePopup'] then
				SkinImagePopup(_G['FollowTheArrow_ImagePopup'])
			end
			SkinSettingsPanel()
		end)

		--hook minimap button to skin main frame if opened later
		if _G['FollowTheArrowMinimapButton'] then
			_G['FollowTheArrowMinimapButton']:HookScript('OnClick', function()
				if _G['FollowTheArrowMainFrame'] then
					SkinFollowTheArrowMainFrame(_G['FollowTheArrowMainFrame'])
					UpdateMainWindowTextOnly(_G['FollowTheArrowMainFrame'])
				end
			end)
		end
	end
end
S:AddCallbackForAddon('FollowTheArrow', "EltruismFollowTheArrow", ElvUI_EltreumUI.EltruismFollowTheArrow)
