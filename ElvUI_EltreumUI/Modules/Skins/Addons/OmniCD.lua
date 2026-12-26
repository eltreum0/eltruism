local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local hooksecurefunc = _G.hooksecurefunc

local function SyncBorderLeftColor(borderRight, r, g, b)
	local statusBar = borderRight:GetParent()
	if not statusBar then return end
	if not statusBar.borderLeft then
		statusBar.borderLeft = statusBar:CreateTexture()
		statusBar.borderLeft:SetPoint("TOPLEFT", statusBar, "TOPLEFT", 0, 0)
		statusBar.borderLeft:SetPoint("BOTTOMLEFT", statusBar, "BOTTOMLEFT", 0, 0)
	end
	statusBar.borderLeft:SetColorTexture(r, g, b)
end

local function OnOmniCDBGVertexColor(bar)
	local class = bar:GetParent():GetParent().class
	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.customcolor then
		bar:SetGradient("HORIZONTAL", ElvUI_EltreumUI:GradientColorsCustom(class))
	else
		bar:SetGradient("HORIZONTAL", ElvUI_EltreumUI:GradientColors(class))
	end
end

local function OnOmniCDCastingBarColor(bar)
	local class = bar:GetParent():GetParent().class
	if E.db.ElvUI_EltreumUI.unitframes.gradientmode.customcolor then
		bar:GetStatusBarTexture():SetGradient("HORIZONTAL", ElvUI_EltreumUI:GradientColorsCustom(class))
	else
		bar:GetStatusBarTexture():SetGradient("HORIZONTAL", ElvUI_EltreumUI:GradientColors(class))
	end
end

--omnicd interrupt/statusbars and icons
function ElvUI_EltreumUI:EltruismOmniCD()
	if E.db.ElvUI_EltreumUI.skins.omnicd then

		local nameBar = false
		local omniDB = _G.OmniCDDB
		local currentprofile = omniDB and omniDB["profileKeys"] and omniDB["profileKeys"][E.mynameRealm]
		local profileTbl = currentprofile and omniDB["profiles"] and omniDB["profiles"][currentprofile]
		if profileTbl and
			profileTbl["Party"] and
			profileTbl["Party"]["party"] and
			profileTbl["Party"]["party"]["extraBars"] and
			profileTbl["Party"]["party"]["extraBars"]["raidBar1"] and
			profileTbl["Party"]["party"]["extraBars"]["raidBar1"]["nameBar"] then
			nameBar = true
		end

		--omnicd doesnt do normal ace new addon thing
		local OmniCD = _G.OmniCD[1]

		--omnicd shadows
		if E.db.ElvUI_EltreumUI.skins.omnicdshadows then
			hooksecurefunc(OmniCD.Party.BarFrameIconMixin,"SetExIconName",function(icon)
				if not icon.shadow then
					ElvUI_EltreumUI:CreateFastShadow(icon, 2) --prevent shadow overlap
				end
			end)
		end

		--interrupt bars shadows/gradient/position
		hooksecurefunc(OmniCD.Party.BarFrameIconMixin,"SetBorder",function(icon)
			if E.db.ElvUI_EltreumUI.skins.omnicdshadows then
				if not icon.shadow then
					ElvUI_EltreumUI:CreateFastShadow(icon, 2) --prevent shadow overlap
				end
			end

			if icon and icon.statusBar then
				--shadows
				if E.db.ElvUI_EltreumUI.skins.omnicdshadows then
					--omnicd name bar mode disables the BG now instead, so we need a check for that instead of the profile now
					if (not nameBar) and not icon.statusBar.shadow then
						ElvUI_EltreumUI:CreateFastShadow(icon.statusBar, E.db.ElvUI_EltreumUI.skins.shadow.length)
					end
				end

				--fix overlap and hook border/statusbar once per icon
				if not icon.EltruismBorderHook then
					icon.statusBar:ClearAllPoints()
					icon.statusBar:SetPoint("LEFT", icon, "RIGHT", (E.db.ElvUI_EltreumUI.skins.shadow.length*2)+1, 0)
					if icon.statusBar.CastingBar then
						S:HandleStatusBar(icon.statusBar.CastingBar)
					end

					--recreate the left border, which doesn't exist anymore
					if icon.statusBar.borderRight and icon.statusBar.borderRight.SetColorTexture then
						hooksecurefunc(icon.statusBar.borderRight,"SetColorTexture", SyncBorderLeftColor)
					end
					icon.EltruismBorderHook = true
				end

				--gradient on the BG
				if icon.class and not icon.EltruismHook then
					if icon.statusBar.BG then
						hooksecurefunc(icon.statusBar.BG,"SetVertexColor", OnOmniCDBGVertexColor)
					end
					if icon.statusBar.CastingBar then
						hooksecurefunc(icon.statusBar.CastingBar,"SetStatusBarColor", OnOmniCDCastingBarColor)
					end
					icon.EltruismHook = true
				end
			end
		end)
	end
end
S:AddCallbackForAddon('OmniCD', "EltruismOmniCD", ElvUI_EltreumUI.EltruismOmniCD)
