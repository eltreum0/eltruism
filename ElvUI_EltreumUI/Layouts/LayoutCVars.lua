local E, L = unpack(ElvUI)
local _G = _G
local SetCVar = _G.C_CVar and _G.C_CVar.SetCVar or _G.SetCVar
local GetCVarDefault = _G.C_CVar and _G.C_CVar.GetCVarDefault or _G.GetCVarDefault

-- CVars General
function ElvUI_EltreumUI:SetupCVars()
	-- ElvUI CVars
	SetCVar('removeChatDelay', 1)
	SetCVar('autoLootDefault', 1)
	SetCVar('autoQuestWatch', 1)
	SetCVar('UnitNameEnemyGuardianName', 0)
	SetCVar('UnitNameEnemyMinionName', 0)
	SetCVar('UnitNameEnemyPetName', 0)
	SetCVar('UnitNameFriendlyPetName', 0)
	SetCVar('UnitNameEnemyPlayerName', 1)
	SetCVar('UnitNameEnemyTotemName', 1)
	SetCVar('UnitNameNonCombatCreatureName', 0)
	SetCVar('UnitNameNPC', 1)
	SetCVar('UnitNameOwn', 0)
	SetCVar("ShowClassColorInFriendlyNameplate", 1)
	SetCVar('statusTextDisplay', 'BOTH')
	SetCVar('screenshotQuality', 10)
	SetCVar('chatMouseScroll', 1)
	SetCVar('wholeChatWindowClickable', 0)
	SetCVar('showTutorials', 0)
	SetCVar('UberTooltips', 1)
	SetCVar('alwaysShowActionBars', 1)
	SetCVar('lockActionBars', 1)
	SetCVar('ActionButtonUseKeyDown', 1)
	SetCVar('fstack_preferParentKeys', 0) --Add back the frame names via fstack!
	SetCVar('threatWarning', 3)
	SetCVar('showNPETutorials', 0)
	SetCVar('showQuestTrackingTooltips', 1)
	--SetCVar('Sound_EnableErrorSpeech', 1)
	SetCVar('alwaysCompareItems', 0) --dont always compare
	SetCVar('allowCompareWithToggle', 1) --compare using shift
	SetCVar('instantQuestText', 1) -- makes quest text show fast instead of per line
	SetCVar('maxFPSLoading', 30) --smoother loading bar
	SetCVar('PushToTalkSound', 0) --disable tts queue sound (may be protected and not apply though)

	SetCVar("enableMouseoverCast", 1) --this will prevent people not having mouse over cast if the blizzard addon is loaded

	-- fast loot
	SetCVar("autoLootRate", 1)

	--Chat CVars
	SetCVar('chatStyle', 'classic')
	SetCVar('whisperMode', 'inline')
	SetCVar('colorChatNamesByClass', 1)
	SetCVar('chatClassColorOverride', 0)
	SetCVar("lootUnderMouse", 1)
	SetCVar("chatBubbles", 1)
	SetCVar("chatBubblesParty", 1)

	if _G.InterfaceOptionsActionBarsPanelPickupActionKeyDropDown then
		_G.InterfaceOptionsActionBarsPanelPickupActionKeyDropDown:SetValue('SHIFT')
		_G.InterfaceOptionsActionBarsPanelPickupActionKeyDropDown:RefreshValue()
	end

	--new softtarget (only function if player enables interact with target option, which these cvars do not enable)
	SetCVar('SoftTargetInteractRange', 5)
	SetCVar('SoftTargetIconGameObject', 1)
	SetCVar('SoftTargetIconInteract', 1)
	SetCVar('SoftTargetInteract', 3) --3 enables, 0 disables
	SetCVar('SoftTargetInteractArc', 2)
	SetCVar('SoftTargetNameplateInteract', 1)
	SetCVar('SoftTargetLowPriorityIcons', 1)
	SetCVar('SoftTargetIconEnemy', 0)
	SetCVar('SoftTargetIconFriend', 0)
	SetCVar('WorldTextMinSize', 6)

	if E.Modern then
		if E.Retail then
			SetCVar('cameraDistanceMaxZoomFactor', 2.6)
		else
			SetCVar('cameraDistanceMaxZoomFactor', 4.0)
		end

		--show loot sparkles in case the user has outline disabled
		SetCVar("outlineModeShowLootEffectWhenDisabled", 1)

		--new midnight things
		SetCVar('damageMeterEnabled', 1)
		SetCVar('floatingCombatTextCombatDamage_v2', 1)

		--this makes it so that the non nameplate names are hidden
		SetCVar('UnitNameHostleNPC', 0) --Display names for hostile NPCs, even when they are dead
		SetCVar('UnitNameInteractiveNPC', 0) --Display names for interactive NPCs
		SetCVar('UnitNameNPC', 0)

		--spell overlay
		SetCVar('spellActivationOverlayOpacity', 0.5)
		SetCVar('displaySpellActivationOverlays', 1)

		SetCVar('minimapTrackingShowAll', 1) --return old tracking on right click

		SetCVar('missingTransmogSourceInItemTooltips', 1)

		--[[
		SetCVar('findYourselfAnywhere', 0) --"Always Highlight your character"
		SetCVar('findYourselfAnywhereOnlyInCombat', 0) --"Highlight your character only when in combat"
		SetCVar('findYourselfInBG', 0) --"Always Highlight your character in Battlegrounds"
		SetCVar('findYourselfInBGOnlyInCombat', 9) --"Highlight your character in Battlegrounds only when in combat"
		SetCVar('findYourselfInRaid', 0) --"Always Highlight your character in Raids"
		SetCVar('findYourselfInRaidOnlyInCombat', 0) --"Highlight your character in Raids only when in combat"
		SetCVar('ObjectSelectionCircle', 1) --enables/disables the target circle
		SetCVar('rawMouseEnable', 1) --default is 0, not sure if i should enable for everyone
		]]

		--set character to be highlighted in combat only
		SetCVar('findYourselfMode', 2) --"Highlight you character. 0 = circle, 1 = circle & outline, 2 = outline"
		SetCVar('findYourselfAnywhere', 1) --"Always Highlight your character"
		SetCVar('findYourselfAnywhereOnlyInCombat', 1) --"Highlight your character only when in combat"
		SetCVar('findYourselfModeOutline', 1)
		SetCVar('findYourselfModeCircle', 0)
		SetCVar('occludedSilhouettePlayer', 1) --not sure why its black now instead of colored like it was in a previous ptr
		SetCVar('cameraIndirectVisibility', 1) --occluded character visibility
		SetCVar('cameraIndirectOffset', 15) --controls the distance to trigger the occludedSilhouettePlayer
	elseif E.Mists or E.TBC or E.Wrath or E.Classic then
		SetCVar('cameraDistanceMaxZoomFactor', 3.4)
	end
	ElvUI_EltreumUI:Print(L["General CVars have been set."])
end

-- CVars NamePlates
function ElvUI_EltreumUI:NameplateCVars()
	SetCVar('nameplateOtherBottomInset', 0.02)
	SetCVar('nameplateOtherTopInset', 0.1)

	SetCVar('nameplateTargetRadialPosition', 1)
	SetCVar('nameplateLargerScale', 1.2)
	SetCVar('nameplateMinScale', 1)
	SetCVar('nameplateMinAlpha',1)

	SetCVar('nameplateMaxDistance', 60)
	SetCVar('nameplateMotion', 1)
	SetCVar('nameplateOccludedAlphaMult', 0)
	SetCVar("nameplateOverlapH", 0.8)
	SetCVar("nameplateOverlapV", 1.1)
	SetCVar('nameplateSelectedScale', 1.4)
	SetCVar('nameplateSelfAlpha', 1)
	SetCVar('nameplateShowFriendlyMinions', 0)
	SetCVar('nameplateTargetBehindMaxDistance', 40)
	SetCVar('nameplateShowEnemies', 1)
	SetCVar("nameplateShowFriends", 1)
	--SetCVar('nameplateShowFriendlyNpcs',0) --this is npcs, specially inside instances, call in the other function

	--[[12.1.0 new cvars
	nameplateCheckDistanceForTarget --ignores distance to display target np
	nameplateNotSelectedAlpha returns for retail
	]]

	if E.Modern then
		SetCVar("nameplateShowFriendlyPlayers", 1)
		SetCVar("nameplateShowOnlyNameForFriendlyPlayerUnits", 1)
		SetCVar("nameplateUseClassColorForFriendlyPlayerUnitNames", 1)
		E.db.nameplates.visibility.showOnlyNames = true --same as above, but persistent
		SetCVar("nameplatePlayerLargerScale", 1.8)
	else
		SetCVar("nameplateNotSelectedAlpha",0.5)
	end

	--[[
	if E.Forever then --not yet implemented it seems
		nameplateMaxVerticalDistance
		nameplateMaxVerticalDistanceAtMaxRange
	end
	]]

	SetCVar('nameplateMaxAlpha', 1)
	SetCVar('nameplateMaxAlphaDistance', GetCVarDefault('nameplateMaxAlphaDistance'))
	SetCVar('nameplateMaxScale', 1)
	SetCVar('nameplateMaxScaleDistance', 40)
	SetCVar('nameplateMinAlphaDistance', GetCVarDefault('nameplateMinAlphaDistance'))
	SetCVar('nameplateMinScaleDistance', 0)
	SetCVar('nameplatePlayerLargerScale', 1.8)
	SetCVar('nameplateSelectedAlpha', 1)

	if not E.Modern then
		SetCVar('nameplateSelfScale', 1)
		SetCVar('nameplateGlobalScale', 1)
		SetCVar('NamePlateHorizontalScale', 1)
		SetCVar('nameplateClassResourceTopInset', GetCVarDefault('nameplateClassResourceTopInset'))
		SetCVar('nameplateLargeBottomInset', 0.02)
		SetCVar('nameplateLargeTopInset', 0.1)
		SetCVar('nameplateMotionSpeed', GetCVarDefault('nameplateMotionSpeed'))
		SetCVar('nameplateResourceOnTarget', GetCVarDefault('nameplateResourceOnTarget'))
		SetCVar('nameplateSelfBottomInset', GetCVarDefault('nameplateSelfBottomInset'))
		SetCVar('nameplateSelfTopInset', GetCVarDefault('nameplateSelfTopInset'))
	end

	ElvUI_EltreumUI:Print(L["NamePlate CVars have been set."])
end

--settings only for my characters
function ElvUI_EltreumUI:EltreumCvars()
	if ElvUI_EltreumUI:GetCharacterType(E.myguid) then
		SetCVar('TTSUseCharacterSettings', 0) --make tts account wide
		--graphics
		SetCVar("Brightness", 45)
		SetCVar("Contrast", 60)
	end
end
