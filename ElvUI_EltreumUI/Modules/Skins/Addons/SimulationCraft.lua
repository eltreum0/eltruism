local E = unpack(ElvUI)
local S = E:GetModule('Skins')
local _G = _G
local pi = _G.math.pi
local hooksecurefunc = _G.hooksecurefunc

local function SkinSimcFrame()
	local simcFrame = _G.SimcFrame
	if not simcFrame or simcFrame.IsSkinned then return end

	S:HandleFrame(simcFrame)
	S:HandleButton(_G.SimcFrameButton)
	S:HandleScrollBar(_G.SimcScrollFrameScrollBar)
	S:HandleCheckBox(_G.AutomaticClose)
	S:HandleCheckBox(_G.SimcOffspecLoadouts)

	local resize = _G.SimcResizeButton
	S:HandleNextPrevButton(resize, 'down', nil, true, nil, nil, 14)
	resize:GetNormalTexture():SetRotation(pi * 1.25)
	resize:GetPushedTexture():SetRotation(pi * 1.25)
	resize:ClearAllPoints()
	resize:Point('BOTTOMRIGHT', -4, 4)

	local db = E.db.ElvUI_EltreumUI
	if db.skins.shadow.enable and not db.borders.universalborders and not db.skins.shadow.universalshadows and not simcFrame.shadow then
		ElvUI_EltreumUI:CreateFastShadow(simcFrame, db.skins.shadow.length, db.skins.shadow)
	end

	simcFrame.IsSkinned = true
end

--skin simc
function ElvUI_EltreumUI:EltruismSimulationCraft()
	if not E.db.ElvUI_EltreumUI.skins.simulationcraft then return end

	local Simc = E.Libs.AceAddon:GetAddon('Simulationcraft')
	hooksecurefunc(Simc, 'GetMainFrame', SkinSimcFrame)
	SkinSimcFrame()
end
S:AddCallbackForAddon('Simulationcraft', 'EltruismSimulationCraft', ElvUI_EltreumUI.EltruismSimulationCraft)
