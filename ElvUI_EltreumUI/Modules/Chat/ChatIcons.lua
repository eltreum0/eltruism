local E = unpack(ElvUI)
local _G = _G
local CH = E:GetModule("Chat")
local strformat = _G.string.format
local strsub = _G.strsub
local Ambiguate = _G.Ambiguate
local C_ChatInfo = _G.C_ChatInfo
local Enum = _G.Enum
local gsub = _G.gsub
local TIMERUNNING_ATLAS = '|A:timerunning-glues-icon-small:%s:%s:0:0|a'
local TIMERUNNING_SMALL = strformat(TIMERUNNING_ATLAS, 12, 10)
local ShouldColorChatByClass = (_G.ChatFrameUtil and _G.ChatFrameUtil.ShouldColorChatByClass) or _G.Chat_ShouldColorChatByClass
local GetMentorChannelStatus = (_G.ChatFrameUtil and _G.ChatFrameUtil.GetMentorChannelStatus) or _G.ChatFrame_GetMentorChannelStatus
local IsRecentAllyByGUID = _G.C_RecentAllies and _G.C_RecentAllies.IsRecentAllyByGUID
local RECENTALLY_ATLAS = '|A:friendslist-recentallies-yellow:%s:%s:0:0|a '
local RECENTALLY_SMALL = strformat(RECENTALLY_ATLAS, 11, 11)
local C_ClassColor_GetClassColor = _G.C_ClassColor and _G.C_ClassColor.GetClassColor
local DiscordDisplayNameType = Enum.DiscordDisplayNameType
local GetQuestDifficultyColor = _G.GetQuestDifficultyColor
local UnitLevel = _G.UnitLevel
local wipe = _G.wipe

--Eltreum
--|Tpath:height[:width[:offsetX:offsetY:[textureWidth:textureHeight:leftTexel:rightTexel:topTexel:bottomTexel[:rVertexColor:gVertexColor:bVertexColor]]]]|t
local EltreumIcon = "|TInterface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\tinylogodev.tga:0:0:0:0|t"
local EltreumCharacters = {

	--Retail Alliance
	["Player-60-0B62BF9C"] = EltreumIcon,
	["Player-60-0BBBFF11"] = EltreumIcon,
	["Player-60-0CDCC518"] = EltreumIcon,
	["Player-60-0D00D78E"] = EltreumIcon,
	["Player-60-0DBEDC14"] = EltreumIcon,
	["Player-60-0DEBE0B7"] = EltreumIcon,
	["Player-60-0DEC3E9C"] = EltreumIcon,
	["Player-60-0DECCECB"] = EltreumIcon,
	["Player-60-0DEDEAAD"] = EltreumIcon,
	["Player-60-0DEDFB0A"] = EltreumIcon,
	["Player-60-0DFAC76D"] = EltreumIcon,
	["Player-60-0DFAC842"] = EltreumIcon,
	["Player-60-0DFAC92E"] = EltreumIcon,
	["Player-60-0DFD7A01"] = EltreumIcon,
	["Player-60-0E06D642"] = EltreumIcon,
	["Player-60-0EDC440B"] = EltreumIcon,

	--Retail Horde
	["Player-3676-09816781"] = EltreumIcon,
	["Player-3676-0984E6B5"] = EltreumIcon,
	["Player-3676-0987AC00"] = EltreumIcon,
	["Player-3676-099EF991"] = EltreumIcon,
	["Player-3676-0DF62D9C"] = EltreumIcon,

	--other
	["Player-100-0DED4208"] = EltreumIcon,

	--MOP
	["Player-4385-05E59530"] = EltreumIcon,
	["Player-4385-05E598E3"] = EltreumIcon,
	["Player-4385-05E59B67"] = EltreumIcon,
	["Player-4385-05E6F7FE"] = EltreumIcon,

	--Era Hardcore
	["Eltreum-DefiasPillager"] = EltreumIcon,

	--Era Season of Discovery
	["Player-5815-029B0939"] = EltreumIcon,
	["Player-5815-02ABCE57"] = EltreumIcon,
	["Player-5815-02ABCED4"] = EltreumIcon,
	["Player-5815-02ABD315"] = EltreumIcon,
	["Player-5815-02ABD3B9"] = EltreumIcon,
	["Player-5815-02ABDC2E"] = EltreumIcon,
	["Player-5815-02ABDDBF"] = EltreumIcon,

	--Forever
	["Player-6929-0074BBBD"] = EltreumIcon,
	["Player-6929-0079A95E"] = EltreumIcon,
	["Player-6929-00768470"] = EltreumIcon,
	["Player-6929-00794E48"] = EltreumIcon,
	["Player-6929-0078B796"] = EltreumIcon,
	["Player-6929-00782E28"] = EltreumIcon,
	["Player-6929-00778DC3"] = EltreumIcon,
	["Player-6929-0076DE93"] = EltreumIcon,
	["Player-6929-0075F7D2"] = EltreumIcon,
}

--Donators
local DonatorsIcon = "|TInterface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\tinylogodonator.tga:0:0:0:0|t"
local DonatorsCharacters = {
	--jiberish
	["Jiberish-Illidan"] = DonatorsIcon,
	["Jiberishaman-Illidan"] = DonatorsIcon,
	["Jiberishift-Illidan"] = DonatorsIcon,
	["Jiberishadow-Illidan"] = DonatorsIcon,
	["Jiberisheep-Illidan"] = DonatorsIcon,

	--trenchy
	["Grunchy-Thrall"] = DonatorsIcon,
	["Trenchey-Thrall"] = DonatorsIcon,
	["Trenchay-Thrall"] = DonatorsIcon,
	["Trenchy-Thrall"] = DonatorsIcon,
	["Trenchee-Thrall"] = DonatorsIcon,
	["Trenchae-Thrall"] = DonatorsIcon,
	["Trenchai-Thrall"] = DonatorsIcon,

	--Dlarge
	["Âlysiâ-Alleria"] = DonatorsIcon,
	["Xâvius-Alleria"] = DonatorsIcon,
	["Dractyron-Alleria"] = DonatorsIcon,
	["Xândos-Alleria"] = DonatorsIcon,
	["Môrphos-Alleria"] = DonatorsIcon,
	["Âllandir-Alleria"] = DonatorsIcon,
	["Xâdrilâ-Alleria"] = DonatorsIcon,
	["Shiôla-Alleria"] = DonatorsIcon,
	["Shâolîn-Alleria"] = DonatorsIcon,
	["Gnomico-Alleria"] = DonatorsIcon,
	["Sârâphyn-Alleria"] = DonatorsIcon,
	["Xentario-Alleria"] = DonatorsIcon,
	["Xântios-Alleria"] = DonatorsIcon,

	--madlampy
	["Vonbek-TarrenMill"] = DonatorsIcon,
	["Vonhellzing-TarrenMill"] = DonatorsIcon,
	["Raarmoo-TarrenMill"] = DonatorsIcon,
	["Rosavonbek-TarrenMill"] = DonatorsIcon,

	--greevir
	["Greevir-Skywall"] = DonatorsIcon,
	["Greebur-Skywall"] = DonatorsIcon,
	["Greevir-Westfall"] = DonatorsIcon,
	["Greebur-Westfall"] = DonatorsIcon,
	["Greevur-Westfall"] = DonatorsIcon,
	["Analrexia-Westfall"] = DonatorsIcon,
	["Verstedruide-Westfall"] = DonatorsIcon,
	["Verstekriger-Westfall"] = DonatorsIcon,
	["Greevir-Bloodsail Buccaneers"] = DonatorsIcon,
	["Slaehretaw-Maladath"] = DonatorsIcon,
	["Greevir-Maladath"] = DonatorsIcon,

	--necator
	["Necator-Benediction"] = DonatorsIcon,

	--biovenom
	["Bòóbs-Bloodsail Buccaneers"] = DonatorsIcon,
	["Bôôbs-Bloodsail Buccaneers"] = DonatorsIcon,
	["Bôôm-Bloodsail Buccaneers"] = DonatorsIcon,
	["Bóòbs-Bloodsail Buccaneers"] = DonatorsIcon,
	["Bõõbs-Bloodsail Buccaneers"] = DonatorsIcon,
	["Bööbs-Bloodsail Buccaneers"] = DonatorsIcon,
	["NÏpples-Bloodsail Buccaneers"] = DonatorsIcon,
	["Biovenom-Bloodsail Buccaneers"] = DonatorsIcon,

	--Ante
	["Boss-TarrenMill"] = DonatorsIcon,
	["Viper-TarrenMill"] = DonatorsIcon,
	["Teddy-TarrenMill"] = DonatorsIcon,
	["Soap-TarrenMill"] = DonatorsIcon,
	["Snail-TarrenMill"] = DonatorsIcon,
	["Pizza-TarrenMill"] = DonatorsIcon,
	["Bee-TarrenMill"] = DonatorsIcon,
	["Zeus-TarrenMill"] = DonatorsIcon,
	["Demik-TarrenMill"] = DonatorsIcon,
	["Stormer-TarrenMill"] = DonatorsIcon,
	["Antitankie-TarrenMill"] = DonatorsIcon,
	["Tarrenmonka-TarrenMill"] = DonatorsIcon,
	["Vanishe-TarrenMill"] = DonatorsIcon,
	["Angelina-TarrenMill"] = DonatorsIcon,
	["Gigadudu-TarrenMill"] = DonatorsIcon,
	["Tyrant-TarrenMill"] = DonatorsIcon,

	--Spectated
	["Spectated-Benediction"] = DonatorsIcon,

	--Volo
	["Völo-Benediction"] = DonatorsIcon,

	--Jaraxal
	["Grymley-Scilla"] = DonatorsIcon,

	--Marynia
	["Sarmyte-Azralon"] = DonatorsIcon,
}

--Discord MVPs
local MVPIcon = "|TInterface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\tinylogomvp.tga:0:0:0:0|t"
local MVPCharacters = {
	--Atwood
	["Evowøød-Blackhand"] = MVPIcon,
	["Evowøød-Antonidas"] = MVPIcon,

	["Lockwøød-Blackhand"] = MVPIcon,
	["Drwøød-Blackhand"] = MVPIcon,
	["Shawøød-Blackhand"] = MVPIcon,
	["Rowøød-Blackhand"] = MVPIcon,
	["Prwøød-Blackhand"] = MVPIcon,
	["Mawøød-Blackhand"] = MVPIcon,
	["Huwøød-Blackhand"] = MVPIcon,
	["Mokwøød-Blackhand"] = MVPIcon,
	["Dawøød-Blackhand"] = MVPIcon,
	["Palwøød-Blackhand"] = MVPIcon,
	["Warwøød-Blackhand"] = MVPIcon,
	["Dewøød-Blackhand"] = MVPIcon,
	["Farmwøød-Blackhand"] = MVPIcon,

	["Lockwøød-Antonidas"] = MVPIcon,
	["Rowøød-Antonidas"] = MVPIcon,
	["Warwøød-Antonidas"] = MVPIcon,
	["Drwøød-Antonidas"] = MVPIcon,
	["Mokwøød-Antonidas"] = MVPIcon,
	["Palwøød-Antonidas"] = MVPIcon,
	["Prwøød-Antonidas"] = MVPIcon,
	["Mawøød-Antonidas"] = MVPIcon,
	["Dawøød-Antonidas"] = MVPIcon,
	["Huwøød-Antonidas"] = MVPIcon,
	["Shawøød-Antonidas"] = MVPIcon,
	["Dewøød-Antonidas"] = MVPIcon,
	["Farmwøød-Antonidas"] = MVPIcon,

	--Blinkii
	["Raeldan-Thrall"] = MVPIcon,
	["Blinkii-Thrall"] = MVPIcon,
	["Flinkii-Thrall"] = MVPIcon,
	["Zwerglii-Thrall"] = MVPIcon,
	["Raeldan-Arygos"] = MVPIcon,
	["Blinkii-Arygos"] = MVPIcon,
	["Flinkii-Arygos"] = MVPIcon,
	["Zwerglii-Arygos"] = MVPIcon,

	--roxanne
	["Roxanne-Blackrock"] = DonatorsIcon,
}

function ElvUI_EltreumUI:GetCharacterType(unit,Eltreum)
	if not unit or not E:NotSecretValue(unit) then
		if Eltreum then
			return false
		end
		return
	end
	if Eltreum then
		return EltreumCharacters[unit] and true or false
	else
		return EltreumCharacters[unit] or DonatorsCharacters[unit] or MVPCharacters[unit]
	end
end

--Add Icons to chat messages
function ElvUI_EltreumUI:AuthorMVPDonatorIcons()
	if E.db.ElvUI_EltreumUI.chat.AuthorMVPDonatorIcons and E.db.ElvUI_EltreumUI.chat.enable then
		CH:AddPluginIcons(function(unit)
			return ElvUI_EltreumUI:GetCharacterType(unit)
		end)
	end
end

--Add class icons next to player names in chat
function ElvUI_EltreumUI:ChatClassIcons(event, _, arg2, _, _, _, _, _, arg8, _, _, _, arg12, _, _, arg18) -- arg12, arg13, arg14, arg18
	if E:IsSecretValue(arg12) then -- guid is blocked so use uncached
		local _, englishClass = _G.GetPlayerInfoByGUID(arg12)
		local classColor = C_ClassColor_GetClassColor(englishClass)
		return (classColor and classColor:WrapTextInColorCode(arg2)) or arg2
	elseif E:IsSecretValue(arg2) then -- when the name is secret
		return arg2
	end

	if not arg2 then return end -- guild deaths is called here with no arg2
	if not E.private.chat.enable then return end

	local chatType = strsub(event, 10)
	local subType = strsub(chatType, 1, 7)
	if subType == 'WHISPER' then
		chatType = 'WHISPER'
	elseif subType == 'CHANNEL' and arg8 and E:NotSecretValue(arg8) then
		chatType = 'CHANNEL'..arg8
	end

	-- ambiguate guild chat names
	local name = Ambiguate(arg2, (chatType == 'GUILD' and 'guild') or 'none')

	local discordInfo, isFromDiscord = CH:GetDiscordInfo(arg18)
	if isFromDiscord then
		local shouldShowGlobalName = discordInfo.type == DiscordDisplayNameType.GlobalName
		if discordInfo.globalName and shouldShowGlobalName then -- Names of user from Discord have a fixed color
			return _G.ChatFrameUtil.DiscordNameColorize(discordInfo.globalName)
		end

		name = discordInfo.lastOnlineName
		arg12 = discordInfo.lastOnlineGUID
	end

	local info = name and arg12 and E:NotSecretValue(chatType) and _G.ChatTypeInfo[chatType]
	if info and ShouldColorChatByClass(info) then
		local data = CH:GetPlayerInfoByGUID(arg12)
		local classColor = data and data.classColor
		if classColor and data.englishClass then
			if E.db.ElvUI_EltreumUI.chat.chaticonenable and E.db.ElvUI_EltreumUI.chat.chatgradient then
				return ElvUI_EltreumUI:GetClassIcons(E.db.ElvUI_EltreumUI.chat.chaticontype,data.englishClass,false,"32")..ElvUI_EltreumUI:GradientName(name, data.englishClass)
			elseif E.db.ElvUI_EltreumUI.chat.chaticonenable and not E.db.ElvUI_EltreumUI.chat.chatgradient then
				return ElvUI_EltreumUI:GetClassIcons(E.db.ElvUI_EltreumUI.chat.chaticontype,data.englishClass,false,"32")..strformat('|cff%.2x%.2x%.2x%s|r', classColor.r*255, classColor.g*255, classColor.b*255, name)
			elseif not E.db.ElvUI_EltreumUI.chat.chaticonenable and E.db.ElvUI_EltreumUI.chat.chatgradient then
				return ElvUI_EltreumUI:GradientName(name, data.englishClass)
			else
				return strformat('|cff%.2x%.2x%.2x%s|r', classColor.r*255, classColor.g*255, classColor.b*255, name)
			end
		end
	end

	return name
end

--hook GetPFlag to add race/sex to the player names in chat
local IsTimerunningPlayer = C_ChatInfo.IsTimerunningPlayer
local GetChannelRulesetForChannelID = C_ChatInfo.GetChannelRulesetForChannelID
local PLAYERMENTORSHIPSTATUS_NEWCOMER = Enum.PlayerMentorshipStatus and Enum.PlayerMentorshipStatus.Newcomer
local CHATCHANNELRULESET_MENTOR = Enum.ChatChannelRuleset and Enum.ChatChannelRuleset.Mentor
local NPEV2_CHAT_USER_TAG_GUIDE = gsub(_G.NPEV2_CHAT_USER_TAG_GUIDE or '', '(|A.-|a).+', '%1') -- we only want the icon
local raceFolder = E.Retail and "Retail" or "Classic"
local raceIconCache = {}
local levelStringCache = {}
local cachedPlayerLevel

function ElvUI_EltreumUI:GetPFlag(specialFlag, zoneChannelID, unitGUID)
	local flag = ''

	if specialFlag ~= '' then
		if specialFlag == 'GM' or specialFlag == 'DEV' then
			-- Add Blizzard Icon if this was sent by a GM/DEV
			flag = [[|TInterface\ChatFrame\UI-ChatIcon-Blizz:12:20:0:0:32:16:4:28:0:16|t ]]
		elseif specialFlag == 'GUIDE' then
			if CH.db.mentorshipIcon and GetMentorChannelStatus(CHATCHANNELRULESET_MENTOR, GetChannelRulesetForChannelID(zoneChannelID)) == CHATCHANNELRULESET_MENTOR then
				flag = NPEV2_CHAT_USER_TAG_GUIDE
			end
		elseif specialFlag == 'NEWCOMER' then
			if CH.db.mentorshipIcon and GetMentorChannelStatus(PLAYERMENTORSHIPSTATUS_NEWCOMER, GetChannelRulesetForChannelID(zoneChannelID)) == PLAYERMENTORSHIPSTATUS_NEWCOMER then
				flag = _G.NPEV2_CHAT_USER_TAG_NEWCOMER
			end
		elseif specialFlag == 'DISCORD' then -- UI-ChatIcon-Discord
			flag = [[|A:UI-ChatIcon-Discord:0:0:0:0|a ]]
		else
			flag = _G['CHAT_FLAG_'..specialFlag]
		end
	end

	if E.Modern and E:NotSecretValue(unitGUID) and unitGUID then
		if E.Retail and CH.db.timerunningIcon and IsTimerunningPlayer(unitGUID) then
			flag = flag .. TIMERUNNING_SMALL
		end

		if CH.db.recentAllyIcon and IsRecentAllyByGUID(unitGUID) then
			flag = flag .. RECENTALLY_SMALL
		end
	end

	--get the data to add the race/sex icons and then add it
	if unitGUID and E:NotSecretValue(unitGUID) then
		local raceIcon = E.db.ElvUI_EltreumUI.chat.chatraceicon
		local levelEnabled = E.Modern and E.db.ElvUI_EltreumUI.chat.chatlevel

		if raceIcon or levelEnabled then
			local data = CH:GetPlayerInfoByGUID(unitGUID)
			--some nil checks
			if not data then
				return flag
			end

			local raceStr = ""
			local levelStr = ""

			--level
			if levelEnabled and data.level and data.level > 0 then
				local pLevel = UnitLevel("player")
				if cachedPlayerLevel ~= pLevel then
					wipe(levelStringCache)
					cachedPlayerLevel = pLevel
				end
				levelStr = levelStringCache[data.level]
				if not levelStr then
					local diffColor = GetQuestDifficultyColor(data.level)
					local hex = diffColor and strformat("|cff%02x%02x%02x", diffColor.r * 255, diffColor.g * 255, diffColor.b * 255) or "|cffffffff"
					levelStr = hex .. "L" .. data.level .. "|r"
					levelStringCache[data.level] = levelStr
				end
			end

			--race/sex
			if raceIcon then
				local race = data.englishRace or "Human"
				local sex = (not data.sex or data.sex == 1) and 2 or data.sex
				local size = E.db.chat.fontSize or 12
				local bySize = raceIconCache[size]
				if not bySize then
					bySize = {}
					raceIconCache[size] = bySize
				end
				local byRace = bySize[race]
				if not byRace then
					byRace = {}
					bySize[race] = byRace
				end
				raceStr = byRace[sex]
				if not raceStr then
					raceStr = strformat("|TInterface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Races\\%s\\%s%d.tga:%d:%d:0:0|t", raceFolder, race, sex, size, size)
					byRace[sex] = raceStr
				end
			end

			local tag = ""
			if levelStr ~= "" and raceStr ~= "" then
				tag = levelStr .. raceStr
			elseif levelStr ~= "" then
				tag = levelStr
			elseif raceStr ~= "" then
				tag = raceStr
			end

			if tag ~= "" then
				flag = (flag ~= "" and (flag .. tag) or tag)
			end
		end
	end

	return flag
end

local origGetColoredName
local origGetPFlag

function ElvUI_EltreumUI:SetupChatIcons()
	if not origGetColoredName then
		origGetColoredName = CH.GetColoredName
	end
	if not origGetPFlag then
		origGetPFlag = CH.GetPFlag
	end
	local eDB = E.db.ElvUI_EltreumUI
	local chatDB = eDB and eDB.chat
	if chatDB and chatDB.enable and (chatDB.chaticonenable or chatDB.chatgradient) then
		CH.GetColoredName = ElvUI_EltreumUI.ChatClassIcons
	else
		CH.GetColoredName = origGetColoredName
	end
	if chatDB and chatDB.enable and (chatDB.chatraceicon or (E.Modern and chatDB.chatlevel)) then
		CH.GetPFlag = ElvUI_EltreumUI.GetPFlag
	else
		CH.GetPFlag = origGetPFlag
	end
end
