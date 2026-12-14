local E = unpack(ElvUI)
local _G = _G
local classcolor = E.myClassColor
local CreateFrame = _G.CreateFrame
local GetNumLootItems = _G.GetNumLootItems
local GetLootSlotLink = _G.GetLootSlotLink
local GetItemInfo = _G.C_Item and _G.C_Item.GetItemInfo or _G.GetItemInfo
local GetItemIcon = _G.C_Item and _G.C_Item.GetItemIconByID or _G.GetItemIcon
local GetItemQualityColor = _G.C_Item and _G.C_Item.GetItemQualityColor or _G.GetItemQualityColor
local tonumber = _G.tonumber
local UIFrameFadeIn = _G.UIFrameFadeIn
local GetCVarBool = _G.C_CVar and _G.C_CVar.GetCVarBool or _G.GetCVarBool
local GetCVar = _G.C_CVar and _G.C_CVar.GetCVar or _G.GetCVar
local IsModifiedClick = _G.IsModifiedClick
local LootSlot = _G.LootSlot
local GetLootSlotInfo = _G.GetLootSlotInfo
local GetLootSlotType = _G.GetLootSlotType
local CloseLoot = _G.CloseLoot
local Screenshot = _G.Screenshot
local UIFrameFadeOut = _G.UIFrameFadeOut
local PlaySoundFile = _G.PlaySoundFile
local ConfirmLootSlot = _G.ConfirmLootSlot
local tremove = _G.tremove
local lootsoundthrottle = 0

--wishlist popup
local WishlistItemFrame

local function EnsureWishlistFrame()
	if WishlistItemFrame then return end
	WishlistItemFrame = CreateFrame("Frame", "EltruismWishlistItem", _G.UIParent)
	WishlistItemFrame:SetPoint("TOP", E.UIParent, 0, -100)
	WishlistItemFrame:SetSize(418, 72)
	E:CreateMover(WishlistItemFrame, "MoverEltruismWishlist", "EltruismWishlist", nil, nil, nil, "ALL,SOLO,ELTREUMUI", nil, 'ElvUI_EltreumUI,loottext,fastloot')

	WishlistItemFrame.Text = WishlistItemFrame:CreateFontString(nil, "BACKGROUND", "GameFontNormal")
	WishlistItemFrame.Text:SetSize(800, 72)
	WishlistItemFrame.Text:SetPoint("CENTER", "EltruismWishlistItem", "CENTER", 0, 16)
	WishlistItemFrame.Text:SetTextColor(1, 1, 1)
	WishlistItemFrame.Text:SetFont(E.LSM:Fetch("font", E.db.general.font), 18, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	--LOOT_ITEM_SELF You receive loot: %s
	local lootstring = _G.LOOT_ITEM_SELF:gsub("%%s", "") or "You receive loot:"
	WishlistItemFrame.Text:SetText(lootstring)

	WishlistItemFrame.Text2 = WishlistItemFrame:CreateFontString(nil, "BACKGROUND", "GameFontNormal")
	WishlistItemFrame.Text2:SetSize(418, 72)
	WishlistItemFrame.Text2:SetPoint("CENTER", "EltruismWishlistItem", "CENTER", 0, -14)
	WishlistItemFrame.Text2:SetFont(E.LSM:Fetch("font", E.db.general.font), 24, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))

	WishlistItemFrame.StatusLine = CreateFrame("StatusBar", "EltruismWishlistStatusLine1", WishlistItemFrame)
	WishlistItemFrame.StatusLine:SetMinMaxValues(0,100)
	WishlistItemFrame.StatusLine:SetValue(100)
	WishlistItemFrame.StatusLine:SetSize(418, 3)
	WishlistItemFrame.StatusLine:SetPoint("TOP", WishlistItemFrame, 0, -5)
	WishlistItemFrame.StatusLine:SetStatusBarTexture(E.Media.Textures.Highlight)
	WishlistItemFrame.StatusLine:SetStatusBarColor(classcolor.r, classcolor.g, classcolor.b, 1)
	WishlistItemFrame.StatusLine2 = CreateFrame("StatusBar", "EltruismWishlistStatusLine2", WishlistItemFrame)
	WishlistItemFrame.StatusLine2:SetMinMaxValues(0,100)
	WishlistItemFrame.StatusLine2:SetValue(100)
	WishlistItemFrame.StatusLine2:SetSize(418, 3)
	WishlistItemFrame.StatusLine2:SetPoint("BOTTOM", WishlistItemFrame, 0, 0)
	WishlistItemFrame.StatusLine2:SetStatusBarTexture(E.Media.Textures.Highlight)
	WishlistItemFrame.StatusLine2:SetStatusBarColor(classcolor.r, classcolor.g, classcolor.b, 1)

	WishlistItemFrame:Hide()
end

-- yet another fast loot thing
local EltruismInstantLoot = CreateFrame("Frame", "EltruismInstantLoot")

local function InstantLoot(_, event)
	if event == "LOOT_BIND_CONFIRM" and (E.Mists or E.TBC or E.Wrath or E.Classic) then
		if E.db.ElvUI_EltreumUI.loot.confirmbop then
			for i = GetNumLootItems(), 1, -1 do
				ConfirmLootSlot(i)
			end
		else
			EltruismInstantLoot:UnregisterEvent("LOOT_BIND_CONFIRM")
			return
		end
	elseif (event == "LOOT_READY" or event == "LOOT_SLOT_CHANGED") then
		--ElvUI_EltreumUI:Print("Event: "..event)
		if E.db.ElvUI_EltreumUI.loot.lootwishlistwarning then
			for i = GetNumLootItems(), 1, -1 do
				local itemLink = GetLootSlotLink(i)
				if itemLink == nil then
					itemLink = "|cffe6cc80|Hitem:158075::::::::53:257::11:4:4932:4933:6316:1554::::::|h[Heart of Azeroth]|h|r"
				end
				local itemName, _, quality = GetItemInfo(itemLink)
				local itemtexture = GetItemIcon(itemLink)
				local r,g,b
				if quality then
					r,g,b = GetItemQualityColor(quality)
				end
				local id = itemLink:match("item:(%d+)")
				local itemID = tonumber(id)
				for k = #E.private.ElvUI_EltreumUI.wishlistID, 1, -1 do
					if itemID == tonumber(E.private.ElvUI_EltreumUI.wishlistID[k]) then
						EnsureWishlistFrame()
						WishlistItemFrame.Text2:SetText("")
						if quality then
							WishlistItemFrame.Text2:SetTextColor(r, g, b)
						else
							WishlistItemFrame.Text2:SetTextColor(classcolor.r, classcolor.g, classcolor.b)
						end
						--WishlistItemFrame.Text2:SetText("|T"..itemtexture..":".. 12 .."|t"..itemName.."!")
						WishlistItemFrame.Text2:SetText("|T"..itemtexture..":12:12:0:0:64:64:5:59:5:59|t "..itemName.."!")
						UIFrameFadeIn(WishlistItemFrame, 1, 0, 1)
						if E.db.ElvUI_EltreumUI.loot.lootwishlistscreenshot then
							E:Delay(1, function() Screenshot() end)
						end
						if E.db.ElvUI_EltreumUI.loot.lootwishlistsoundenable and lootsoundthrottle == 0 then
							PlaySoundFile(E.LSM:Fetch("sound", E.db.ElvUI_EltreumUI.loot.lootwishlistsound) , "Master")
							lootsoundthrottle = 1
							E:Delay(0.5, function()
								lootsoundthrottle = 0
							end)
						end
						E:Delay(5, function() UIFrameFadeOut(WishlistItemFrame, 1, 1, 0) end)
						tremove(E.private.ElvUI_EltreumUI.wishlistID, k)
						if E.private.ElvUI_EltreumUI.wishlistName and E.private.ElvUI_EltreumUI.wishlistName[k] then
							tremove(E.private.ElvUI_EltreumUI.wishlistName, k)
						end
					end
				end
			end
		end
		if _G["TSMDestroyBtn"] and _G["TSMDestroyBtn"]:IsShown() then
			return
		end
		if E.db.ElvUI_EltreumUI.loot.fastloot then
			if GetCVarBool("autoLootDefault") ~= IsModifiedClick("AUTOLOOTTOGGLE") then
				for i = GetNumLootItems(), 1, -1 do
					LootSlot(i)
				end
			end
		end
		if E.db.ElvUI_EltreumUI.loot.fastlootfilter then
			if event == 'LOOT_BIND_CONFIRM' then
				return
			else
				--print("fastlootfilter")
				if GetCVar('autoLootDefault') == 1 then
					ElvUI_EltreumUI:Print("Autoloot is enabled, please disable it to use Loot Filtering")
				end
				for i = GetNumLootItems(), 1, -1 do
					local _, _, _, _, lootQuality, _, isQuestItem = GetLootSlotInfo(i)
					if isQuestItem then
						LootSlot(i)
					elseif lootQuality and lootQuality >= tonumber(E.db.ElvUI_EltreumUI.loot.fastlootquality) then
						LootSlot(i)
					elseif GetLootSlotType(i) == 2 then
						LootSlot(i)
					else
						if E.db.ElvUI_EltreumUI.loot.lootautoclose then
							CloseLoot()
						end
					end
				end
			end
		end
		if E.db.ElvUI_EltreumUI.loot.lootwishlistfilter then
			if GetCVar('autoLootDefault') == 1 then
				ElvUI_EltreumUI:Print("Autoloot is enabled, please disable it to use Wishlist Loot Filtering")
			end
			if event == 'LOOT_BIND_CONFIRM' then
				return
			else
				for i = GetNumLootItems(), 1, -1 do
					local itemLink = GetLootSlotLink(i)
					if itemLink == nil then
						itemLink = "|cffe6cc80|Hitem:158075::::::::53:257::11:4:4932:4933:6316:1554::::::|h[Heart of Azeroth]|h|r"
					end
					local id = itemLink:match("item:(%d+)")
					local itemID = tonumber(id)
					if GetLootSlotType(i) == 2 then
						LootSlot(i)
					end
					--print(id, itemID, E.private.ElvUI_EltreumUI.wishlistID[i])
					for k=1, #E.private.ElvUI_EltreumUI.wishlistID do
						if itemID == tonumber(E.private.ElvUI_EltreumUI.wishlistID[k]) then
							LootSlot(i)
						else
							if E.db.ElvUI_EltreumUI.loot.lootautoclose then
								CloseLoot()
							end
						end
					end
				end
			end
		end
	end
end
EltruismInstantLoot:SetScript("OnEvent", InstantLoot)

function ElvUI_EltreumUI:UpdateInstantLootEvents()
	EltruismInstantLoot:UnregisterAllEvents()
	local lootDB = E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.loot
	if not lootDB then return end
	if lootDB.lootwishlistwarning then
		EnsureWishlistFrame()
	end
	if lootDB.fastloot or lootDB.fastlootfilter or lootDB.lootwishlistfilter or lootDB.lootwishlistwarning then
		EltruismInstantLoot:RegisterEvent("LOOT_READY")
		EltruismInstantLoot:RegisterEvent("LOOT_SLOT_CHANGED")
	end
	if lootDB.confirmbop and (E.Mists or E.TBC or E.Wrath or E.Classic) then
		EltruismInstantLoot:RegisterEvent("LOOT_BIND_CONFIRM")
	end
end

--attempt at checking for stacks and not looting if not enough slots, but was slower
--[[
	local function InstantLoot()
		if E.db.ElvUI_EltreumUI.loot.fastloot then
			local openslots = 0
			for i=0, 4 do
				openslots = openslots + GetContainerNumFreeSlots(i)
			end
			if GetCVarBool("autoLootDefault") ~= IsModifiedClick("AUTOLOOTTOGGLE") then
				for i = GetNumLootItems(), 1, -1 do
					local itemLink = GetLootSlotLink(i)
					local _, _, _, _, _, _, _, itemStackCount = GetItemInfo(itemLink)
					local itemCount = GetItemCount(itemLink)
					--print(itemStackCount,itemCount,openslots)
					if openslots > 0 and itemCount > 0 and itemStackCount > 0 then
						if (itemStackCount - itemCount) > 0 then
							LootSlot(i)
						end
					else
						LootSlot(i)
					end
				end
			end
		end
	end
]]
