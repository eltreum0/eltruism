local E, _, _, P = unpack(ElvUI)
local L = ElvUI_EltreumUI.L
local _G = _G
local ipairs = _G.ipairs
local tostring = _G.tostring

local holdtocastBars = { 1, 3, 4, 5, 6, 13, 14, 15 }
local function isHTCDisabled()
	return not E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable
end

-- Eltruism combat music options
local isPlayingMusic = false
function ElvUI_EltreumUI:CombatMusicOptions()
	ElvUI_EltreumUI.Options.args.combat = E.Libs.ACH:Group(E:TextGradient(L["Combat"], 0.50, 0.70, 1, 0.67, 0.95, 1), nil, 5, 'tab')
	ElvUI_EltreumUI.Options.args.combat.icon = 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Icons\\combat'

	ElvUI_EltreumUI.Options.args.combat.args.combat = E.Libs.ACH:Group(L["General"], nil, 1)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.descriptiondeathsound = E.Libs.ACH:Description(L["Play a sound when someone dies in Party or Raid"], 1, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.deathssound = E.Libs.ACH:Toggle(L["Enable"], nil, 2, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.enable end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.enable = value end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.deathssoundbg= E.Libs.ACH:Toggle(L["Disable in Battlegrounds/Arenas"], nil, 3, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.bgdisable end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.bgdisable = value end, function() return not E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.deathssoundLSM = E.Libs.ACH:SharedMediaSound(L["Select a Sound"], L["Choose a Sound from SharedMedia files"], 4, "double", function() return E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.playerdeathsound end, function(_,key) E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.playerdeathsound = key end, function() return not E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.enable end)
	--ElvUI_EltreumUI.Options.args.combat.args.combat.args.descriptionauratoggle = E.Libs.ACH:Description(" ", 5, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description1 = E.Libs.ACH:Description(L["Show Buffs in Arena and hide them outside (will overwrite Eltruism default settings)"], 11, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.arenabuffs = E.Libs.ACH:Toggle(L["Enable"], nil, 12, nil, false, "full", function() return E.db.ElvUI_EltreumUI.unitframes.arenabuffs end, function(_, value) E.db.ElvUI_EltreumUI.unitframes.arenabuffs = value E:StaticPopup_Show('CONFIG_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description2 = E.Libs.ACH:Description(L["Hide Arena Frames in Arena due to Gladdy or another addon"], 13, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full", E.Classic)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.arenaUF = E.Libs.ACH:Toggle(L["Enable"], nil, 14, nil, false, "full", function() return E.db.ElvUI_EltreumUI.unitframes.arenaunitframes end, function(_, value) E.db.ElvUI_EltreumUI.unitframes.arenaunitframes = value E:StaticPopup_Show('CONFIG_RL') end, nil, E.Classic)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description3 = E.Libs.ACH:Description(L["Hide Raid Unitframes in battlegrounds due to addons like Battleground Enemies"], 15, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.battlegroundUF = E.Libs.ACH:Toggle(L["Enable"], nil, 16, nil, false, "full", function() return E.db.ElvUI_EltreumUI.unitframes.bgunitframes end, function(_, value) E.db.ElvUI_EltreumUI.unitframes.bgunitframes = value E:StaticPopup_Show('CONFIG_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description4 = E.Libs.ACH:Description(" ", 17, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.combattextindicator = E.Libs.ACH:Toggle(L["Enable Entering/Leaving Combat Indicator Texts"], L["Adds a +Combat and -Combat for when entering and leaving combat"], 18, nil, false, "full", function() return E.db.ElvUI_EltreumUI.loot.loottext.combatindicator end, function(_, value) E.db.ElvUI_EltreumUI.loot.loottext.combatindicator = value E:StaticPopup_Show('CONFIG_RL') end, nil)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.combattextindicatorcustom = E.Libs.ACH:Toggle(L["Custom Texts"], L["Adds a +Combat and -Combat for when entering and leaving combat"], 19, nil, false, "full", function() return E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enable end, function(_, value) E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enable = value end, function() return not E.db.ElvUI_EltreumUI.loot.loottext.combatindicator end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.combattextenter = E.Libs.ACH:Input(_G.ENTERING_COMBAT or "", nil, 20, false, "double", function() return E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enter end, function(_, value) E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enter = _G.tostring(value) end, function() return not E.db.ElvUI_EltreumUI.loot.loottext.combatindicator or not E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.combattextentercolor = E.Libs.ACH:Color(L["COLOR"], nil, 21, false, nil, function()
		local color = E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.entercolor
		local d = P.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.entercolor
		return color.r, color.g, color.b, 1, d.r, d.g, d.b,1
	end, function(_, r, g, b)
		local color = E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.entercolor
		color.r, color.g, color.b = r, g, b
	end, function() return not E.db.ElvUI_EltreumUI.loot.loottext.combatindicator or not E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.combattextleave = E.Libs.ACH:Input(_G.LEAVING_COMBAT or "", nil, 22, false, "double", function() return E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.leave end, function(_, value) E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.leave = _G.tostring(value) end, function() return not E.db.ElvUI_EltreumUI.loot.loottext.combatindicator or not E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.combattextleavecolor = E.Libs.ACH:Color(L["COLOR"], nil, 23, false, nil, function()
		local color = E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.leavecolor
		local d = P.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.leavecolor
		return color.r, color.g, color.b, 1, d.r, d.g, d.b, 1
	end, function(_, r, g, b)
		local color = E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.leavecolor
		color.r, color.g, color.b = r, g, b
	end, function() return not E.db.ElvUI_EltreumUI.loot.loottext.combatindicator or not E.db.ElvUI_EltreumUI.loot.loottext.combatindicatorcustom.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description5 = E.Libs.ACH:Description(" ", 24, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.darksouls = E.Libs.ACH:Toggle(L["Enable a Dark Souls death animation"], L["Plays an animation when you die"], 25, nil, false, "full", function() return E.db.ElvUI_EltreumUI.skins.playerdeath end, function(_, value) E.db.ElvUI_EltreumUI.skins.playerdeath = value end, function() return E.db.ElvUI_EltreumUI.skins.playerdeathgta or E.db.ElvUI_EltreumUI.skins.playerdeathcustom end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.gta = E.Libs.ACH:Toggle(L["Enable a GTA death animation"], L["Plays an animation when you die"], 25, nil, false, "full", function() return E.db.ElvUI_EltreumUI.skins.playerdeathgta end, function(_, value) E.db.ElvUI_EltreumUI.skins.playerdeathgta = value end, function() return E.db.ElvUI_EltreumUI.skins.playerdeath or E.db.ElvUI_EltreumUI.skins.playerdeathcustom end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.customdeath = E.Libs.ACH:Toggle(L["Enable a custom death animation"], L["Plays an animation when you die"], 26, nil, false, "full", function() return E.db.ElvUI_EltreumUI.skins.playerdeathcustom end, function(_, value) E.db.ElvUI_EltreumUI.skins.playerdeathcustom = value end, function() return E.db.ElvUI_EltreumUI.skins.playerdeathgta or E.db.ElvUI_EltreumUI.skins.playerdeath end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.customdeathtext = E.Libs.ACH:Input(L["Custom Death Text"], L["The text displayed when you die using the custom text option"], 27, false, nil, function() return E.db.ElvUI_EltreumUI.skins.playerdeathcustomtext end, function(_, value) E.db.ElvUI_EltreumUI.skins.playerdeathcustomtext = _G.tostring(value) E:StaticPopup_Show('PRIVATE_RL') end, function() return E.db.ElvUI_EltreumUI.skins.playerdeathgta or E.db.ElvUI_EltreumUI.skins.playerdeath or (not E.db.ElvUI_EltreumUI.skins.playerdeathcustom) end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.previewdeath = E.Libs.ACH:Execute(_G.PREVIEW or "", nil, 28, function() ElvUI_EltreumUI:PlayerDeathAnimation(true) end, nil, false, "full", nil, nil, function() return not (E.db.ElvUI_EltreumUI.skins.playerdeath or E.db.ElvUI_EltreumUI.skins.playerdeathgta or E.db.ElvUI_EltreumUI.skins.playerdeathcustom) end)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description6 = E.Libs.ACH:Description(" ", 29, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full", not E.ClassicHC)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.playerdeathhardcore = E.Libs.ACH:Toggle(L["Play a sound when you Die in Hardcore"], nil, 30, nil, false, "full", function() return E.db.ElvUI_EltreumUI.skins.playerdeathhardcore end, function(_, value) E.db.ElvUI_EltreumUI.skins.playerdeathhardcore = value end, nil, not E.ClassicHC)
	--ElvUI_EltreumUI.Options.args.combat.args.combat.args.guildmemberdeathhardcore = E.Libs.ACH:Toggle(L["Enable Animation and Sound when Guild Member Dies"], nil, 20, nil, false, "full", function() return E.db.ElvUI_EltreumUI.skins.guildmemberdeathhardcore end, function(_, value) E.db.ElvUI_EltreumUI.skins.guildmemberdeathhardcore = value end, nil, not E.ClassicHC)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description11 = E.Libs.ACH:Description(L["Click Casting Button"], 31, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full", not E.Modern)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.ClickCastingShortcut = E.Libs.ACH:Toggle(L["Add a shortcut to open the Click Casting menu on the Spellbook"], nil, 32, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.ClickCastingShortcut end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.ClickCastingShortcut = value E:StaticPopup_Show('CONFIG_RL') end, nil, not E.Modern)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description12 = E.Libs.ACH:Description(L["Swing Timer"], 33, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full", not E.Forever)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.mainhandswinghide = E.Libs.ACH:Toggle(E.NewSign..L["Hide Main Hand Swing Timer"], L["Hides the Blizzard Main Hand Swing Timer when no swing timer is active"], 34, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.mainhandswinghide end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.mainhandswinghide = value ElvUI_EltreumUI:SwingTimerHide() end, nil, not E.Forever)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.offhandswinghide = E.Libs.ACH:Toggle(E.NewSign..L["Hide Off Hand Swing Timer"], L["Hides the Blizzard Off Hand Swing Timer when no swing timer is active"], 35, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.offhandswinghide end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.offhandswinghide = value ElvUI_EltreumUI:SwingTimerHide() end, nil, not E.Forever)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.rangedswinghide = E.Libs.ACH:Toggle(E.NewSign..L["Hide Ranged Swing Timer"], L["Hides the Blizzard Ranged Swing Timer when no swing timer is active"], 36, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.rangedswinghide end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.rangedswinghide = value ElvUI_EltreumUI:SwingTimerHide() end, nil, not E.Forever)
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.description13 = E.Libs.ACH:Description(_G.HUD_EDIT_MODE_LOSS_OF_CONTROL_LABEL or L["Loss of Control"], 37, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full", not (E.Modern or E.Mists))
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.lossofcontrolannounce = E.Libs.ACH:Toggle(E.NewSign..L["Click to Announce Loss of Control"], L["Click the Loss of Control icon to announce the effect in chat"], 38, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.enable end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.enable = value ElvUI_EltreumUI:LossOfControlAnnounce() end, nil, not (E.Modern or E.Mists))
	ElvUI_EltreumUI.Options.args.combat.args.combat.args.lossofcontrolannouncechannel = E.Libs.ACH:Select(L["Channel"], L["Choose the chat channel for the Loss of Control announcement"], 39, { AUTO = L["Auto"], RAID = L["Party / Raid"], PARTY = L["Party Only"], RAID_ONLY = L["Raid Only"], SAY = L["Say"], YELL = L["Yell"], EMOTE = L["CHAT_MSG_EMOTE"] }, false, nil, function() return E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.channel end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.channel = value end, function() return not E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.enable end, not (E.Modern or E.Mists))

	ElvUI_EltreumUI.Options.args.combat.args.combatmusic = E.Libs.ACH:Group(L["Combat Music"], L["Play custom music during fights and boss fights"], 2)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.enable = E.Libs.ACH:Toggle(L["Enable Combat Music"], L["Enable music during combat"], 4, nil, false,"full",function() return E.private.ElvUI_EltreumUI.combatmusic.enable end,function(_, value) E.private.ElvUI_EltreumUI.combatmusic.enable = value E:StaticPopup_Show('PRIVATE_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.disableinstance = E.Libs.ACH:Toggle(L["Disable Combat Music in Instances"], L["Disable music during combat in instances"], 5, nil, false,"full",function() return E.private.ElvUI_EltreumUI.combatmusic.disableinstance end,function(_, value) E.private.ElvUI_EltreumUI.combatmusic.disableinstance = value E:StaticPopup_Show('PRIVATE_RL') end, function() return not E.private.ElvUI_EltreumUI.combatmusic.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.description1 = E.Libs.ACH:Description(L["Normal Combat Music"], 6, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.filepath = E.Libs.ACH:Group(L["Name of file inside Interface\\Addons"], nil, 7)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.filepath.inline = true
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.filepath.args.description1 = E.Libs.ACH:Description(L["Example: "].."mymusic.mp3", 1)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.filepath.args.shuffle = E.Libs.ACH:Toggle(L["Shuffle"], L["Randomize Music Order"], 2, nil, false,"full",function() return E.db.ElvUI_EltreumUI.otherstuff.musicshuffle end,function(_, value) E.db.ElvUI_EltreumUI.otherstuff.musicshuffle = value E:StaticPopup_Show('PRIVATE_RL') end, function() return not E.private.ElvUI_EltreumUI.combatmusic.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.filepath.args.input = E.Libs.ACH:Input("", "", 3, false, "full", function() return E.private.ElvUI_EltreumUI.combatmusic.musicfile end, function(_, value) E.private.ElvUI_EltreumUI.combatmusic.musicfile = value E:StaticPopup_Show('PRIVATE_RL') end, function() return not E.private.ElvUI_EltreumUI.combatmusic.enable end, function() return E.db.ElvUI_EltreumUI.otherstuff.musicshuffle end)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.filepath.args.inputshuffle = E.Libs.ACH:Input(L["Shuffle List"], L["Split files with a comma, such as: file1.mp3,file2.mp3"], 3, false, "full", function() return E.private.ElvUI_EltreumUI.combatmusic.shufflelist end, function(_, value) E.private.ElvUI_EltreumUI.combatmusic.shufflelist = value E:StaticPopup_Show('PRIVATE_RL') end, function() return not E.private.ElvUI_EltreumUI.combatmusic.enable end, function() return not E.db.ElvUI_EltreumUI.otherstuff.musicshuffle end)
	ElvUI_EltreumUI.Options.args.combat.args.combatmusic.args.filepath.args.playpreview = E.Libs.ACH:Execute(_G.PREVIEW or "", nil, 4, function()
		if not isPlayingMusic then
			if E.private.ElvUI_EltreumUI.combatmusic.musicfile and E.private.ElvUI_EltreumUI.combatmusic.musicfile ~= "" then
				_G.PlayMusic("Interface\\AddOns\\" .. E.private.ElvUI_EltreumUI.combatmusic.musicfile)
				isPlayingMusic = true
			end
		else
			_G.StopMusic()
			isPlayingMusic = false
		end
	end, nil, false, nil, nil, nil, function() return not E.private.ElvUI_EltreumUI.combatmusic.enable or E.db.ElvUI_EltreumUI.otherstuff.musicshuffle or not E.private.ElvUI_EltreumUI.combatmusic.musicfile or E.private.ElvUI_EltreumUI.combatmusic.musicfile == "" end)
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic = E.Libs.ACH:Group(L["Boss Music"], L["Play custom music during fights and boss fights"], 3)
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic.args.enable = E.Libs.ACH:Toggle(L["Enable Boss Music"], L["Enable music during combat"], 4, nil, false,"full",function() return E.private.ElvUI_EltreumUI.combatmusic.bossmusic end,function(_, value) E.private.ElvUI_EltreumUI.combatmusic.bossmusic = value E:StaticPopup_Show('PRIVATE_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic.args.description1 = E.Libs.ACH:Description(L["Boss Combat Music"], 6, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1)
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic.args.filepath = E.Libs.ACH:Group(L["Name of file inside Interface\\Addons"], nil, 7)
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic.args.filepath.inline = true
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic.args.filepath.args.description1 = E.Libs.ACH:Description(L["Example: "].."mymusic.mp3", 1)
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic.args.filepath.args.input = E.Libs.ACH:Input("", "", 3, false, "full", function() return E.private.ElvUI_EltreumUI.combatmusic.bossfile end, function(_, value) E.private.ElvUI_EltreumUI.combatmusic.bossfile = value E:StaticPopup_Show('PRIVATE_RL') end, function() return not E.private.ElvUI_EltreumUI.combatmusic.bossmusic end)
	ElvUI_EltreumUI.Options.args.combat.args.bossmusic.args.filepath.args.playpreview = E.Libs.ACH:Execute(_G.PREVIEW or "", nil, 4, function()
		if not isPlayingMusic then
			if E.private.ElvUI_EltreumUI.combatmusic.bossfile and E.private.ElvUI_EltreumUI.combatmusic.bossfile ~= "" then
				_G.PlayMusic("Interface\\AddOns\\" .. E.private.ElvUI_EltreumUI.combatmusic.bossfile)
				isPlayingMusic = true
			end
		else
			_G.StopMusic()
			isPlayingMusic = false
		end
	end, nil, false, nil, nil, nil, function() return not E.private.ElvUI_EltreumUI.combatmusic.bossmusic or not E.private.ElvUI_EltreumUI.combatmusic.bossfile or E.private.ElvUI_EltreumUI.combatmusic.bossfile == "" end)

	ElvUI_EltreumUI.Options.args.combat.args.duelmusic = E.Libs.ACH:Group(E.NewSign..L["Duel Music"], L["Play custom music during fights and boss fights"], 4)
	ElvUI_EltreumUI.Options.args.combat.args.duelmusic.args.enable = E.Libs.ACH:Toggle(L["Enable Duel Music"], L["Enable music during combat"], 4, nil, false,"full",function() return E.private.ElvUI_EltreumUI.combatmusic.duelmusic end,function(_, value) E.private.ElvUI_EltreumUI.combatmusic.duelmusic = value E:StaticPopup_Show('PRIVATE_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.duelmusic.args.description1 = E.Libs.ACH:Description(L["Duel Music"], 6, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1)
	ElvUI_EltreumUI.Options.args.combat.args.duelmusic.args.filepath = E.Libs.ACH:Group(L["Name of file inside Interface\\Addons"], nil, 7)
	ElvUI_EltreumUI.Options.args.combat.args.duelmusic.args.filepath.inline = true
	ElvUI_EltreumUI.Options.args.combat.args.duelmusic.args.filepath.args.description1 = E.Libs.ACH:Description(L["Example: "].."mymusic.mp3", 1)
	ElvUI_EltreumUI.Options.args.combat.args.duelmusic.args.filepath.args.input = E.Libs.ACH:Input("", "", 3, false, "full", function() return E.private.ElvUI_EltreumUI.combatmusic.duelfile end, function(_, value) E.private.ElvUI_EltreumUI.combatmusic.duelfile = value E:StaticPopup_Show('PRIVATE_RL') end, function() return not E.private.ElvUI_EltreumUI.combatmusic.duelmusic end)
	ElvUI_EltreumUI.Options.args.combat.args.duelmusic.args.filepath.args.playpreview = E.Libs.ACH:Execute(_G.PREVIEW or "", nil, 4, function()
		if not isPlayingMusic then
			if E.private.ElvUI_EltreumUI.combatmusic.duelfile and E.private.ElvUI_EltreumUI.combatmusic.duelfile ~= "" and E.private.ElvUI_EltreumUI.combatmusic.duelfile ~= "None" then
				_G.PlayMusic("Interface\\AddOns\\" .. E.private.ElvUI_EltreumUI.combatmusic.duelfile)
				isPlayingMusic = true
			end
		else
			_G.StopMusic()
			isPlayingMusic = false
		end
	end, nil, false, nil, nil, nil, function() return not E.private.ElvUI_EltreumUI.combatmusic.duelmusic or not E.private.ElvUI_EltreumUI.combatmusic.duelfile or E.private.ElvUI_EltreumUI.combatmusic.duelfile == "" or E.private.ElvUI_EltreumUI.combatmusic.duelfile == "None" end)

	ElvUI_EltreumUI.Options.args.combat.args.chat = E.Libs.ACH:Group(L["Chat"], nil, 33, "tab", nil, nil, function() return not E.db.ElvUI_EltreumUI.chat.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.chat.args.description1 = E.Libs.ACH:Description(L["Combat Hide"], 1, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.chat.args.leftcombathide = E.Libs.ACH:Toggle(L["Hide Left Chat in Combat"], L["Toggle the option"], 2, nil, false,'full', function() return E.db.ElvUI_EltreumUI.chat.leftcombathide end,function(_, value) E.db.ElvUI_EltreumUI.chat.leftcombathide = value E:StaticPopup_Show('CONFIG_RL') end, function() return E.db.ElvUI_EltreumUI.chat.leftbosshide or not E.db.ElvUI_EltreumUI.chat.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.chat.args.leftbosshide = E.Libs.ACH:Toggle(L["Hide Left Chat in Boss Encounters"], L["Toggle the option"], 3, nil, false,'full', function() return E.db.ElvUI_EltreumUI.chat.leftbosshide end,function(_, value) E.db.ElvUI_EltreumUI.chat.leftbosshide = value E:StaticPopup_Show('CONFIG_RL') end, function() return E.db.ElvUI_EltreumUI.chat.leftcombathide or not E.db.ElvUI_EltreumUI.chat.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.chat.args.rightcombathide = E.Libs.ACH:Toggle(L["Hide Right Chat in Combat"], L["Toggle the option"], 4, nil, false,'full', function() return E.db.ElvUI_EltreumUI.chat.rightcombathide end,function(_, value) E.db.ElvUI_EltreumUI.chat.rightcombathide = value E:StaticPopup_Show('CONFIG_RL') end, function() return E.db.ElvUI_EltreumUI.chat.rightbosshide or not E.db.ElvUI_EltreumUI.chat.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.chat.args.rightbosshide = E.Libs.ACH:Toggle(L["Hide Right Chat in Boss Encounters"], L["Toggle the option"], 5, nil, false,'full', function() return E.db.ElvUI_EltreumUI.chat.rightbosshide end,function(_, value) E.db.ElvUI_EltreumUI.chat.rightbosshide = value E:StaticPopup_Show('CONFIG_RL') end, function() return E.db.ElvUI_EltreumUI.chat.rightcombathide or not E.db.ElvUI_EltreumUI.chat.enable end)

	ElvUI_EltreumUI.Options.args.combat.args.maps = E.Libs.ACH:Group(L["Maps"], nil, 33)
	ElvUI_EltreumUI.Options.args.combat.args.maps.args.description1 = E.Libs.ACH:Description(L["Minimap"], 1, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.maps.args.description2 = E.Libs.ACH:Description(L["Hide Minimap while in Combat"], 2, nil, nil, nil, nil, nil, "full")
	ElvUI_EltreumUI.Options.args.combat.args.maps.args.enable = E.Libs.ACH:Toggle(L["Enable"], L["Automatically hide the Minimap in combat"], 3, nil, false,'full',function() return E.db.ElvUI_EltreumUI.otherstuff.mapcombathide end,function(_, value) E.db.ElvUI_EltreumUI.otherstuff.mapcombathide = value E:StaticPopup_Show('CONFIG_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.maps.args.enableauras = E.Libs.ACH:Toggle(L["Adjust Auras Position"], L["Automatically move auras to the Top Right when minimap is hidden"], 4, nil, false,'full',function() return E.db.ElvUI_EltreumUI.otherstuff.mapcombathideadjustaura end,function(_, value) E.db.ElvUI_EltreumUI.otherstuff.mapcombathideadjustaura = value E:StaticPopup_Show('CONFIG_RL') end, function() return not E.db.ElvUI_EltreumUI.otherstuff.mapcombathide end)

	ElvUI_EltreumUI.Options.args.combat.args.quests = E.Libs.ACH:Group(L["Quests"], nil, 33, "tab")
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.description1 = E.Libs.ACH:Description(" ", 1, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.questboss = E.Libs.ACH:Toggle(L["Collapse Quests during Encounters/Boss Fights"], L["Collapse Quests when the boss fight starts"], 2, nil, false,'full',function() return E.db.ElvUI_EltreumUI.quests.enable end,function(_, value) E.db.ElvUI_EltreumUI.quests.enable = value E:StaticPopup_Show('CONFIG_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.description2 = E.Libs.ACH:Description(" ", 3, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.questcombat = E.Libs.ACH:Toggle(L["Collapse Quests during any combat event"], L["Collapse Quests when you enter combat"], 4, nil, false,'full',function() return E.db.ElvUI_EltreumUI.quests.combatenable end,function(_, value) E.db.ElvUI_EltreumUI.quests.combatenable = value E:StaticPopup_Show('CONFIG_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.description3 = E.Libs.ACH:Description(" ", 5, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.questarena = E.Libs.ACH:Toggle(L["Hide Quests during Battlegrounds and Arenas"], nil, 6, nil, false,'full',function() return E.db.ElvUI_EltreumUI.quests.arena end,function(_, value) E.db.ElvUI_EltreumUI.quests.arena = value E:StaticPopup_Show('CONFIG_RL') end)
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.descriptionmplus = E.Libs.ACH:Description(" ", 7, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full", not E.Retail)
	ElvUI_EltreumUI.Options.args.combat.args.quests.args.questmplus = E.Libs.ACH:Toggle(L["Hide Quests during Mythic Plus"], nil, 8, nil, false,'full',function() return E.db.ElvUI_EltreumUI.quests.mythicplus end,function(_, value) E.db.ElvUI_EltreumUI.quests.mythicplus = value E:StaticPopup_Show('CONFIG_RL') end, nil, not E.Retail)

	ElvUI_EltreumUI.Options.args.combat.args.datatext = E.Libs.ACH:Group(L["DataTexts"], nil, 33, "tab")
	ElvUI_EltreumUI.Options.args.combat.args.datatext.args.description4 = E.Libs.ACH:Description(L["Datatext Hiding"], 10, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.datatext.args.leftdatatexthide = E.Libs.ACH:Toggle(L["Hide Left Chat Datatext out of Combat"], nil, 11, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.leftdatatextcombatshow end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.leftdatatextcombatshow = value E:StaticPopup_Show('CONFIG_RL') end, function() return not E.db.datatexts.panels.LeftChatDataPanel.enable end)
	ElvUI_EltreumUI.Options.args.combat.args.datatext.args.rightdatatexthide = E.Libs.ACH:Toggle(L["Hide Right Chat Datatext out of Combat"], nil, 11, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.rightdatatextcombatshow end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.rightdatatextcombatshow = value E:StaticPopup_Show('CONFIG_RL') end, function() return not E.db.datatexts.panels.RightChatDataPanel.enable end)

	ElvUI_EltreumUI.Options.args.combat.args.holdtocast = E.Libs.ACH:Group(E.NewSign..L["Hold to Cast"], nil, 5, nil, nil, nil, nil, not E.Modern)
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.description1 = E.Libs.ACH:Description(L["Fixes Blizzard's Press and Hold Casting on ElvUI ActionBars by routing keybinds to Blizzard's native ActionButton commands"], 1, nil, 'Interface\\AddOns\\ElvUI_EltreumUI\\Media\\Textures\\EltreumHeader', nil, 3240, 1, "full")
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.enable = E.Libs.ACH:Toggle(L["Enable"], L["Fixes Press and Hold Casting (ActionButtonUseKeyHeldSpell) on ElvUI action bars"], 2, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable end, function(_, value) E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable = value ElvUI_EltreumUI:HoldToCast() end)
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.status = E.Libs.ACH:Description(function() return L["Status"] .. ": " .. ElvUI_EltreumUI:GetHoldToCastStatusText() end, 3, "medium", nil, nil, nil, nil, "full")
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.convertMacros = E.Libs.ACH:Toggle(L["Convert Spell Macros"], L["Converts simple or modifier-downrank spell macros into direct spells for Hold to Cast while keeping modifier overrides"], 4, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.holdtocast.convertMacros end, function(_, value)
		E.db.ElvUI_EltreumUI.otherstuff.holdtocast.convertMacros = value
		if value then
			ElvUI_EltreumUI:HoldToCast()
		else
			local restored = ElvUI_EltreumUI:RestoreHoldToCastMacros()
			ElvUI_EltreumUI:Print(L["Restored"] .. " " .. tostring(restored) .. " " .. L["macro slot(s)."])
		end
	end, isHTCDisabled)
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.autoUpgradeRanks = E.Libs.ACH:Toggle(L["Auto-Upgrade Spell Ranks"], L["Automatically upgrades converted macro slots to the highest learned spell rank"], 5, nil, false, "full", function() return E.db.ElvUI_EltreumUI.otherstuff.holdtocast.autoUpgradeRanks end, function(_, value)
		E.db.ElvUI_EltreumUI.otherstuff.holdtocast.autoUpgradeRanks = value
		if value then
			ElvUI_EltreumUI:HoldToCast()
		end
	end, isHTCDisabled)
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.bars = E.Libs.ACH:Group(L["ActionBars"], nil, 6, nil, nil, nil, isHTCDisabled)
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.bars.inline = true
	for orderIndex, barNum in ipairs(holdtocastBars) do
		local barKey = "bar" .. barNum
		ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.bars.args[barKey] = E.Libs.ACH:Toggle(L["ActionBar"] .. " " .. barNum, nil, orderIndex, nil, false, nil,
			function() return E.db.ElvUI_EltreumUI.otherstuff.holdtocast.bars[barNum] end,
			function(_, value) E.db.ElvUI_EltreumUI.otherstuff.holdtocast.bars[barNum] = value ElvUI_EltreumUI:HoldToCast() end,
			nil,
			function() return not (E.db.actionbar and E.db.actionbar[barKey]) end
		)
	end
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.restoreMacros = E.Libs.ACH:Execute(L["Restore Macros"], L["Restores macros that were converted to direct spells back onto their action bar slots"], 7, function()
		E.db.ElvUI_EltreumUI.otherstuff.holdtocast.convertMacros = false
		local restored = ElvUI_EltreumUI:RestoreHoldToCastMacros()
		ElvUI_EltreumUI:Print(L["Restored"] .. " " .. tostring(restored) .. " " .. L["macro slot(s)."])
	end)
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.diagnostics = E.Libs.ACH:Execute(L["Diagnostics"], L["Prints Hold to Cast status and keybind diagnostics to chat"], 8, function()
		ElvUI_EltreumUI:HoldToCastDiagnostics()
	end)
	ElvUI_EltreumUI.Options.args.combat.args.holdtocast.args.startattacknote = E.Libs.ACH:Description("\n" .. L["Note: Macros using /startattack cannot be converted and will not repeat with Hold to Cast (Blizzard restriction). Keep /startattack on a tap opener macro and use direct spells for held casts."], 9, "medium", nil, nil, nil, nil, "full", not E.Forever)
end
