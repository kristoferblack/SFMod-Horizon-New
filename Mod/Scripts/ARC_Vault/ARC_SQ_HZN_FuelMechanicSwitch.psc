ScriptName ARC_Vault:ARC_SQ_HZN_FuelMechanicSwitch extends ObjectReference

GlobalVariable Property IsFuelMechanicEnabled Auto Const Mandatory

ARC_Vault:ARC_SQ_HZN_FuelManager Property FuelManager Mandatory Const Auto

Event OnActivate(ObjectReference akActionRef)
    if (IsFuelMechanicEnabled.GetValueInt() == 1)
        Debug.Trace("FUEL DISABLED")
        FuelManager.SetFuelMechanicEnabled(false)
    Else
        Debug.Trace("FUEL ENABLED")
        FuelManager.SetFuelMechanicEnabled(true)
    endif
EndEvent