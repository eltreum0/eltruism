local _G = _G

ElvUI_EltreumUI.ClassIcons = {}
ElvUI_EltreumUI.ClassIcons.mMT = {}
ElvUI_EltreumUI.ClassIcons.data = {
	WARRIOR = {
		texCoords = { 0, 0, 0, 0.125, 0.125, 0, 0.125, 0.125 },
	},
	MAGE = {
		texCoords = { 0.125, 0, 0.125, 0.125, 0.25, 0, 0.25, 0.125 },
	},
	ROGUE = {
		texCoords = { 0.25, 0, 0.25, 0.125, 0.375, 0, 0.375, 0.125 },
	},
	DRUID = {
		texCoords = { 0.375, 0, 0.375, 0.125, 0.5, 0, 0.5, 0.125 },
	},
	EVOKER = {
		texCoords = { 0.5, 0, 0.5, 0.125, 0.625, 0, 0.625, 0.125 },
	},
	HUNTER = {
		texCoords = { 0, 0.125, 0, 0.25, 0.125, 0.125, 0.125, 0.25 },
	},
	SHAMAN = {
		texCoords = { 0.125, 0.125, 0.125, 0.25, 0.25, 0.125, 0.25, 0.25 },
	},
	PRIEST = {
		texCoords = { 0.25, 0.125, 0.25, 0.25, 0.375, 0.125, 0.375, 0.25 },
	},
	WARLOCK = {
		texCoords = { 0.375, 0.125, 0.375, 0.25, 0.5, 0.125, 0.5, 0.25 },
	},
	PALADIN = {
		texCoords = { 0, 0.25, 0, 0.375, 0.125, 0.25, 0.125, 0.375 },
	},
	DEATHKNIGHT = {
		texCoords = { 0.125, 0.25, 0.125, 0.375, 0.25, 0.25, 0.25, 0.375 },
	},
	MONK = {
		texCoords = { 0.25, 0.25, 0.25, 0.375, 0.375, 0.25, 0.375, 0.375 },
	},
	DEMONHUNTER = {
		texCoords = { 0.375, 0.25, 0.375, 0.375, 0.5, 0.25, 0.5, 0.375 },
	},
}

local path = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Details\\mmt\\"

local function AddClassIcons(style, texture, name, texCoords)
	if not (style and texture) then return end

	ElvUI_EltreumUI.ClassIcons.mMT[style] = {
		name = name or style,
		texture = texture,
		texCoords = texCoords,
	}
end

AddClassIcons("BLIZZARD", "Interface\\WorldStateFrame\\Icons-Classes", "Blizzard", _G.CLASS_ICON_TCOORDS)

AddClassIcons("mmt_hd", path .. "mmt_border.tga", "mMT HD")
AddClassIcons("mmt_hd_black", path .. "mmt_classcolored_border.tga", "mMT HD Black")
AddClassIcons("mmt_hd_black_bg", path .. "mmt_hd_black.tga", "mMT HD Black BG")
AddClassIcons("mmt_hd_border", path .. "mmt_hd_border.tga", "mMT HD Border")
AddClassIcons("mmt_hd_class", path .. "mmt_hd_class.tga", "mMT HD Class")
AddClassIcons("mmt_hd_round", path .. "mmt_hd_round.tga", "mMT HD Round")

AddClassIcons("mmt_transparent", path .. "mmt_transparent.tga", "mMT Transp. A")
AddClassIcons("mmt_transparent_shadow", path .. "mmt_transparent_shadow.tga", "mMT Transp. B")
AddClassIcons("mmt_transparent_colorboost", path .. "mmt_transparent_colorboost.tga", "mMT Transp. C")
AddClassIcons("mmt_transparent_colorboost_shadow", path .. "mmt_transparent_colorboost_shadow.tga", "mMT Transp. D")

AddClassIcons("mmt_transparent_outline", path .. "mmt_transparent_outline.tga", "mMT Outline A")
AddClassIcons("mmt_transparent_outline_shadow", path .. "mmt_transparent_outline_shadow.tga", "mMT Outline B")
AddClassIcons("mmt_transparent_outline_colorboost", path .. "mmt_transparent_outline_colorboost.tga", "mMT Outline C")
AddClassIcons("mmt_transparent_outline_shadow_colorboost", path .. "mmt_transparent_outline_shadow_colorboost.tga", "mMT Outline D")

AddClassIcons("mmt_simple", path .. "mmt_simple.tga", "mMT Simple")
AddClassIcons("mmt_simple_border", path .. "mmt_simple_border.tga", "mMT Simple Border")
AddClassIcons("mmt_simple_class", path .. "mmt_simple_class.tga", "mMT Simple Class")
AddClassIcons("mmt_simple_trans", path .. "mmt_simple_trans.tga", "mMT Simple Transp.")
AddClassIcons("mmt_simple_class_bg", path .. "mmt_simple_class_bg.tga", "mMT Simple Class BG")
