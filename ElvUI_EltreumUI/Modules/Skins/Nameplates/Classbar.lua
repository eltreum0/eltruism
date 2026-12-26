local E = unpack(ElvUI)
local _G = _G
local UnitExists = _G.UnitExists
local UnitCanAttack = _G.UnitCanAttack
local GetShapeshiftForm = _G.GetShapeshiftForm

local function SetShownSafe(frame, shown)
	if frame then
		frame:SetShown(shown)
	end
end

--automatically hide classbar when targeting friendly targets
function ElvUI_EltreumUI:NamePlateClassBarAutoHide()
	if not (E.private.nameplates.enable and E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.nameplates and E.db.ElvUI_EltreumUI.nameplates.nameplateOptions and E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.classbarautohide) then return end
	if not (E.db.nameplates and E.db.nameplates.units and E.db.nameplates.units.TARGET and E.db.nameplates.units.TARGET.classpower and E.db.nameplates.units.TARGET.classpower.enable) then return end
	if not UnitExists("target") then return end

	local classPower = _G["ElvNP_TargetClassPowerClassPower"]
	local runes = _G["ElvNP_TargetClassPowerRunes"]
	local stagger = _G["ElvNP_TargetClassPower_Stagger"]
	local canAttack = UnitCanAttack("player", "target")

	if E.Retail then
		if E.myclass == 'DEATHKNIGHT' then
			SetShownSafe(runes, canAttack)
		elseif E.myclass == 'PALADIN' or E.myclass == 'ROGUE' or E.myclass == 'WARLOCK' or E.myclass == 'EVOKER' then
			SetShownSafe(classPower, canAttack)
		elseif E.myclass == 'DRUID' then
			SetShownSafe(classPower, canAttack and GetShapeshiftForm() == 2)
		elseif E.myclass == 'MONK' then
			if ElvUI_EltreumUI.Spec == 269 then
				SetShownSafe(classPower, canAttack)
			elseif ElvUI_EltreumUI.Spec == 268 then
				SetShownSafe(stagger, canAttack)
			end
		elseif E.myclass == 'MAGE' then
			if ElvUI_EltreumUI.Spec == 62 then
				SetShownSafe(classPower, canAttack)
			end
		end
	elseif E.Mists or E.TBC or E.Wrath then
		if E.myclass == 'DEATHKNIGHT' then
			SetShownSafe(runes, canAttack)
		elseif E.myclass == 'PALADIN' or E.myclass == 'ROGUE' or E.myclass == 'WARLOCK' then
			SetShownSafe(classPower, canAttack)
		elseif E.myclass == 'DRUID' then
			SetShownSafe(classPower, canAttack and GetShapeshiftForm() == 2)
		elseif E.myclass == 'MONK' then
			if ElvUI_EltreumUI.Spec == 268 then
				SetShownSafe(stagger, canAttack)
			end
			SetShownSafe(classPower, canAttack)
		elseif E.myclass == 'MAGE' and E.Mists then --only cata onwards
			if ElvUI_EltreumUI.Spec == 62 then
				SetShownSafe(classPower, canAttack)
			end
		end
	else
		if E.myclass == 'ROGUE' then
			SetShownSafe(classPower, canAttack)
		elseif E.myclass == 'DEATHKNIGHT' then
			SetShownSafe(runes, canAttack)
		elseif E.myclass == 'DRUID' then
			SetShownSafe(classPower, canAttack and GetShapeshiftForm() == 2)
		end
	end
end
