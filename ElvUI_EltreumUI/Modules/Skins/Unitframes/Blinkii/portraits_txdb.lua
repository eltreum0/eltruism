local E = unpack(ElvUI)

local BASE = "Interface\\Addons\\ElvUI_EltreumUI\\Media\\Textures\\Portrait\\Blinkii\\"

local rareIndex = {
	a = "1",
	b = "2",
	c = "3",
	d = "4",
	e = "5",
}

local rareCircle = {
	a = "circle\\circle_rare1",
	b = "circle\\circle_rare2",
	c = "circle\\circle_rare3",
	d = "drop\\drop_rare3",
	e = "circle\\circle_rare4",
}

local rareDrop = {
	a = "drop\\drop_rare1",
	b = "drop\\drop_rare2",
	c = "drop\\drop_rare3",
	d = "pure\\pure_rare1",
	e = "circle\\circle_rare4",
}

local rarePure = {
	a = "pure\\pure_rare1",
	b = "circle\\circle_rare4",
	c = "pure\\pure_rare3",
	d = "drop\\drop_rare2",
	e = "drop\\drop_rare3",
}

local newStyles = {
	circle = { base = "circle\\circle", rare = rareCircle },
	thincircle = { base = "thin_circle\\thin_circle", rare = rareCircle },
	diamond = { base = "diamond\\diamond" },
	thindiamond = { base = "thin_diamond\\thin_diamond", rarePrefix = "diamond\\diamond" },
	drop = { base = "drop\\drop", mask = { "a", "c" }, rare = rareDrop, corner = "drop\\drop_corner" },
	dropflip = { base = "drop\\drop", mask = { "b", "d" }, rare = rareDrop, corner = "drop\\drop_corner", flip = true },
	dropsharp = { base = "drop\\drop_sharp", inner = "drop\\drop", maskBase = "drop\\drop", mask = { "a", "c" }, rare = rareDrop, corner = "drop\\drop_corner" },
	dropsharpflip = { base = "drop\\drop_sharp", inner = "drop\\drop", maskBase = "drop\\drop", mask = { "b", "d" }, rare = rareDrop, corner = "drop\\drop_corner", flip = true },
	octagon = { base = "octagon\\octagon" },
	pad = { base = "pad\\pad" },
	pure = { base = "pure\\pure", mask = { "a", "b" }, rare = rarePure },
	puresharp = { base = "pure\\pure_sharp", inner = "pure\\pure", maskBase = "pure\\pure", mask = { "a", "b" }, rare = rarePure },
	shield = { base = "shield\\shield" },
	square = { base = "square\\square" },
	thin = { base = "thin\\thin" },
}

local oldStyles = {
	CI = { base = "old\\circle\\old_circle" },
	RA = { base = "old\\diamond\\old_diamond" },
	RO = { base = "old\\drop\\old_drop", mask = { "a", "c" }, corner = "old\\drop\\old_drop_corner" },
	ROT = { base = "old\\drop\\old_drop", mask = { "b", "d" }, corner = "old\\drop\\old_drop_corner", flip = true },
	SQ = { base = "old\\drop\\old_drop_sharp", inner = "old\\drop\\old_drop", maskBase = "old\\drop\\old_drop", mask = { "a", "c" }, rareBase = "old\\drop\\old_drop_rare", corner = "old\\drop\\old_drop_corner" },
	SQT = { base = "old\\drop\\old_drop_sharp", inner = "old\\drop\\old_drop", maskBase = "old\\drop\\old_drop", mask = { "b", "d" }, rareBase = "old\\drop\\old_drop_rare", corner = "old\\drop\\old_drop_corner", flip = true },
	MO = { base = "old\\moon\\old_moon", inner = "old\\circle\\old_circle", maskBase = "old\\circle\\old_circle" },
	PI = { base = "old\\pad\\old_pad" },
	QA = { base = "old\\square\\old_square" },
	TH = { base = "old\\thin\\old_thin" },
}

local styleOKCheck = {
	a = true,
	b = true,
	c = true,
}

local function OldSytleCheck()
	local style = E.db.ElvUI_EltreumUI.unitframes.portraits.general.style
	if style == "flat" then
		E.db.ElvUI_EltreumUI.unitframes.portraits.general.style = "a"
	elseif style == "smooth" then
		E.db.ElvUI_EltreumUI.unitframes.portraits.general.style = "b"
	elseif style == "metal" then
		E.db.ElvUI_EltreumUI.unitframes.portraits.general.style = "c"
	elseif not styleOKCheck[style] then
		E.db.ElvUI_EltreumUI.unitframes.portraits.general.style = "a"
	end
end

local function BuildExtra(prefix, variant)
	return {
		texture = BASE .. prefix .. "_tx" .. variant .. ".tga",
		border = BASE .. prefix .. "_border.tga",
		shadow = BASE .. prefix .. "_shadow.tga",
	}
end

local function GetRarePrefix(desc, extraStyle)
	if desc.rare then
		return desc.rare[extraStyle]
	end
	return (desc.rarePrefix or desc.base) .. "_rare" .. rareIndex[extraStyle]
end

function ElvUI_EltreumUI:GetTextures(style)
	local tmp_db = {}

	if E.db.ElvUI_EltreumUI.unitframes.portraits.custom.enable then
		tmp_db.texture = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.texture
		tmp_db.border = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.border
		tmp_db.shadow = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.shadow
		tmp_db.inner = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.inner
		tmp_db.extraMask = true
		tmp_db.mask = {
			a = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.mask,
			b = (E.db.ElvUI_EltreumUI.unitframes.portraits.custom.maskb ~= "") and E.db.ElvUI_EltreumUI.unitframes.portraits.custom.maskb or E.db.ElvUI_EltreumUI.unitframes.portraits.custom.mask,
		}
		tmp_db.rare = {
			texture = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.extra,
			border = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.extraborder,
			shadow = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.extrashadow,
		}
		tmp_db.elite = {
			texture = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.elite,
			border = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.eliteborder,
			shadow = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.eliteshadow,
		}
		tmp_db.boss = {
			texture = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.boss,
			border = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.bossborder,
			shadow = E.db.ElvUI_EltreumUI.unitframes.portraits.custom.bossshadow,
		}
	elseif ElvUI_EltreumUI.Media.CustomPortraits[style] then
		tmp_db.texture = ElvUI_EltreumUI.Media.CustomPortraits[style].texture
		tmp_db.border = ElvUI_EltreumUI.Media.CustomPortraits[style].border
		tmp_db.shadow = ElvUI_EltreumUI.Media.CustomPortraits[style].shadow
		tmp_db.inner = ElvUI_EltreumUI.Media.CustomPortraits[style].inner

		if ElvUI_EltreumUI.Media.CustomPortraits[style].maskb then
			tmp_db.extraMask = true
			tmp_db.mask = {
				a = ElvUI_EltreumUI.Media.CustomPortraits[style].mask,
				b = ElvUI_EltreumUI.Media.CustomPortraits[style].maskb ~= "" and E.db.ElvUI_EltreumUI.unitframes.portraits.custom.maskb or E.db.ElvUI_EltreumUI.unitframes.portraits.custom.mask,
			}
		else
			tmp_db.extraMask = false
			tmp_db.mask = ElvUI_EltreumUI.Media.CustomPortraits[style].mask
		end

		tmp_db.rare = {
			texture = ElvUI_EltreumUI.Media.CustomPortraits[style].rare,
			border = ElvUI_EltreumUI.Media.CustomPortraits[style].rareborder,
			shadow = ElvUI_EltreumUI.Media.CustomPortraits[style].rareshadow,
		}
		tmp_db.elite = {
			texture = ElvUI_EltreumUI.Media.CustomPortraits[style].elite,
			border = ElvUI_EltreumUI.Media.CustomPortraits[style].eliteborder,
			shadow = ElvUI_EltreumUI.Media.CustomPortraits[style].eliteshadow,
		}
		tmp_db.boss = {
			texture = ElvUI_EltreumUI.Media.CustomPortraits[style].boss,
			border = ElvUI_EltreumUI.Media.CustomPortraits[style].bossborder,
			shadow = ElvUI_EltreumUI.Media.CustomPortraits[style].bossshadow,
		}
	else
		OldSytleCheck()

		-- prevent nil error if the providing addon is not loaded
		local isOld = oldStyles[style] ~= nil
		local desc = isOld and oldStyles[style] or newStyles[style]
		if not desc then
			isOld = false
			desc = newStyles.drop
		end

		local variant = E.db.ElvUI_EltreumUI.unitframes.portraits.general.style
		local base = desc.base
		local maskBase = desc.maskBase or base

		tmp_db.texture = BASE .. base .. "_tx" .. variant .. ".tga"
		tmp_db.border = BASE .. base .. "_border.tga"
		tmp_db.shadow = BASE .. base .. "_shadow.tga"
		tmp_db.inner = BASE .. (desc.inner or base) .. "_inner.tga"
		tmp_db.flip = desc.flip

		if desc.mask then
			tmp_db.extraMask = true
			tmp_db.mask = {
				a = BASE .. maskBase .. "_mask_" .. desc.mask[1] .. ".tga",
				b = BASE .. maskBase .. "_mask_" .. desc.mask[2] .. ".tga",
			}
		else
			tmp_db.extraMask = false
			tmp_db.mask = BASE .. maskBase .. "_mask.tga"
		end

		if E.db.ElvUI_EltreumUI.unitframes.portraits.general.corner and desc.corner then
			tmp_db.corner = {
				texture = BASE .. desc.corner .. "_tx" .. variant .. ".tga",
				border = BASE .. desc.corner .. "_border.tga",
			}
		else
			tmp_db.corner = false
		end

		if isOld then
			local rareBase = desc.rareBase or (base .. "_rare")
			tmp_db.rare = BuildExtra(rareBase, variant)
			tmp_db.elite = BuildExtra(rareBase, variant)
			tmp_db.boss = BuildExtra(rareBase, variant)
		else
			local extra = E.db.ElvUI_EltreumUI.unitframes.portraits.extra
			tmp_db.rare = BuildExtra(GetRarePrefix(desc, extra.rare), variant)
			tmp_db.elite = BuildExtra(GetRarePrefix(desc, extra.elite), variant)
			tmp_db.boss = BuildExtra(GetRarePrefix(desc, extra.boss), variant)
		end
	end
	return tmp_db
end
