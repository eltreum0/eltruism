local E = unpack(ElvUI)
local _G = _G
local tonumber = _G.tonumber
local ChatFrame_AddMessageEventFilter = _G.ChatFrame_AddMessageEventFilter or _G.ChatFrameUtil.AddMessageEventFilter
local ChatFrame_RemoveMessageEventFilter = _G.ChatFrame_RemoveMessageEventFilter or _G.ChatFrameUtil.RemoveMessageEventFilter
local GetItemIcon = _G.C_Item and _G.C_Item.GetItemIconByID or _G.GetItemIcon
local GetItemInfoInstant = _G.C_Item and _G.C_Item.GetItemInfoInstant or _G.GetItemInfoInstant
local GetDetailedItemLevelInfo = _G.C_Item and _G.C_Item.GetDetailedItemLevelInfo or _G.GetDetailedItemLevelInfo
local GetSourceIcon = _G.C_TransmogCollection and _G.C_TransmogCollection.GetSourceIcon
local GetPlayerInfoByGUID = _G.GetPlayerInfoByGUID

local classcolorsescape = {
	["DEATHKNIGHT"]	= "C41E3A",
	["DEMONHUNTER"]	= "A330C9",
	["DRUID"] = "FF7C0A",
	["HUNTER"] = "AAD372",
	["MAGE"] = "3FC7EB",
	["MONK"] = "00FF98",
	["PALADIN"]	= "F48CBA",
	["PRIEST"] = "FFFFFF",
	["ROGUE"] = "FFF468",
	["SHAMAN"] = "0070DD",
	["WARLOCK"] = "8788EE",
	["WARRIOR"] = "C69B6D",
	["EVOKER"] = "33937F",
}

local ChatFilterEvents = {
	"CHAT_MSG_LOOT",
	"CHAT_MSG_GUILD",
	"CHAT_MSG_SAY",
	"CHAT_MSG_CHANNEL",
	"CHAT_MSG_PARTY",
	"CHAT_MSG_INSTANCE_CHAT",
	"CHAT_MSG_PARTY_LEADER",
	"CHAT_MSG_INSTANCE_CHAT_LEADER",
	"CHAT_MSG_RAID_LEADER",
	"CHAT_MSG_RAID_WARNING",
	"CHAT_MSG_WHISPER",
	"CHAT_MSG_WHISPER_INFORM",
	"CHAT_MSG_YELL",
	"CHAT_MSG_BN_WHISPER",
	"CHAT_MSG_BN_WHISPER_INFORM",
	"CHAT_MSG_OFFICER",
	"CHAT_MSG_RAID",
	"CHAT_MSG_TRADESKILLS",
	"CHAT_MSG_COLLECTED_APPEARANCE",
}

local function FormatItemLink(link)
	local _, _, _, _, texture, classID = GetItemInfoInstant(link)
	if not texture then
		texture = GetItemIcon(link)
	end
	if not texture then
		return link
	end

	if E.db.ElvUI_EltreumUI.chat.itemlevels and (classID == 2 or classID == 4 or classID == 3) then
		local itemLevel = GetDetailedItemLevelInfo(link)
		if itemLevel and itemLevel > 1 then
			return "|T"..texture..":12:12:0:0:64:64:5:59:5:59|t["..itemLevel.."]"..link
		end
	end

	return "|T"..texture..":12:12:0:0:64:64:5:59:5:59|t"..link
end

local function FormatTransmogLink(link, sourceID)
	if not GetSourceIcon then
		return link
	end
	local texture = GetSourceIcon(tonumber(sourceID))
	if not texture then
		return link
	end
	return "|T"..texture..":12:12:0:0:64:64:5:59:5:59|t"..link
end

local function ApplyChatIcons(message)
	local modified = false
	if message:find("|Hitem:", 1, true) then
		local newMsg, count = message:gsub("(|Hitem:.-|h|r)", FormatItemLink)
		if count > 0 then
			message = newMsg
			modified = true
		end
	end
	if message:find("|Htransmogappearance:", 1, true) then
		local newMsg, count = message:gsub("(|Htransmogappearance:(%d+)|h.-|h)", FormatTransmogLink)
		if count > 0 then
			message = newMsg
			modified = true
		end
	end
	return message, modified
end

--Includes portions from Chat Loot Icons by Stanzilla (Public Domain). Eltruism modifications are All Rights Reserved.
local function AddLootIcons(_, _, message, ...) --arg2 is event
	if not E:NotSecretValue(message) then return end
	local chatDB = E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.chat
	if not (chatDB and chatDB.enable) then return end

	local modified = false
	if chatDB.looticons then
		message, modified = ApplyChatIcons(message)
	end

	if chatDB.classcolorchat and not E.db.chat.chatHistory then
		local _, _, _, _, _, _, _, _, _, _, guid = ...
		if guid and E:NotSecretValue(guid) and guid ~= "" then
			local _, unitclass = GetPlayerInfoByGUID(guid)
			if unitclass then
				if chatDB.classcolorchatcustom then
					local r, g, b = ElvUI_EltreumUI:ChatCustomColor(unitclass)
					message = "|c"..E:RGBToHex(r, g, b, 'ff')..message.."|r"
					modified = true
				elseif classcolorsescape[unitclass] then
					message = "|cff"..classcolorsescape[unitclass]..message.."|r"
					modified = true
				end
			end
		end
	end

	if modified then
		return false, message, ...
	end
end

local lootIconFilterActive = false
function ElvUI_EltreumUI:SetupLootIconFilter()
	local chatDB = E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.chat
	local shouldEnable = chatDB and chatDB.enable and (chatDB.looticons or chatDB.classcolorchat)
	if shouldEnable and not lootIconFilterActive then
		for i = 1, #ChatFilterEvents do
			ChatFrame_AddMessageEventFilter(ChatFilterEvents[i], AddLootIcons)
		end
		lootIconFilterActive = true
	elseif not shouldEnable and lootIconFilterActive then
		for i = 1, #ChatFilterEvents do
			ChatFrame_RemoveMessageEventFilter(ChatFilterEvents[i], AddLootIcons)
		end
		lootIconFilterActive = false
	end
end

--gradient text experiment
--[[local function test(_,event,message,...)
	local string = message
	--return false, gsub(message, string, E:TextGradient(string, 1,0,0,0,1,0)), ...
	return false, gsub(message, string, ElvUI_EltreumUI:GradientName(string, E.myclass)), ...
end
ChatFrame_AddMessageEventFilter("CHAT_MSG_SAY", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_CHANNEL", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_RAID", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_PARTY", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_RAID_LEADER", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_RAID_WARNING", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_YELL", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_OFFICER", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_INSTANCE_CHAT", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_INSTANCE_CHAT_LEADER", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_GUILD", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_BG_SYSTEM_ALLIANCE", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_BG_SYSTEM_HORDE", test)
ChatFrame_AddMessageEventFilter("CHAT_MSG_BG_SYSTEM_NEUTRAL", test)
]]
