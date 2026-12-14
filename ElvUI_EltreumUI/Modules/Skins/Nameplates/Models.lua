local E, _, _, P = unpack(ElvUI)
local NP = E:GetModule('NamePlates')
local _G = _G
local CreateFrame = _G.CreateFrame
local C_Timer_NewTimer = _G.C_Timer.NewTimer
local UnitExists = _G.UnitExists
local rad = _G.rad
local type = _G.type

--Adds a model of the Target to the Target nameplate
local target3d
local targetNameplate
local modelTimer

local function GetTargetModel()
	if not target3d then
		target3d = CreateFrame('PlayerModel', "EltruismNameplateModel", E.HiddenFrame or _G.UIParent)
		target3d:Hide()
	end
	return target3d
end

--function to clear model when unselected or hidden
local function ClearTargetModel()
	if modelTimer then
		modelTimer:Cancel()
		modelTimer = nil
	end
	targetNameplate = nil
	if not target3d then return end
	target3d:ClearAllPoints()
	target3d:ClearModel()
	target3d:SetAlpha(0)
	target3d:Hide()
	if E.HiddenFrame then
		target3d:SetParent(E.HiddenFrame)
	end
end

--function to set model settings
local function SetNameplateModelSettings(nameplate)
	local opts = E.db.ElvUI_EltreumUI.nameplates.nameplateOptions
	if not opts then
		return
	end
	local model = GetTargetModel()
	model:SetParent(nameplate.Health)
	model:SetFrameLevel(nameplate.Health:GetFrameLevel())
	model:ClearModel()
	model:SetUnit(nameplate.__unit)
	model:SetDesaturation(opts.desaturation or 0)
	model:SetPaused(opts.paused or false)
	model:SetPortraitZoom(1) --allows the same cam as elvui UF
	model:SetCamDistanceScale(opts.CamDistanceScale or 2)
	model:SetViewTranslation((opts.ViewTranslationx or 0) * 100, (opts.ViewTranslationy or 0) * 100)
	model:SetRotation(rad(opts.Rotation or 0))
	model:SetAlpha(0)
	if E.db.nameplates.clickSize and E.db.nameplates.clickSize.enemyWidth then
		model:SetSize(E.db.nameplates.clickSize.enemyWidth, opts.incombatHeight or 14)
	else
		model:SetSize(P.nameplates.clickSize.enemyWidth, opts.incombatHeight or 14)
	end
	model:ClearAllPoints()
	model:SetInside(nameplate.Health, 0, 0) --(obj, anchor, xOffset, yOffset, anchor2, noScale)
	model:SetAlpha(opts.modelalpha or 0.5)
	model:Show()
end

local function DelayedNameplateModelSettings()
	modelTimer = nil
	if UnitExists("target") and targetNameplate and targetNameplate.__unit and E:UnitIsUnit(targetNameplate.__unit, "target") then
		SetNameplateModelSettings(targetNameplate)
	end
end

function ElvUI_EltreumUI:NameplateModel(_, nameplate, removed)
	if not E.db.ElvUI_EltreumUI or not E.db.ElvUI_EltreumUI.nameplates or not E.db.ElvUI_EltreumUI.nameplates.nameplateOptions then return end
	if not E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.targetmodel then
		ClearTargetModel()
		return
	end

	if removed and nameplate and nameplate == targetNameplate then
		ClearTargetModel()
		return
	end

	if not UnitExists("target") then
		ClearTargetModel()
		return
	end

	if not nameplate or type(nameplate) ~= "table" then return end

	if nameplate.__unit and E:UnitIsUnit(nameplate.__unit, "target") then
		if nameplate.Health and nameplate.Health:IsVisible() then
			targetNameplate = nameplate
			SetNameplateModelSettings(nameplate)

			if modelTimer then
				modelTimer:Cancel()
			end
			modelTimer = C_Timer_NewTimer(0.12, DelayedNameplateModelSettings)
		else
			ClearTargetModel()
		end
	elseif targetNameplate == nameplate then
		ClearTargetModel()
	end
end
ElvUI_EltreumUI:SecureHook(NP, "SetupTarget", "NameplateModel")
