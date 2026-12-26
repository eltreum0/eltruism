local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local TT = E:GetModule('Tooltip')
local _G = _G
local next = _G.next
local select = _G.select
local hooksecurefunc = _G.hooksecurefunc

local function SkinBindSummary(summary)
	summary.Background:SetAlpha(0)
	summary:SetTemplate('Transparent')
	S:HandleIcon(summary.Icon, true)
end

local function SkinBindingRow(button)
	if button.IsSkinned then return end
	button.Background:SetAlpha(0)
	button:CreateBackdrop('Transparent')
	button.backdrop:SetInside(button, 1, 1)
	S:HandleIcon(button.Icon, true)
	S:HandleButton(button.DeleteButton, nil, true)
	button.DeleteButton.Icon:Size(10)
	button.DeleteButton.Icon:SetVertexColor(1, 0.25, 0.25)
	button.IsSkinned = true
end

local function OnBindingRowInit(_, button)
	SkinBindingRow(button)
end

local function SkinMacroIcon(button)
	if not button.IsSkinned then
		button:CreateBackdrop()
		button:StyleButton(nil, true, true)
		button.SelectedTexture:SetColorTexture(1, 0.82, 0, 0.45)
		button.SelectedTexture:SetInside(button)
		button.IsSkinned = true
	end
	local normal = button:GetNormalTexture()
	if normal then
		normal:SetTexCoords()
		normal:SetInside(button)
	end
end

local function OnMacroIconInit(_, button)
	SkinMacroIcon(button)
end

local function SkinSpecCheckboxes(editPage)
	for i = 1, #editPage.specCheckboxes do
		S:HandleCheckBox(editPage.specCheckboxes[i])
	end
end

local function SkinSettingsRow(row)
	if row.check and not row.check.IsSkinned then
		S:HandleCheckBox(row.check)
	end
	if row.dropdown and not row.dropdown.IsSkinned then
		S:HandleButton(row.dropdown, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, true, 'right')
	end
	if row.editbox and not row.editbox.backdrop then
		S:HandleEditBox(row.editbox)
	end
	if row.editButton and not row.editButton.IsSkinned then
		S:HandleButton(row.editButton)
	end
end

local function SkinSettingsScrollBox(scrollBox)
	scrollBox:ForEachFrame(SkinSettingsRow)
end

local function SkinSettingsList(container)
	for i = 1, container:GetNumChildren() do
		local child = select(i, container:GetChildren())
		if child.ForEachFrame then
			hooksecurefunc(child, 'Update', SkinSettingsScrollBox)
			SkinSettingsScrollBox(child)
		elseif child.GetThumb then
			S:HandleTrimScrollBar(child)
		end
	end
end

local function OnBlacklistRowInit(_, row)
	S:HandleCheckBox(row.CheckButton)
end

local function SkinCliqueTab()
	local tab = _G.CliqueSpellbookTabButton
	if not tab or tab.EltruismSkin then return end

	tab:StripTextures()
	tab:SetTemplate()
	tab:StyleButton(nil, true)
	tab:SetNormalTexture([[Interface\AddOns\Clique\images\icon_square_64]])
	local normal = tab:GetNormalTexture()
	S:HandleIcon(normal)
	normal:SetInside()

	local db = E.db.ElvUI_EltreumUI
	if db.skins.shadow.enable and not db.borders.universalborders and not db.skins.shadow.universalshadows and not tab.shadow then
		ElvUI_EltreumUI:CreateFastShadow(tab, db.skins.shadow.length, db.skins.shadow)
	end
	tab.EltruismSkin = true
end

local function SkinClique(config)
	local bindingFrame = config.ui
	if bindingFrame.IsSkinned then return end

	local db = E.db.ElvUI_EltreumUI
	local shadowDB = db.skins.shadow
	local wantShadow = shadowDB.enable and not db.borders.universalborders and not shadowDB.universalshadows

	--main window and tooltip
	S:HandlePortraitFrame(bindingFrame)
	if bindingFrame.PortraitContainer then
		bindingFrame.PortraitContainer:Hide()
	end
	if wantShadow and not bindingFrame.shadow then
		ElvUI_EltreumUI:CreateFastShadow(bindingFrame, shadowDB.length, shadowDB)
	end
	TT:SetStyle(bindingFrame.tooltip)

	--action catalog window
	local catalog = config.CatalogWindow.frame
	S:HandleFrame(catalog)
	catalog:ClearAllPoints()
	catalog:Point('LEFT', bindingFrame, 'RIGHT', 2, 0)
	if wantShadow and not catalog.shadow then
		ElvUI_EltreumUI:CreateFastShadow(catalog, shadowDB.length, shadowDB)
	end

	S:HandleNextPrevButton(catalog.prev, 'left', nil, true, nil, nil, 24)
	S:HandleNextPrevButton(catalog.next, 'right', nil, true, nil, nil, 24)
	S:HandleEditBox(catalog.searchBox)
	S:HandleButton(catalog.filterButton, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, true, 'right')

	S:HandleCloseButton(catalog.filterButton.ResetButton)
	catalog.filterButton.ResetButton:ClearAllPoints()
	catalog.filterButton.ResetButton:Point('CENTER', catalog.filterButton, 'TOPRIGHT', 0, 0)

	for i = 1, #catalog.buttons do
		local btn = catalog.buttons[i]
		btn:CreateBackdrop()
		btn:StyleButton(nil, true)
		S:HandleIcon(btn.background)
		btn.background:SetInside()
	end

	if catalog.tabSystem then
		for _, tab in next, catalog.tabSystem.tabs do
			S:HandleTab(tab)
		end
	end

	--browse page
	local browsePage = config.BrowsePage
	local browse = browsePage.frame
	S:HandleButton(browse.AddButton)
	S:HandleButton(browse.EditButton)
	S:HandleButton(browse.QuickbindMode)
	S:HandleButton(browse.OptionsButton, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, true, 'right')
	S:HandleEditBox(browse.SearchBox)
	browse.SearchBox:ClearAllPoints()
	browse.SearchBox:Point('TOPLEFT', browse, 'TOPLEFT', 12, -40)
	browse.SearchBox:Point('RIGHT', browse.OptionsButton, 'LEFT', -10, 0)

	browse.background:StripTextures()
	browse.background:SetTemplate('Transparent')
	S:HandleTrimScrollBar(browse.scrollbar)

	browse.bindConfigWarning:StripTextures()
	browse.bindConfigWarning:SetTemplate('Transparent')
	browse.bindConfigWarning:SetBackdropColor(0.25, 0.05, 0.05, 0.9)
	browse.bindConfigWarning:SetBackdropBorderColor(0.9, 0.15, 0.15, 1)

	browse.quickBindHelpBox:StripTextures()
	browse.quickBindHelpBox:SetTemplate('Transparent')
	if wantShadow and not browse.quickBindHelpBox.shadow then
		ElvUI_EltreumUI:CreateFastShadow(browse.quickBindHelpBox, shadowDB.length, shadowDB)
	end

	browse.scrollFrame:ForEachFrame(SkinBindingRow)
	hooksecurefunc(browsePage, 'InitializeBindingRow', OnBindingRowInit)

	--edit page
	local editPage = config.EditPage
	local edit = editPage.frame
	S:HandleButton(edit.SaveButton)
	S:HandleButton(edit.CancelButton)
	S:HandleButton(edit.RemoveRankButton)
	S:HandleButton(edit.changeBinding)
	S:HandleButton(edit.editMacro)
	SkinBindSummary(edit.bindSummary)

	edit.changeBindingArrow:StripTextures()
	edit.changeBindingHelpBox:StripTextures()
	edit.changeBindingHelpBox:SetTemplate('Transparent')
	edit.addBindingHelpBox:StripTextures()
	edit.addBindingHelpBox:SetTemplate('Transparent')
	if wantShadow then
		if not edit.changeBindingHelpBox.shadow then
			ElvUI_EltreumUI:CreateFastShadow(edit.changeBindingHelpBox, shadowDB.length, shadowDB)
		end
		if not edit.addBindingHelpBox.shadow then
			ElvUI_EltreumUI:CreateFastShadow(edit.addBindingHelpBox, shadowDB.length, shadowDB)
		end
	end

	for _, radios in next, { editPage.whereRadios, editPage.unitsRadios, editPage.whenRadios, editPage.specRadios } do
		for i = 1, #radios do
			S:HandleRadioButton(radios[i])
		end
	end
	SkinSpecCheckboxes(editPage)
	hooksecurefunc(editPage, 'CreateSpecCheckboxes', SkinSpecCheckboxes)

	edit.result.Background:SetAlpha(0)
	edit.result:SetTemplate('Transparent')

	--edit macro page
	local editMacroPage = config.EditMacroPage
	local editMacro = editMacroPage.frame
	S:HandleButton(editMacro.SaveButton)
	S:HandleButton(editMacro.CancelButton)
	editMacro.CancelButton:ClearAllPoints()
	editMacro.CancelButton:Point('RIGHT', editMacro.SaveButton, 'LEFT', -4, 0)
	SkinBindSummary(editMacro.bindSummary)
	editMacro.background:StripTextures()
	editMacro.background:SetTemplate('Transparent')
	S:HandleTrimScrollBar(editMacro.iconScrollFrame.scrollbar)
	editMacro.iconScrollFrame:ForEachFrame(SkinMacroIcon)
	hooksecurefunc(editMacroPage, 'MacroIconButton_Initializer', OnMacroIconInit)

	editMacro.EditBox:StripTextures()
	editMacro.EditBox:SetTemplate('Transparent')
	S:HandleTrimScrollBar(editMacro.EditBox.ScrollBar)

	--settings list pages
	local general = config.GeneralOptionsPage.frame
	S:HandleButton(general.backButton)
	SkinSettingsList(general.listContainer)

	local blizzFrames = config.BlizzFramesPage.frame
	S:HandleButton(blizzFrames.backButton)
	SkinSettingsList(blizzFrames.listContainer)

	local denylist = config.DenylistPage.frame
	S:HandleButton(denylist.backButton)
	S:HandleButton(denylist.selectAll)
	S:HandleButton(denylist.selectNone)
	SkinSettingsList(denylist.listContainer)

	local profile = config.ProfilePage.frame
	S:HandleButton(profile.backButton)
	SkinSettingsList(profile.listContainer)

	--changelog page
	local changelog = config.ChangelogPage.frame
	S:HandleButton(changelog.backButton)
	S:HandleCheckBox(changelog.dontShow)
	changelog.editBox:StripTextures()
	changelog.editBox:SetTemplate('Transparent')
	S:HandleTrimScrollBar(changelog.editBox.ScrollBar)

	bindingFrame.IsSkinned = true
end

local function SkinGeneralOptionsPanel(panel)
	if panel.IsSkinned then return end
	if panel.clickDirectionDD then
		S:HandleDropDownBox(panel.clickDirectionDD, 200)
	end
	if panel.tooltipAnchorDD then
		S:HandleDropDownBox(panel.tooltipAnchorDD, 200)
	end
	for _, key in next, { 'disableDuringHousing', 'enableGamePad', 'showBindingTooltip', 'stopcastingfix', 'keyBindingMouseover', 'dismissTargetMenuWarning' } do
		if panel[key] then
			S:HandleCheckBox(panel[key])
		end
	end
	panel.IsSkinned = true
end

local function SkinBlizzFramesPanel(panel)
	if panel.IsSkinned then return end
	for _, key in next, { 'statusBarFix', 'PlayerFrame', 'PetFrame', 'TargetFrame', 'TargetFrameToT', 'party', 'compactraid', 'boss', 'FocusFrame', 'FocusFrameToT', 'arena' } do
		if panel[key] then
			S:HandleCheckBox(panel[key])
		end
	end
	panel.IsSkinned = true
end

local function SkinBlacklistPanel(panel)
	if panel.IsSkinned then return end
	panel.background:StripTextures()
	panel.background:SetTemplate('Transparent')
	S:HandleTrimScrollBar(panel.scrollbar)
	S:HandleButton(panel.selectall)
	S:HandleButton(panel.selectnone)
	panel.scrollFrame:ForEachFrame(OnBlacklistRowInit)
	hooksecurefunc(panel, 'InitializeCheckboxRow', OnBlacklistRowInit)
	panel.IsSkinned = true
end

--skin Clique
function ElvUI_EltreumUI:EltruismClique()
	if not E.db.ElvUI_EltreumUI.skins.clique then return end

	local Clique = _G.Clique
	local config = Clique:GetBindingConfig()
	hooksecurefunc(config, 'InitializeLayout', SkinClique)
	if config.ui and config.ui.initialized then
		SkinClique(config)
	end

	hooksecurefunc(Clique, 'ShowSpellBookButton', SkinCliqueTab)
	SkinCliqueTab()

	local optpanels = Clique.optpanels
	hooksecurefunc(optpanels.GENERAL, 'CreateOptions', SkinGeneralOptionsPanel)
	if optpanels.GENERAL.initialized then
		SkinGeneralOptionsPanel(optpanels.GENERAL)
	end

	hooksecurefunc(optpanels.BLIZZFRAMES, 'CreateOptions', SkinBlizzFramesPanel)
	if optpanels.BLIZZFRAMES.initialized then
		SkinBlizzFramesPanel(optpanels.BLIZZFRAMES)
	end

	hooksecurefunc(optpanels.BLACKLIST, 'CreateOptions', SkinBlacklistPanel)
	if optpanels.BLACKLIST.initialized then
		SkinBlacklistPanel(optpanels.BLACKLIST)
	end
end
S:AddCallbackForAddon('Clique', 'EltruismClique', ElvUI_EltreumUI.EltruismClique)
