local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local select = _G.select
local unpack = _G.unpack
local valuecolors = E.myClassColor

local function SkinScrollBar(scrollBar)
	S:HandleScrollBar(scrollBar)
	if scrollBar.Thumb then
		scrollBar.Thumb:SetTexture(E.Media.Textures.Melli)
		scrollBar.Thumb:SetVertexColor(valuecolors.r, valuecolors.g, valuecolors.b, 1)
	end
end

local function SkinModulesButton(button)
	for i = 1, select("#", button:GetRegions()) do
		local region = select(i, button:GetRegions())
		if region:IsObjectType("Texture") then
			local layer = region:GetDrawLayer()
			if layer == "OVERLAY" or layer == "BACKGROUND" then
				region:Kill()
			elseif layer == "ARTWORK" then
				region:SetTexCoord(unpack(E.TexCoords))
				region:ClearAllPoints()
				region:SetInside(button)
			end
		end
	end
	button:SetSize(20, 20)
	button:ClearAllPoints()
	button:SetPoint("TOPLEFT", button:GetParent(), "TOPLEFT", 6, -4)
	S:HandleButton(button)
end

--based on meeting horn skin
function ElvUI_EltreumUI:EltruismBagSync()
	if E.db.ElvUI_EltreumUI.skins.bagsync then

		local f = _G.BagSync

		--delay until PLAYER_LOGIN has created BagSync's module frames
		E:Delay(0, function()
			local Search = f:GetModule("Search")
			S:HandleFrame(Search.frame)
			S:HandleCloseButton(Search.frame.closeBtn)
			S:HandleEditBox(Search.frame.SearchBox)
			S:HandleButton(Search.frame.PlusButton)
			S:HandleButton(Search.frame.RefreshButton)
			S:HandleButton(Search.frame.HelpButton)
			S:HandleButton(Search.frame.searchFiltersBtn)
			S:HandleButton(Search.frame.resetButton)
			SkinModulesButton(Search.frame.modulesButton)
			SkinScrollBar(Search.scrollFrame.scrollBar)

			S:HandleFrame(Search.warningFrame)

			S:HandleFrame(Search.helpFrame)
			SkinScrollBar(Search.helpFrame.ScrollFrame.ScrollBar)

			S:HandleFrame(Search.savedSearch)
			S:HandleButton(Search.savedSearch.addSavedBtn)
			SkinScrollBar(Search.savedSearch.scrollFrame.scrollBar)

			local SearchFilters = f:GetModule("SearchFilters")
			S:HandleFrame(SearchFilters.frame)
			S:HandleCloseButton(SearchFilters.frame.closeBtn)
			S:HandleEditBox(SearchFilters.frame.SearchBox)
			S:HandleButton(SearchFilters.frame.PlusButton)
			S:HandleButton(SearchFilters.frame.RefreshButton)
			S:HandleButton(SearchFilters.frame.selectAllButton)
			S:HandleButton(SearchFilters.frame.resetButton)
			SkinScrollBar(SearchFilters.playerScroll.scrollBar)
			SkinScrollBar(SearchFilters.locationScroll.scrollBar)

			local Currency = f:GetModule("Currency")
			S:HandleFrame(Currency.frame)
			S:HandleCloseButton(Currency.frame.closeBtn)
			SkinScrollBar(Currency.scrollFrame.scrollBar)

			local Professions = f:GetModule("Professions")
			S:HandleFrame(Professions.frame)
			S:HandleCloseButton(Professions.frame.closeBtn)
			S:HandleEditBox(Professions.frame.recipeSearchBox)
			S:HandleButton(Professions.frame.recipeSearchBtn)
			S:HandleButton(Professions.frame.clearSearchBtn)
			SkinScrollBar(Professions.scrollFrame.scrollBar)

			local Recipes = f:GetModule("Recipes")
			S:HandleFrame(Recipes.frame)
			S:HandleCloseButton(Recipes.frame.closeBtn)
			SkinScrollBar(Recipes.scrollFrame.scrollBar)

			local Blacklist = f:GetModule("Blacklist")
			S:HandleFrame(Blacklist.frame)
			S:HandleCloseButton(Blacklist.frame.closeBtn)
			S:HandleDropDownBox(Blacklist.frame.guildDD, Blacklist.frame.guildDD:GetWidth(), nil, true)
			Blacklist.frame.addGuildBtn:ClearAllPoints()
			Blacklist.frame.addGuildBtn:SetPoint("LEFT", Blacklist.frame.guildDD.backdrop, "RIGHT", 4, 0)
			S:HandleButton(Blacklist.frame.addGuildBtn)
			S:HandleButton(Blacklist.frame.addItemIDBtn)
			S:HandleEditBox(Blacklist.frame.itemIDBox)
			SkinScrollBar(Blacklist.scrollFrame.scrollBar)

			local Whitelist = f:GetModule("Whitelist")
			S:HandleFrame(Whitelist.frame)
			S:HandleCloseButton(Whitelist.frame.closeBtn)
			S:HandleButton(Whitelist.frame.addItemIDBtn)
			S:HandleEditBox(Whitelist.frame.itemIDBox)
			SkinScrollBar(Whitelist.scrollFrame.scrollBar)
			S:HandleFrame(Whitelist.warningFrame)

			local Gold = f:GetModule("Gold")
			S:HandleFrame(Gold.frame)
			S:HandleCloseButton(Gold.frame.closeBtn)
			SkinScrollBar(Gold.scrollFrame.scrollBar)

			local Profiles = f:GetModule("Profiles")
			S:HandleFrame(Profiles.frame)
			S:HandleCloseButton(Profiles.frame.closeBtn)
			SkinScrollBar(Profiles.scrollFrame.scrollBar)

			local SortOrder = f:GetModule("SortOrder")
			S:HandleFrame(SortOrder.frame)
			S:HandleCloseButton(SortOrder.frame.closeBtn)
			SkinScrollBar(SortOrder.scrollFrame.scrollBar)
			for i = 1, #SortOrder.scrollFrame.buttons do
				S:HandleEditBox(SortOrder.scrollFrame.buttons[i].SortBox)
			end
			S:HandleFrame(SortOrder.warningFrame)

			local Details = f:GetModule("Details")
			S:HandleFrame(Details.frame)
			S:HandleCloseButton(Details.frame.closeBtn)
			SkinScrollBar(Details.scrollFrame.scrollBar)

			local Debug = f:GetModule("Debug")
			S:HandleFrame(Debug.frame)
			S:HandleCloseButton(Debug.frame.closeBtn)
			SkinScrollBar(Debug.scrollFrame.scrollBar)
			S:HandleFrame(Debug.optionsFrame)
			S:HandleCheckBox(Debug.optionsFrame.enableDebugChk)
			S:HandleCheckBox(Debug.optionsFrame.disableCacheChk)
			for i = 1, #Debug.optionsFrame.debugLevels do
				S:HandleCheckBox(Debug.optionsFrame.debugLevels[i])
			end
			S:HandleButton(Debug.optionsFrame.dumpOptions)
			S:HandleButton(Debug.optionsFrame.iterateUnits)
			S:HandleButton(Debug.optionsFrame.dumpTotals)
			S:HandleButton(Debug.optionsFrame.addonList)
			S:HandleButton(Debug.optionsFrame.exportBtn)
			S:HandleButton(Debug.optionsFrame.clearBtn)
			S:HandleFrame(Debug.frame.exportFrame)
			SkinScrollBar(Debug.frame.exportFrame.ScrollFrame.ScrollBar)

			--shadows
			if E.db.ElvUI_EltreumUI.skins.shadow.enable and not E.db.ElvUI_EltreumUI.borders.universalborders then
				local shadowLength = E.db.ElvUI_EltreumUI.skins.shadow.length
				local shadowFrames = {
					Search.frame,
					Search.warningFrame,
					Search.helpFrame,
					Search.savedSearch,
					SearchFilters.frame,
					Currency.frame,
					Professions.frame,
					Recipes.frame,
					Blacklist.frame,
					Whitelist.frame,
					Whitelist.warningFrame,
					Gold.frame,
					Profiles.frame,
					SortOrder.frame,
					SortOrder.warningFrame,
					Details.frame,
					Debug.frame,
					Debug.optionsFrame,
					Debug.frame.exportFrame,
				}
				for i = 1, #shadowFrames do
					if not shadowFrames[i].shadow then
						ElvUI_EltreumUI:CreateFastShadow(shadowFrames[i], shadowLength)
					end
				end
			end
		end)
	end
end
S:AddCallbackForAddon('BagSync', "EltruismBagSync", ElvUI_EltreumUI.EltruismBagSync)
