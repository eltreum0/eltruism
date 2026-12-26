local E = unpack(ElvUI)
local _G = _G
local pairs = _G.pairs
local ipairs = _G.ipairs
local select = _G.select
local CreateFrame = _G.CreateFrame
local hooksecurefunc = _G.hooksecurefunc
local C_Timer = _G.C_Timer
local ShouldAurasBeSecret = _G.C_Secrets and _G.C_Secrets.ShouldAurasBeSecret
local ShouldCooldownsBeSecret = _G.C_Secrets and _G.C_Secrets.ShouldCooldownsBeSecret
local IsAddOnLoaded = (_G.C_AddOns and _G.C_AddOns.IsAddOnLoaded) or _G.IsAddOnLoaded

local S = ElvUI_EltreumUI.ShadowHelpers
local AddShadow = S.AddShadow
local HideShadow = S.HideShadow
local AnchorShadow = S.AnchorShadow
local ShadowChildren = S.ShadowChildren

local EltruismBlizzShadows
local timermonitor
local blizzShadowsRegistered = false
local timerMonitorRegistered = false
local elvuiConfigShadowHooked = false
local statusReportShadowHooked = false
local hookedCooldownShadowViewers = {}
local cooldownManagerShadowsPending = false
local cooldownManagerShadowEvents
local SetupCooldownManagerShadows

--shadow weakauras options when windtools skins it
local function SkinWeakAurasOptions(length, shadowDB)
	if IsAddOnLoaded("ElvUI_WindTools") and E.private.WT.skins.addons.weakAuras then
		E:Delay(0, function()
			local db = shadowDB or E.db.ElvUI_EltreumUI.skins.shadow
			AddShadow(_G["WeakAurasOptions"], length or db.length, db)
		end)
	end
end

--blizzard addons
local blizzShadowData = {
	["Blizzard_DamageMeter"] = {
		backdrops = { "DamageMeterSessionWindow1" },
	},
	["Blizzard_Transmog"] = {
		frames = { "TransmogFrame" },
	},
	["Blizzard_HousingCornerstone"] = {
		frames = { "HousingCornerstoneVisitorFrame", "HousingCornerstoneHouseInfoFrame" },
	},
	["Blizzard_HousingHouseSettings"] = {
		frames = { "HousingHouseSettingsFrame" },
	},
	["Blizzard_HousingHouseFinder"] = {
		frames = { "HouseFinderFrame" },
	},
	["Blizzard_HousingModelPreview"] = {
		frames = { "HousingModelPreviewFrame" },
	},
	["Blizzard_HousingDashboard"] = {
		frames = { "HousingDashboardFrame", "HousingVisitCodeFrame", "HousingSubmitShowcaseFrame", "HousingViewShowcaseSubmissionFrame" },
	},
	["Blizzard_HousingGuestbook"] = {
		frames = { "HousingGuestbookFrame" },
	},
	["Blizzard_DelvesDifficultyPicker"] = {
		frames = { "DelvesDifficultyPickerFrame" },
	},
	["Blizzard_ProfessionsBook"] = {
		frames = { "ProfessionsBookFrame" },
	},
	["Blizzard_ScrappingMachineUI"] = {
		frames = { "ScrappingMachineFrame" },
	},
	["Blizzard_EngravingUI"] = {
		backdrops = { "EngravingFrame" },
	},
	["Blizzard_BattlefieldMap"] = {
		backdrops = { "BattleFieldFrame", "BattlefieldMapFrame", "BattlefieldMapTab" },
	},
	["Blizzard_ArtifactUI"] = {
		frames = { "ArtifactFrame" },
		tabs = { "ArtifactFrameTab", 2 },
	},
	["Blizzard_GenericTraitUI"] = {
		frames = { "GenericTraitFrame" },
	},
	["Blizzard_TalkingHeadUI"] = {
		frames = { "TalkingHeadFrame" },
	},
	["Blizzard_ItemInteractionUI"] = {
		frames = { "ItemInteractionFrame" },
	},
	["Blizzard_OrderHallUI"] = {
		frames = { "OrderHallCommandBar", "OrderHallTalentFrame" },
	},
	["Blizzard_DeathRecap"] = {
		frames = { "DeathRecapFrame" },
	},
	["Blizzard_FlightMap"] = {
		frames = { "FlightMapFrame" },
	},
	["Blizzard_ItemSocketingUI"] = {
		frames = { "ItemSocketingFrame" },
	},
	["Blizzard_ItemUpgradeUI"] = {
		frames = { "ItemUpgradeFrame" },
	},
	["Blizzard_ChromieTimeUI"] = {
		frames = { "ChromieTimeFrame" },
	},
	["Blizzard_BlackMarketUI"] = {
		frames = { "BlackMarketFrame" },
	},
	["Blizzard_BindingUI"] = {
		frames = { "KeyBindingFrame" },
	},
	["Blizzard_Calendar"] = {
		frames = { "CalendarFrame", "CalendarViewHolidayFrame", "CalendarContextMenu", "CalendarCreateEventFrame" },
	},
	["Blizzard_GuildControlUI"] = {
		frames = { "CommunitiesGuildLogFrame", "GuildControlUI" },
	},
	["Blizzard_CovenantSanctum"] = {
		frames = { "CovenantSanctumFrame" },
	},
	["Blizzard_Soulbinds"] = {
		frames = { "SoulbindViewer" },
	},
	["Blizzard_Collections"] = {
		frames = { "CollectionsJournal", "ToyBox", "HeirloomsJournal", "PetJournal", "WardrobeFrame", "WardrobeOutfitEditFrame" },
		tabs = { "CollectionsJournalTab", 6 },
	},
	["Blizzard_ReforgingUI"] = {
		frames = { "ReforgingFrame" },
	},
	["Blizzard_ChallengesUI"] = {
		frames = { "PVEFrame", "ChallengesKeystoneFrame" },
	},
	["Blizzard_WeeklyRewards"] = {
		frames = { "WeeklyRewardsFrame" },
	},
	["Blizzard_AuctionHouseUI"] = {
		backdrops = { "AuctionHouseFrameBuyTab", "AuctionHouseFrameSellTab", "AuctionHouseFrameAuctionsTab" },
		frames = { "AuctionHouseFrame" },
	},
	["Blizzard_AuctionUI"] = {
		backdrops = { "AuctionFrame" },
		tabs = { "AuctionFrameTab", 3 },
	},
}

local function ApplyBlizzShadowData(entry, len, shadowDB)
	if entry.frames then
		for i = 1, #entry.frames do
			AddShadow(_G[entry.frames[i]], len, shadowDB)
		end
	end
	if entry.backdrops then
		for i = 1, #entry.backdrops do
			local f = _G[entry.backdrops[i]]
			if f then
				AddShadow(f.backdrop, len, shadowDB)
			end
		end
	end
	if entry.tabs then
		local prefix, count = entry.tabs[1], entry.tabs[2]
		for i = 1, count do
			local tab = _G[prefix..i]
			if tab then
				AddShadow(tab.backdrop, len, shadowDB)
			end
		end
	end
end

local encounterJournalTabNames = {
	"EncounterJournalSuggestTab",
	"EncounterJournalDungeonTab",
	"EncounterJournalRaidTab",
	"EncounterJournalLootJournalTab",
	"EncounterJournalEncounterFrameInfoOverviewTab",
	"EncounterJournalEncounterFrameInfoLootTab",
	"EncounterJournalEncounterFrameInfoBossTab",
	"EncounterJournalEncounterFrameInfoModelTab",
	"EncounterJournalMonthlyActivitiesTab",
}

local blizzShadowHandlers = {
	["Blizzard_SwingTimer"] = function(len, shadowDB)
		if E.private.skins.blizzard.swingTimer then
			local main = _G.SwingTimerMainHandFrame
			if main and main.StatusBar then
				AddShadow(main.StatusBar.backdrop or main.StatusBar, len, shadowDB)
			end
			local off = _G.SwingTimerOffHandFrame
			if off and off.StatusBar then
				AddShadow(off.StatusBar.backdrop or off.StatusBar, len, shadowDB)
			end
			local ranged = _G.SwingTimerRangedFrame
			if ranged and ranged.StatusBar then
				AddShadow(ranged.StatusBar.backdrop or ranged.StatusBar, len, shadowDB)
			end
		end
	end,
	["Blizzard_HousingBulletinBoard"] = function(len, shadowDB)
		local frame = _G.HousingBulletinBoardFrame
		if frame and not frame.shadow then
			local shadow = AddShadow(frame, len, shadowDB)
			--the actual backdrop is the Background and its a texture so i need to do this instead
			if frame.Background then
				shadow:SetPoint("TOPLEFT", frame.Background, "TOPLEFT", -len, len)
				shadow:SetPoint("BOTTOMRIGHT", frame.Background, "BOTTOMRIGHT", len, -len)
			end
		end
	end,
	["Blizzard_HouseEditor"] = function(len, shadowDB)
		local frame = _G.HouseEditorFrame
		if frame and frame.StoragePanel then
			AddShadow(frame.StoragePanel, len, shadowDB)
			if frame.StoragePanel.TabSystem then
				ShadowChildren(len, shadowDB, false, frame.StoragePanel.TabSystem:GetChildren())
			end
		end
	end,
	["Blizzard_PlayerSpells"] = function(len, shadowDB)
		local frame = _G.PlayerSpellsFrame
		if frame then
			AddShadow(frame, len, shadowDB)
			if frame.TabSystem then
				ShadowChildren(len, shadowDB, false, frame.TabSystem:GetChildren())
			end
		end
		AddShadow(_G.HeroTalentsSelectionDialog, len, shadowDB)
	end,
	["Blizzard_AdventureMap"] = function(len, shadowDB)
		local dialog = _G.AdventureMapQuestChoiceDialog
		if dialog then
			AddShadow(dialog.backdrop, len, shadowDB, true)
		end
	end,
	["Blizzard_PerksProgram"] = function(len, shadowDB)
		local perks = _G.PerksProgramFrame
		if not perks then return end
		local products = perks.ProductsFrame
		if products then
			AddShadow(products.PerksProgramProductDetailsContainerFrame, len, shadowDB)
			AddShadow(products.PerksProgramFilter, len, shadowDB)
			AddShadow(products.ProductsScrollBoxContainer, len, shadowDB)
			local currency = products.PerksProgramCurrencyFrame
			if currency and not currency.shadow then
				local shadow = AddShadow(currency, len, shadowDB)
				AnchorShadow(shadow, currency.Icon, currency.Icon, len, len)
			end
		end
		local footer = perks.FooterFrame
		if footer then
			AddShadow(footer.PurchaseButton, len, shadowDB)
			AddShadow(footer.AddToCartButton, len, shadowDB)
			AddShadow(footer.ViewCartButton, len, shadowDB)
			if footer.ToggleHideArmor then
				AddShadow(footer.ToggleHideArmor.backdrop, len, shadowDB)
			end
			AddShadow(footer.LeaveButton, len, shadowDB)
			if footer.ToggleAttackAnimation then
				AddShadow(footer.ToggleAttackAnimation.backdrop, len, shadowDB)
			end
			if footer.ToggleMountSpecial then
				AddShadow(footer.ToggleMountSpecial.backdrop, len, shadowDB)
			end
			local rotate = footer.RotateButtonContainer
			if rotate then
				AddShadow(rotate.RotateRightButton, len, shadowDB)
				AddShadow(rotate.RotateLeftButton, len, shadowDB)
				if footer.TogglePlayerPreview then
					AddShadow(footer.TogglePlayerPreview.backdrop, len, shadowDB)
				end
			end
		end
	end,
	["Blizzard_ProfessionsCustomerOrders"] = function(len, shadowDB)
		local frame = _G.ProfessionsCustomerOrdersFrame
		AddShadow(frame, len, shadowDB)
		if _G.ProfessionsCustomerOrdersFrameBrowseTab then
			AddShadow(_G.ProfessionsCustomerOrdersFrameBrowseTab.backdrop, len, shadowDB)
		end
		if _G.ProfessionsCustomerOrdersFrameOrdersTab then
			AddShadow(_G.ProfessionsCustomerOrdersFrameOrdersTab.backdrop, len, shadowDB)
		end
		if frame and frame.Form then
			AddShadow(frame.Form.QualityDialog, len, shadowDB)
		end
	end,
	["Blizzard_ClassTalentUI"] = function(len, shadowDB)
		local frame = _G.ClassTalentFrame
		if frame and not frame.shadow then
			AddShadow(frame, len, shadowDB)
			if frame.TabSystem then
				ShadowChildren(len, shadowDB, false, frame.TabSystem:GetChildren())
			end
		end
		AddShadow(_G.ClassTalentLoadoutImportDialog, len, shadowDB)
	end,
	["Blizzard_ArchaeologyUI"] = function(len, shadowDB)
		if _G.ArcheologyDigsiteProgressBar then
			AddShadow(_G.ArcheologyDigsiteProgressBar.FillBar, len, shadowDB)
		end
		AddShadow(_G.ArchaeologyFrame, len, shadowDB)
	end,
	["Blizzard_MacroUI"] = function(len, shadowDB)
		local frame = _G.MacroFrame
		if not frame then return end
		if E.Modern or E.Mists or E.TBC or E.Wrath then
			AddShadow(frame, len, shadowDB)
		elseif E.Classic then
			AddShadow(frame.backdrop, len, shadowDB)
		end
	end,
	["Blizzard_GuildBankUI"] = function(len, shadowDB)
		local frame = _G.GuildBankFrame
		if E.Modern or E.Mists or E.TBC or E.Wrath then
			if E.Modern then
				AddShadow(frame, len, shadowDB)
			elseif frame then
				AddShadow(frame.backdrop, len, shadowDB)
			end
			for i = 1, 8 do
				local tab = _G["GuildBankTab"..i]
				if tab then
					AddShadow(tab.Button, len, shadowDB)
				end
			end
			for i = 1, 4 do
				local tab = _G["GuildBankFrameTab"..i]
				if tab then
					AddShadow(tab.backdrop, len, shadowDB)
				end
			end
		elseif frame then
			AddShadow(frame.backdrop, len, shadowDB)
		end
	end,
	["Blizzard_TrainerUI"] = function(len, shadowDB)
		local frame = _G.ClassTrainerFrame
		if frame then
			AddShadow(E.Modern and frame or frame.backdrop, len, shadowDB)
		end
	end,
	["Blizzard_TradeSkillUI"] = function(len, shadowDB)
		local frame = _G.TradeSkillFrame
		if frame then
			AddShadow(E.Modern and frame or frame.backdrop, len, shadowDB)
		end
	end,
	["Blizzard_InspectUI"] = function(len, shadowDB)
		local inspect = _G.InspectFrame
		AddShadow(inspect, len, shadowDB)
		for i = 1, 4 do
			local tab = _G["InspectFrameTab"..i]
			if tab then
				AddShadow(tab.backdrop, len, shadowDB)
			end
		end
		if IsAddOnLoaded("ElvUI_WindTools") and E.db.WT.item.inspect.inspect and inspect and not inspect.EltruismShadowHooked then
			inspect:HookScript("OnShow", function()
				E:Delay(1, function()
					local db = E.db.ElvUI_EltreumUI.skins.shadow
					local shadowLength = db.length
					if inspect.inspectFrame then
						AddShadow(inspect.inspectFrame, shadowLength, db)
						AddShadow(inspect.inspectFrame.statsFrame, shadowLength, db)
						AddShadow(inspect.inspectFrame.inspectFrame, shadowLength, db)
					end
				end)
			end)
			inspect.EltruismShadowHooked = true
		end
	end,
	["Blizzard_TalentUI"] = function(len, shadowDB)
		local frame = _G.PlayerTalentFrame
		if E.Modern then
			AddShadow(frame, len, shadowDB)
		else
			if frame then
				AddShadow(frame.backdrop or frame, len, shadowDB)
			end
			for i = 3, 4 do
				local tab = _G["PlayerTalentFrameTab"..i]
				if tab then
					AddShadow(tab.backdrop, len, shadowDB)
				end
			end
			AddShadow(_G.PlayerSpecTab1, len, shadowDB)
			AddShadow(_G.PlayerSpecTab2, len, shadowDB)
		end
		for i = 1, 2 do
			local tab = _G["PlayerTalentFrameTab"..i]
			if tab then
				AddShadow(tab.backdrop, len, shadowDB)
			end
		end
	end,
	["Blizzard_Communities"] = function(len, shadowDB)
		local communities = _G.CommunitiesFrame
		if not communities then return end
		AddShadow(communities, len, shadowDB)
		for i = 1, 5 do
			local tab = _G["CommunitiesFrameTab"..i]
			if tab then
				AddShadow(tab.backdrop, len, shadowDB)
			end
		end
		if communities.ChatTab then AddShadow(communities.ChatTab.backdrop, len, shadowDB) end
		if communities.RosterTab then AddShadow(communities.RosterTab.backdrop, len, shadowDB) end
		if communities.GuildBenefitsTab then AddShadow(communities.GuildBenefitsTab.backdrop, len, shadowDB) end
		if communities.GuildInfoTab then AddShadow(communities.GuildInfoTab.backdrop, len, shadowDB) end
		AddShadow(communities.GuildMemberDetailFrame, len, shadowDB)
		AddShadow(communities.RecruitmentDialog, len, shadowDB)
		local guildFinder = _G.ClubFinderGuildFinderFrame
		if guildFinder then
			if guildFinder.ClubFinderSearchTab then AddShadow(guildFinder.ClubFinderSearchTab.backdrop, len, shadowDB) end
			if guildFinder.ClubFinderPendingTab then AddShadow(guildFinder.ClubFinderPendingTab.backdrop, len, shadowDB) end
		end
		local commFinder = _G.ClubFinderCommunityAndGuildFinderFrame
		if commFinder then
			if commFinder.ClubFinderSearchTab then AddShadow(commFinder.ClubFinderSearchTab.backdrop, len, shadowDB) end
			if commFinder.ClubFinderPendingTab then AddShadow(commFinder.ClubFinderPendingTab.backdrop, len, shadowDB) end
		end
	end,
	["Blizzard_AchievementUI"] = function(len, shadowDB)
		local achievementFrame = _G.AchievementFrame
		if E.Modern or E.Mists or E.Wrath then
			if achievementFrame then
				AddShadow(achievementFrame.backdrop or achievementFrame, len, shadowDB)
				if achievementFrame.SearchPreviewContainer then AddShadow(achievementFrame.SearchPreviewContainer.backdrop, len, shadowDB) end
				if achievementFrame.SearchResults then AddShadow(achievementFrame.SearchResults.backdrop, len, shadowDB) end
			end
			if _G.AchievementFrameTab3 then
				AddShadow(_G.AchievementFrameTab3.backdrop, len, shadowDB)
			end
		elseif achievementFrame then
			AddShadow(achievementFrame.backdrop, len, shadowDB)
		end
		if _G.AchievementFrameTab1 then AddShadow(_G.AchievementFrameTab1.backdrop, len, shadowDB) end
		if _G.AchievementFrameTab2 then AddShadow(_G.AchievementFrameTab2.backdrop, len, shadowDB) end
	end,
	["Blizzard_GarrisonUI"] = function(len, shadowDB)
		AddShadow(_G.GarrisonLandingPage, len, shadowDB)
		for i = 1, 3 do
			local tab = _G["GarrisonLandingPageTab"..i]
			if tab then
				AddShadow(tab.backdrop, len, shadowDB)
			end
		end
		if _G.CovenantMissionFrame then
			AddShadow(_G.CovenantMissionFrame, len, shadowDB)
			if _G.CovenantMissionFrameTab1 then AddShadow(_G.CovenantMissionFrameTab1.backdrop, len, shadowDB) end
			if _G.CovenantMissionFrameTab2 then AddShadow(_G.CovenantMissionFrameTab2.backdrop, len, shadowDB) end
		end
	end,
	["Blizzard_PlayerChoice"] = function(len, shadowDB)
		local frame = _G.PlayerChoiceFrame
		if frame and not frame.shadow then
			frame:CreateBackdrop('Transparent')
			AddShadow(frame, len, shadowDB)
		end
	end,
	["Blizzard_VoidStorageUI"] = function(len, shadowDB)
		local frame = _G.VoidStorageFrame
		if frame then
			AddShadow(frame, len, shadowDB)
			AddShadow(frame.Page1, len, shadowDB)
			AddShadow(frame.Page2, len, shadowDB)
		end
	end,
	["Blizzard_Professions"] = function(len, shadowDB)
		local frame = _G.ProfessionsFrame
		if not frame then return end
		if not frame.shadow then
			AddShadow(frame, len, shadowDB)
			if E.Forever then
				local overview = frame.ProfessionsOverviewTab
				if overview then
					AddShadow(overview.backdrop or overview, len, shadowDB)
				end
				for i = 1, 7 do
					local tab = frame["Professions"..i.."Tab"]
					if tab then
						AddShadow(tab.backdrop or tab, len, shadowDB)
					end
				end
			end
		end
		if frame.TabSystem then
			ShadowChildren(len, shadowDB, false, frame.TabSystem:GetChildren())
			if frame.CraftingPage then
				AddShadow(frame.CraftingPage.CraftingOutputLog, len, shadowDB)
			end
		end
	end,
	["Blizzard_EncounterJournal"] = function(len, shadowDB)
		local overflow = _G.EncounterJournalNavBarOverflowButton
		if overflow and not overflow.EltruismSkin then
			local skins = E:GetModule('Skins')
			skins:HandleButton(overflow)
			overflow.EltruismSkin = true
			local arrow = overflow:CreateTexture()
			arrow:SetTexture(E.Media.Textures.ArrowUp)
			arrow:SetRotation(1.57)
			arrow:SetScale(0.7)
			arrow:SetPoint("CENTER", overflow, "CENTER", 0, 0)
			overflow.EltruismArrow = arrow
		end
		local journal = _G.EncounterJournal
		AddShadow(journal, len, shadowDB)
		for i = 1, #encounterJournalTabNames do
			local tab = _G[encounterJournalTabNames[i]]
			if tab then
				AddShadow(tab.backdrop, len, shadowDB)
			end
		end
		if journal and journal.TutorialsTab then
			AddShadow(journal.TutorialsTab.backdrop, len, shadowDB)
		end
	end,
	["Blizzard_LegacySystem"] = function(len, shadowDB)
		local frame = _G.LegacySystemFrame
		if frame and not frame.shadow then
			AddShadow(frame, len, shadowDB)
			if frame.Tabs then
				for _, tab in ipairs(frame.Tabs) do
					if tab then
						AddShadow(tab.backdrop or tab, len, shadowDB)
					end
				end
			end
		end
	end,
}

--split so it can be fired and the IsAddOnLoaded checks work
local function BlizzShadows(arg, len, shadowDB)
	if not shadowDB then
		shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
		len = shadowDB.length
	end
	if arg then
		if arg == "WeakAurasOptions" then
			SkinWeakAurasOptions(len, shadowDB)
		elseif E.private.skins.blizzard.enable then
			local data = blizzShadowData[arg]
			if data then
				ApplyBlizzShadowData(data, len, shadowDB)
			else
				local handler = blizzShadowHandlers[arg]
				if handler then
					handler(len, shadowDB)
				end
			end
		end
	else
		if IsAddOnLoaded("WeakAurasOptions") then
			SkinWeakAurasOptions(len, shadowDB)
		end
		if E.private.skins.blizzard.enable then
			for addonName, data in pairs(blizzShadowData) do
				if IsAddOnLoaded(addonName) then
					ApplyBlizzShadowData(data, len, shadowDB)
				end
			end
			for addonName, handler in pairs(blizzShadowHandlers) do
				if IsAddOnLoaded(addonName) then
					handler(len, shadowDB)
				end
			end
		end
	end
end

--frame lists for shadows
local blizzardFrameNames = {
	"AddFriendFrame", "AddonCompartmentFrame", "AddonList", "AutoCompleteBox",
	"BNToastFrame", "BonusRollFrame", "ChannelFrame", "CharacterFrame",
	"CharacterFrameTab1", "CharacterFrameTab2", "CharacterFrameTab3", "CharacterFrameTab4", "CharacterFrameTab5",
	"CharacterFrameModeTab1", "CharacterFrameModeTab2", "CharacterFrameModeTab3",
	"CharacterFrameModeTab4", "CharacterFrameModeTab5", "CharacterFrameModeTab6",
	"ChatConfigFrame", "ChatFrame1EditBox", "CinematicFrameCloseDialog", "CliqueSpellTab",
	"CollectionsJournal", "ColorPickerFrame", "CopyChatFrame", "CovenantPreviewFrame",
	"DressUpFrame", "DropDownList1", "DropDownList2", "EditModeManagerFrame",
	"EltruismClickCastingToggle", "EmbeddedItemTooltip", "EquipmentFlyoutFrameButtons",
	"FriendsFrame", "FriendsFrameTab1", "FriendsFrameTab2", "FriendsFrameTab3", "FriendsFrameTab4", "FriendsFrameTab5",
	"FriendsTooltip", "GhostFrameContentsFrame", "GossipFrame", "GroupLootHistoryFrame",
	"GuildInfoFrame", "HelpFrame", "InterfaceOptionsFrame",
	"ItemRefShoppingTooltip1", "ItemRefShoppingTooltip2", "ItemRefTooltip", "ItemTextFrame",
	"LFDReadyCheckPopup", "LFDRoleCheckPopup", "LFGBrowseFrame", "LFGDungeonReadyStatus",
	"LFGInvitePopup", "LFGListApplicationDialog", "LFGListCreateRoleDialog", "LFGListingFrame", "LFGListInviteDialog",
	"LFGParentFrameTab1", "LFGParentFrameTab2", "LootFrame", "LossOfControlFrame",
	"MailFrame", "MailFrameTab1", "MailFrameTab2", "MajorFactionRenownFrame",
	"MerchantFrame", "MerchantFrameTab1", "MerchantFrameTab2", "MinimapRightClickMenu",
	"MirrorTimer1StatusBar", "MirrorTimer2StatusBar", "MirrorTimer3StatusBar",
	"OpacityFrame", "OpenMailFrame", "OrderHallCommandBar", "OrderHallMissionFrame",
	"PetStableFrame", "ProfessionsFrame", "PVEFrame",
	"PVEFrameTab1", "PVEFrameTab2", "PVEFrameTab3", "PVEFrameTab4",
	"PVPFrameTab1", "PVPFrameTab2", "PVPFrameTab3", "PVPMatchResults", "PVPMatchScoreboard",
	"PVPParentFrameTab1", "PVPParentFrameTab2", "PVPReadyDialog",
	"QuestFrame", "QuestLogDetailFrame", "QuestLogFrame", "QuestModelScene", "QuestNPCModelTextFrame",
	"QueueStatusFrame", "QuickKeybindTooltip", "RaidInfoFrame",
	"RaidUtilityPanel", "RaidUtility_CloseButton", "RaidUtility_ShowButton", "RaidUtilityTargetIcons", "RaidUtilityRoleIcons",
	"ReadyCheckFrame", "ReadyStatus", "RecruitAFriendRecruitmentFrame", "RecruitAFriendRewardsFrame",
	"ReportFrame", "ReputationDetailFrame", "ReputationParagonTooltip", "RolePollPopup",
	"SettingsPanel", "ShoppingTooltip1", "ShoppingTooltip2",
	"SpellBookFrame", "SpellBookFrameTabButton1", "SpellBookFrameTabButton2", "SpellBookFrameTabButton3", "SpellBookFrameTabButton4", "SpellBookFrameTabButton5",
	"SpellBookSkillLineTab1", "SpellBookSkillLineTab2", "SpellBookSkillLineTab3", "SpellBookSkillLineTab4", "SpellBookSkillLineTab5",
	"StableFrame", "StackSplitFrame",
	"StaticPopup1", "StaticPopup2", "StaticPopup3", "StaticPopup4", "StaticPopup5",
	"StopwatchFrame", "SubscriptionInterstitialFrame", "TabardFrame", "TaxiFrame",
	"TicketStatusFrameButton", "TimeAlertFrame", "TimeManagerFrame",
	"TimerTrackerTimer1StatusBar", "TimerTrackerTimer2StatusBar", "TimerTrackerTimer3StatusBar",
	"TokenFramePopup", "TradeFrame", "VideoOptionsFrame", "VoidStorageFrame",
	"WardrobeFrame", "WeeklyRewardsFrame", "WorldMapTooltip",
	"WorldStateScoreFrame", "WorldStateScoreFrameTab1", "WorldStateScoreFrameTab2", "WorldStateScoreFrameTab3",
	"GameMenuFrame",
	"DelvesCompanionConfigurationFrame", "DelvesCompanionAbilityListFrame",
	"GuildInviteFrame", "CurrencyTransferMenu", "CurrencyTransferLog",
	"PlayerSpellsFrame", "QuestTimerFrame", "SocialUIFrame","ShardTransferImminentMinimizeButton", "ShardTransferImminentFrame", "LFGBrowseSearchEntryTooltip",
	"MultiCastActionButton1", "MultiCastActionButton2", "MultiCastActionButton3", "MultiCastActionButton4", "MultiCastFlyoutButton1", "MultiCastFlyoutButton2",
	"MultiCastFlyoutButton3", "MultiCastFlyoutButton4", "MultiCastFlyoutFrameCloseButton", "MultiCastFlyoutFrameOpenButton",
}

local generalElvUIFrameNames = {
	"ElvLootFrame", "ElvUI_ReputationBar", "ElvUI_ExperienceBar", "ElvUI_ThreatBar",
	"ElvUIVendorGraysFrame", "ElvUI_ContainerFrameContainerHolder", "ElvUI_AltPowerBar",
	"ElvUISpellBookTooltip", "ElvUIConfigTooltip", "ElvUIAceConfigDialogTooltip",
	"ElvUIPetBattleActionBar", "ElvUI_TopPanel", "ElvUI_BottomPanel", "ElvUI_CopyChatFrame",
}

local spellbookFrameNames = {
	"SpellBookFrame", "SpellBookFrameTabButton1", "SpellBookFrameTabButton2", "SpellBookFrameTabButton3",
	"SpellBookFrameTabButton4", "SpellBookFrameTabButton5", "SpellBookSkillLineTab1",
	"SpellBookSkillLineTab2", "SpellBookSkillLineTab3", "SpellBookSkillLineTab4", "SpellBookSkillLineTab5",
}

local function ShadowBlizzardTarget(frame, len, shadowDB)
	if frame then
		AddShadow(frame.backdrop or frame, len, shadowDB)
	end
end

local function ShadowBlizzardNestedFrames(len, shadowDB)
	if _G.DressUpFrame then
		ShadowBlizzardTarget(_G.DressUpFrame.OutfitDetailsPanel, len, shadowDB)
		ShadowBlizzardTarget(_G.DressUpFrame.SetSelectionPanel, len, shadowDB)
	end
	if _G.ExpansionLandingPage and _G.ExpansionLandingPage.Overlay then
		ShadowBlizzardTarget(_G.ExpansionLandingPage.Overlay.WarWithinLandingOverlay, len, shadowDB)
		ShadowBlizzardTarget(_G.ExpansionLandingPage.Overlay.DragonflightLandingOverlay, len, shadowDB)
	end
	if _G.FriendsFrame then
		ShadowBlizzardTarget(_G.FriendsFrame.IgnoreListWindow, len, shadowDB)
	end
	if _G.FriendsFrameBattlenetFrame then
		ShadowBlizzardTarget(_G.FriendsFrameBattlenetFrame.BroadcastFrame, len, shadowDB)
	end
	if _G.GroupLootHistoryFrame then
		ShadowBlizzardTarget(_G.GroupLootHistoryFrame.ResizeButton, len, shadowDB)
	end
	if _G.LFGDungeonReadyDialog then
		ShadowBlizzardTarget(_G.LFGDungeonReadyDialog.Border, len, shadowDB)
	end
	if _G.LFGParentFrame then
		ShadowBlizzardTarget(_G.LFGParentFrame.ListingTab, len, shadowDB)
		ShadowBlizzardTarget(_G.LFGParentFrame.BrowsingTab, len, shadowDB)
		ShadowBlizzardTarget(_G.LFGParentFrame.WhoListingTab, len, shadowDB)
	end
	if _G.LootHistoryFrame then
		ShadowBlizzardTarget(_G.LootHistoryFrame.ResizeButton, len, shadowDB)
	end
	if _G.MovieFrame then
		ShadowBlizzardTarget(_G.MovieFrame.CloseDialog, len, shadowDB)
	end
	if not E.TBC then
		ShadowBlizzardTarget(_G.PVPFrame, len, shadowDB)
	end
	if _G.QuestModelScene then
		ShadowBlizzardTarget(_G.QuestModelScene.ModelTextFrame, len, shadowDB)
	end
	if E.Modern then
		if _G.WorldMapFrame then
			ShadowBlizzardTarget(_G.WorldMapFrame, len, shadowDB)
			if _G.QuestMapFrame then
				ShadowBlizzardTarget(_G.QuestMapFrame.QuestsTab, len, shadowDB)
				ShadowBlizzardTarget(_G.QuestMapFrame.MapLegendTab, len, shadowDB)
				ShadowBlizzardTarget(_G.QuestMapFrame.EventsTab, len, shadowDB)
			end
		end
	elseif _G.WorldMapFrame then
		ShadowBlizzardTarget(_G.WorldMapFrame.BorderFrame, len, shadowDB)
		ShadowBlizzardTarget(_G.WorldMapFrame.MiniBorderFrame, len, shadowDB)
	end
	if E.Modern and E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager then
		local settingsFrame = _G.CooldownViewerSettings
		if settingsFrame then
			ShadowBlizzardTarget(settingsFrame, len, shadowDB)
			if settingsFrame.TabButtons then
				for _, tab in ipairs(settingsFrame.TabButtons) do
					ShadowBlizzardTarget(tab.backdrop, len, shadowDB)
				end
			end
		end
		ShadowBlizzardTarget(_G.CooldownViewerImportLayoutDialog, len, shadowDB)
		ShadowBlizzardTarget(_G.CooldownViewerLayoutDialog, len, shadowDB)
	end
	if E.private.skins.blizzard.enable and E.private.skins.blizzard.tooltip then
		if _G.ShoppingTooltip1 then
			ShadowBlizzardTarget(_G.ShoppingTooltip1.CompareHeader, len, shadowDB)
		end
		if _G.ShoppingTooltip2 then
			ShadowBlizzardTarget(_G.ShoppingTooltip2.CompareHeader, len, shadowDB)
		end
		if _G.ItemRefShoppingTooltip1 then
			ShadowBlizzardTarget(_G.ItemRefShoppingTooltip1.CompareHeader, len, shadowDB)
		end
		if _G.ItemRefShoppingTooltip2 then
			ShadowBlizzardTarget(_G.ItemRefShoppingTooltip2.CompareHeader, len, shadowDB)
		end
	end
end

local function HideDisabledBlizzShadows()
	for i = 1, #blizzardFrameNames do
		local frame = _G[blizzardFrameNames[i]]
		if frame then
			HideShadow(frame.backdrop or frame)
		end
	end
	for i = 1, #generalElvUIFrameNames do
		HideShadow(_G[generalElvUIFrameNames[i]])
	end
	HideShadow(E.ConfigTooltip)
	HideShadow(E.SpellBookTooltip)
	for i = 1, 5 do
		HideShadow(_G["ElvUI_StaticPopup"..i])
	end
	if _G["ElvUIBagBar"] then
		HideShadow(_G["ElvUIBagBar"].backdrop)
	end
	HideShadow(_G["KeyRingButton"])
	HideShadow(_G["MainMenuBarBackpackButton"])
	for i = 0, 3 do
		HideShadow(_G["CharacterBag"..i.."Slot"])
	end
	HideShadow(_G.ElvUI_ContainerFrame)
	HideShadow(_G.ElvUI_BankContainerFrame)
	HideShadow(_G.ElvUI_BankContainerFrameWarbandHolder)
	HideShadow(_G.ElvUI_BankContainerFrameBankTabs)
end

local function IsCooldownManagerRestricted()
	return (ShouldCooldownsBeSecret and ShouldCooldownsBeSecret()) or (ShouldAurasBeSecret and ShouldAurasBeSecret())
end

local function RegisterCooldownManagerRestrictionEvent()
	if cooldownManagerShadowEvents or not (ShouldCooldownsBeSecret or ShouldAurasBeSecret) then return end
	cooldownManagerShadowEvents = CreateFrame("Frame")
	cooldownManagerShadowEvents:RegisterEvent("ADDON_RESTRICTION_STATE_CHANGED")
	cooldownManagerShadowEvents:SetScript("OnEvent", function()
		if not cooldownManagerShadowsPending or IsCooldownManagerRestricted() then return end
		cooldownManagerShadowsPending = false
		--delay one tick so ElvUI's CooldownManager restriction handler creates backdrops first
		C_Timer.After(0, function()
			if IsCooldownManagerRestricted() then
				cooldownManagerShadowsPending = true
				return
			end
			SetupCooldownManagerShadows()
		end)
	end)
end

local cooldownViewerNames = {
	"EssentialCooldownViewer",
	"UtilityCooldownViewer",
	"BuffIconCooldownViewer",
	"BuffBarCooldownViewer",
}

local function FindBackdropRegion(...)
	for i = 1, select("#", ...) do
		local region = select(i, ...)
		if region and region.backdrop then
			return region.backdrop
		end
	end
end

local function GetCooldownBarBackdrop(bar)
	if bar.BarBG and bar.BarBG.backdrop then
		return bar.BarBG.backdrop
	end
	return FindBackdropRegion(bar:GetRegions())
end

local function ApplyCooldownManagerItemShadow(frame, len, shadowDB)
	if not frame then return end
	local eltreumDB = E.db.ElvUI_EltreumUI
	local bordersDB = eltreumDB.borders
	shadowDB = shadowDB or eltreumDB.skins.shadow
	len = len or shadowDB.length
	if not (shadowDB.enable and shadowDB.cooldownmanager and not shadowDB.universalshadows and not bordersDB.universalborders and not (bordersDB.borders and bordersDB.cooldownmanager)) then
		return
	end
	if not (E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager) then return end
	if IsCooldownManagerRestricted() then
		cooldownManagerShadowsPending = true
		return
	end

	if frame.Bar then
		if frame.Icon and frame.Icon.Icon and frame.Icon.Icon.backdrop then
			AddShadow(frame.Icon.Icon.backdrop, len, shadowDB)
		end
		local barBackdrop = GetCooldownBarBackdrop(frame.Bar)
		if barBackdrop then
			AddShadow(barBackdrop, len, shadowDB)
		end
	elseif frame.Icon and frame.Icon.backdrop then
		AddShadow(frame.Icon.backdrop, len, shadowDB)
	end
end

SetupCooldownManagerShadows = function(len, shadowDB)
	if not (E.Modern and E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager) then return end
	RegisterCooldownManagerRestrictionEvent()
	local isRestricted = IsCooldownManagerRestricted()
	for i = 1, #cooldownViewerNames do
		local viewer = _G[cooldownViewerNames[i]]
		if viewer and viewer.itemFramePool then
			if not hookedCooldownShadowViewers[viewer] then
				hooksecurefunc(viewer, "OnAcquireItemFrame", function(_, itemFrame)
					ApplyCooldownManagerItemShadow(itemFrame)
				end)
				hookedCooldownShadowViewers[viewer] = true
			end
			if isRestricted then
				cooldownManagerShadowsPending = true
			else
				for frame in viewer.itemFramePool:EnumerateActive() do
					ApplyCooldownManagerItemShadow(frame, len, shadowDB)
				end
			end
		end
	end
end

local function HideCooldownManagerShadows()
	if not (E.Modern and E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager) then return end
	if IsCooldownManagerRestricted() then return end
	for i = 1, #cooldownViewerNames do
		local viewer = _G[cooldownViewerNames[i]]
		if viewer and viewer.itemFramePool then
			for frame in viewer.itemFramePool:EnumerateActive() do
				if frame.Bar then
					if frame.Icon and frame.Icon.Icon then
						HideShadow(frame.Icon.Icon.backdrop)
					end
					HideShadow(GetCooldownBarBackdrop(frame.Bar))
				elseif frame.Icon then
					HideShadow(frame.Icon.backdrop)
				end
			end
		end
	end
end

function S.UpdateBlizzardShadows(len, shadowDB, forceUpdate)
	if shadowDB.blizzard and E.private.skins.blizzard.enable then
		if not blizzShadowsRegistered then
			EltruismBlizzShadows = CreateFrame("Frame")
			EltruismBlizzShadows:RegisterEvent("ADDON_LOADED")
			EltruismBlizzShadows:SetScript("OnEvent", function(_, _, arg)
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				if db.enable and db.blizzard and not db.universalshadows and not E.db.ElvUI_EltreumUI.borders.universalborders then
					BlizzShadows(arg, db.length, db)
				end
			end)
			blizzShadowsRegistered = true
		end
		BlizzShadows(nil, len, shadowDB)

		for i = 1, #blizzardFrameNames do
			local frame = _G[blizzardFrameNames[i]]
			if frame then
				AddShadow(frame.backdrop or frame, len, shadowDB)
			end
		end
		if _G.PlayerSpellsFrame and _G.PlayerSpellsFrame.TabSystem then
			ShadowChildren(len, shadowDB, false, _G.PlayerSpellsFrame.TabSystem:GetChildren())
		end
		ShadowBlizzardNestedFrames(len, shadowDB)

		if not timerMonitorRegistered then
			timermonitor = CreateFrame("FRAME")
			timermonitor:RegisterEvent("START_TIMER")
			timermonitor:SetScript("OnEvent", function()
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				if db.enable and db.blizzard and not db.universalshadows and not E.db.ElvUI_EltreumUI.borders.universalborders and _G.TimerTracker and _G.TimerTracker.timerList then
					local shadowLength = db.length
					for _, timer in pairs(_G.TimerTracker.timerList) do
						AddShadow(timer.bar, shadowLength, db)
					end
				end
			end)
			timerMonitorRegistered = true
		end

		if _G.AlertFrame and not _G.AlertFrame.AlertFrameShadowHooked then
			hooksecurefunc(_G.AlertFrame, "AddAlertFrame", function(_, frame)
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				if frame and db.enable and db.blizzard and not db.universalshadows and not E.db.ElvUI_EltreumUI.borders.universalborders then
					AddShadow(frame.backdrop, db.length, db)
				end
			end)
			_G.AlertFrame.AlertFrameShadowHooked = true
		end

		--mirror timer shadow
		if (E.Mists or E.TBC or E.Wrath) and _G.TimerTracker and not _G.TimerTracker.TimerTrackerShadowHooked then
			hooksecurefunc('TimerTracker_StartTimerOfType', function() --from elvui
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				if db.enable and db.blizzard and not db.universalshadows and not E.db.ElvUI_EltreumUI.borders.universalborders and _G.TimerTracker.timerList then
					local shadowLength = db.length
					for _, frame in pairs(_G.TimerTracker.timerList) do
						if frame then
							AddShadow(frame.bar, shadowLength, db)
						end
					end
				end
			end)
			_G.TimerTracker.TimerTrackerShadowHooked = true
		end

		if IsAddOnLoaded("Rarity") then --rarity loads these before
			for i = 1, 5 do
				local tab = _G["CollectionsJournalTab"..i]
				if tab then
					AddShadow(tab.backdrop, len, shadowDB)
				end
			end
		end
	elseif forceUpdate then
		HideDisabledBlizzShadows()
	end
end

function S.UpdateVersionSpecificShadows(len, shadowDB, eltreumDB)
	if E.Modern and shadowDB.blizzard then --reputation detail got moved
		if _G.ReputationFrame then
			AddShadow(_G.ReputationFrame.ReputationDetailFrame, len, shadowDB)
		end
		if E.Retail and _G.DelvesCompanionConfigurationFrame and _G.DelvesCompanionConfigurationFrame.CompanionPortraitFrame then --fix shadow overlap
			_G.DelvesCompanionConfigurationFrame.CompanionPortraitFrame:SetFrameLevel(20)
		end
	end

	if not (E.Retail or E.Classic) and shadowDB.blizzard then
		--loss of control frame icon
		if _G.LossOfControlFrame and _G.LossOfControlFrame.Icon and _G.LossOfControlFrame.shadow then
			AnchorShadow(_G.LossOfControlFrame.shadow, _G.LossOfControlFrame.Icon, _G.LossOfControlFrame.Icon, len, len)
			ElvUI_EltreumUI:ShadowColor(_G.LossOfControlFrame.shadow, shadowDB)
		end

		--main minimize button easier here
		if E.Mists or E.TBC or E.Wrath then
			local tracker = _G.ObjectiveTrackerFrame
			if tracker then
				local minimizeButton = tracker.HeaderMenu and tracker.HeaderMenu.MinimizeButton
				if minimizeButton and not minimizeButton.shadow then
					AnchorShadow(AddShadow(minimizeButton, nil, shadowDB), minimizeButton.tex, minimizeButton.tex, 2, 2)
				end
				local headerButton = tracker.Header and tracker.Header.MinimizeButton
				if headerButton and not headerButton.shadow then
					AnchorShadow(AddShadow(headerButton, nil, shadowDB), headerButton.tex, headerButton.tex, 2, 2)
				end
			end

			if eltreumDB.skins.quests and E.private.skins.blizzard.objectiveTracker and E.private.skins.blizzard.enable then
				local profHdr = _G.ObjectiveTrackerBlocksFrame and _G.ObjectiveTrackerBlocksFrame.ProfessionHeader
				local minBtn = profHdr and profHdr.MinimizeButton
				if minBtn and not minBtn.shadow then
					AnchorShadow(AddShadow(minBtn, nil, shadowDB), minBtn.tex, minBtn.tex, 2, 2)
				end
			end
		end
	end
end

function S.UpdateElvUIShadows(len, shadowDB, forceUpdate)
	if shadowDB.blizzard then --enable with blizzard due to the elvui skin
		for i = 1, #generalElvUIFrameNames do
			AddShadow(_G[generalElvUIFrameNames[i]], len, shadowDB)
		end
		AddShadow(E.ConfigTooltip, len, shadowDB)
		AddShadow(E.SpellBookTooltip, len, shadowDB)

		--elvui popup
		for i = 1, 5 do
			AddShadow(_G["ElvUI_StaticPopup"..i], len, shadowDB)
		end

		--elvui bag bar
		if _G["ElvUIBagBar"] then
			if _G["ElvUIBagBar"].backdrop and _G["ElvUIBagBar"].backdrop:IsShown() then
				AddShadow(_G["ElvUIBagBar"].backdrop, len, shadowDB)
				if forceUpdate then
					HideShadow(_G["KeyRingButton"])
					HideShadow(_G["MainMenuBarBackpackButton"])
					for i = 0, 3 do
						HideShadow(_G["CharacterBag"..i.."Slot"])
					end
				end
			else
				if forceUpdate then
					HideShadow(_G["ElvUIBagBar"].backdrop)
				end
				AddShadow(_G["KeyRingButton"], len, shadowDB)
				AddShadow(_G["MainMenuBarBackpackButton"], len, shadowDB)
				for i = 0, 3 do
					AddShadow(_G["CharacterBag"..i.."Slot"], len, shadowDB)
				end
			end
		end

		--elvui config shadows
		if E.private.skins.blizzard.enable and not elvuiConfigShadowHooked then
			hooksecurefunc(E, "ToggleOptions", function()
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				if db.enable and db.blizzard and not db.universalshadows and not E.db.ElvUI_EltreumUI.borders.universalborders then
					local frame = E:Config_GetWindow()
					if frame then
						AddShadow(frame, db.length, db)
					end
				end
			end)
			elvuiConfigShadowHooked = true
		end

		--statusreport
		if not statusReportShadowHooked then
			hooksecurefunc(E, "ShowStatusReport", function()
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				if db.enable and db.blizzard and not db.universalshadows and not E.db.ElvUI_EltreumUI.borders.universalborders then
					local shadowLength = db.length
					AddShadow(_G["ElvUIStatusReport"], shadowLength, db)
					AddShadow(_G["ElvUIStatusPlugins"], shadowLength, db)
				end
			end)
			statusReportShadowHooked = true
		end
	end
end

function S.UpdateCooldownManagerShadows(len, shadowDB, bordersDB, forceUpdate)
	if E.Modern and shadowDB.cooldownmanager and E.private.skins.blizzard.enable and E.private.skins.blizzard.cooldownManager and not (bordersDB.borders and bordersDB.cooldownmanager) then
		SetupCooldownManagerShadows(len, shadowDB)
	elseif forceUpdate then
		HideCooldownManagerShadows()
	end
end

function S.UpdateBagShadows(len, shadowDB)
	if shadowDB.blizzard and E.private.bags.enable then
		AddShadow(_G.ElvUI_ContainerFrame, len, shadowDB)
		AddShadow(_G.ElvUI_BankContainerFrame, len, shadowDB)
		AddShadow(_G.ElvUI_BankContainerFrameWarbandHolder, len, shadowDB)
		AddShadow(_G.ElvUI_BankContainerFrameBankTabs, len, shadowDB)
	end
end

function S.UpdateOtherAddonShadows(len, shadowDB)
	if IsAddOnLoaded("ElvUI_WindTools") then
		if _G["WTEventTracker"] then
			AddShadow(_G["WTEventTracker"].backdrop, len, shadowDB)
		end
		AddShadow(_G["WTContacts"], len, shadowDB)

		if E.db.WT.misc.gameBar.enable and E.db.WT.misc.gameBar.backdrop then
			AddShadow(_G["WTGameBarMiddlePanel"], len, shadowDB)
			AddShadow(_G["WTGameBarLeftPanel"], len, shadowDB)
			AddShadow(_G["WTGameBarRightPanel"], len, shadowDB)
		end

		for i = 1, 5 do
			local bar = _G["WTExtraItemsBar"..i]
			if bar then
				if bar.backdrop and bar.backdrop:IsShown() then
					AddShadow(bar.backdrop, len, shadowDB)
				else
					for k = 1, 12 do
						AddShadow(_G["WTExtraItemsBar"..i.."Button"..k], len, shadowDB)
					end
				end
			end
		end

		local WT = E.Libs.AceAddon:GetAddon("ElvUI_WindTools", true)
		local MB = WT:GetModule("MinimapButtons")
		if MB and MB.bar then
			if MB.bar.backdrop and MB.bar.backdrop:IsShown() then
				AddShadow(MB.bar, len, shadowDB)
			else
				if MB.SetButtonMouseOver and not MB.EltruismShadowHooked then
					hooksecurefunc(MB, "SetButtonMouseOver", function(_, button)
						if button then
							local db = E.db.ElvUI_EltreumUI.skins.shadow
							AddShadow(button.backdrop, db.length, db)
						end
					end)
					MB.EltruismShadowHooked = true
				end
				ShadowChildren(len, shadowDB, false, MB.bar:GetChildren())
			end
		end

		local LL = WT:GetModule("LFGList")
		if LL and LL.UpdateRightPanel and not LL.EltruismShadowHooked then
			hooksecurefunc(LL, "UpdateRightPanel", function()
				local db = E.db.ElvUI_EltreumUI.skins.shadow
				AddShadow(LL.rightPanel, db.length, db)
			end)
			LL.EltruismShadowHooked = true
		end

		AddShadow(_G["ParagonReputation_Toast"], len, shadowDB)

		if E.db.WT.item.inspect.player and _G["PaperDollFrame"] and not _G["PaperDollFrame"].EltruismShadowHooked then
			_G["PaperDollFrame"]:HookScript("OnShow", function()
				local paperDoll = _G["PaperDollFrame"]
				if paperDoll.inspectFrame then
					local db = E.db.ElvUI_EltreumUI.skins.shadow
					AddShadow(paperDoll.inspectFrame.backdrop, db.length, db)
				end
			end)
			_G["PaperDollFrame"].EltruismShadowHooked = true
		end

		local RM = WT:GetModule("RaidMarkers")
		if RM and RM.bar then
			if RM.bar.backdrop and RM.bar.backdrop:IsShown() then
				AddShadow(RM.bar.backdrop, len, shadowDB)
			else
				ShadowChildren(len, shadowDB, true, RM.bar:GetChildren())
			end
		end
	end

	if IsAddOnLoaded("Leatrix_Maps") then --leatrix map issues
		if _G.LeaMapsDB["NoMapBorder"] == "On" or not E.private.skins.blizzard.worldmap then
			if _G.WorldMapFrame and _G.WorldMapFrame.shadow then
				_G.WorldMapFrame.shadow:Hide()
			end
		end
	elseif not E.private.skins.blizzard.worldmap then
		if _G.WorldMapFrame and _G.WorldMapFrame.shadow then
			_G.WorldMapFrame.shadow:Hide()
		end
	end

	if not E.private.skins.blizzard.spellbook then
		for i = 1, #spellbookFrameNames do
			local frame = _G[spellbookFrameNames[i]]
			if frame then
				local target = frame.backdrop or frame
				if target.shadow then
					target.shadow:Hide()
				end
			end
		end
	end
end
