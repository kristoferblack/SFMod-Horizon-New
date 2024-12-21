ScriptName ARC_Vault:ARC_SQ_HZN_FuelContainer extends ObjectReference

ARC_Vault:ARC_SQ_HZN_FuelManager Property FuelManager Auto Const Mandatory

Resource Property Helium3 Mandatory Const Auto

Event OnLoad()
    AddInventoryEventFilter(Helium3)
EndEvent

Event OnItemAdded(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akSourceContainer, int aiTransferReason)
    FuelManager.SetFuelCounters()

EndEvent

Event OnItemRemoved(Form akBaseItem, int aiItemCount, ObjectReference akItemReference, ObjectReference akDestContainer, int aiTransferReason)
    FuelManager.SetFuelCounters()
EndEvent