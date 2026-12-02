local E = unpack(ElvUI)
local L = E.Libs.ACL:GetLocale('ElvUI', E.global.general.locale)

-- Eltruism Changelog
function ElvUI_EltreumUI:Changelog()

	--changelog
	ElvUI_EltreumUI.Options.args.changelog = E.Libs.ACH:Group(E:TextGradient(L["Changelog"], 0.50, 0.70, 1, 0.67, 0.95, 1), L["Check what has changed in the current version of Eltruism"], 0.7, 'tab')
	ElvUI_EltreumUI.Options.args.changelog.icon = 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Icons\\changelog'
	ElvUI_EltreumUI.Options.args.changelog.args.changelog = E.Libs.ACH:Input(L["Changelog"], "", 1, false, "full", function() return 'https://github.com/eltreum0/eltruism/blob/main/Changelog.md' end)
	ElvUI_EltreumUI.Options.args.changelog.args.description1 = E.Libs.ACH:Description(E.NewSign..E:TextGradient("v"..ElvUI_EltreumUI.Version, 0.50, 0.70, 1, 0.67, 0.95, 1), 2, "large", nil, nil, nil, nil, "full")

	--added
	ElvUI_EltreumUI.Options.args.changelog.args.added = E.Libs.ACH:Group(E:TextGradient("Added", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
	ElvUI_EltreumUI.Options.args.changelog.args.added.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.added.args.description = E.Libs.ACH:Description([[
Added quest objective steps below tracked quest Waypoints
Added [happiness:discord] to hunter's pet tags in Forever
Added Gradient Text options to the Minimap Location text
Added Auto Role to correctly set player roles in groups
Added a mover for the Minimap Location text
Added custom icons to Waypoints
]], 3, "small", nil, nil, nil, nil, "full")

	--updated
	ElvUI_EltreumUI.Options.args.changelog.args.updated = E.Libs.ACH:Group(E:TextGradient("Updated", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
	ElvUI_EltreumUI.Options.args.changelog.args.updated.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.updated.args.description = E.Libs.ACH:Description([[
Updated Nameplate Threat Gradients to better match ElvUI's threat and Solo Color settings
Added options to disable the coloring of Borders by Class and/or Item Quality
Updated many functions to improve performance and reduce memory usage
Updated Boss unitframe and Nameplate buff vertical positioning
Updated Rectangle Minimap to properly clip minimap pins
Updated Waypoint options to allow better customization
Updated Stats Datatext to better display all stats
Added shadows and borders to the Cooldown Manager
Updated Time to Arrive options to Waypoints
Updated for Retail Patch 12.1.7
Updated the Autoupdate function
Updated Chat Loot Icons
]], 5, "small", nil, nil, nil, nil, "full")

	--fixed
	ElvUI_EltreumUI.Options.args.changelog.args.fixed = E.Libs.ACH:Group(E:TextGradient("Fixed", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 4)
	ElvUI_EltreumUI.Options.args.changelog.args.fixed.inline = true
	ElvUI_EltreumUI.Options.args.changelog.args.fixed.args.description = E.Libs.ACH:Description([[
Fixed Cursor Cooldown stopping in place instead of following your cursor while fading out
Fixed an issue where some an AI Follower in Retail could have a missing gradient power
Fixed an issue where Character Panel Skin would fail to hide some Blizzard backgrounds
Fixed the Game Menu window having the wrong height when the Eltruism button is added
Fixed Rare Nameplates keeping their rare color when already tagged by another player
Fixed an issue where Friendly Nameplates were not correctly being applied
Fixed a possible issue with Cooldowns when swapping ElvUI profiles
Fixed an issue with version checking after ElvUI database changes
Fixed tags not displaying correctly (thanks bosswick)
Fixed an issue with portraits when the unit went offline
Fixed a possible error with the Minimap Buttons
]], 7, "small", nil, nil, nil, nil, "full")

	--other
--	ElvUI_EltreumUI.Options.args.changelog.args.note = E.Libs.ACH:Group(E:TextGradient("Other", 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 3)
--	ElvUI_EltreumUI.Options.args.changelog.args.note.inline = true
--	ElvUI_EltreumUI.Options.args.changelog.args.note.args.description = E.Libs.ACH:Description([[
--]], 5, "small", nil, nil, nil, nil, "full")
end
