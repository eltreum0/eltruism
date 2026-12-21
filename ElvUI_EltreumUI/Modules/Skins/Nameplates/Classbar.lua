local E = unpack(ElvUI)
local _G = _G
local UnitExists = _G.UnitExists
local UnitCanAttack = _G.UnitCanAttack
local GetShapeshiftForm = _G.GetShapeshiftForm

--automatically hide classbar when targeting friendly targets
function ElvUI_EltreumUI:NamePlateClassBarAutoHide()
	if not (E.private.nameplates.enable and E.db.ElvUI_EltreumUI and E.db.ElvUI_EltreumUI.nameplates and E.db.ElvUI_EltreumUI.nameplates.nameplateOptions and E.db.ElvUI_EltreumUI.nameplates.nameplateOptions.classbarautohide) then return end
	if not UnitExists("target") then return end

	if UnitCanAttack("player", "target") then
		if E.Retail then
			if E.myclass == 'DEATHKNIGHT' then
				_G["ElvNP_TargetClassPowerRunes"]:Show()
			elseif E.myclass == 'PALADIN' or E.myclass == 'ROGUE' or E.myclass == 'WARLOCK' or E.myclass == 'EVOKER' then
				_G["ElvNP_TargetClassPowerClassPower"]:Show()
			elseif E.myclass == 'DRUID' then
				local stance = GetShapeshiftForm()
				if stance == 2 then --its a cat
					_G["ElvNP_TargetClassPowerClassPower"]:Show()
				else
					_G["ElvNP_TargetClassPowerClassPower"]:Hide()
				end
			elseif E.myclass == 'MONK' then
				if ElvUI_EltreumUI.Spec == 269 then
					_G["ElvNP_TargetClassPowerClassPower"]:Show()
				elseif ElvUI_EltreumUI.Spec == 268 and _G["ElvNP_TargetClassPowerStagger"] then
					_G["ElvNP_TargetClassPowerStagger"]:Show()
				end
			elseif E.myclass == 'MAGE' then
				if ElvUI_EltreumUI.Spec == 62 then
					_G["ElvNP_TargetClassPowerClassPower"]:Show()
				end
			end
		elseif E.Mists or E.TBC or E.Wrath then
			if E.myclass == 'DEATHKNIGHT' then
				_G["ElvNP_TargetClassPowerRunes"]:Show()
			elseif E.myclass == 'PALADIN' or E.myclass == 'ROGUE' or E.myclass == 'WARLOCK' then
				_G["ElvNP_TargetClassPowerClassPower"]:Show()
			elseif E.myclass == 'DRUID' then
				local stance = GetShapeshiftForm()
				if stance == 2 then --its a cat
					_G["ElvNP_TargetClassPowerClassPower"]:Show()
				else
					_G["ElvNP_TargetClassPowerClassPower"]:Hide()
				end
			elseif E.myclass == 'MONK' then
				if ElvUI_EltreumUI.Spec == 268 and _G["ElvNP_TargetClassPowerStagger"] then
					_G["ElvNP_TargetClassPowerStagger"]:Show()
				else
					_G["ElvNP_TargetClassPowerClassPower"]:Show()
				end
			elseif E.myclass == 'MAGE' and E.Mists then --only cata onwards
				if ElvUI_EltreumUI.Spec == 62 then
					_G["ElvNP_TargetClassPowerClassPower"]:Show()
				end
			end
		else
			if E.myclass == 'ROGUE' then
				_G["ElvNP_TargetClassPowerClassPower"]:Show()
			elseif E.myclass == 'DEATHKNIGHT' then
				_G["ElvNP_TargetClassPowerRunes"]:Show()
			elseif E.myclass == 'DRUID' then
				local stance = GetShapeshiftForm()
				if stance == 2 then --its a cat
					_G["ElvNP_TargetClassPowerClassPower"]:Show()
				else
					_G["ElvNP_TargetClassPowerClassPower"]:Hide()
				end
			end
		end
	else
		if E.Retail then
			if E.myclass == 'DEATHKNIGHT' then
				_G["ElvNP_TargetClassPowerRunes"]:Hide()
			elseif E.myclass == 'PALADIN' or E.myclass == 'ROGUE' or E.myclass == 'WARLOCK' or E.myclass == 'EVOKER' then
				_G["ElvNP_TargetClassPowerClassPower"]:Hide()
			elseif E.myclass == 'DRUID' then
				_G["ElvNP_TargetClassPowerClassPower"]:Hide()
			elseif E.myclass == 'MONK' then
				if ElvUI_EltreumUI.Spec == 269 then
					_G["ElvNP_TargetClassPowerClassPower"]:Hide()
				elseif ElvUI_EltreumUI.Spec == 268 and _G["ElvNP_TargetClassPowerStagger"] then
					_G["ElvNP_TargetClassPowerStagger"]:Hide()
				end
			elseif E.myclass == 'MAGE' then
				if ElvUI_EltreumUI.Spec == 62 then
					_G["ElvNP_TargetClassPowerClassPower"]:Hide()
				end
			end
		elseif E.Mists or E.TBC or E.Wrath then
			if E.myclass == 'DEATHKNIGHT' then
				_G["ElvNP_TargetClassPowerRunes"]:Hide()
			elseif E.myclass == 'PALADIN' or E.myclass == 'ROGUE' or E.myclass == 'WARLOCK' then
				_G["ElvNP_TargetClassPowerClassPower"]:Hide()
			elseif E.myclass == 'DRUID' then
				_G["ElvNP_TargetClassPowerClassPower"]:Hide()
			elseif E.myclass == 'MONK' then
				if ElvUI_EltreumUI.Spec == 268 and _G["ElvNP_TargetClassPowerStagger"] then
					_G["ElvNP_TargetClassPowerStagger"]:Hide()
				else
					_G["ElvNP_TargetClassPowerClassPower"]:Hide()
				end
			elseif E.myclass == 'MAGE' and E.Mists then --only cata onwards
				if ElvUI_EltreumUI.Spec == 62 then
					_G["ElvNP_TargetClassPowerClassPower"]:Hide()
				end
			end
		else
			if E.myclass == 'ROGUE' then
				_G["ElvNP_TargetClassPowerClassPower"]:Hide()
			elseif E.myclass == 'DEATHKNIGHT' then
				_G["ElvNP_TargetClassPowerRunes"]:Hide()
			elseif E.myclass == 'DRUID' then
				_G["ElvNP_TargetClassPowerClassPower"]:Hide()
			end
		end
	end
end
