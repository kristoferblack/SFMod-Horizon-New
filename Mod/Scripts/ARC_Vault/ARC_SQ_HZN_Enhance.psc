ScriptName ARC_Vault:ARC_SQ_HZN_Enhance Extends ObjectReference

Event OnActivate(ObjectReference akActionRef)
    Game.ShowRaceMenu(uiMode=2)
    BlockActivation(false, false)
EndEvent