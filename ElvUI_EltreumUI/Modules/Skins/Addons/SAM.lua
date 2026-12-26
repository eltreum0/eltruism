local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local TT = E:GetModule('Tooltip')
local _G = _G
local pi = _G.math.pi
local hooksecurefunc = _G.hooksecurefunc
local valuecolors = E.myClassColor

local function SkinHybridButtons(scrollFrame, template)
	if template == 'SimpleAddonManagerAddonItem' then
		local buttons = scrollFrame.buttons
		for i = 1, #buttons do
			local item = buttons[i]
			if not item.IsSkinned then
				S:HandleCheckBox(item.EnabledButton)
				item.EnabledButton.CheckedTexture = item.EnabledButton:GetCheckedTexture()
				S:HandleCollapseTexture(item.ExpandOrCollapseButton, nil, true)
				item.HighlightTexture:SetTexture(E.media.normTex)
				item.HighlightTexture:SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 0.3)
				item.IsSkinned = true
			end
		end
	elseif template == 'SimpleAddonManagerCategoryItem' then
		local buttons = scrollFrame.buttons
		for i = 1, #buttons do
			local item = buttons[i]
			if not item.IsSkinned then
				S:HandleCheckBox(item.EnabledButton)
				item.HighlightTexture:SetTexture(E.media.normTex)
				item.HighlightTexture:SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 0.3)
				item.IsSkinned = true
			end
		end
	end
end

local function SkinDropDownList(level)
	local prefix = 'ElioteDDM_DropDownList' .. level
	local list = _G[prefix]
	if not list or list.IsSkinned then return end

	if _G[prefix .. 'MenuBackdrop'] then
		S:HandleFrame(_G[prefix .. 'MenuBackdrop'])
	end
	if _G[prefix .. 'Backdrop'] then
		S:HandleFrame(_G[prefix .. 'Backdrop'])
	end

	local db = E.db.ElvUI_EltreumUI
	if db.skins.shadow.enable and not db.borders.universalborders and not db.skins.shadow.universalshadows and not list.shadow then
		ElvUI_EltreumUI:CreateFastShadow(list, db.skins.shadow.length, db.skins.shadow)
	end
	list.IsSkinned = true
end

local function OnDropDownCreateFrames(level)
	for i = 1, level do
		SkinDropDownList(i)
	end
end

local function SkinSAMInitialized(frame)
	if frame.EltruismSkinned then return end

	if frame.CharacterDropDown then
		S:HandleDropDownBox(frame.CharacterDropDown, 120, 'Transparent')
	end
	if frame.Sizer then
		S:HandleNextPrevButton(frame.Sizer, 'down', nil, true, nil, nil, 14)
		frame.Sizer:GetNormalTexture():SetRotation(pi * 1.25)
		frame.Sizer:GetPushedTexture():SetRotation(pi * 1.25)
	end

	S:HandleButton(frame.SetsButton)
	S:HandleEditBox(frame.SearchBox)
	S:HandleScrollBar(frame.AddonListFrame.ScrollFrame.ScrollBar)
	S:HandleButton(frame.ConfigButton)
	S:HandleButton(frame.CategoryButton)
	S:HandleButton(frame.CategoryFrame.NewButton)
	S:HandleButton(frame.CategoryFrame.SelectAllButton)
	S:HandleButton(frame.CategoryFrame.ClearSelectionButton)
	S:HandleScrollBar(frame.CategoryFrame.ScrollFrame.ScrollBar)
	S:HandleButton(frame.CancelButton)
	S:HandleButton(frame.OkButton)
	S:HandleButton(frame.DisableAllButton)
	S:HandleButton(frame.EnableAllButton)

	S:HandleNextPrevButton(frame.ResultOptionsButton, 'down', nil, true, nil, nil, 20)
	frame.ResultOptionsButton:SetTemplate()

	for _, button in _G.next, {
		frame.ProfilerFrame.Left.CurrentCPUButton,
		frame.ProfilerFrame.Left.AverageCPUButton,
		frame.ProfilerFrame.Right.EncounterCPUButton,
		frame.ProfilerFrame.Right.PeakCPUButton,
	} do
		local highlight = button:GetHighlightTexture()
		highlight:SetTexture(E.media.normTex)
		highlight:SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 0.3)
	end

	SkinHybridButtons(frame.AddonListFrame.ScrollFrame, 'SimpleAddonManagerAddonItem')
	SkinHybridButtons(frame.CategoryFrame.ScrollFrame, 'SimpleAddonManagerCategoryItem')

	frame.EltruismSkinned = true
end

--skin simple addon manager
function ElvUI_EltreumUI:EltruismSAM()
	if not E.db.ElvUI_EltreumUI.skins.sam then return end

	local sam = _G.SimpleAddonManager
	S:HandleFrame(sam)
	local db = E.db.ElvUI_EltreumUI
	if db.skins.shadow.enable and not db.borders.universalborders and not db.skins.shadow.universalshadows and not sam.shadow then
		ElvUI_EltreumUI:CreateFastShadow(sam, db.skins.shadow.length, db.skins.shadow)
	end

	TT:SetStyle(_G.SAM_ADDON_LIST_TOOLTIP)

	hooksecurefunc(sam, 'Initialize', SkinSAMInitialized)
	if sam.initialized then
		SkinSAMInitialized(sam)
	end

	hooksecurefunc('HybridScrollFrame_CreateButtons', SkinHybridButtons)

	local SAMDropdown = _G.LibStub('ElioteDropDownMenu-1.0')
	OnDropDownCreateFrames(SAMDropdown.UIDROPDOWNMENU_MAXLEVELS)
	hooksecurefunc(SAMDropdown, 'UIDropDownMenu_CreateFrames', OnDropDownCreateFrames)
end
S:AddCallbackForAddon('SimpleAddonManager', 'EltruismSAM', ElvUI_EltreumUI.EltruismSAM)
