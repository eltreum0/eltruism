local E, L = unpack(ElvUI)
local _G = _G
local UnitGroupRolesAssigned = _G.UnitGroupRolesAssigned
local stanceBackup = 0 --store previous stance to force refresh it
local UnitInPartyIsAI = _G.UnitInPartyIsAI
local GetTime = _G.GetTime
local UnitHealthMax = _G.UnitHealthMax
local UnitHealth = _G.UnitHealth
local UnitGUID = _G.UnitGUID
local CreateFrame = _G.CreateFrame
local wipe = _G.wipe
local tonumber = _G.tonumber
local UnitIsDead = _G.UnitIsDead
local UnitPower = _G.UnitPower
local Enum = _G.Enum
local UnitPowerMax = _G.UnitPowerMax
local math = _G.math
local mathfloor = math.floor
local DoEmote = _G.DoEmote
local strsplit = _G.strsplit
local UnitClass = _G.UnitClass
local UnitIsPlayer = _G.UnitIsPlayer
local IsInRaid = _G.IsInRaid
local GetShapeshiftForm = _G.GetShapeshiftForm
local UnitBattlePetLevel = _G.UnitBattlePetLevel
local UnitIsBattlePetCompanion = _G.UnitIsBattlePetCompanion
local UnitIsWildBattlePet = _G.UnitIsWildBattlePet
local UnitLevel = _G.UnitLevel
local UnitEffectiveLevel = _G.UnitEffectiveLevel
local UnitCastingInfo = _G.UnitCastingInfo or _G.CastingInfo
local UnitChannelInfo = _G.UnitChannelInfo or _G.ChannelInfo
local UnitSpellTargetName = _G.UnitSpellTargetName
local UnitSpellTargetClass = _G.UnitSpellTargetClass
local UnitReaction = _G.UnitReaction
local UnitName = _G.UnitName
local UnitClassification = _G.UnitClassification
local UnitCanAttack = _G.UnitCanAttack
local UnitIsEnemy = _G.UnitIsEnemy
local GROUP = _G.GROUP
local TARGET = _G.TARGET
local ElvUF = _G.ElvUF
local GetClassColor = _G.C_ClassColor and _G.C_ClassColor.GetClassColor or _G.GetClassColor
local format = _G.format

--ty a lot azilroka
local stanceCounts = {
	DEATHKNIGHT = 3,
	PALADIN = 7,
	WARRIOR = 4,
	HUNTER = 5,
}
local myStances
local myStanceCount = stanceCounts[E.myclass]
if myStanceCount then
	myStances = {}
	for i = 1, myStanceCount do
		myStances[i] = ElvUI_EltreumUI:SpellInfoShapeshift(nil, i)
	end
end

--because in retail talent changes can occur more freely and change known stances, refresh table
local function refreshstance()
	stanceBackup = 0
	if not myStances then return end

	for i = 1, myStanceCount do
		myStances[i] = ElvUI_EltreumUI:SpellInfoShapeshift(nil, i)
	end
end

local function FormatCastTarget(targetName, classToken, reaction, showIndicator)
	if classToken then
		if not E:NotSecretValue(classToken) then
			local classColor = GetClassColor(classToken)
			local hex = classColor and ElvUI_EltreumUI:Hex(classColor) or '|cFFcccccc'
			return showIndicator and format("%s > %s%s|r", TARGET, hex, targetName) or format("%s%s|r", hex, targetName)
		end
		local color = ElvUI_EltreumUI:classcolorcast(classToken) or 'FFcccccc'
		return showIndicator and format("%s > |c%s%s|r", TARGET, color, targetName) or format("|c%s%s|r", color, targetName)
	end
	if reaction and E:NotSecretValue(reaction) then
		local color
		if reaction >= 5 then
			color = ElvUI_EltreumUI:classcolorcast("FRIENDLY")
		elseif reaction == 4 then
			color = ElvUI_EltreumUI:classcolorcast("NEUTRAL")
		elseif reaction == 3 then
			color = ElvUI_EltreumUI:classcolorcast("UNFRIENDLY")
		elseif reaction == 2 or reaction == 1 then
			color = ElvUI_EltreumUI:classcolorcast("HOSTILE")
		end
		if color then
			return showIndicator and format("%s > |c%s%s|r", TARGET, color, targetName) or format("|c%s%s|r", color, targetName)
		end
		return
	end
	return showIndicator and format("%s > |cFFcccccc%s|r", TARGET, targetName) or format("|cFFcccccc%s|r", targetName)
end

local function GetTargetCast(unit, showIndicator)
	if E.Modern then
		local spellTarget = UnitSpellTargetName(unit)
		if spellTarget then
			return FormatCastTarget(spellTarget, UnitSpellTargetClass(unit), nil, showIndicator)
		end
	end

	local name, _, _, startTime, endTime, _, _, spellID = UnitChannelInfo(unit)
	if not name then
		_, _, _, startTime, endTime, _, _, _, spellID = UnitCastingInfo(unit)
	end
	if not spellID then return end
	if E:NotSecretValue(startTime) and E:NotSecretValue(endTime) and endTime <= startTime then return end

	local targetUnit = ElvUI_EltreumUI:GetTargetUnit(unit)
	local targetname = UnitName(targetUnit)
	if not targetname then return end

	if UnitIsPlayer(targetUnit) or (E.Retail and UnitInPartyIsAI(targetUnit)) then
		local _, classes = UnitClass(targetUnit)
		if not classes then return end
		return FormatCastTarget(targetname, classes, nil, showIndicator)
	else
		local reaction = UnitReaction(targetUnit, "player")
		if reaction then
			return FormatCastTarget(targetname, nil, reaction, showIndicator)
		end
	end
end

function ElvUI_EltreumUI:LoadOtherTags()

	--Difficulty color for npcs in classic/tbc
	E:AddTag('eltruism:difficulty', 'UNIT_NAME_UPDATE', function(unit)
		if not (E.Mists or E.TBC or E.Wrath or E.Classic) then return end
		--make sure its not a player as to not overwrite class colors
		if UnitIsPlayer(unit) or not UnitCanAttack("player", unit) or not UnitIsEnemy("player", unit) then return end

		--obtain the levels
		local targetlevel = UnitLevel(unit)
		local playerlevel = UnitLevel("player")

		--calculate the difference
		local classification = UnitClassification(unit) -- "worldboss", "rareelite", "elite", "rare", "normal", "trivial", or "minus"
		if targetlevel < 1 then
			classification = "worldboss"
		end

		if classification == "worldboss" then
			return "|cFFFF0000"
		end

		--obtain the difference between target and player and fix in case its out of bounds
		local difference = (targetlevel - playerlevel)
		local printdifference
		if difference > 5 then
			printdifference = 5
		elseif difference < -9 then
			printdifference = -9
		else
			printdifference = difference
		end

		return ElvUI_EltreumUI:eltruismdif(printdifference)
	end)
	E:AddTagInfo('eltruism:difficulty', ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Colors NPC name according to their difficulty compared to the player"])

	--Difficulty color for npcs in classic/tbc
	E:AddTag('eltruism:difficulty:all', 'UNIT_NAME_UPDATE', function(unit)

		--obtain the levels
		local targetlevel
		if E.Modern then
			targetlevel = UnitEffectiveLevel(unit)
		else
			targetlevel = UnitLevel(unit)
		end
		local playerlevel = UnitLevel("player")

		--calculate the difference
		local classification = UnitClassification(unit) -- "worldboss", "rareelite", "elite", "rare", "normal", "trivial", or "minus"
		if targetlevel < 1 then
			classification = "worldboss"
		end

		if classification == "worldboss" then
			return "|cFFFF0000"
		end

		--obtain the difference between target and player and fix in case its out of bounds
		local difference = (targetlevel - playerlevel)
		local printdifference
		if difference > 5 then
			printdifference = 5
		elseif difference < -9 then
			printdifference = -9
		else
			printdifference = difference
		end

		return ElvUI_EltreumUI:eltruismdif(printdifference)
	end)
	E:AddTagInfo('eltruism:difficulty:all', ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Colors NPC name according to their difficulty compared to the player"])

	E:AddTag('eltruism:targetcast', 'UNIT_NAME_UPDATE UNIT_SPELLCAST_START UNIT_SPELLCAST_STOP UNIT_SPELLCAST_INTERRUPTED UNIT_SPELLCAST_FAILED UNIT_SPELLCAST_CHANNEL_START UNIT_SPELLCAST_CHANNEL_STOP UNIT_TARGET', function(unit)
		return GetTargetCast(unit, false)
	end)
	E:AddTagInfo('eltruism:targetcast', ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Shows Target of Spellcast, does not work for Mouseover casts"])

	E:AddTag('eltruism:targetcast:indicator', 'UNIT_NAME_UPDATE UNIT_SPELLCAST_START UNIT_SPELLCAST_STOP UNIT_SPELLCAST_INTERRUPTED UNIT_SPELLCAST_FAILED UNIT_SPELLCAST_CHANNEL_START UNIT_SPELLCAST_CHANNEL_STOP UNIT_TARGET', function(unit)
		return GetTargetCast(unit, true)
	end)
	E:AddTagInfo('eltruism:targetcast:indicator', ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Shows Target of Spellcast, does not work for Mouseover casts. Includes a Target > indicator"])

	-- Line Break
	E:AddTag("eltruism:newline", "PLAYER_LOGOUT", function()
		return "\n"
	end)
	E:AddTagInfo("eltruism:newline", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Adds a line break"])

	E:AddTag("eltruism:smartlevel", 'UNIT_LEVEL PLAYER_LEVEL_UP', function(unit)
		local level
		local playerlevel
		if E.Modern then
			level = UnitEffectiveLevel(unit)
			playerlevel = UnitEffectiveLevel('player')
		else
			level = UnitLevel(unit)
			playerlevel = UnitLevel('player')
		end

		if E.Modern and (UnitIsWildBattlePet(unit) or UnitIsBattlePetCompanion(unit)) then
			return UnitBattlePetLevel(unit)
		elseif level == playerlevel then
			if UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit)) then
				return nil
			else
				return level
			end
		elseif level > 0 then
			return level
		else
			return '??'
		end
	end)
	E:AddTagInfo("eltruism:smartlevel", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Shows level difference when it exists for NPCs and players, hides for players if same level"])

	E.oUF.Tags.SharedEvents.UPDATE_SHAPESHIFT_FORM = true
	E.oUF.Tags.SharedEvents.UPDATE_SHAPESHIFT_FORMS = true

	E:AddTag("eltruism:stance", 'UPDATE_SHAPESHIFT_FORM UPDATE_SHAPESHIFT_FORMS', function()
		if not myStances then return end
		local stance = GetShapeshiftForm()
		if stanceBackup ~= stance then
			refreshstance()
			stanceBackup = stance
		end
		return myStances[stance]
	end)
	E:AddTagInfo("eltruism:stance", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Shows the current stance of the player"])

	if E.Mists or E.Wrath then
		local presenceSpells = {
			[1] = { 48266, "|cFFff4040" },
			[2] = { 48263, "|cFF40ffff" },
			[3] = { 48265, "|cFF40ff40" },
		}
		local presenceStrings = {}
		E:AddTag("eltruism:presencecolor", 'UPDATE_SHAPESHIFT_FORM UPDATE_SHAPESHIFT_FORMS', function()
			local stance = GetShapeshiftForm()
			local cached = presenceStrings[stance]
			if cached then return cached end
			local info = presenceSpells[stance]
			if info then
				cached = info[2]..ElvUI_EltreumUI:EltruismSpellInfo(info[1]).."|r"
				presenceStrings[stance] = cached
				return cached
			end
		end)
		E:AddTagInfo("eltruism:presencecolor", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Shows the current presence with color"])
	end

	--group number only for first member of group (can break if players get moved tho)
	E:AddTag("eltruism:groupnumber", "GROUP_ROSTER_UPDATE UNIT_NAME_UPDATE", function(unit)
		if IsInRaid() then
			if unit == "raid1" then
				return format("%s 1", GROUP)
			elseif unit == "raid6" then
				return format("%s 2", GROUP)
			elseif unit == "raid11" then
				return format("%s 3", GROUP)
			elseif unit == "raid16" then
				return format("%s 4", GROUP)
			elseif unit == "raid21" then
				return format("%s 5", GROUP)
			elseif unit == "raid26" then
				return format("%s 6", GROUP)
			elseif unit == "raid31" then
				return format("%s 7", GROUP)
			elseif unit == "raid36" then
				return format("%s 8", GROUP)
			end
		else
			return ""
		end
	end)
	E:AddTagInfo("eltruism:groupnumber", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Displays the number of the group for the first member of that group, \nraid sorting can break this tag making it show up on other members."])

	--Class color but only for players, from elvui but without the npc stuff
	E:AddTag("eltruism:classcolor", 'UNIT_NAME_UPDATE', function(unit)
		if UnitIsPlayer(unit) or (E.Retail and UnitInPartyIsAI(unit)) then
			local _, unitClass = UnitClass(unit)
			if not unitClass then return end
			if not E:NotSecretValue(unitClass) then --secret class so do something else
				local classColor = GetClassColor(unitClass)
				local hex = classColor and ElvUI_EltreumUI:Hex(classColor) or '|cFFcccccc'
				return hex
			end
			local cs = ElvUF.colors.class[unitClass]
			if not cs then return end
			return cs and ElvUI_EltreumUI:Hex(cs) or '|cFFcccccc'
		end
	end)
	E:AddTagInfo("eltruism:classcolor", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Returns class color only for players"])

	if not E.Modern then --due to secrets they no longer work in retail

		--plays a sound for healers when they have low mana, has anti spam
		local manaspam = false
		E:AddTag("eltruism:lowmana", 'UNIT_POWER_FREQUENT', function(unit,_,args)
			if not E:UnitIsUnit("player", unit) then return end
			local role
			if E.Mists or E.TBC or E.Wrath then
				role = UnitGroupRolesAssigned("player")
			end
			if role == 'HEALER' or E.Classic then
				local maxPower = UnitPowerMax("player")
				if not maxPower or maxPower <= 0 then return "" end
				local percentage = strsplit(':', args or '')
				local currentFraction = UnitPower("player") / maxPower
				local threshold = (tonumber(percentage) or 1) * 0.01

				if currentFraction < threshold then
					if not manaspam then
						DoEmote("OOM")
						manaspam = true
					end
					return ""
				elseif currentFraction > threshold then
					manaspam = false
					return ""
				end
			end
		end)
		E:AddTagInfo("eltruism:lowmana", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Plays a voiced emote when you have low mana as a healer. Usage: [eltruism:lowmana{5}] as an example of 5%"])

		--emote when low on health
		local hpspam = false
		E:AddTag("eltruism:lowhealth", "UNIT_HEALTH UNIT_MAXHEALTH", function(unit,_,args)
			if not E:UnitIsUnit("player", unit) then return end --player
			if not UnitIsDead("player") then
				local maxHealth = UnitHealthMax("player")
				if not maxHealth or maxHealth <= 0 then return "" end
				local percentage = strsplit(':', args or '')
				local currentFraction = UnitHealth("player") / maxHealth
				local threshold = (tonumber(percentage) or 1) * 0.01
				if currentFraction < threshold then
					if not hpspam then
						DoEmote("HEALME")
						hpspam = true
					end
					return ""
				elseif currentFraction > threshold then
					hpspam = false
					return ""
				end
			end
		end)
		E:AddTagInfo("eltruism:lowhealth", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Plays a voiced emote when you have low health. Usage: [eltruism:lowhealth{1}] as an example of 1%"])

		E:AddTag("eltruism:healermana", 'UNIT_NAME_UPDATE UNIT_POWER_FREQUENT UNIT_MAXPOWER', function(unit)
			local role = UnitGroupRolesAssigned(unit)
			if role and role == 'HEALER' then
				local mana = UnitPower(unit, Enum.PowerType.Mana)
				local maxMana = UnitPowerMax(unit, Enum.PowerType.Mana)
				if mana ~= 0 and maxMana and maxMana > 0 then
					return mathfloor((mana / maxMana) * 100).."%"
				else
					return "0%"
				end
			end
		end)
		E:AddTagInfo("eltruism:healermana", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Shows mana if the unit is a healer"])

		--experimental dps on unit tag
		local unitDpsState = {}
		local unitDpsCleanup = CreateFrame("FRAME")
		unitDpsCleanup:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
		unitDpsCleanup:RegisterEvent("PLAYER_ENTERING_WORLD")
		unitDpsCleanup:SetScript("OnEvent", function(_, event, arg1)
			if event == "NAME_PLATE_UNIT_REMOVED" and arg1 then
				unitDpsState[arg1] = nil
			else
				wipe(unitDpsState)
			end
		end)
		E:AddTag("eltruism:unitdps", "UNIT_HEALTH", function(unit)
			local cur, maxhp = UnitHealth(unit), UnitHealthMax(unit)
			local now = GetTime()
			local guid = UnitGUID(unit)
			local state = unitDpsState[unit]
			if not state then
				state = { guid = guid, lastHp = cur, lastTime = now }
				unitDpsState[unit] = state
				return ""
			end
			if state.guid ~= guid then
				state.guid = guid
				state.lastHp = cur
				state.lastTime = now
				return ""
			end
			if state.lastHp == 0 or state.lastHp > maxhp then
				state.lastHp = cur
				state.lastTime = now
				return ""
			end
			if UnitIsDead(unit) then
				state.lastHp = 0
				state.lastTime = now
				return ""
			end
			local timediff = now - state.lastTime
			local hpdiff = state.lastHp - cur
			state.lastHp = cur
			state.lastTime = now
			if timediff > 0 then
				local dps = mathfloor(hpdiff / timediff)
				if hpdiff > 0 then
					return E:ShortValue(dps)
				elseif hpdiff < 0 then
					return "|cFF00FF00"..E:ShortValue(dps*-1).."|r"
				elseif hpdiff == 0 then
					return ""
				end
			else
				return ""
			end
		end)
		E:AddTagInfo("eltruism:unitdps", ElvUI_EltreumUI.Name.." "..L["Miscellaneous"], L["Displays the instant DPS on the unit"])
	end
end
