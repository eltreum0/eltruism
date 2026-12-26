local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local min = _G.math.min
local max = _G.math.max
local hooksecurefunc = _G.hooksecurefunc
local CreateColor = _G.CreateColor

local wdMin = CreateColor(1, 1, 1, 1)
local wdMax = CreateColor(1, 1, 1, 1)
local isHooked = false

local function ApplyGradient(statusBar, r, g, b, a)
	local alpha = (a and a < 1) and a or E.db.general.backdropfadecolor.a
	wdMin:SetRGBA(max(0, r - 0.4), max(0, g - 0.4), max(0, b - 0.4), alpha)
	wdMax:SetRGBA(min(1, r + 0.2), min(1, g + 0.2), min(1, b + 0.2), alpha)
	statusBar:GetStatusBarTexture():SetGradient('HORIZONTAL', wdMin, wdMax)
end

local function SkinStatusBar(statusBar)
	if statusBar.EltruismHook then return end
	ApplyGradient(statusBar, statusBar:GetStatusBarColor())
	hooksecurefunc(statusBar, 'SetStatusBarColor', ApplyGradient)
	statusBar.EltruismHook = true
end

local function SkinProgressBar(progressBar, shadowDB)
	SkinStatusBar(progressBar.bar)
	if progressBar.overlayBar then
		SkinStatusBar(progressBar.overlayBar)
	end

	local barFrame = progressBar.frame
	if shadowDB.enable and not shadowDB.universalshadows and not E.db.ElvUI_EltreumUI.borders.universalborders and not barFrame.shadow then
		local offset = shadowDB.length - 1
		ElvUI_EltreumUI:CreateFastShadow(barFrame, shadowDB.length, shadowDB)
		barFrame.shadow:ClearAllPoints()
		barFrame.shadow:SetPoint('TOPLEFT', barFrame, 'TOPLEFT', -offset, offset)
		barFrame.shadow:SetPoint('BOTTOMRIGHT', barFrame, 'BOTTOMRIGHT', offset, -offset)
	end
end

local function SkinWarpDeplete(wd)
	if wd.EltruismSkinned then return end

	local shadowDB = E.db.ElvUI_EltreumUI.skins.shadow
	for i = 1, #wd.bars do
		SkinProgressBar(wd.bars[i], shadowDB)
	end
	SkinProgressBar(wd.forces, shadowDB)

	wd.EltruismSkinned = true
end

--skin WarpDeplete
function ElvUI_EltreumUI:EltruismWarpDeplete()
	if not E.db.ElvUI_EltreumUI.skins.warpdeplete or isHooked then return end

	local WarpDeplete = E.Libs.AceAddon:GetAddon('WarpDeplete')
	isHooked = true
	if WarpDeplete.bars then
		SkinWarpDeplete(WarpDeplete)
	else
		hooksecurefunc(WarpDeplete, 'InitRender', SkinWarpDeplete)
	end
end
S:AddCallbackForAddon('WarpDeplete', 'EltruismWarpDeplete', ElvUI_EltreumUI.EltruismWarpDeplete)
