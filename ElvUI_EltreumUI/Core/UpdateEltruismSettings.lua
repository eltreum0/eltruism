local E, L = unpack(ElvUI)
local _G = _G
local IsAddOnLoaded = _G.C_AddOns and _G.C_AddOns.IsAddOnLoaded

--Settings that would be true but became false by default per request,
--now a function that can be used to set them while importing the profiles
function ElvUI_EltreumUI:UpdateEltruismSettings(update)
	if update then
		E.db.ElvUI_EltreumUI.skins.weakaurasoptions = true
		E.db.ElvUI_EltreumUI.skins.sam = true
		E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.playerdeathsound = "Frankly thats a skill issue"
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.color.enable = true
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.waypointname = true
		E.db.ElvUI_EltreumUI.skins.auctionator = true
		E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate = true --elvui skin
		E.db.ElvUI_EltreumUI.skins.ace3.enable = true --elvui skin
		E.db.ElvUI_EltreumUI.skins.elvui.texture = "Eltreum-Tile03"
		E.db.ElvUI_EltreumUI.unitframes.classcombaticons = true --class based combat icons
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar = true
		E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.bgdisable = true

		E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture.backdropalpha = 0.8

		E.db.ElvUI_EltreumUI.chat.chatlevel = true

		--dmg meter skin
		E.db.ElvUI_EltreumUI.skins.blizzdamagemeter.enable = true
		E.db.ElvUI_EltreumUI.skins.blizzdamagemeter.iconPack = "Eltruism"
		E.db.ElvUI_EltreumUI.skins.blizzdamagemeter.embed = true

		--forever swing timers
		E.db.ElvUI_EltreumUI.otherstuff.mainhandswinghide = true
		E.db.ElvUI_EltreumUI.otherstuff.offhandswinghide = true
		E.db.ElvUI_EltreumUI.otherstuff.rangedswinghide = true

		--enable auto role
		E.db.ElvUI_EltreumUI.otherstuff.autorole = true

		--bags
		E.db.ElvUI_EltreumUI.otherstuff.bagProfessionIcons = true

		--new minimap things
		E.db.ElvUI_EltreumUI.otherstuff.minimapbuttons.enable = true
		E.db.ElvUI_EltreumUI.otherstuff.minimapbuttons.toggleButton = true
		E.db.ElvUI_EltreumUI.otherstuff.minimapLocation.gradient = E.db.ElvUI_EltreumUI.unitframes.gradientmode.enable

		--use hold to cast
		E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable = true

		--enable loss of control click
		E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.enable = true

		--castbar gradient
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbar = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbarnoninterruptible = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbarinterrupted = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.classcolorcastbar = true

		--nameplate power bar size and alpha
		E.db.ElvUI_EltreumUI.nameplates.nameplatepower.sizex = 150
		E.db.ElvUI_EltreumUI.nameplates.nameplatepower.posy = 14
		E.db.ElvUI_EltreumUI.nameplates.nameplatepower.a = 0.7

		--update nameplate direction to horizontal
		--E.db.ElvUI_EltreumUI.unitframes.gradientmode.nporientation = "HORIZONTAL"

		--glow defaults
		E.db.ElvUI_EltreumUI.glow.gradient = true
		E.db.ElvUI_EltreumUI.glow.numberpixel = 4
		E.db.ElvUI_EltreumUI.glow.lengthpixel = 15
		E.db.ElvUI_EltreumUI.glow.thicknesspixel = 3
		E.db.ElvUI_EltreumUI.glow.pixelxOffset = 3
		E.db.ElvUI_EltreumUI.glow.pixelyOffset = 3
		E.db.ElvUI_EltreumUI.glow.numberauto = 6

		--border aura strata
		E.db.ElvUI_EltreumUI.borders.aurastrata = "LOW"
		E.db.ElvUI_EltreumUI.borders.auraufstrata = "LOW"
		E.db.ElvUI_EltreumUI.borders.auranpstrata = "LOW"

		--CVars
		if E.Modern then
			E.db.ElvUI_EltreumUI.cvars.autohidenpcname = true
		end

		ElvUI_EltreumUI:Print(L["Auto Update is enabled, updating Eltruism settings."])
	else
		--to make sure everything resets during import
		E.db.ElvUI_EltreumUI.otherstuff.ABlikeWA = false

		-- Chat
		E.db.ElvUI_EltreumUI.chat.enable = true
		E.db.ElvUI_EltreumUI.chat.colorsysmsg = true
		E.db.ElvUI_EltreumUI.chat.looticons = true
		E.db.ElvUI_EltreumUI.chat.itemlevels = true
		E.db.ElvUI_EltreumUI.chat.rollsound = true
		E.db.ElvUI_EltreumUI.chat.chatraceicon = true
		E.db.ElvUI_EltreumUI.chat.chatlevel = true

		-- Nameplates
		E.db.ElvUI_EltreumUI.nameplates.nameplatepower.autoadjustposition = true
		E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.ClassColorGlow = true
		if not E.db.ElvUI_EltreumUI.unitframes.gradientmode.npenable then
			E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.nameplatetexture = true
		end
		E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.classbarautohide = true
		E.db.ElvUI_EltreumUI.nameplates.nameplatepower.texture = "ElvUI Norm1"
		E.db.ElvUI_EltreumUI.nameplates.nameplatepower.modeleffect = true
		E.db.ElvUI_EltreumUI.nameplates.nameplatepower.gradient = true
		E.db.ElvUI_EltreumUI.nameplates.nameplatelevel = true
		E.db.ElvUI_EltreumUI.nameplates.friendlynameplatetoggle.disablefriendly = true --so hide it instead
		E.db.ElvUI_EltreumUI.nameplates.nptextureversion = "V2"
		E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.enableHealthHeight = true
		E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.useelvuinpheight = true
		E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.targetmodel = true
		E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.restedoverlap = true
		E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.npglow = true
		E.db.ElvUI_EltreumUI.nameplates.auras.enable = true

		--update nameplate direction to horizontal
		--E.db.ElvUI_EltreumUI.unitframes.gradientmode.nporientation = "HORIZONTAL"

		-- Unitframes
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.texture = "ElvUI Norm1"
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbar = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbarnoninterruptible = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enablecastbarinterrupted = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.classcolorcastbar = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.gradientXP = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.gradientReputation = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.gradientHonor = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.gradientAltPower = true
		E.db.ElvUI_EltreumUI.unitframes.gradientmode.enableclassbar = true
		E.db.ElvUI_EltreumUI.unitframes.models.powerbar = true
		E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture.backdroptexture = "ElvUI Norm1"
		E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture.backdropalpha = 0.8
		E.db.ElvUI_EltreumUI.unitframes.sparkcustomcolor.enable = true
		E.db.ElvUI_EltreumUI.unitframes.sparkcustomcolor.enableaurabars = true
		E.db.ElvUI_EltreumUI.unitframes.sparkcustomcolor.texture = 'Eltreum-Fade'
		E.db.ElvUI_EltreumUI.unitframes.sparkcustomcolor.width = 20
		E.db.ElvUI_EltreumUI.unitframes.darkpowercolor = true
		E.db.ElvUI_EltreumUI.unitframes.portraitfix = true
		E.db.ElvUI_EltreumUI.unitframes.darkmode = true
		E.db.ElvUI_EltreumUI.unitframes.lightmode = false
		E.db.ElvUI_EltreumUI.unitframes.uftextureversion = "V2"
		E.db.ElvUI_EltreumUI.unitframes.ufcustomtexture.classdetect = true
		E.db.ElvUI_EltreumUI.unitframes.classcombaticons = true --class based combat icons

		-- Skins
		E.db.ElvUI_EltreumUI.skins.levelbossinstance = true
		E.db.ElvUI_EltreumUI.skins.widertransmog = true
		E.db.ElvUI_EltreumUI.skins.expandedstable = true
		E.db.ElvUI_EltreumUI.skins.classiconsoncharacterpanel = true
		E.db.ElvUI_EltreumUI.skins.classicarmory = true
		E.db.ElvUI_EltreumUI.skins.classicarmoryautostats = true
		E.db.ElvUI_EltreumUI.skins.ilvls = true
		E.db.ElvUI_EltreumUI.skins.ilvlfontsize = 12
		E.db.ElvUI_EltreumUI.skins.ilvlfontweight = "OUTLINE"
		E.db.ElvUI_EltreumUI.skins.ilvlanchorx = -34
		E.db.ElvUI_EltreumUI.skins.ilvlanchory = 11
		E.db.ElvUI_EltreumUI.skins.sockets = true
		E.db.ElvUI_EltreumUI.skins.socketsinspect = true
		E.db.ElvUI_EltreumUI.skins.expandarmorybg = true
		E.db.ElvUI_EltreumUI.skins.armorybgtype = "RACE"
		E.db.ElvUI_EltreumUI.skins.expandarmorybgalpha = 0.7
		E.db.ElvUI_EltreumUI.skins.itemquality = true
		E.db.ElvUI_EltreumUI.skins.statcolors = true
		E.db.ElvUI_EltreumUI.skins.bossemote = true
		E.db.ElvUI_EltreumUI.skins.quests = true
		E.db.ElvUI_EltreumUI.skins.questswowhead = true
		E.db.ElvUI_EltreumUI.skins.questsettings.objectiveFrameHeight = 550
		E.db.ElvUI_EltreumUI.skins.professions = true
		E.db.ElvUI_EltreumUI.skins.zones = true
		E.db.ElvUI_EltreumUI.skins.shadow.enable = true
		E.db.ElvUI_EltreumUI.skins.shadow.aura = true
		E.db.ElvUI_EltreumUI.skins.shadow.ufaura = true
		E.db.ElvUI_EltreumUI.skins.shadow.actionbars = true
		E.db.ElvUI_EltreumUI.skins.shadow.nameplates = true
		E.db.ElvUI_EltreumUI.skins.shadow.nppower = true
		E.db.ElvUI_EltreumUI.skins.shadow.npcastbar = true
		E.db.ElvUI_EltreumUI.skins.shadow.npportraits = true
		E.db.ElvUI_EltreumUI.skins.shadow.npauras = true
		E.db.ElvUI_EltreumUI.skins.tbctalents = true
		E.db.ElvUI_EltreumUI.skins.stealtheffect = true
		E.db.ElvUI_EltreumUI.skins.instances.enable = true
		E.db.ElvUI_EltreumUI.skins.hidetalkinghead = true
		E.db.ElvUI_EltreumUI.skins.playerdeath = true
		E.db.ElvUI_EltreumUI.skins.doom.enable = true
		E.db.ElvUI_EltreumUI.skins.characterskingradients = true
		E.db.ElvUI_EltreumUI.skins.colormodkey = true
		E.db.ElvUI_EltreumUI.skins.blizzdamagemeter.enable = true
		E.db.ElvUI_EltreumUI.skins.blizzdamagemeter.iconPack = "Eltruism"
		E.db.ElvUI_EltreumUI.skins.blizzdamagemeter.embed = true

		E.db.ElvUI_EltreumUI.skins.bigwigs = true
		E.db.ElvUI_EltreumUI.skins.meetinghorn = true
		E.db.ElvUI_EltreumUI.skins.pallypower = true
		E.db.ElvUI_EltreumUI.skins.details = true
		E.db.ElvUI_EltreumUI.skins.detailsembed = true
		E.db.ElvUI_EltreumUI.skins.detailsembedooc = true
		E.db.ElvUI_EltreumUI.skins.bugsack = true
		E.db.ElvUI_EltreumUI.skins.clique = true
		E.db.ElvUI_EltreumUI.skins.immersion = true
		E.db.ElvUI_EltreumUI.skins.rarescanner = true
		E.db.ElvUI_EltreumUI.skins.simulationcraft = true
		E.db.ElvUI_EltreumUI.skins.warpdeplete = true
		E.db.ElvUI_EltreumUI.skins.bagsync = true
		--E.db.ElvUI_EltreumUI.skins.hekili = true
		E.db.ElvUI_EltreumUI.skins.omnicd = true
		E.db.ElvUI_EltreumUI.skins.cell = true
		E.db.ElvUI_EltreumUI.skins.dbm = true
		E.db.ElvUI_EltreumUI.skins.auctionator = true
		E.db.ElvUI_EltreumUI.skins.weakaurasoptions = true
		E.db.ElvUI_EltreumUI.skins.sam = true
		E.db.ElvUI_EltreumUI.skins.elvui.SetTemplate = true --elvui skin
		E.db.ElvUI_EltreumUI.skins.elvui.texture = "Eltreum-Tile03"
		E.db.ElvUI_EltreumUI.skins.ace3.enable = true --elvui skin

		-- Glow
		E.db.ElvUI_EltreumUI.glow.enable = true
		E.db.ElvUI_EltreumUI.glow.pixel = true
		E.db.ElvUI_EltreumUI.glow.enablepet = true
		if not E.Modern then
			E.db.ElvUI_EltreumUI.glow.enabletotem = true
		end

		-- Cursors
		E.db.ElvUI_EltreumUI.cursors.cursor.enable = true
		E.db.ElvUI_EltreumUI.cursors.cursor.cooldown = true
		E.db.ElvUI_EltreumUI.cursors.cursorcast.radius = 30
		E.db.ElvUI_EltreumUI.cursors.cursorgcd.radius = 25
		E.db.ElvUI_EltreumUI.cursors.cursorcursor.radius = 20
		E.db.ElvUI_EltreumUI.cursors.cursor.ring = 'Interface\\addons\\ElvUI_EltreumUI\\Media\\Textures\\Cursor\\ring2.tga'

		-- Waypoints
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.enable = true
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.autopin = true
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.distancetext = true
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.eta = true
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.waypointname = true
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.questtext = true
		E.db.ElvUI_EltreumUI.waypoints.waytext.enable = true
		E.db.ElvUI_EltreumUI.waypoints.waypointetasetting.color.enable = true

		-- Quests
		E.db.ElvUI_EltreumUI.quests.arena = true
		if E.Retail then
			E.db.ElvUI_EltreumUI.quests.enable = true
			E.db.ElvUI_EltreumUI.quests.rogueopen = true
		end
		E.db.ElvUI_EltreumUI.quests.questitems = true
		E.db.ElvUI_EltreumUI.quests.questitemsbar1 = true
		E.db.ElvUI_EltreumUI.quests.autoaccept = true

		-- Loot
		E.db.ElvUI_EltreumUI.loot.loottext.enable = true
		E.db.ElvUI_EltreumUI.loot.loottext.combatindicator = true
		E.db.ElvUI_EltreumUI.loot.fastloot = true
		E.db.ElvUI_EltreumUI.loot.lootautoclose = true

		-- Misc
		E.db.ElvUI_EltreumUI.otherstuff.lossofcontrolannounce.enable = true
		E.db.ElvUI_EltreumUI.otherstuff.autorole = true
		E.db.ElvUI_EltreumUI.otherstuff.bagProfessionIcons = true
		E.db.ElvUI_EltreumUI.otherstuff.mainhandswinghide = true
		E.db.ElvUI_EltreumUI.otherstuff.offhandswinghide = true
		E.db.ElvUI_EltreumUI.otherstuff.rangedswinghide = true
		E.db.ElvUI_EltreumUI.otherstuff.holdtocast.enable = true
		E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.bgdisable = true
		E.db.ElvUI_EltreumUI.otherstuff.partyraiddeath.playerdeathsound = "Frankly thats a skill issue"
		E.db.ElvUI_EltreumUI.otherstuff.dynamicdatatext = true
		E.db.ElvUI_EltreumUI.otherstuff.afkmusic.enable = true
		if E.Retail then
			E.db.ElvUI_EltreumUI.otherstuff.afkmusic.racial = false
			E.db.ElvUI_EltreumUI.otherstuff.afkmusic.playerclass = true
		end
		E.db.ElvUI_EltreumUI.otherstuff.screenshot = true
		if IsAddOnLoaded('NameplateSCT') or IsAddOnLoaded('ElvUI_FCT') then
			E.db.ElvUI_EltreumUI.otherstuff.blizzcombattext = true
		end
		E.db.ElvUI_EltreumUI.otherstuff.dynamicxpbar = true
		E.db.ElvUI_EltreumUI.otherstuff.mpluskeys = true
		E.db.ElvUI_EltreumUI.otherstuff.eltruismroleicons = true
		E.db.ElvUI_EltreumUI.otherstuff.eltruismleadericons = true
		E.db.ElvUI_EltreumUI.otherstuff.eltruismassisticons = true
		E.db.ElvUI_EltreumUI.otherstuff.eltruismlootericons = true
		E.db.ElvUI_EltreumUI.otherstuff.roleiconstype = "EMOJI"
		E.db.ElvUI_EltreumUI.otherstuff.delete = true
		E.db.ElvUI_EltreumUI.otherstuff.gamemenu = true
		E.db.ElvUI_EltreumUI.otherstuff.minimapbuttons.enable = true
		E.db.ElvUI_EltreumUI.otherstuff.minimapbuttons.toggleButton = true
		E.db.ElvUI_EltreumUI.otherstuff.minimapLocation.gradient = E.db.ElvUI_EltreumUI.unitframes.gradientmode.enable

		-- Private
		E.private.ElvUI_EltreumUI.nameplatepower.enable = true
		E.private.ElvUI_EltreumUI.nameplatepower.adjust = true

		-- General Media (primary and secondary media texture for elvui)
		E.private.general.glossTex = "ElvUI Norm1"
		E.private.general.normTex = "ElvUI Norm1"

		-- Unitframes Media
		E.db.unitframe.statusbar = "ElvUI Norm1"

		-- Databar Media
		E.db.databars.statusbar = "ElvUI Norm1"

		--CVars
		if E.Modern then
			E.db.ElvUI_EltreumUI.cvars.autohidenpcname = true
		end

		ElvUI_EltreumUI:Print(L["Settings for Eltruism were applied."])
	end
end
