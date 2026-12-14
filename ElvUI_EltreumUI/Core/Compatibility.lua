local E, L= unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded
local EnableAddOn = _G.C_AddOns and _G.C_AddOns.EnableAddOn or _G.EnableAddOn
local DisableAddOn = _G.C_AddOns and _G.C_AddOns.DisableAddOn
local GetAddOnInfo = _G.C_AddOns and _G.C_AddOns.GetAddOnInfo or _G.GetAddOnInfo
local SaveAddOns = _G.C_AddOns and _G.C_AddOns.SaveAddOns or _G.SaveAddOns
local select = _G.select
local gsub = _G.gsub
local ipairs = _G.ipairs
local type = _G.type
local format = _G.format
local CreateFrame = _G.CreateFrame
local strsplit = _G.strsplit
local strlen = _G.strlen

--adapted from windtools with authorization from fang2hou, ty again fang

local function ConstructCompatibilityFrame()
	local frame = CreateFrame("Frame", "EltruismCompatibilityFrame", E.UIParent)
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	frame:SetClampedToScreen(true)
	frame:SetSize(550, 500)
	frame:SetPoint("CENTER")
	--frame:CreateBackdrop("Transparent")
	S:HandleFrame(frame)
	frame.numModules = 0
	frame:Hide()
	frame:SetScript("OnHide", function()
		if frame.configChanged then
			E:StaticPopup_Show("PRIVATE_RL")
		end
	end)
	if not frame.shadow and not E.db.ElvUI_EltreumUI.borders.universalborders then
		ElvUI_EltreumUI:CreateFastShadow(frame)
	end

	frame:SetFrameStrata("TOOLTIP")
	frame:SetFrameLevel(9000)

	local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton, BackdropTemplate")
	close:SetScript("OnClick", function() frame:Hide() end)
	close:SetPoint("TOPRIGHT", frame, "TOPRIGHT")
	close:SetFrameLevel(frame:GetFrameLevel() + 1)
	S:HandleCloseButton(close)

	local title = frame:CreateFontString(nil, "ARTWORK")
	title:FontTemplate()
	title:SetFont(E.LSM:Fetch("font", E.db.general.font), 18, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	title:SetText(ElvUI_EltreumUI.Name.." "..L["Compatibility Check"])
	title:SetPoint("TOP", frame, "TOP", 0, -10)

	local desc = frame:CreateFontString(nil, "ARTWORK")
	desc:FontTemplate()
	desc:SetJustifyH("CENTER")
	desc:SetWidth(420)
	desc:SetFont(E.LSM:Fetch("font", E.db.general.font), 12, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	desc:SetText(L["AddOns that do the same thing can cause issues, to prevent errors you should pick between them below. Choose what you prefer!"])
	desc:SetPoint("TOP", frame, "TOP", 0, -40)

	local largeTip = frame:CreateFontString(nil, "ARTWORK")
	largeTip:FontTemplate()
	largeTip:SetJustifyH("CENTER")
	largeTip:SetWidth(500)
	largeTip:SetFont(E.LSM:Fetch("font", E.db.general.font), 12, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	largeTip:SetText(E:TextGradient(L["Choose the option you would like to enable"], 0.50, 0.70, 1, 0.67, 0.95, 1))
	largeTip:SetPoint("TOP", desc, "BOTTOM", 0, -10)

	local bottomDesc = frame:CreateFontString(nil, "ARTWORK")
	bottomDesc:FontTemplate()
	bottomDesc:SetJustifyH("CENTER")
	bottomDesc:SetWidth(530)
	bottomDesc:SetFont(E.LSM:Fetch("font", E.db.general.font), 12, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	bottomDesc:SetText(E.NewSign ..format(L["If you find the %s option has issues, alert me via Discord or GitHub issue."], select(2,GetAddOnInfo("ElvUI_EltreumUI"))))
	bottomDesc:SetPoint("BOTTOM", frame, "BOTTOM", 0, 10)

	local completeButton = CreateFrame("Button", "EltruismCompatibilityFrameCompleteButton", frame, "UIPanelButtonTemplate, BackdropTemplate")
	completeButton.Text:SetText(_G.COMPLETE)
	completeButton.Text:SetJustifyH("CENTER")
	completeButton.Text:SetJustifyV("MIDDLE")
	completeButton.Text:SetFont(E.LSM:Fetch("font", E.db.general.font), 12, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	completeButton:SetSize(350, 35)
	completeButton:SetPoint("BOTTOM", bottomDesc, "TOP", 0, 10)
	S:HandleButton(completeButton)
	completeButton:SetScript("OnClick",function() frame:Hide() end)

	local scrollFrameParent = CreateFrame("ScrollFrame", "EltruismCompatibilityFrameScrollFrameParent", frame, "UIPanelScrollFrameTemplate")
	scrollFrameParent:CreateBackdrop("Transparent")
	scrollFrameParent:SetPoint("TOPLEFT", largeTip, "BOTTOMLEFT", 0, -10)
	scrollFrameParent:SetPoint("RIGHT", frame, "RIGHT", -32, 0)
	scrollFrameParent:SetPoint("BOTTOM", completeButton, "TOP", 0, 10)
	S:HandleScrollBar(scrollFrameParent.ScrollBar)
	local scrollFrame = CreateFrame("Frame", "EltruismCompatibilityFrameScrollFrame", scrollFrameParent)
	scrollFrame:SetSize(scrollFrameParent:GetSize())
	scrollFrameParent:SetScrollChild(scrollFrame)
	frame.scrollFrameParent = scrollFrameParent
	frame.scrollFrame = scrollFrame
end

local function AddButtonToCompatibilityFrame(data)
	if not _G["EltruismCompatibilityFrame"] then
		ConstructCompatibilityFrame()
	end
	_G["EltruismCompatibilityFrame"].numModules = _G["EltruismCompatibilityFrame"].numModules + 1

	local leftButton = CreateFrame("Button","EltruismCompatibilityFrameLeftButton" .. _G["EltruismCompatibilityFrame"].numModules,_G["EltruismCompatibilityFrame"].scrollFrame,"UIPanelButtonTemplate, BackdropTemplate")
	leftButton.Text:SetText(format("%s\n%s", data.module1, data.plugin1))
	leftButton.Text:SetJustifyH("CENTER")
	leftButton.Text:SetJustifyV("MIDDLE")
	leftButton.Text:SetFont(E.LSM:Fetch("font", E.db.general.font), 12, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	leftButton:SetSize(220, 40)
	leftButton:SetPoint("TOPLEFT", _G["EltruismCompatibilityFrame"].scrollFrame, "TOPLEFT", 5, -_G["EltruismCompatibilityFrame"].numModules * 50 + 45)
	S:HandleButton(leftButton)
	leftButton:SetScript("OnClick",function(self)
		data.func1()
		_G["EltruismCompatibilityFrame"].configChanged = true
		local name = gsub(self:GetName(), "LeftButton", "MiddleTexture")
		if _G[name] then
			_G[name]:SetTexture(E.Media.Textures.ArrowUp)
			_G[name]:SetRotation(S.ArrowRotation.left)
			_G[name]:SetVertexColor(0.27, 0.50, 0.70)
		end
	end)

	local middleTexture = _G["EltruismCompatibilityFrame"].scrollFrame:CreateTexture("EltruismCompatibilityFrameMiddleTexture" .. _G["EltruismCompatibilityFrame"].numModules, "ARTWORK")
	middleTexture:SetPoint("CENTER")
	middleTexture:SetSize(20, 20)
	middleTexture:SetTexture("Interface\\Addons\\ElvUI_EltreumUI\\Media\\Icons\\choice.tga")
	middleTexture:SetVertexColor(1, 1, 1)
	middleTexture:SetPoint("CENTER", _G["EltruismCompatibilityFrame"].scrollFrame, "TOP", 0, -_G["EltruismCompatibilityFrame"].numModules * 50 + 25)

	local rightButton = CreateFrame("Button","EltruismCompatibilityFrameRightButton" .. _G["EltruismCompatibilityFrame"].numModules,_G["EltruismCompatibilityFrame"].scrollFrame,"UIPanelButtonTemplate, BackdropTemplate")
	rightButton.Text:SetText(format("%s\n%s", data.module2, data.plugin2))

	rightButton.Text:SetJustifyH("CENTER")
	rightButton.Text:SetJustifyV("MIDDLE")
	rightButton.Text:SetFont(E.LSM:Fetch("font", E.db.general.font), 12, ElvUI_EltreumUI:FontFlag(E.db.general.fontStyle))
	rightButton:SetSize(220, 40)
	rightButton:SetPoint("TOPRIGHT", _G["EltruismCompatibilityFrame"].scrollFrame, "TOPRIGHT", -5, -_G["EltruismCompatibilityFrame"].numModules * 50 + 45)
	S:HandleButton(rightButton)
	rightButton:SetScript("OnClick",function(self)
		data.func2()
		_G["EltruismCompatibilityFrame"].configChanged = true
		local name = gsub(self:GetName(), "RightButton", "MiddleTexture")
		if _G[name] then
			_G[name]:SetTexture(E.Media.Textures.ArrowUp)
			_G[name]:SetRotation(S.ArrowRotation.right)
			_G[name]:SetVertexColor(1, 0.20, 0.10)
		end
	end)
end

local function GetDatabaseRealValue(path,accessValue)
	local accessTable, accessKey = nil, nil
	for _, key in ipairs {strsplit(".", path)} do
		if key and strlen(key) > 0 then
			if type(accessValue) == "table" and accessValue[key] ~= nil then
				accessTable = accessValue
				accessKey = key
				accessValue = accessValue[key]
			else
				if E.db.ElvUI_EltreumUI.dev then
					ElvUI_EltreumUI:Print("[Compatibility] database path not found\n" .. path)
				end
				return
			end
		end
	end

	return accessTable, accessKey, accessValue
end

local function GetCheckCompatibilityFunction(targetAddonName, targetAddonLocales,isToggleInstead,notElvUIDB)
	if not IsAddOnLoaded(targetAddonName) then
		return E.noop
	end
	if notElvUIDB then
		return function(myModuleName, targetAddonModuleName, myDB, targetAddonDB, targetAddonDBsub)
			if not (myDB and targetAddonDB and type(myDB) == "string" and type(targetAddonDB) == "string") then
				return
			end
			local myTable, myKey, myValue = GetDatabaseRealValue(myDB, E)
			local targetTable, targetKey, targetValue = GetDatabaseRealValue(targetAddonDBsub, _G[targetAddonDB])
			if myValue == true and targetValue == true then
				AddButtonToCompatibilityFrame({
					module1 = myModuleName,
					plugin1 = select(2,GetAddOnInfo("ElvUI_EltreumUI")),
					func1 = function()
						myTable[myKey] = true
						targetTable[targetKey] = false
					end,
					module2 = targetAddonModuleName,
					plugin2 = targetAddonLocales,
					func2 = function()
						myTable[myKey] = false
						targetTable[targetKey] = true
					end
				})
			end
		end
	elseif not isToggleInstead then
		return function(myModuleName, targetAddonModuleName, myDB, targetAddonDB, targetOffValue, targetOnValue)
			if not (myDB and targetAddonDB and type(myDB) == "string" and type(targetAddonDB) == "string") then
				return
			end
			local myTable, myKey, myValue = GetDatabaseRealValue(myDB, E)
			local targetTable, targetKey, targetValue = GetDatabaseRealValue(targetAddonDB, E)
			local targetActive
			if targetOffValue ~= nil then
				targetActive = targetValue ~= nil and targetValue ~= targetOffValue
			else
				targetActive = targetValue == true
			end
			if myValue == true and targetActive then
				local savedTargetValue = targetValue
				AddButtonToCompatibilityFrame({
					module1 = myModuleName,
					plugin1 = select(2,GetAddOnInfo("ElvUI_EltreumUI")),
					func1 = function()
						myTable[myKey] = true
						targetTable[targetKey] = targetOffValue ~= nil and targetOffValue or false
					end,
					module2 = targetAddonModuleName,
					plugin2 = targetAddonLocales,
					func2 = function()
						myTable[myKey] = false
						targetTable[targetKey] = targetOnValue ~= nil and targetOnValue or (targetOffValue ~= nil and savedTargetValue or true)
					end
				})
			end
		end
	else
		return function(myModuleName, targetAddon, myDB)
			if not (myDB and targetAddon) then
				return
			end
			local myTable, myKey, myValue = GetDatabaseRealValue(myDB, E)
			if myValue == true and IsAddOnLoaded(targetAddon) then
				AddButtonToCompatibilityFrame({
					module1 = myModuleName,
					plugin1 = select(2,GetAddOnInfo("ElvUI_EltreumUI")),
					func1 = function()
						myTable[myKey] = true
						DisableAddOn(targetAddon,E.myguid)
						SaveAddOns()
					end,
					module2 = "AddOn:",
					plugin2 = select(2,GetAddOnInfo(targetAddon)),
					func2 = function()
						myTable[myKey] = false
						EnableAddOn(targetAddon,E.myguid)
						SaveAddOns()
					end
				})
			end
		end
	end
end

function ElvUI_EltreumUI:CheckCompatibility()

	local merLoaded = IsAddOnLoaded("ElvUI_MerathilisUI")
	local wtLoaded = IsAddOnLoaded("ElvUI_WindTools")
	local mmtLoaded = IsAddOnLoaded("ElvUI_mMediaTag")
	local txuiLoaded = IsAddOnLoaded("ElvUI_ToxiUI")
	local buiLoaded = IsAddOnLoaded("ElvUI_BenikUI")
	local sleLoaded = IsAddOnLoaded("ElvUI_SLE")

	--ElvUI plugins
	local CheckMerathilisUI = GetCheckCompatibilityFunction("ElvUI_MerathilisUI", select(2,GetAddOnInfo("ElvUI_MerathilisUI")),false)
	local CheckWindTools = GetCheckCompatibilityFunction("ElvUI_WindTools", select(2,GetAddOnInfo("ElvUI_WindTools")),false)
	local CheckmMediaTag = GetCheckCompatibilityFunction("ElvUI_mMediaTag", select(2,GetAddOnInfo("ElvUI_mMediaTag")),false)
	local CheckWunderUI = GetCheckCompatibilityFunction("WunderUI", select(2,GetAddOnInfo("WunderUI")),false)
	local CheckToxiUI = GetCheckCompatibilityFunction("ElvUI_ToxiUI", select(2,GetAddOnInfo("ElvUI_ToxiUI")),false)
	local CheckBenikUI = GetCheckCompatibilityFunction("ElvUI_BenikUI", select(2,GetAddOnInfo("ElvUI_BenikUI")),false)
	local CheckSLE = GetCheckCompatibilityFunction("ElvUI_SLE", select(2,GetAddOnInfo("ElvUI_SLE")),false)

	--other addons that are disable/enable
	local CheckDeja = GetCheckCompatibilityFunction("DejaCharacterStats", select(2,GetAddOnInfo("DejaCharacterStats")),true)
	local CheckKaliel = GetCheckCompatibilityFunction("!KalielsTracker", select(2,GetAddOnInfo("!KalielsTracker")),true)
	local CheckWabbit = GetCheckCompatibilityFunction("Who Framed Watcher Wabbit", select(2,GetAddOnInfo("Who Framed Watcher Wabbit")),true)
	local CheckCQL = GetCheckCompatibilityFunction("ClassicQuestLog", select(2,GetAddOnInfo("ClassicQuestLog")),true)
	local CheckSorha = GetCheckCompatibilityFunction("SorhaQuestLog", select(2,GetAddOnInfo("SorhaQuestLog")),true)
	local CheckDoom = GetCheckCompatibilityFunction("Doom_CooldownPulse", select(2,GetAddOnInfo("Doom_CooldownPulse")),true)
	--local CheckRaiderIO = GetCheckCompatibilityFunction("RaiderIO", select(2,GetAddOnInfo("RaiderIO")),false,true)
	--local CheckQuestie = GetCheckCompatibilityFunction("Questie", select(2,GetAddOnInfo("Questie")),false,true)

	--Character Panel / Armory
	if not E.Forever then
		CheckMerathilisUI(L["Character Panel"].."\n"..L["Class Icon"], L["Character Panel"].."\n"..L["Armory"], "db.ElvUI_EltreumUI.skins.classiconsoncharacterpanel", "db.mui.armory.enable")
		CheckMerathilisUI(L["Character Panel"].."\n"..L["Armory"], L["Character Panel"].."\n"..L["Armory"], "db.ElvUI_EltreumUI.skins.classicarmory", "db.mui.armory.enable")
		CheckMerathilisUI(L["Character Panel"].."\n"..L["Class Gradient Colors"], L["Character Panel"].."\n"..L["Armory"], "db.ElvUI_EltreumUI.skins.characterskingradients", "db.mui.armory.enable")
		CheckMerathilisUI(L["Character Panel"].."\n"..L["Class Color"], L["Character Panel"].."\n"..L["Armory"], "db.ElvUI_EltreumUI.skins.statcolors", "db.mui.armory.enable")
		CheckMerathilisUI(L["Character Panel"].."\n"..L["Expand Character Art"], L["Character Panel"].."\n"..L["Armory"], "db.ElvUI_EltreumUI.skins.expandarmorybg", "db.mui.armory.enable")
	end
	CheckDeja(L["Character Panel"], L["DejaCharacterStats"], "db.ElvUI_EltreumUI.skins.classicarmory", "DejaCharacterStats")
	if E.Modern then
		CheckToxiUI(L["Character Panel"].."\n"..L["Class Icon"], L["Armory"], "db.ElvUI_EltreumUI.skins.classiconsoncharacterpanel", "db.TXUI.armory.enabled")
		CheckToxiUI(L["Character Panel"], L["Armory"], "db.ElvUI_EltreumUI.skins.classicarmory", "db.TXUI.armory.enabled")
		CheckToxiUI(L["Character Panel"].."\n"..L["Class Gradient Colors"], L["Armory"], "db.ElvUI_EltreumUI.skins.characterskingradients", "db.TXUI.armory.enabled")
		CheckToxiUI(L["Character Panel"].."\n"..L["Class Color"], L["Armory"], "db.ElvUI_EltreumUI.skins.statcolors", "db.TXUI.armory.enabled")
		CheckToxiUI(L["Expand Character Art"], L["Armory"], "db.ElvUI_EltreumUI.skins.expandarmorybg", "db.TXUI.armory.enabled")
		CheckToxiUI(L["Add Item Quality Texture"], L["Armory"], "db.ElvUI_EltreumUI.skins.itemquality", "db.TXUI.armory.enabled")
		CheckToxiUI(L["Character Panel"].."\nItem Levels", L["Armory"], "db.ElvUI_EltreumUI.skins.ilvls", "db.TXUI.armory.enabled")
		CheckToxiUI(L["Character Panel"].."\nSockets", L["Armory"], "db.ElvUI_EltreumUI.skins.sockets", "db.TXUI.armory.enabled")
	end
	CheckWunderUI(L["Character Panel"], "Armory", "db.ElvUI_EltreumUI.skins.classicarmory", "db.WunderUI.armory.enabled")
	CheckWunderUI(L["Expand Character Art"], "Armory", "db.ElvUI_EltreumUI.skins.expandarmorybg", "db.WunderUI.armory.enabled")
	if wtLoaded and E.db.WT.item.inspect.enable then
		CheckWindTools(L["Character Panel"], L["Armory"], "db.ElvUI_EltreumUI.skins.classicarmory", "db.WT.item.inspect.player")
		CheckWindTools(L["Expand Character Art"], L["Armory"], "db.ElvUI_EltreumUI.skins.expandarmorybg", "db.WT.item.inspect.player")
	end
	CheckSLE(L["Character Panel"].."\n"..L["Armory"], L["Armory"], "db.ElvUI_EltreumUI.skins.classicarmory", "db.sle.armory.character.enable")
	CheckSLE(L["Expand Character Art"], L["Armory"], "db.ElvUI_EltreumUI.skins.expandarmorybg", "db.sle.armory.character.enable")
	CheckSLE(L["Character Panel"].."\n"..L["Class Icon"], L["Armory"], "db.ElvUI_EltreumUI.skins.classiconsoncharacterpanel", "db.sle.armory.character.enable")
	CheckSLE(L["Character Panel"].."\n"..L["Class Gradient Colors"], L["Armory"], "db.ElvUI_EltreumUI.skins.characterskingradients", "db.sle.armory.character.enable")
	CheckSLE(L["Character Panel"].."\nItem Levels", L["Armory"], "db.ElvUI_EltreumUI.skins.ilvls", "db.sle.armory.character.enable")
	CheckSLE(L["Character Panel"].."\nSockets", L["Armory"], "db.ElvUI_EltreumUI.skins.sockets", "db.sle.armory.character.enable")
	CheckSLE(L["Character Panel"].."\n"..L["Armory"], "Armory Stats", "db.ElvUI_EltreumUI.skins.classicarmory", "private.sle.armory.stats.enable")
	CheckSLE(L["Character Panel"].."\n"..L["Class Color"], "Armory Stats", "db.ElvUI_EltreumUI.skins.statcolors", "private.sle.armory.stats.enable")
	CheckSLE("Inspect\nItem Levels", "Inspect Armory", "db.ElvUI_EltreumUI.skins.ilvlsinspect", "db.sle.armory.inspect.enable")
	CheckSLE("Inspect\nSockets", "Inspect Armory", "db.ElvUI_EltreumUI.skins.socketsinspect", "db.sle.armory.inspect.enable")
	CheckBenikUI(L["Character Panel"].."\nItem Levels", "Item Levels", "db.ElvUI_EltreumUI.skins.ilvls", "db.benikui.misc.ilevel.enable")
	CheckBenikUI(L["Character Panel"], "Item Levels", "db.ElvUI_EltreumUI.skins.classicarmory", "db.benikui.misc.ilevel.enable")

	--Nameplates
	if txuiLoaded and E.db.TXUI.themes.gradientMode.enabled then
		CheckToxiUI(L["Gradient Nameplate\nHealth/CastBar/Threat"], L["Gradient Mode"].."\n"..L["Nameplates"], "db.ElvUI_EltreumUI.unitframes.gradientmode.npenable", "db.TXUI.themes.gradientMode.nameplates")
	end
	CheckmMediaTag(L["Class Colored Nameplate Options"].."\n"..L["Hover"], L["Auto color Glow"], "db.ElvUI_EltreumUI.nameplates.nameplateOptions.ClassColorGlow", "db.mMediaTag.nameplates.target_glow_color")
	CheckmMediaTag(L["Friendly Nameplates"], L["Friendly Nameplates"], "db.ElvUI_EltreumUI.nameplates.friendlynameplatetoggle.disablefriendly", "db.mMediaTag.auto_friendly_nameplates.enable")
	CheckmMediaTag(L["Friendly Nameplates"], L["Friendly Nameplates"], "db.ElvUI_EltreumUI.nameplates.friendlynameplatetoggle.hidefriendly", "db.mMediaTag.auto_friendly_nameplates.enable")

	--Cooldown
	CheckDoom(L["Cooldowns"], L["Doom_CooldownPulse"], "db.ElvUI_EltreumUI.skins.doom.enable", "Doom_CooldownPulse")

	--Hold to Cast
	if E.Modern then
		local CheckHoldToCastFix = GetCheckCompatibilityFunction("HoldToCastFix", select(2,GetAddOnInfo("HoldToCastFix")),true)
		local CheckElvUIHoldToCastFix = GetCheckCompatibilityFunction("ElvUI_HoldToCastFix", select(2,GetAddOnInfo("ElvUI_HoldToCastFix")),true)
		local CheckElvUIHoldToCastFixDash = GetCheckCompatibilityFunction("ElvUI-HoldToCastFix", select(2,GetAddOnInfo("ElvUI-HoldToCastFix")),true)
		CheckHoldToCastFix(L["Hold to Cast"], "ElvUI HoldToCastFix", "db.ElvUI_EltreumUI.otherstuff.holdtocast.enable", "HoldToCastFix")
		CheckElvUIHoldToCastFix(L["Hold to Cast"], "ElvUI HoldToCastFix", "db.ElvUI_EltreumUI.otherstuff.holdtocast.enable", "ElvUI_HoldToCastFix")
		CheckElvUIHoldToCastFixDash(L["Hold to Cast"], "ElvUI HoldToCastFix", "db.ElvUI_EltreumUI.otherstuff.holdtocast.enable", "ElvUI-HoldToCastFix")
	end

	--Quests & Objective Tracker
	CheckWindTools(L["Quest Autoaccept"], L["Quest Autoaccept"], "db.ElvUI_EltreumUI.quests.autoaccept", "db.WT.quest.turnIn.enable")
	CheckWindTools(L["Quests Skin"], L["Quests Skin"], "db.ElvUI_EltreumUI.skins.quests", "private.WT.quest.objectiveTracker.enable")
	CheckWindTools(L["Quests"], "Auto Collapse", "db.ElvUI_EltreumUI.quests.enable", "db.WT.quest.autoCollapse.enable")
	CheckSLE(L["Quests Skin"], "Objective Tracker", "db.ElvUI_EltreumUI.skins.quests", "private.sle.objectiveTracker.enable")
	CheckSLE(L["Quest Autoaccept"], "Quest Auto Reward", "db.ElvUI_EltreumUI.quests.autoaccept", "db.sle.quests.autoReward")
	CheckmMediaTag(L["Quests Skin"], "Objective Tracker", "db.ElvUI_EltreumUI.skins.quests", "db.mMediaTag.objective_tracker.enable")
	CheckmMediaTag(L["Quest Autoaccept"], "Auto Quest", "db.ElvUI_EltreumUI.quests.autoaccept", "db.mMediaTag.auto_quest.enable")
	CheckMerathilisUI("Wowhead Links", "Wowhead Links", "db.ElvUI_EltreumUI.skins.questswowhead", "db.mui.misc.wowheadlinks")
	CheckKaliel(L["Quests Skin"], L["!KalielsTracker"], "db.ElvUI_EltreumUI.skins.quests", "!KalielsTracker")
	CheckWabbit(L["Quests Skin"], L["Who Framed Watcher Wabbit"], "db.ElvUI_EltreumUI.skins.quests", "Who Framed Watcher Wabbit")
	CheckCQL(L["Quests Skin"], L["ClassicQuestLog"], "db.ElvUI_EltreumUI.skins.quests", "ClassicQuestLog")
	CheckSorha(L["Quests Skin"], L["SorhaQuestLog"], "db.ElvUI_EltreumUI.skins.quests", "SorhaQuestLog")

	--Map / Minimap / Waypoints
	CheckWindTools(format("%s\n%s", L["Waypoints"], L["Autopin, Time to Arrive"]), format("%s\n%s", L["Waypoints"], L["Autopin"]), "db.ElvUI_EltreumUI.waypoints.waypointetasetting.enable", "private.WT.maps.superTracker.enable")
	if wtLoaded and E.private.WT.maps.superTracker.enable then
		CheckWindTools(format("%s\n%s", L["Waypoints"], L["Chat Command"]), format("%s\n%s", L["Waypoints"], L["Chat Command"]), "db.ElvUI_EltreumUI.waypoints.waytext.enable", "private.WT.maps.superTracker.waypointParse.enable")
	end
	CheckWindTools(L["Map Scale"], L["Map Scale"], "db.ElvUI_EltreumUI.otherstuff.worldmapscale", "private.WT.maps.worldMap.scale.enable")
	CheckWindTools(L["Minimap Buttons"], L["Minimap Buttons"], "db.ElvUI_EltreumUI.otherstuff.minimapbuttons.enable", "private.WT.maps.minimapButtons.enable")
	CheckWindTools(L["Rectangle Minimap"], L["Rectangle Minimap"], "db.ElvUI_EltreumUI.otherstuff.rectangleMinimap.enable", "db.WT.maps.rectangleMinimap.enable")
	CheckWindTools(L["Instances"], "Instance Difficulty", "db.ElvUI_EltreumUI.skins.instances.enable", "private.WT.maps.instanceDifficulty.enable")
	CheckMerathilisUI(L["Minimap Buttons"], L["Minimap Buttons"], "db.ElvUI_EltreumUI.otherstuff.minimapbuttons.enable", "db.mui.minimapButtons.enable")
	CheckSLE(L["Rectangle Minimap"], L["Rectangle Minimap"], "db.ElvUI_EltreumUI.otherstuff.rectangleMinimap.enable", "private.sle.minimap.rectangle")
	CheckSLE(L["Combat Hide"].."\nMinimap", L["Combat Hide"].."\nMinimap", "db.ElvUI_EltreumUI.otherstuff.mapcombathide", "db.sle.minimap.combat")
	CheckSLE(L["Instances"], "Instance Difficulty", "db.ElvUI_EltreumUI.skins.instances.enable", "db.sle.minimap.instance.enable")
	CheckmMediaTag(L["Instances"], "Difficulty Info", "db.ElvUI_EltreumUI.skins.instances.enable", "db.mMediaTag.difficulty_info.enable")
	CheckmMediaTag(L["Rectangle Minimap"], "Minimap Skin", "db.ElvUI_EltreumUI.otherstuff.rectangleMinimap.enable", "db.mMediaTag.minimap_skin.enable")
	CheckmMediaTag(L["Circle Minimap"], "Minimap Skin", "db.ElvUI_EltreumUI.otherstuff.minimapcardinaldirections.circle", "db.mMediaTag.minimap_skin.enable")
	CheckmMediaTag("Minimap Cardinal Directions", "Minimap Skin", "db.ElvUI_EltreumUI.otherstuff.minimapcardinaldirections.enable", "db.mMediaTag.minimap_skin.enable")

	--Unitframes
	CheckWindTools(L["Unitframe/Chat Role Icons"], L["Unitframe Role Icons"], "db.ElvUI_EltreumUI.otherstuff.eltruismroleicons", "private.WT.unitFrames.roleIcon.enable")
	CheckmMediaTag(L["Role Icon"], L["Role Icon"], "db.ElvUI_EltreumUI.otherstuff.eltruismroleicons", "db.mMediaTag.role_icons.enable")
	CheckWunderUI(L["Role Icon"], L["Role Icon"], "db.ElvUI_EltreumUI.otherstuff.eltruismroleicons", "db.WunderUI.skins.elvUIIcons.roleIcons.enabled")
	CheckToxiUI(L["Role Icon"], "Role Icons", "db.ElvUI_EltreumUI.otherstuff.eltruismroleicons", "db.TXUI.elvUIIcons.roleIcons.enabled")
	CheckBenikUI(L["Role Icon"], L["Role Icon"], "db.ElvUI_EltreumUI.otherstuff.eltruismroleicons", "db.benikui.unitframes.misc.svui")
	CheckSLE(L["Role Icon"], L["Role Icon"], "db.ElvUI_EltreumUI.otherstuff.eltruismroleicons", "db.sle.unitframes.roleIcons.enable")

	CheckToxiUI("Leader Icons", "Leader Icons", "db.ElvUI_EltreumUI.otherstuff.eltruismleadericons", "db.TXUI.elvUIIcons.raidIcons.leader.enabled")
	CheckToxiUI(L["Assist Icons"], L["Assist Icons"], "db.ElvUI_EltreumUI.otherstuff.eltruismassisticons", "db.TXUI.elvUIIcons.raidIcons.assist.enabled")
	CheckToxiUI("Looter Icons", "Looter Icons", "db.ElvUI_EltreumUI.otherstuff.eltruismlootericons", "db.TXUI.elvUIIcons.raidIcons.looter.enabled")

	CheckmMediaTag(L["Portrait Skin"], L["Portrait"], "db.ElvUI_EltreumUI.unitframes.portrait.enable", "db.mMediaTag.portraits.enable")
	CheckmMediaTag(L["Portrait Skin"], L["Portrait"], "db.ElvUI_EltreumUI.unitframes.portraits.general.enable", "db.mMediaTag.portraits.enable")
	CheckMerathilisUI(L["Portrait Skin"], L["Portrait"], "db.ElvUI_EltreumUI.unitframes.portrait.enable", "db.mui.unitframes.portraits.enable")
	CheckMerathilisUI(L["Portrait Skin"], L["Portrait"], "db.ElvUI_EltreumUI.unitframes.portraits.general.enable", "db.mui.unitframes.portraits.enable")
	CheckWunderUI(L["Portrait Skin"], "Ring Portraits", "db.ElvUI_EltreumUI.unitframes.portrait.enable", "db.WunderUI.skins.elvUIIcons.ringIcons.enabled")
	CheckWunderUI(L["Portrait Skin"], "Ring Portraits", "db.ElvUI_EltreumUI.unitframes.portraits.general.enable", "db.WunderUI.skins.elvUIIcons.ringIcons.enabled")
	CheckMerathilisUI("Resting Indicator", "Resting Indicator", "db.ElvUI_EltreumUI.unitframes.blizzardresticon", "db.mui.unitframes.restingIndicator.enable")

	CheckToxiUI(L["Dark Mode"], L["Dark Mode"], "db.ElvUI_EltreumUI.unitframes.darkmode", "db.TXUI.themes.darkMode.enabled")
	CheckToxiUI(L["Light Mode"], L["Dark Mode"], "db.ElvUI_EltreumUI.unitframes.lightmode", "db.TXUI.themes.darkMode.enabled")
	CheckToxiUI(L["Class Textures"], "Gradient Mode", "db.ElvUI_EltreumUI.unitframes.ufcustomtexture.enable", "db.TXUI.themes.gradientMode.enabled")

	CheckBenikUI(L["Class Textures"], "Health Texture", "db.ElvUI_EltreumUI.unitframes.ufcustomtexture.enable", "db.benikui.unitframes.textures.enableHealth")
	CheckBenikUI(L["Gradient"], "Health Texture", "db.ElvUI_EltreumUI.unitframes.gradientmode.enable", "db.benikui.unitframes.textures.enableHealth")
	CheckBenikUI("Gradient Power", "Power Texture", "db.ElvUI_EltreumUI.unitframes.gradientmode.enablepower", "db.benikui.unitframes.textures.enablePower")
	CheckBenikUI("Gradient Cast Bar", "Castbar Texture", "db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbar", "db.benikui.unitframes.textures.enableCastbar")
	CheckBenikUI("Gradient Cast Bar", "Castbar Backdrop", "db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbar", "db.benikui.unitframes.castbarColor.enable")
	CheckBenikUI(L["Gradient Mirror Timers"], "Half Bar Mirror", "db.ElvUI_EltreumUI.unitframes.gradientmode.mirrorTimers", "db.benikui.widgetbars.halfBar.mirrorbar")

	CheckSLE("Gradient Aura Bars", "Aura Bar Texture", "db.ElvUI_EltreumUI.unitframes.gradientmode.enableaurabars", "db.sle.unitframe.statusbarTextures.aurabar.enable")
	CheckSLE("Gradient Cast Bar", "Castbar Texture", "db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbar", "db.sle.unitframe.statusbarTextures.castbar.enable")
	CheckSLE("Gradient Class Bar", "Classbar Texture", "db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar", "db.sle.unitframe.statusbarTextures.classbar.enable")
	CheckSLE("Gradient Power", "Powerbar Texture", "db.ElvUI_EltreumUI.unitframes.gradientmode.enablepower", "db.sle.unitframe.statusbarTextures.powerbar.enable")

	--Chat
	if wtLoaded and E.db.WT.social.chatLink.enable then
		CheckWindTools(L["Chat Loot Icons"], L["Chat Loot Icons"], "db.ElvUI_EltreumUI.chat.looticons", "db.WT.social.chatLink.icon")
		CheckWindTools(L["Chat Loot Item Level"], L["Chat Loot Item Level"], "db.ElvUI_EltreumUI.chat.itemlevels", "db.WT.social.chatLink.level")
	end
	if wtLoaded and E.db.WT.social.chatText.enable then
		CheckWindTools(L["Enable Chat Icons"], "Chat Class Icons", "db.ElvUI_EltreumUI.chat.chaticonenable", "db.WT.social.chatText.classIcon")
	end
	CheckSLE(L["Chat Loot Icons"], L["Chat Loot Icons"], "db.ElvUI_EltreumUI.chat.looticons", "db.sle.loot.looticons.enable")
	CheckSLE(L["Combat Hide"].." (Left)", L["Combat Hide"], "db.ElvUI_EltreumUI.chat.leftcombathide", "db.sle.chat.combathide", "NONE")
	CheckSLE(L["Combat Hide"].." (Right)", L["Combat Hide"], "db.ElvUI_EltreumUI.chat.rightcombathide", "db.sle.chat.combathide", "NONE")

	--Gradient, Damage Meters & Boss Mods
	CheckMerathilisUI(L["Gradient\nHealth/Power/Castbars"], L["Gradient"], "db.ElvUI_EltreumUI.unitframes.gradientmode.enable", "db.mui.themes.gradientMode.enable")
	if merLoaded and E.private.mui.skins.enable then
		CheckMerathilisUI("Blizzard Damage Meter", "Damage Meter", "db.ElvUI_EltreumUI.skins.blizzdamagemeter.enable", "private.mui.skins.blizzard.damageMeter.enable")
		if E.private.mui.skins.addonSkins.enable then
			CheckMerathilisUI(L["Custom Gradient Details"], "Details", "db.ElvUI_EltreumUI.skins.details", "private.mui.skins.addonSkins.dt.enable")
			CheckMerathilisUI(L["Gradient BigWigs"], L["BigWigs"], "db.ElvUI_EltreumUI.skins.bigwigs", "private.mui.skins.addonSkins.bw.enable")
			CheckMerathilisUI(format(L["%s Embed"], "Details"), format(L["%s Embed"], "Details"), "db.ElvUI_EltreumUI.skins.detailsembed", "private.mui.skins.embed.enable")
		end
	end
	CheckMerathilisUI(L["Gradient BigWigs"], L["BigWigs Queue Timer"], "db.ElvUI_EltreumUI.skins.bigwigs", "db.mui.misc.queueTimer")
	if wtLoaded and E.private.WT.skins.enable then
		CheckWindTools(L["Gradient BigWigs"], L["BigWigs"], "db.ElvUI_EltreumUI.skins.bigwigs", "private.WT.skins.addons.bigWigs")
		CheckWindTools(L["Gradient BigWigs"], L["BigWigs Queue Timer"], "db.ElvUI_EltreumUI.skins.bigwigs", "private.WT.skins.addons.bigWigsQueueTimer")
		CheckWindTools("Blizzard Damage Meter", "Damage Meter", "db.ElvUI_EltreumUI.skins.blizzdamagemeter.enable", "private.WT.skins.damageMeter.enable")
	end
	CheckWindTools(format(L["%s Embed"], "Damage Meter"), "Damage Meter Layout", "db.ElvUI_EltreumUI.skins.blizzdamagemeter.embed", "db.WT.combat.damageMeterLayout.enable")
	CheckToxiUI(L["Gradient"], "Gradient Mode", "db.ElvUI_EltreumUI.unitframes.gradientmode.enable", "db.TXUI.themes.gradientMode.enabled")
	if E.Modern then
		CheckToxiUI("Blizzard Damage Meter", "Damage Meter", "db.ElvUI_EltreumUI.skins.blizzdamagemeter.enable", "db.TXUI.addons.damageMeter.enabled")
	end
	CheckBenikUI(L["Gradient BigWigs"], L["BigWigs"], "db.ElvUI_EltreumUI.skins.bigwigs", "db.benikui.skins.variousSkins.bigwigsSkin")
	CheckBenikUI(L["Skin DBM"], "DBM", "db.ElvUI_EltreumUI.skins.dbm", "db.benikui.skins.variousSkins.dbmSkin")
	CheckmMediaTag(L["Gradient BigWigs"], L["BigWigs Queue Timer"], "db.ElvUI_EltreumUI.skins.bigwigs", "db.mMediaTag.skins.bigwigs.enable")
	CheckmMediaTag(format(L["%s Embed"], "Details"), format(L["%s Embed"], "Details"), "db.ElvUI_EltreumUI.skins.detailsembed", "db.mMediaTag.details.mode", "DISABLE")

	--Skins for ElvUI, Ace3 & Addons
	CheckMerathilisUI(L["Skin ElvUI"], "ElvUI Style", "db.ElvUI_EltreumUI.skins.elvui.SetTemplate", "db.mui.style.enable")
	if merLoaded and E.private.mui.skins.enable and E.private.mui.skins.addonSkins.enable then
		CheckMerathilisUI(L["BugSack"], L["BugSack"], "db.ElvUI_EltreumUI.skins.bugsack", "private.mui.skins.addonSkins.bugSack")
		CheckMerathilisUI(L["Clique"], L["Clique"], "db.ElvUI_EltreumUI.skins.clique", "private.mui.skins.addonSkins.cl")
		CheckMerathilisUI("BagSync", "BagSync", "db.ElvUI_EltreumUI.skins.bagsync", "private.mui.skins.addonSkins.bSync")
	end
	if wtLoaded and E.private.WT.skins.enable then
		CheckWindTools(L["BugSack"], L["BugSack"], "db.ElvUI_EltreumUI.skins.bugsack", "private.WT.skins.addons.bugSack")
		CheckWindTools(L["Immersion"], L["Immersion"], "db.ElvUI_EltreumUI.skins.immersion", "private.WT.skins.addons.immersion")
		CheckWindTools(L["RareScanner"], L["RareScanner"], "db.ElvUI_EltreumUI.skins.rarescanner", "private.WT.skins.addons.rareScanner")
		CheckWindTools(L["SimulationCraft"], L["SimulationCraft"], "db.ElvUI_EltreumUI.skins.simulationcraft", "private.WT.skins.addons.simulationcraft")
		CheckWindTools(L["WarpDeplete"], L["WarpDeplete"], "db.ElvUI_EltreumUI.skins.warpdeplete", "private.WT.skins.addons.warpDeplete")
		CheckWindTools("Auctionator", "Auctionator", "db.ElvUI_EltreumUI.skins.auctionator", "private.WT.skins.addons.auctionator")
		CheckWindTools(L["Skin SimpleAddonManager"], "SimpleAddonManager", "db.ElvUI_EltreumUI.skins.sam", "private.WT.skins.addons.simpleAddonManager")
		CheckWindTools("OmniCD", "OmniCD", "db.ElvUI_EltreumUI.skins.omnicd", "private.WT.skins.addons.omniCD")
		CheckWindTools(L["Skin ElvUI"], "ElvUI Skins", "db.ElvUI_EltreumUI.skins.elvui.SetTemplate", "private.WT.skins.elvui.enable")
		CheckWindTools("Ace3", "Ace3", "db.ElvUI_EltreumUI.skins.ace3.enable", "private.WT.skins.libraries.ace3")
		CheckWindTools("Ace3", L["Widget Button"], "db.ElvUI_EltreumUI.skins.ace3.enable", "private.WT.skins.widgets.button.enable")
		CheckWindTools("Ace3", L["Widget Tab"], "db.ElvUI_EltreumUI.skins.ace3.enable", "private.WT.skins.widgets.tab.enable")
		CheckWindTools("Ace3", L["Widget Tree Group Button"], "db.ElvUI_EltreumUI.skins.ace3.enable", "private.WT.skins.widgets.treeGroupButton.enable")
		CheckWindTools("Ace3", L["Widget Slider"], "db.ElvUI_EltreumUI.skins.ace3.enable", "private.WT.skins.widgets.slider.enable")
		CheckWindTools("Ace3", L["Widget CheckBox"], "db.ElvUI_EltreumUI.skins.ace3.enable", "private.WT.skins.widgets.checkBox.enable")
	end
	CheckToxiUI(L["Skin ElvUI"], "ElvUI Theme", "db.ElvUI_EltreumUI.skins.elvui.SetTemplate", "db.TXUI.addons.elvUITheme.enabled")
	CheckToxiUI(L["Shadows"], "ElvUI Theme", "db.ElvUI_EltreumUI.skins.shadow.enable", "db.TXUI.addons.elvUITheme.enabled")
	CheckToxiUI(L["Enable Borders"], "ElvUI Theme", "db.ElvUI_EltreumUI.borders.borders", "db.TXUI.addons.elvUITheme.enabled")
	CheckToxiUI("Universal Borders", "ElvUI Theme", "db.ElvUI_EltreumUI.borders.universalborders", "db.TXUI.addons.elvUITheme.enabled")
	CheckBenikUI("Ace3", "ElvUI Options Skin", "db.ElvUI_EltreumUI.skins.ace3.enable", "db.benikui.skins.elvuiAddons.elv")
	CheckBenikUI(L["BugSack"], L["BugSack"], "db.ElvUI_EltreumUI.skins.bugsack", "db.benikui.skins.variousSkins.bugSack")
	CheckBenikUI(L["Immersion"], L["Immersion"], "db.ElvUI_EltreumUI.skins.immersion", "db.benikui.skins.variousSkins.immersion")
	CheckBenikUI(L["RareScanner"], L["RareScanner"], "db.ElvUI_EltreumUI.skins.rarescanner", "db.benikui.skins.variousSkins.rareScanner")
	CheckBenikUI("Auctionator", "Auctionator", "db.ElvUI_EltreumUI.skins.auctionator", "db.benikui.skins.variousSkins.auctionator")
	CheckmMediaTag(L["BugSack"], L["BugSack"], "db.ElvUI_EltreumUI.skins.bugsack", "db.mMediaTag.skins.bugsack.enable")
	CheckmMediaTag("Auctionator", "Auctionator", "db.ElvUI_EltreumUI.skins.auctionator", "db.mMediaTag.skins.auctionator.enable")

	--Shadows, AFK, Vignette & Talking Head
	if wtLoaded and E.private.WT.skins.enable then
		CheckWindTools(L["Shadows"], L["Shadows"], "db.ElvUI_EltreumUI.skins.shadow.enable", "private.WT.skins.shadow")
	end
	if buiLoaded and E.db.benikui.general.benikuiStyle then
		CheckBenikUI(L["Shadows"], L["Shadows"], "db.ElvUI_EltreumUI.skins.shadow.enable", "db.benikui.general.shadows")
	end
	CheckSLE(L["Shadows"], L["Shadows"], "db.ElvUI_EltreumUI.skins.shadow.enable", "private.sle.module.shadows.enable")

	CheckToxiUI(L["A.F.K"].."\n"..L["Skin"], "AFK Mode", "db.ElvUI_EltreumUI.otherstuff.afklogo", "db.TXUI.addons.afkMode.enabled")
	CheckMerathilisUI(L["A.F.K"].."\n"..L["Skin"], "AFK Mode", "db.ElvUI_EltreumUI.otherstuff.afklogo", "db.mui.general.AFK")
	CheckBenikUI(L["A.F.K"].."\n"..L["Skin"], "AFK Mode", "db.ElvUI_EltreumUI.otherstuff.afklogo", "db.benikui.misc.afkMode")
	CheckSLE(L["A.F.K"].."\n"..L["Skin"], "AFK Screensaver", "db.ElvUI_EltreumUI.otherstuff.afklogo", "db.sle.afk.enable")

	CheckWindTools(L["Vignette"], L["Vignette"], "db.ElvUI_EltreumUI.skins.screenvignette", "db.WT.skins.vignetting.enable")
	if merLoaded and E.private.mui.skins.enable then
		CheckMerathilisUI(L["Vignette"], "Shadow Overlay", "db.ElvUI_EltreumUI.skins.screenvignette", "private.mui.skins.shadowOverlay")
	end
	CheckWindTools("Talking Head", "Talking Head", "db.ElvUI_EltreumUI.skins.hidetalkinghead", "db.WT.misc.disableTalkingHead")
	CheckSLE("Talking Head", "Talking Head", "db.ElvUI_EltreumUI.skins.hidetalkinghead", "db.sle.skins.talkinghead.hide")

	--Other (Combat, Loot, Misc, Group Finder)
	CheckWindTools(L["Combat Alert"], L["Combat Alert"], "db.ElvUI_EltreumUI.loot.loottext.combatindicator", "db.WT.combat.combatAlert.enable")
	CheckWindTools(L["Keystone\n!key command/Autoinsert"], L["Keystone Autoinsert"], "db.ElvUI_EltreumUI.otherstuff.mpluskeys", "db.WT.combat.quickKeystone.enable")
	if wtLoaded and E.db.WT.announcement.enable and E.db.WT.announcement.keystone.enable then
		CheckWindTools(L["Keystone\n!key command/Autoinsert"], L["!key Chat Command"], "db.ElvUI_EltreumUI.otherstuff.mpluskeys", "db.WT.announcement.keystone.command")
	end
	CheckWindTools(L["Fast Loot"], L["Fast Loot"], "db.ElvUI_EltreumUI.loot.fastloot", "db.WT.item.fastLoot.enable")
	CheckWindTools(L["Auto Type Delete"], L["Auto Type Delete"], "db.ElvUI_EltreumUI.otherstuff.delete", "db.WT.item.delete.enable")
	CheckWindTools(L["LFG List"], L["LFG List"], "db.ElvUI_EltreumUI.skins.groupfinderSpecIcons", "private.WT.misc.lfgList.enable")
	CheckWindTools(L["Automatically take Screenshots"], "Achievement Screenshot", "db.ElvUI_EltreumUI.otherstuff.screenshot", "db.WT.quest.achievementScreenshot.enable")

	CheckMerathilisUI(L["Color Modifier Keys"], L["Color Modifier Keys"], "db.ElvUI_EltreumUI.skins.colormodkey", "db.mui.colorModifiers.enable")
	CheckMerathilisUI(L["Cursor"], L["Cursor"], "db.ElvUI_EltreumUI.cursors.cursor.enable", "db.mui.cursor.enable")
	CheckMerathilisUI("Battle Res", "Battle Res", "db.ElvUI_EltreumUI.otherstuff.bres", "db.mui.tracker.battleRes.enable")
	CheckMerathilisUI("Loot Text", "Loot Feed", "db.ElvUI_EltreumUI.loot.loottext.enable", "db.mui.lootFeed.enable")
	CheckMerathilisUI("Auto Combat Log", "Auto Combat Log", "db.ElvUI_EltreumUI.cvars.combatlog", "db.mui.misc.autoCombatLog.enable")
	if merLoaded and E.db.mui.notification.enable then
		CheckMerathilisUI(L["Zone Text"], L["Zone Text"], "db.ElvUI_EltreumUI.skins.zones", "db.mui.notification.banner.zone")
	end
	if merLoaded and E.db.mui.misc.groupFinder.enable then
		CheckMerathilisUI(L["Dungeon Score"].."\n"..L["Flags"], "Group Finder Region Tags", "db.ElvUI_EltreumUI.skins.groupfinderDungeonScore", "db.mui.misc.groupFinder.regionTags")
		CheckMerathilisUI(L["LFG List"], "Group Finder Leaver", "db.ElvUI_EltreumUI.skins.groupfinderSpecIcons", "db.mui.misc.groupFinder.leaver")
	end

	CheckToxiUI(L["Color Modifier Keys"], L["Color Modifier Keys"], "db.ElvUI_EltreumUI.skins.colormodkey", "db.TXUI.addons.colorModifiers.enabled")
	if E.Retail then
		CheckToxiUI("Bag Profession Icons", "Deconstruct", "db.ElvUI_EltreumUI.otherstuff.bagProfessionIcons", "db.TXUI.addons.deconstruct.enabled")
	end

	CheckmMediaTag(L["Auto Type Delete"], L["Auto Type Delete"], "db.ElvUI_EltreumUI.otherstuff.delete", "db.mMediaTag.auto_delete.enable")
	CheckmMediaTag(L["Keystone\n!key command/Autoinsert"], L["!key Chat Command"], "db.ElvUI_EltreumUI.otherstuff.mpluskeys", "db.mMediaTag.keystone_to_chat.enable")
	if mmtLoaded and E.db.mMediaTag.premade_filter.enable then
		CheckmMediaTag(L["Dungeon Score"].."\n"..L["Flags"], "Premade Filter Score", "db.ElvUI_EltreumUI.skins.groupfinderDungeonScore", "db.mMediaTag.premade_filter.leader_score")
	end

	if sleLoaded and E.db.sle.loot.enable then
		CheckSLE("Confirm BoP", "Loot Auto Confirm", "db.ElvUI_EltreumUI.loot.confirmbop", "db.sle.loot.autoroll.autoconfirm")
	end

	--non elvui addon dbs
	--CheckRaiderIO(L["Dungeon Score"].."\n"..L["Flags"], L["RaiderIO Tooltip"], "db.ElvUI_EltreumUI.skins.groupfinderDungeonScore", "RaiderIO_Config","showDropDownCopyURL")
	--CheckQuestie(L["Quests Skin"], L["Quests Skin"], "db.ElvUI_EltreumUI.skins.quests", "Questie","db.char.trackerEnabled")

	if _G["EltruismCompatibilityFrame"] and _G["EltruismCompatibilityFrame"].numModules > 0 then
		_G["EltruismCompatibilityFrame"]:Show()
		ElvUI_EltreumUI:HidePopups(0)
		E:Delay(2, function()
			if _G["MER_CompatibilityFrame"] then --2 windows at the same time is just confusing
				_G["MER_CompatibilityFrame"]:Hide()
			end
			if _G["WTCompatibilityFrame"] then
				_G["WTCompatibilityFrame"]:Hide()
			end
		end)
		E:Delay(9, function()
			if _G["EltruismCompatibilityFrame"] and _G["EltruismCompatibilityFrame"]:IsShown() and _G["MER_CompatibilityFrame"] then
				_G["MER_CompatibilityFrame"]:Hide()
			end
		end)
	end
end
